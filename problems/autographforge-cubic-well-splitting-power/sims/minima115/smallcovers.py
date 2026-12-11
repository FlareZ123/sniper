"""Smaller connected-patch covering certificates for the literal GP witnesses."""
from covers import *

def smallcover(a):
 n=len(a); allm=(1<<n)-1; out=[]
 for qs in [(4,5),(2,3)]:
  t=max((n-q+1)//2 for q in qs)+1
  ds=[mask(c) for q in qs for c in combinations(range(n),q)]; idx={s:i for i,s in enumerate(ds)}
  cands=[]
  for C in combinations(range(n),t):
   m=mask(C);o=conn_order(a,m)
   if o is None:continue
   b=0
   for q in qs:
    for S in combinations(list(bits(allm^m)),q): b|=1<<idx[mask(S)]
   cands.append((m,o,b))
  remaining=(1<<len(ds))-1; np=0
  while remaining:
   m,o,b=max(cands,key=lambda z:(z[2]&remaining).bit_count());h=b&remaining;assert h
   out.append({'mask':m,'nodes':o,'count':len(o)});remaining^=h;np+=1
  print(n,qs,'size',t,'connected candidates',len(cands),'cover',np,flush=True)
 # Two disjoint connected large patches cannot both be larger than n/2.
 # Thus use the n individual complements for zero/one deletions.
 for v in range(n):
  m=allm^(1<<v);o=conn_order(a,m);assert o
  out.append({'mask':m,'nodes':o,'count':len(o)})
 for q in range(6):
  for S in combinations(range(n),q):
   s=mask(S);assert any(not s&x['mask'] and x['count']>(n-q+1)//2 for x in out)
 return out

def main():
 data=json.loads(Path('covers.json').read_text())
 for d in data.values():d['patterns']=smallcover(d['adj'])
 Path('smallcovers.json').write_text(json.dumps(data,indent=2)+'\n')
if __name__=='__main__':main()
