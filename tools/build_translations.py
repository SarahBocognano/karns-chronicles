#!/usr/bin/env python3
"""Builds translations/en.po from translations/parts/*.json ({french: english}) and reports
French strings used by the game (tr() literals, dialogue lines, scene texts) that have no English yet.
Usage: python3 tools/build_translations.py"""
import glob
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(ROOT)

catalog = {}
conflicts = []
for path in sorted(glob.glob("translations/parts/*.json")):
    for fr, en in json.load(open(path, encoding="utf-8")).items():
        if not fr or not isinstance(en, str):
            continue
        if fr in catalog and catalog[fr] != en:
            conflicts.append((fr, catalog[fr], en, path))
            continue
        catalog[fr] = en


def po_escape(s):
    return s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\t", "\\t")


with open("translations/en.po", "w", encoding="utf-8") as f:
    f.write('msgid ""\nmsgstr ""\n"Language: en\\n"\n"MIME-Version: 1.0\\n"\n'
            '"Content-Type: text/plain; charset=UTF-8\\n"\n"Content-Transfer-Encoding: 8bit\\n"\n\n')
    for fr in sorted(catalog):
        f.write('msgid "%s"\nmsgstr "%s"\n\n' % (po_escape(fr), po_escape(catalog[fr])))


def unescape(s):
    return re.sub(r'\\(.)', lambda m: {"n": "\n", "t": "\t"}.get(m.group(1), m.group(1)), s)


used = {}
str_re = r'"((?:[^"\\\n]|\\.)*)"'
for path in glob.glob("scripts/**/*.gd", recursive=True) + glob.glob("scenes/**/*.gd", recursive=True):
    src = open(path, encoding="utf-8").read()
    for m in re.finditer(r'(?:\btr|TranslationServer\.translate)\(\s*' + str_re, src):
        used.setdefault(unescape(m.group(1)), path)
res_re = re.compile(r'^(?:text|speaker_name|display_name|tooltip_text) = "((?:[^"\\]|\\.)*)"', re.M)
for path in glob.glob("resources/**/*.tres", recursive=True) + glob.glob("scenes/**/*.tscn", recursive=True):
    for m in res_re.finditer(open(path, encoding="utf-8").read()):
        used.setdefault(unescape(m.group(1)), path)

missing = {s: p for s, p in used.items() if s.strip() and s not in catalog and re.search(r"[A-Za-zÀ-ÿ]{2}", s)}
print("en.po: %d entries" % len(catalog))
for fr, a, b, p in conflicts:
    print("CONFLICT (%s): %r -> %r / %r" % (p, fr, a, b))
print("missing English: %d" % len(missing))
for s, p in sorted(missing.items(), key=lambda x: x[1]):
    print("  %s: %r" % (p, s))
sys.exit(1 if missing else 0)
