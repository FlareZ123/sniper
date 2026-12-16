"""Central fibre moment inversion for mixed concurrent split wings."""
from collections import Counter
from itertools import product
import sys
P=17
def load(p):
 out=[]
 for l in open(p):
  m,c,cost,forbid,cone,*val=map(int,l.split());assert len(val)==P
  out.append((m,c,cost,forbid,cone,val))
 return out
def check(sigs):
 budget=6-sum(s[2] for s in sigs)
 if budget<0:return []
 forbid=0
 for s in sigs:forbid|=s[3]
 v=[(-11*pow(x,16,P)+sum(s[5][x] for s in sigs))%P for x in range(P)]
 out=[]
 for a,y1 in product(range(5),repeat=2):
  b=(y1-v[1]-a)%P
  g=[(v[x]+a+b*pow(x,8,P))%P for x in range(P)]
  if max(g)>4 or sum(g)!=11 or sum(w*(w-1)//2 for w in g)>budget:continue
  if any(w and forbid>>x&1 for x,w in enumerate(g)):continue
  out.append(g)
 return out
def main():
 d=load(sys.argv[1]);t=load(sys.argv[2])
 for label,sigs in [('one double',[(s,) for s in d]),('one triple',[(s,) for s in t if s[1]]),('two doubles',product([s for s in d if s[1]],repeat=2))]:
  hist=Counter()
  for ss in sigs:
   for g in check(ss):
    iscone=all(s[4] for s in ss);hist['cone' if iscone else 'noncone']+=1
    assert iscone,(ss,g)
  print(label,dict(hist))
if __name__=='__main__':main()
