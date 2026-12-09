"""Exact fourth root band for small-rank affine Ramanujan Hankel minors.
Independent divided-difference polynomial-continuation certificate.
"""
from collections import defaultdict
from itertools import combinations, product, permutations
from functools import lru_cache
from math import comb, factorial, prod
from sympy import QQ
from sympy.polys.rings import ring
import argparse, time

# Ring of a,z,n. Formal continuation H_d(n) from the killed/unkilled identity.
P,a,z,n=ring('a,z,n',QQ)
def series_mul(A,B,D):
 C=[P.zero for _ in range(D+1)]
 for i,x in enumerate(A[:D+1]):
  if x:
   for j,y in enumerate(B[:D+1-i]):
    if y:C[i+j]+=x*y
 return C

def series_pow(A,k,D):
 C=[P.one]
 for _ in range(k):C=series_mul(C,A,D)
 return (C+[P.zero]*(D+1))[:D+1]

def series_exp(A,D):
 C=[P.one]
 for j in range(1,D+1):C.append(sum((i*A[i]*C[j-i] for i in range(1,j+1)),P.zero)/j)
 return C

def subst_n(f,x):
 C=P.zero
 for (i,j,k),v in f.items(): C+=v*a**i*z**j*x**k
 return C

@lru_cache(None)
def continued(D):
 # phi'=exp(z phi)/(1-a phi), phi(0)=0
 phi=[P.zero,P.one]
 for j in range(2,D+2):
  co=P.zero
  for k in range(j):
   weight=sum((z**i*a**(k-i)/factorial(i) for i in range(k+1)),P.zero)
   co+=weight*series_pow(phi,k,j-1)[j-1]
  phi.append(co/j)
 inv=[P.zero]*(D+1)
 for k in range(D+1):
  pw=series_pow(phi,k,D)
  for j in range(D+1):inv[j]+=a**k*pw[j]
 T=[P.zero]+phi[2:]
 log=[P.zero]*(D+1)
 for k in range(1,D+1):
  pw=series_pow(T,k,D)
  for j in range(D+1):log[j]+=(-1)**(k+1)*pw[j]/k
 Q=[]
 for d in range(D+1):
  power=series_exp([(n-d)*x for x in log[:d+1]],d)
  Q.append(prod(n-i for i in range(d))*series_mul(power,inv,d)[d])
 beta=[P.one]
 for j in range(1,D+1): beta.append(-sum((beta[j-k]*factorial(k)*inv[k] for k in range(1,j+1)),P.zero))
 H=[]
 for d in range(D+1):
  H.append(sum((beta[j]*subst_n(Q[d-j],n-j) for j in range(d+1)),P.zero))
  assert all(i+j==d and k<=2*d for i,j,k in H[-1])
  assert sum((co*a**i*z**j for (i,j,k),co in H[-1].items() if k==2*d),P.zero)==(a+z)**d/(2**d*factorial(d))
 # G_n/a = -beta_(n+1)/a; independently generate below instead.
 return tuple(H)

# First return recurrence and boundary Taylor coefficients, q<=3.
@lru_cache(None)
def m(j):
 if j==0:return P.one
 i=j-1;v=m(i)
 return j*(a+z)*v+a*a*v.diff(a)+a*sum((m(l)*m(i-l) for l in range(i+1)),P.zero)
@lru_cache(None)
def b(j,q):
 if q==0:return m(j)
 if q==1:return z*m(j)+m(j+1)
 if q==2:return z*z*m(j)+(a+3*z)*m(j+1)+m(j+2)
 if q==3:return z**3*m(j)+(5*a*z+7*z*z)*m(j+1)+(3*a+6*z)*m(j+2)+m(j+3)
 raise ValueError(q)

def mul_trunc(A,B,L,R):
 C=[R.zero]*(L+1)
 for i,x in enumerate(A):
  if x:
   for j,y in enumerate(B[:L+1-i]):
    if y:C[i+j]+=x*y
 return C

def det_series(M,L,R):
 # Subset DP: choose columns in row order, inversion count from earlier choices.
 s=len(M);dp={0:[R.one]+[R.zero]*L}
 for i in range(s):
  nd={}
  for mask,ser in dp.items():
   for j in range(s):
    if mask>>j&1:continue
    key=mask|(1<<j);sgn=(-1)**((mask>>(j+1)).bit_count())
    val=mul_trunc(ser,M[i][j],L,R)
    if key not in nd:nd[key]=[R.zero]*(L+1)
    nd[key]=[x+sgn*y for x,y in zip(nd[key],val)]
  dp=nd
 return dp[(1<<s)-1]

def hom_all(V,L,R):
 H=[R.one]+[R.zero]*L
 out=[]
 for x in V:
  # h_j after adding a variable = old h_j+x*new h_(j-1)
  for j in range(1,L+1):H[j]+=x*H[j-1]
  out.append(tuple(H))
 return out

