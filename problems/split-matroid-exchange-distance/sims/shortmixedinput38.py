import shortmixed38 as s
import sys
ps=sorted(set(s.canon(p) for p in s.patterns(tuple(range(s.N))) if p));ok=[(p,s.setup(p)) for p in ps];ok=[(p,d) for p,d in ok if d]
def line(x):return str(len(x))+' '+' '.join(map(str,x))+'\n'
with open('shortmixed%d.input'%s.N,'w') as f:
 f.write(str(len(ok))+'\n')
 for p,d in ok:
  f.write(line([x for pair in p for x in pair]));f.write(line(d[-1]));f.write(line(d[-2]));P=s.templates(d);f.write(str(len(P))+'\n')
  for tests in P:f.write(line(tests))
