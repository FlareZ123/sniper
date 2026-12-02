"""Exact signed prefix determinants for the finite branching exceptions."""
from pathlib import Path
from runpy import run_path
_small=run_path(str(Path(__file__).with_name("affine-fourth-small-ranks-agent11.py")))
globals().update({k:v for k,v in _small.items() if not k.startswith("__")})

@lru_cache(None)
def bulk_fixed(U,V,L):
 s=len(U);H=continued(s-1+L//2);UH=hom_all(U,L,P);VH=hom_all(V,L,P)
 HC=[]
 for f in H:
  cc=defaultdict(lambda:P.zero)
  for (i,j,k),co in f.items():cc[k]+=co*a**i*z**j
  HC.append(dict(cc))
 M=[]
 for p in range(s):
  row=[]
  for q in range(s):
   A=[P.zero]*(L+1)
   for ell in range(L+1):
    if (p+q+ell)%2:continue
    d=(p+q+ell)//2
    for k,co in HC[d].items():
     if k<p+q:continue
     dd=sum((comb(k,i)*UH[p][i-p]*VH[q][k-i-q] for i in range(p,k-q+1)),P.zero)
     A[ell]+=co*dd
   row.append(A)
  M.append(row)
 D=det_series(M,L,P)
 assert all(not D[j] for j in range(1,L+1,2))
 assert D[0]==(a+z)**comb(s,2)/prod(factorial(i) for i in range(s))
 return tuple(x*vand(U)*vand(V) for x in D[::2])

def vand(U):return prod(U[j]-U[i] for i,j in combinations(range(len(U)),2))
@lru_cache(None)
def bound_fixed(U,V,L):
 return tuple(det_series([[[b(i+j,q) for q in range(L+1)] for j in V] for i in U],L,P))

def subset_excess(I,k,q):
 for A in combinations(range(len(I)),k):
  U=tuple(I[i] for i in A);e=sum(U)-sum(I[:k])
  if e<=q:yield A,U,tuple(I[i] for i in range(len(I)) if i not in A),e

def fixed_prefix(I,J,k):
 r=len(I);EE=[l+sum(I[:l])+sum(J[:l])+comb(r-l,2) for l in range(r+1)];E=min(EE);q=E+3-EE[k]
 assert q>=0
 ans=P.zero
 for A,U,T,e in subset_excess(I,k,q):
  for B,V,W,f in subset_excess(J,k,q-e):
   d=q-e-f;BD=bound_fixed(U,V,d);TD=bulk_fixed(T,W,2*d)
   ans+=(-1)**(sum(A)+sum(B))*sum((BD[l]*TD[d-l] for l in range(d+1)),P.zero)
 assert all(co>=0 for co in ans.values()),(I,J,k,q,ans)
 return len(ans)

def partitions(n,length,m=None):
 if not length:
  if not n:yield ()
  return
 if m is None:m=n
 for j in range(min(m,n),-1,-1):
  if n-j<=j*(length-1):
   for rest in partitions(n-j,length-1,j):yield (j,)+rest

def bottom(k,t):
 for q in product(range(t+1),repeat=k-1):
  if all(q[i]>=q[i+1] for i in range(len(q)-1)):yield (t,)+q

def finite_exceptions():
 cnt=nc=0
 # (boundary k, first bottom part t, tail length s, excluded top excess e < limit)
 for k,t,s,limit in [(2,2,5,3),(2,3,6,2),(3,1,6,1),(3,2,7,2),(2,1,5,1)]:
  cc=nn=0
  for e in range(limit):
   for alpha in partitions(e,s):
    top=tuple(t+i for i in alpha)
    for bot in bottom(k,t):
     lam=top+bot;R=k+s;I=tuple(range(R));J=tuple(i+j for i,j in enumerate(reversed(lam)))
     z0=fixed_prefix(I,J,k);cc+=1;nn+=z0
  print('EXCEPTIONS',k,t,s,limit,'families',cc,'coefficients',nn,flush=True);cnt+=cc;nc+=nn
 assert (cnt,nc)==(37,968)
 print('TOTAL',cnt,nc,'PASS',flush=True)

def rank6_certificate(r,k_filter=None):
 count=cases=0;bad=[];start=time.time();cap=3
 R,*v=ring(('a','z')+tuple('h%d'%i for i in range(r-1)),QQ);x=v[2:]
 # Every E_k candidate except k=0: compare with E_0.
 for n0 in range(r-1):
  for k in range(1,r):
   if k_filter is not None and k!=k_filter:continue
   # If E_k<=E+3<=E_0+3, the prefix gap contribution is bounded.
   budget=comb(r,2)+3-(k*k+k*n0+comb(r-k,2))
   if budget<0:continue
   # Enumerate bounded first k-1 gaps directly, remaining gaps capped at r+3.
   pref_ranges=[range(1,budget//(k-1-i)+2) for i in range(k-1)]
   for pre in product(*pref_ranges):
    if sum((k-1-i)*(g-1) for i,g in enumerate(pre))>budget:continue
    # E_l for l>k depends on later gaps. Use only large cut gap threshold
    # where next E_{k+1} is already above E_k+3. Then later gaps arbitrary.
    # Generic over all gaps with cut/following gaps bounded to determine min.
    # E differences strictly increasing, E_{k+1}-E_k >= 1 in these small ranks except ties.
    # Use cap R+3 for the cut gap; after the cut, excess<=3 only needs cap=3.
    # For r<=6, E_{k+1}-E_k for k>=1 is >=-1 (r=6,k=1,n0=0,gap=1),
    # E_{k+2}-E_{k+1}>=2, so the minimum is among 0..k+1, or earlier.
    cutcap=max(3,r+1)
    for cut in range(1,cutcap+2):
     G0=[R(i) for i in pre]+[R(cut)+(x[k-1] if cut==cutcap+1 else R.zero)]
     # Use lower endpoints to determine all E_l, prove later gap changes cannot lower E.
     crit=min(r-k-1,2)
     for post0 in gap_types(crit,cap):
      post=post0+(0,)*(r-k-1-crit)
      G=G0+[R(i)+(x[k+j] if i==cap+1 else R.zero) if i else R.one+x[k+j] for j,i in enumerate(post)]
      J=list_from_gaps(n0,G,R)
      EE=[R(l)+sum(R(i)+J[i] for i in range(l))+comb(r-l,2) for l in range(r+1)]
      E=min(map(const,EE));rel=E+3-const(EE[k])
      if rel<0:continue
      assert fixed(EE[k])==const(EE[k]);assert any(f==E for f in EE)  # real min attained uniformly
      # Reduce irrelevant gap splits by merging large free gaps beyond selected positions later if desired.
      # k=0 handled separately, only k contribution here.
      if rel==0:continue  # leading nonnegative theorem, no need test.
      cases+=1
      count0,neg,ans=prefix_check(r,n0,k,G,rel,True);count+=count0
      if neg:bad.append((n0,k,pre,cut,post,rel,len(neg)))
      if cases%50==0:print('progress',r,k,cases,count,'bad',len(bad),'sec',round(time.time()-start),flush=True)
 print('RANK',r,'cases',cases,'coefficients',count,'BAD',bad,'seconds',round(time.time()-start,2),flush=True)
 return cases,count,bad

if __name__=='__main__':
 pa=argparse.ArgumentParser();pa.add_argument('part',choices=['finite','rank6','all'],nargs='?',default='all');args=pa.parse_args()
 if args.part in ('finite','all'):finite_exceptions()
 if args.part in ('rank6','all'):
  assert rank6_certificate(6)==(2048,1476563,[])