def embed_az(f,R):
 return R.from_dict({(i,j)+(0,)*(R.ngens-2):v for (i,j,k),v in f.items() if k==0})

@lru_cache(None)
def bulk_generic(U,L):
 """Normalized B_0..B_(L/2) for integer U, arbitrary column c,h_i.
 U translated to start zero; c is total of original two minima.
 Computation uses polynomial divided differences rather than alternants.
 """
 start=time.time();s=len(U); assert U[0]==0
 R,*v=ring(('a','z','c')+tuple('h%d'%i for i in range(1,s)),QQ)
 aa,zz,c,*h=v
 V=[c+sum(h[:i],R.zero) for i in range(s)]
 UH=hom_all(list(U),L,R);VH=hom_all(V,L,R)
 # Avoid polynomial constants for fixed U.
 UH=[[int(x.get((0,)*R.ngens,0)) if hasattr(x,'get') else int(x) for x in q] for q in UH]
 H=continued(s-1+L//2)
 HC=[]
 for f in H:
  cc=defaultdict(lambda:R.zero)
  for (i,j,k),co in f.items():cc[k]+=co*aa**i*zz**j
  HC.append(dict(cc))
 M=[]
 for p in range(s):
  row=[]
  for q in range(s):
   A=[R.zero]*(L+1)
   for ell in range(L+1):
    if (p+q+ell)%2:continue
    d=(p+q+ell)//2
    for k,co in HC[d].items():
     if k<p+q:continue
     dd=sum((comb(k,i)*UH[p][i-p]*VH[q][k-i-q] for i in range(p,k-q+1)),R.zero)
     A[ell]+=co*dd
   row.append(A)
  M.append(row)
 D=det_series(M,L,R)
 assert all(not D[j] for j in range(1,L+1,2))
 assert D[0]==(aa+zz)**comb(s,2)/prod(factorial(i) for i in range(s))
 print('bulk',U,'order',L//2,'terms',[len(D[j]) for j in range(0,L+1,2)],'sec',round(time.time()-start,2),flush=True)
 return tuple(D[::2])

def subst_poly(f,V,R):
 maxima=[max((e[i] for e in f),default=0) for i in range(len(V))]
 pp=[[R.one]+[v**j for j in range(1,mx+1)] for v,mx in zip(V,maxima)]
 out=R.zero
 for e,co in f.items():
  q=R.ground_new(co)
  for i,j in enumerate(e):
   if j:q*=pp[i][j]
  out+=q
 return out

def gap_types(count,cap):
 """Each gap is 1,..,cap or cap+1+variable."""
 if count==0:yield ();return
 for p in product(range(1,cap+2),repeat=count):yield p

def gaps_from_type(t,vars,cap,R):return [R(i) if i<=cap else R(i)+vars[k] for k,i in enumerate(t)]

def list_from_gaps(n0,gaps,R):return [R(n0)+sum(gaps[:i],R.zero) for i in range(len(gaps)+1)]

def fixed(f):
 z=(0,)*f.ring.ngens
 assert all(e==z for e in f),f
 return int(f.get(z,0))

def const(f):return int(f.get((0,)*f.ring.ngens,0))

def choose_sets(Z,k,relative):
 """Every eligible prefix perturbation; nonconstant excess excluded iff its constant > relative."""
 base=sum(Z[:k]);out=[]
 for Q in combinations(range(len(Z)),k):
  diff=sum(Z[i] for i in Q)-base
  if const(diff)>relative:continue
  e=fixed(diff);assert 0<=e<=relative
  out.append((Q,e))
 return out

def vand_partial(Z,keep,common,R):
 return prod((Z[j]-Z[i] for i,j in combinations(keep,2) if not (i in common and j in common)),start=R.one)

def prefix_check(r,n0,k,gaps,relative,debug=False):
 """Consecutive rows I; symbolic column gaps. A full fixed-k Laplace sum.
 All gap variables are nonnegative, and retained boundary indices are constants.
 Remove the Vandermonde factors from universally retained tail pairs.
 """
 R=gaps[0].ring if gaps else ring('a,z',QQ)[0]
 aa,zz,*_=R.gens
 I=[R(i) for i in range(r)];J=list_from_gaps(n0,gaps,R)
 A=choose_sets(I,k,relative);B=choose_sets(J,k,relative)
 CA=set(range(r))-set().union(*(set(Q) for Q,e in A));CB=set(range(r))-set().union(*(set(Q) for Q,e in B))
 tail_cache={};b_cache={};ans=R.zero;s=r-k
 for U,e1 in A:
  IU=tuple(fixed(I[i]) for i in U);U2=tuple(i for i in range(r) if i not in U)
  ux=tuple(i-U2[0] for i in U2) if s else ()
  for V,e2 in B:
   d=relative-e1-e2
   if d<0:continue
   JV=tuple(fixed(J[j]) for j in V);V2=tuple(j for j in range(r) if j not in V)
   # Boundary normalized determinant
   key=(IU,JV,d)
   if key not in b_cache:
    M=[[[embed_az(b(i+j,q),R) for q in range(d+1)] for j in JV] for i in IU]
    b_cache[key]=det_series(M,d,R) if k else [R.one]+[R.zero]*d
   BD=b_cache[key]
   # Tail polynomial normalized by common Vandermonde factors.
   key=(U2,V2,d)
   if key not in tail_cache:
    if s:
     K=bulk_generic(ux,2*d)
     X=[aa,zz,R(U2[0])+J[V2[0]]]+[J[V2[i+1]]-J[V2[i]] for i in range(s-1)]
     vv=vand_partial(I,U2,CA,R)*vand_partial(J,V2,CB,R)
     tail_cache[key]=[subst_poly(f,X,R)*vv for f in K]
    else:tail_cache[key]=[R.one]+[R.zero]*d
   TD=tail_cache[key]
   ans+=(-1)**(sum(U)+sum(V))*sum((BD[q]*TD[d-q] for q in range(d+1)),R.zero)
 neg=[(e,c) for e,c in ans.items() if c<0]
 if neg and debug:print('NEG',r,n0,k,relative,gaps,neg[:8],flush=True)
 return len(ans),neg,ans

# Finite prefix classification for a fixed rank and n0.
# For each k, E_k-E <=3 bounds the prefix sum; hence first k-1 gaps are bounded.
# To determine E, gaps up to r+3 suffice: if early gap grows beyond cap, all later cuts >E+3.
# Enumerate n0 below the earlier shifted theorem and all relevant fixed k.
def rank_certificate(r,k_filter=None):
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
     for post in gap_types(r-k-1,cap):
      G=G0+[R(i)+(x[k+j] if i==cap+1 else R.zero) for j,i in enumerate(post)]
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

# Direct polynomial F_n recurrence in x,a,z, and determinant extraction.
@lru_cache(None)
def direct_F(n):
 if n==0:return P.one
 prev=direct_F(n-1);out=P.zero
 # Here the third generator n is the root variable x.
 for (i,j,k),co in prev.items():
  for l in range(k+1):
   for h in range(l+1):  # k-root translated, multiplied by x, then h derivatives
    out+=co*comb(k,l)*prod(l+1-t for t in range(h))*a**(i+h)*z**(j+k-l)*globals()['n']**(l+1-h)
 return out

def direct_band(r,n0):
 E=min(k*k+k*n0+comb(r-k,2) for k in range(r+1));N=r*(r-1+n0);h=N-E-3
 # direct subset DP full polynomial, no continuation or splitting.
 M=[[ [direct_F(i+j+n0)] for j in range(r)] for i in range(r)]
 D=det_series(M,0,P)[0]
 coeff=P.from_dict({(i,j,0):co for (i,j,k),co in D.items() if k==h})
 assert all(co>=0 for co in coeff.values()),(r,n0,h,coeff)
 print('DIRECT',r,n0,'x degree',h,'coefficients',sorted(coeff.items(),reverse=True),flush=True)
 return len(coeff)

def check_bulk0(r):
 R,*v=ring(('a','z')+tuple('h%d'%i for i in range(r-1)),QQ);aa,zz,*x=v
 B=bulk_generic(tuple(range(r)),6)
 for n0 in range(r-1):
  E0=comb(r,2);E=min(k*k+k*n0+comb(r-k,2) for k in range(r+1))
  # For r=3,4 the minimum is independent of all later gaps: k=0 or 1.
  assert min(E0,1+n0+comb(r-1,2))==E
  rel=E+3-E0
  if rel<0:continue
  cases=[(1,)* (r-1)] if r==4 else [(2,1),(1,2)]
  for G in cases:
   # For r=3, these cover all nonsolid gaps, with overlap harmless.
   f=subst_poly(B[rel],[aa,zz,R(n0)]+[R(g)+v for g,v in zip(G,x)],R)
   assert all(co>=0 for co in f.values()),(r,n0,G,rel)
   print('BULK0',r,n0,G,'order',rel,'coeffs',len(f),flush=True)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('rank',type=int);p.add_argument('--prefix',type=int);o=p.parse_args()
 assert o.rank in (3,4,5,6)
 cases,count,bad=rank_certificate(o.rank,o.prefix)
 expected={3:[],4:[(1,2,(1,),1,(1,),1,1)],5:[]}
 if o.prefix is None and o.rank in expected:
  assert bad==expected[o.rank]
  if o.rank==3:
   assert (cases,count)==(45,1038);check_bulk0(3);direct_band(3,0);direct_band(3,1)
  if o.rank==4:
   assert (cases,count)==(360,19942);check_bulk0(4);direct_band(4,1)
  if o.rank==5:assert (cases,count)==(2464,322702)
