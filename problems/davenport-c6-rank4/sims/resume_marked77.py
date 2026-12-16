#!/usr/bin/env python3
"""Validate disjoint coverage and extract only unsearched marked patterns.
Run generators marked_patterns77.py and marked_general77.py first, then run
this script with the immutable census TSV as its argument. It creates
remaining_<profile>.txt for each nonempty residual range.
"""
from pathlib import Path
import csv, hashlib, re, sys
from collections import defaultdict
manifest=Path(sys.argv[1]) if len(sys.argv)>1 else Path('marked_census77.tsv')
covered=defaultdict(set)
with manifest.open() as f:
 for row in csv.DictReader((s for s in f if not s.startswith('#')),delimiter='\t'):
  name=row['profile'];a,b=int(row['first']),int(row['last'])
  src=Path(row['source']).read_bytes()
  blob=hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()
  assert blob==row['source_git_blob'],row['source']
  data=Path(name).read_bytes().splitlines(keepends=True)
  assert 1<=a<=b<=len(data) and b-a+1==int(row['orbits'])
  assert hashlib.sha256(b''.join(data[a-1:b])).hexdigest()==row['input_slice_sha256'],name
  for k in range(a,b+1):
   assert k not in covered[name],(name,k)
   covered[name].add(k)
# The prior incarnation's complete marked_333 result is not newly counted.
covered['marked_333.txt']=set(range(1,1+len(Path('marked_333.txt').read_bytes().splitlines())))
files=sorted(p for p in Path('.').glob('*.txt') if re.fullmatch(r'(?:marked_[23]+|general_[123]_(?:[23]+|none))\.txt',p.name))
assert len(files)>0
remaining=0
for p in files:
 data=p.read_bytes().splitlines(keepends=True)
 out=b''.join(line for i,line in enumerate(data,1) if i not in covered[p.name]);n=len(data)-len(covered[p.name]);remaining+=n
 print(p.name,'completed',len(covered[p.name]),'remaining',n)
 if out:Path('remaining_'+p.name).write_bytes(out)
 else:Path('remaining_'+p.name).unlink(missing_ok=True)
print('remaining total',remaining)
