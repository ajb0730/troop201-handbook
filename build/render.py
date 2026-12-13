#!/usr/bin/env python3
"""Concatenate content/*.md in order and substitute {{key}} from data.yml."""
import glob, re, sys, yaml
data = yaml.safe_load(open('data.yml'))
text = '\n\n'.join(open(f).read().strip() for f in sorted(glob.glob('content/*.md')))
missing = set()
def sub(m):
    k = m.group(1)
    if k not in data: missing.add(k); return m.group(0)
    return str(data[k])
text = re.sub(r'\{\{(\w+)\}\}', sub, text)
if missing: sys.exit('undefined variables in content/: ' + ', '.join(sorted(missing)))
cl = open('content/11-changelog.md').read()
if f"## {data['version']}" not in cl: sys.exit(f"content/11-changelog.md has no '## {data['version']}' entry")
sys.stdout.write(text + '\n')
