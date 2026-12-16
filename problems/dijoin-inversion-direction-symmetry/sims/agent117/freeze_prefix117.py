#!/usr/bin/env python3
"""Preserve a completed contiguous rank prefix of an interrupted run.

Each rank line is emitted only after its complete upper-bound sum. A
snapshot therefore remains valid even when a later rank was interrupted.
The original log and its hash are retained; n and g must match the original
command recorded by the caller.
"""
import argparse,pathlib,sys,hashlib
root=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(root/'base'))
from tight import good_symmetric
p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--g',type=int,required=True)
p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int,required=True)
p.add_argument('--command',required=True);p.add_argument('source');p.add_argument('output')
a=p.parse_args();raw=pathlib.Path(a.source).read_text();rows={};values={}
for line in raw.splitlines():
 f=line.split()
 if f[:1]==['rank']:
  d=int(f[1])
  if a.first<=d<=a.last:
   assert d not in rows;rows[d]=line;values[d]=int(f[f.index('hex')+1],16)
assert set(rows)==set(range(a.first,a.last+1)),('incomplete prefix',sorted(rows))
B=sum(values.values());D=good_symmetric(a.n)
lines=['SOURCE '+a.source+' SHA256 '+hashlib.sha256(raw.encode()).hexdigest(),'COMMAND '+a.command]
lines.extend(rows[d] for d in sorted(rows))
lines.append(f'RESULT {a.n} {a.g} {a.first} {a.last} ratio {B/D} success {B<D} bits {B.bit_length()} {D.bit_length()} numerator {hex(B)} denominator {hex(D)}')
pathlib.Path(a.output).write_text('\n'.join(lines)+'\n')
print(lines[-1])
