"""Sharp order-15 max-closure-two theorem: exact standard-library replay."""
from itertools import product
from math import comb
from functools import lru_cache as cache
from fractions import Fraction as F
from codimension_three_seventeen_agent23 import large_check,fullpatterns,small_score,extends,special_check
from pathlib import Path
import json,zlib,base64
n=15; p=[4**r*11**(15-r) for r in range(16)]

@cache(None)
def corner_system(stars,I,active):
 degrees=sorted(set(stars)); d={l:j for j,l in enumerate(degrees)}; iso_idx=3*len(degrees); D=iso_idx+1
 groups=[]; center={}; leafs={}
 for j,(l,k) in enumerate(zip(stars,active)):
  if k<0:continue
  off=3*d[l];center[j]=len(groups);groups.append(('c',j,1,off+2,-1));leafs[j]=[]
  if k:leafs[j].append(len(groups));groups.append(('a',j,k,off,off+1))
  if l-k:leafs[j].append(len(groups));groups.append(('v',j,l-k,-1,off+1))
 if I:groups.append(('i',-1,I,iso_idx,-1))
 counts=[x[2] for x in groups];states=list(product(*(range(k+1) for k in counts)))
 N=len(states);idx={s:j for j,s in enumerate(states)};bounds=[];ordinary=[0]*D;virtual=[0]*D
 for role,j,m,o,b in groups:
  if o>=0:ordinary[o]+=m
  if b>=0:
   if role=='v':virtual[b]+=m
   else:ordinary[b]+=m
 coeff=[];gens=[];caps=[];allowed=[]
 for z,s in enumerate(states):
  cap=1;rank=sum(s);g=0;ok=True
  for j,k in enumerate(s):cap*=comb(counts[j],k)
  for j,cidx in center.items():
   ll=sum(s[z] for z in leafs[j]);ok &= not ll or bool(s[cidx]);g+=max(ll,s[cidx])
  if I:g+=s[-1]
  mandatory=(rank==0 or (rank==1 and all(not s[z] or groups[z][0] in ('c','i') for z in range(len(groups)))) or (ok and rank==2 and g==1))
  bounds.append((0 if ok else cap,0 if mandatory else cap));assert bounds[-1][0]<=bounds[-1][1]
  vc=[z for z,k in enumerate(s) if k and groups[z][0]=='v'];nv=sum(s[z] for z in vc)
  c=[0]*D
  if nv==0:
   c=[-4*(a+b) for a,b in zip(ordinary,virtual)]
   for z0,k in enumerate(s):
    role,j,m,o,b=groups[z0]
    if o>=0:c[o]+=n*k
    if b>=0 and role!='v':c[b]+=n*k
  elif nv==1:c[groups[vc[0]][4]]=n-4
  coeff.append(tuple(p[rank]*x for x in c));gens.append(g);caps.append(cap);allowed.append(ok)
 rows=[]
 for z,s in enumerate(states):
  if not allowed[z]:continue
  options=[]
  for j,a in enumerate(s):
   if a<counts[j]:
    ns=list(s);ns[j]+=1;v=idx[tuple(ns)]
    if allowed[v]:options.append((j,v,counts[j]-a,a+1))
  for mask in range(1,1<<len(options)):
   js=[x for k,x in enumerate(options) if mask>>k&1]; c=sum(x[2] for x in js)-1
   if c<=0:continue
   rows.append({z:c,**{v:-a for j,v,m,a in js}})
 return coeff,gens,caps,bounds,rows

def corner_types(stars,I):
 for active in product(*(range(-1,l+1) for l in stars)):
  if any(stars[j]==stars[j+1] and active[j]<active[j+1] for j in range(len(stars)-1)):continue
  for i in range(I,-1,-1):yield active,i

def objective(stars,I,active,W):
 coeff,gens,caps,bounds,rows=corner_system(stars,I,active)
 z=[sum(a*b for a,b in zip(c,W)) for c in coeff];const=0
 for j in range(len(z)):
  if z[j]<0 and gens[j]>3:const+=z[j]*caps[j];z[j]=0
 return z,const,bounds,rows

def verify(stars,I,active,W,dual):
 z,const,bounds,rows=objective(stars,I,active,W);c=list(map(F,z));used=set()
 for j,a,b in dual:
  assert 0<=j<len(rows) and j not in used and a<=0 and b>0
  used.add(j);v=F(a,b)*p[0]
  for k,q in rows[j].items():c[k]-=v*q
 return F(const)+sum(v*(lo if v>=0 else hi) for v,(lo,hi) in zip(c,bounds))

