#!/usr/bin/env python3
"""Check lib/l10n ARB files (template: en; locales: fa, ja).

Checks: same keys, same placeholders, en has no Chinese characters.
Usage: python3 tool/check_l10n.py (exit code 1 on errors).
"""
import json
import re
import sys
from pathlib import Path

ARB = Path(__file__).resolve().parent.parent / 'lib' / 'l10n'
LANGS = ['en', 'fa', 'ja']
CJK = re.compile(r'[\u4e00-\u9fff]')
SELF_NAMES = {'settingsLanguageJa', 'settingsLanguageFa'}


def placeholders(value):
    return set(re.findall(r'\{([A-Za-z_][A-Za-z0-9_]*)(?:,|\})', value))


def main():
    data = {l: json.loads((ARB / f'app_{l}.arb').read_text(encoding='utf-8')) for l in LANGS}
    text = {l: {k: v for k, v in d.items() if not k.startswith('@') and isinstance(v, str)} for l, d in data.items()}
    errors = []
    base = text['en']
    for l in LANGS[1:]:
        for k in sorted(set(base) - set(text[l])):
            errors.append(f'{l}: missing {k}')
        for k in sorted(set(text[l]) - set(base)):
            errors.append(f'{l}: extra {k} (not in en template)')
        for k, v in text[l].items():
            if k in base and placeholders(v) != placeholders(base[k]):
                errors.append(f'{l}: {k} placeholders differ {sorted(placeholders(v))} != {sorted(placeholders(base[k]))}')
    for k, v in base.items():
        if k not in SELF_NAMES and CJK.search(v):
            errors.append(f'en: {k} contains Chinese characters')
    if errors:
        print('\n'.join(errors))
        return 1
    print('l10n OK:', ', '.join(LANGS))
    return 0


if __name__ == '__main__':
    sys.exit(main())