SOLVED = {
    ((), 1, 13): (20, 0, 20, 0, 20),
    ((), 2, 11): (20, 0, 20, 0, 20),
    ((1,), 1, 11): (20, 4, 20, 0, 20),
    ((1, 1), 1, 9): (20, 6, 20, 0, 20),
    ((2,), 1, 10): (20, 3, 20, 0, 20),
    ((2, 1), 0, 10): (20, 7, 20, 0, 15),
    ((2, 1, 1), 0, 8): (20, 8, 20, 0, 15),
    ((2, 2), 0, 9): (20, 6, 20, 0, 20),
    ((3,), 0, 11): (20, 4, 20, 0, 20),
    ((3,), 1, 9): (20, 2, 20, 0, 20),
    ((3, 1), 0, 9): (20, 6, 20, 0, 20),
    ((3, 1, 1), 0, 7): (20, 8, 20, 0, 20),
    ((3, 2), 0, 8): (20, 4, 20, 0, 20),
    ((4,), 0, 10): (20, 3, 20, 0, 20),
    ((4,), 1, 8): (20, 1, 20, 0, 20),
    ((4, 1), 0, 8): (20, 4, 20, 0, 20),
    ((4, 1, 1), 0, 6): (20, 5, 20, 0, 18),
    ((4, 2), 0, 7): (20, 4, 20, 0, 20),
    ((5,), 0, 9): (20, 2, 20, 0, 20),
    ((5,), 1, 7): (20, 0, 20, 0, 20),
    ((5, 1), 0, 7): (20, 4, 20, 0, 20),
    ((5, 1, 1), 0, 5): (20, 4, 20, 0, 18),
    ((5, 2), 0, 6): (20, 4, 20, 0, 20),
    ((6,), 0, 8): (20, 1, 20, 0, 20),
    ((6,), 1, 6): (20, 0, 20, 0, 20),
    ((6, 1), 0, 6): (20, 4, 20, 0, 20),
    ((6, 1, 1), 0, 4): (20, 4, 20, 0, 18),
    ((6, 2), 0, 5): (20, 4, 20, 0, 20),
    ((7,), 1, 5): (20, 0, 20, 0, 20),
    ((7, 1, 1), 0, 3): (20, 4, 20, 0, 18),
    ((7, 2), 0, 4): (20, 3, 20, 0, 16),
}

DIR={(1,):(0,20,0,12),(1,1):(1,1,1,1),(1,1,1):(1,1,1,1),
     (2,):(15,2,0,4),(7,):(100,0,0,3),(7,1):(1,)*7}

def main():
 # Rank-two bound on every proper viable cube (same q=4/15).
 for m in range(2,15):
  assert (m-2)*(m-1)*4*11**(m-2)>=sum(comb(m-1,j)*4**j*11**(m-1-j) for j in range(2,m))
 count,bad=large_check(n,8,0);assert not bad
 print('large-star corners',count,flush=True)
 count=0;bad=[]
 for m in range(1,n+1):
  for stars,tw,_ in fullpatterns(m,7):
   if sum(stars)+2*tw:
    count+=1
    if small_score(n,stars,tw,5,20)>0:bad.append((stars,tw))
 full={(tuple(x for x in stars if x),tw,stars.count(0)) for stars,tw,_ in fullpatterns(n,7)
       if any(extends(stars,tw,0,rs,rt,0) for rs,rt in bad)}
 assert full==set(SOLVED)|{(s,0,n-sum(s)-len(s)) for s in DIR}
 for (stars,tw,I),W in SOLVED.items():
  assert any(W) and all(x>=0 for x in W)
  assert special_check(n,stars,tw,0,I,*W)[0],(stars,tw,I,W)
 print('max2',count,len(bad),len(full),'fiber-certified',len(SOLVED),flush=True)
 cert=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('max2_dual15_agent23.txt').read_text())))
 expected={(s,a,i) for s in DIR for a,i in corner_types(s,n-sum(s)-len(s))}
 seen=set();strict=zero=0;mn=None
 for s,a,i,dual in cert:
  s,a=tuple(s),tuple(a);key=s,a,i
  assert key in expected and key not in seen;seen.add(key)
  W=DIR[s];assert any(W) and all(x>=0 for x in W)
  lower=verify(s,i,a,W,dual);assert lower>=0,(key,lower)
  if lower==0:zero+=1
  else:
   strict+=1;mn=lower/p[0] if mn is None else min(mn,lower/p[0])
 assert seen==expected
 print('PASS:',len(seen),'exact grouped duals;',strict,'strict;',zero,'zero; min strict',mn)

if __name__=='__main__':main()
