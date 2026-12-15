"""Exact scalar bridge for all-order high-cut integral metric D=8 cores.
See ../im-results/degree-eight-highcut-metric-agent57.md. This certifies the
finite relaxed profiles, not the analytic graph/electrical lemmas.
"""
from fractions import Fraction as F
from functools import lru_cache
from nb_cap8_highcut_mixed_agent57 import A,M,R,TAU,C,D1,LAM,D7,P0,P4,G,CONST,ell,Pb,H8
G4,G6,G8=G[4],G[6],G[8]
H4=-2*(D1-LAM)-6*LAM;H6=-4*(D1-LAM)-15*LAM
DEGS=(4,6,8)
# Worst leaf increments per incident nonunit path, for actual twin count i.
DLEAF={}
for d in DEGS:
 vals=[]
 for i in range(5 if d==8 else 1):
  for q in range(1,d-i+1):
   t=TAU if d==8 else ell(d,8);c=C if d==8 else ell(d,8)
   pp=lambda q:min(F(1),((d-i*t-(d-q-i)*c)/(d-1))**(d-1))
   vals.append((pp(q)-pp(0))/q)
 DLEAF[d]=max(vals)
C4=F(3,10)*DLEAF[4];C6=F(2,15)*DLEAF[6];C8=F(21,260)+(1-TAU)*4*LAM+DLEAF[8]/20
S=F(41,108)-(1-TAU)*(D1-LAM)-D7*TAU-2*C8
assert S>0 and C8>C4>C6
@lru_cache(None)
def L(n,p):
 assert p>0
 f=[0]*(n-1)
 for i in range(1,n-1):f[i]=min(f[i-s]+min(4*s,p+s*(s-1)//2) for s in range(1,min(8,i)+1))
 return p+f[-1]
@lru_cache(None)
def U(n,p,length=1):return F(1) if p<=0 else F(L(n,p),L(n,p)+length*p*p)
def target(a,b,z):return 3*((a+b+z)*A-M*(2*a+b)-R)
def profiles():
 for s in range(1,int(-CONST//S)+1):
  for a in range(int((-CONST-s*S)//G4)+1):
   for b in range(int((-CONST-s*S-a*G4)//G6)+1):
    zmax=int((-CONST-s*S-a*G4-b*G6)//G8)
    for z in range(max(0,11-a-b),zmax+1):
     yield a,b,z,s
@lru_cache(None)
def qmass(a,b,z,s,K=8):
 n=a+b+z;J=4*a+2*b
 for t in range(2,n//2+1):
  for i in range(min(a,t)+1):
   for j in range(min(b,t-i)+1):
    k=t-i-j
    if k>z:continue
    defect=4*i+2*j
    # each nonunit path internal to either shore reduces its simplicity bound by at most 2
    if max(0,t*(9-t)-defect-K)+max(0,(n-t)*(9-n+t)-(J-defect)-K)<=2*s:
     return n-2*t+1
 return 0

def bound(a,b,z,s):
 n=a+b+z;N=n-1;m=2*a+3*b+4*z;g=m-N
 u=U(n,7-s);c=1-u-D7
 base=(1+TAU+F(1,5))*N-TAU*m-F(41,108)*s
 leafdef=a*F(3,10)*Pb(4)+b*F(2,15)*Pb(6)
 leaf8base=min(z*P4,z*P0+F(3*z+2*b,4)*(P4-P0))
 best=None
 qmassbound=qmass(a,b,z,s)
 # account for endpoint incidences on nonunit paths, not just dirty vertices
 for i8 in range(min(8*z,2*s)+1):
  i4=min(4*a,2*s-i8);i6=min(6*b,2*s-i8-i4)
  if i4+i6+i8<2*s:continue
  # Here i4/i6 only used to overestimate leaf loss; min-degree upper on nonunit leverages uses all possible types.
  d8=min(z,i8)
  H=max(F(0),H8*z+H4*a+H6*b-(D1-LAM)*s-4*LAM*d8)
  dmin=4 if a else 6 if b else 8
  # after deleting s nonunit paths, all unit cuts between endpoints retain at least dmin-s edges
  Wmax=s*U(n,dmin-s,2)
  Ymin=max(H,N-TAU*(m-s)-Wmax-(1-TAU)*(4*a+6*b))
  Ymax=N-TAU*(m-s)
  rs=(u-TAU)*H+c*(Ymin if c>=0 else Ymax)
  if u<TAU:raise ValueError((n,s,u))
  rs=max(F(0),rs)
  q=min(qmassbound,n-3,max(0,(6*n-69+21*(a+b+d8))//13))
  v=base+leafdef+C4*i4+C6*i6+DLEAF[8]*i8/20+leaf8base/20+F(q,20)-rs
  best=v if best is None else max(best,v)
 assert best is not None
 return best

D0=F(41,108)
DLEAF8SMALL=max((min(F(1),((8-(8-q)*TAU)/7)**7)-F(8,9)**7)/q for q in range(1,9))
@lru_cache(None)
def edge_profiles(a,b,z,s):
 n=a+b+z;m=2*a+3*b+4*z
 # i4,i6,i8 are NONUNIT endpoint-incidence counts; allow all possible allocations (no graph realization required).
 out=[]
 for i4 in range(min(4*a,2*s)+1):
  for i6 in range(min(6*b,2*s-i4)+1):
   i8=2*s-i4-i6
   if not 0<=i8<=8*z:continue
   d4=4*a-i4;d6=6*b-i6;d8=8*z-i8
   for m44 in range((min(d4//2,a*(a-1)//2) if n<=3 else 0)+1):
    for x in range(min(d4-2*m44,d6,a*b)+1):
     m48=d4-2*m44-x
     if not 0<=m48<=a*z:continue
     for y in range(min((d6-x)//2,b*(b-1)//2)+1):
      m68=d6-x-2*y
      m88=(d8-m48-m68)//2
      if not 0<=m68<=b*z or not 0<=m88<=z*(z-1)//2:continue
      assert (d8-m48-m68)%2==0
      counts=(m44,x,m48,y,m68,m88)
      assert sum(counts)==m-s
      out.append(((i4,i6,i8),counts))
 return out

def linear_min(N,vars):
 # each element slope, lower, upper, intercept, lower bound on reserve
 if any(l>u for c,l,u,b in vars):return None
 r=N-sum(l for c,l,u,b in vars)
 if r<0 or N>sum(u for c,l,u,b in vars):return None
 val=sum(c*l+b for c,l,u,b in vars)
 for c,l,u,b in sorted(vars):
  d=min(r,u-l);val+=c*d;r-=d
 assert not r
 return val

def bound_type(a,b,z,s,es,base=10,qref=None,extra=True):
 n=a+b+z;N=n-1;m=2*a+3*b+4*z;g=m-N
 (i4,i6,i8),counts=es;m44,m46,m48,m66,m68,m88=counts
 d8=min(z,i8)
 if n>=11:
  tmax=min(m88,3*z//2+b,z*(z-1)//2)
  H=(D1-LAM)*(m88-tmax)+LAM*max(F(0),4*(z-d8)-F(3*m48+5*m68,2))
  leaf8=min(z*P4,z*P0+F(tmax,2)*(P4-P0))+DLEAF[8]*i8
 else:
  H=F(0);leaf8=z*F(8,9)**7+DLEAF8SMALL*i8
 leaf4=min(F(a),a*Pb(4)+DLEAF[4]*i4);leaf6=min(F(b),b*Pb(6)+DLEAF[6]*i6);leaf8=min(F(z),leaf8)
 # account for strengthening of CLEAN ordinary vertices' unit stars by deficient neighbors
 if n>=11 and extra:
  hmax=(min(a,8)*(ell(4,8)-C)+min(b,8)*(ell(6,8)-C))/7
  hsum=max(F(0),m48*(ell(4,8)-C)+m68*(ell(6,8)-C)-d8*8*max(ell(4,8)-C,ell(6,8)-C))
  leaf8-=max(0,F(31,35)-hmax)**6*hsum
 # reserve over unit edges, affine in type sum of weighted tree probabilities
 vs=[]
 for (d,e),ct in zip(((4,4),(4,6),(4,8),(6,6),(6,8),(8,8)),counts):
  if not ct:continue
  l=ell(d,e);u=U(n,d-1-s)
  if d==8 and n>=11:
   c=1-u-D7
   vs.append((c,l*ct+H,u*ct,(u-TAU)*H-c*TAU*ct))
  else:
   vs.append((1+TAU-l-u,l*ct,u*ct,(l*u-TAU)*ct))
 if not m88 and H>0:return None
 # For nonunit edges, use both constant uniform reserve and valid affine minorant in w.
 dmin=4 if i4 else 6 if i6 else 8
 umax=U(n,dmin-s,2)
 rs=linear_min(N,vs+[(F(0),F(0),s*umax,D0*s)])
 if rs is None:return None
 # Valid affine minorants, checked at the endpoint minima for each type.
 theta,intercept={4:(F(5,36),F(13,36)),6:(F(38,117),F(40,117)),8:(F(5,12),F(1,3))}[dmin]
 ra=linear_min(N,vs+[(theta,F(0),s*umax,intercept*s)])
 assert ra is not None
 rs=max(rs,ra)
 # qmass and marked packing apply at every order (including n<11).
 q=min(qmass(a,b,z,s),max(0,n-3),max(0,(6*n-69+21*(a+b+d8))//13))
 if qref is not None:q=min(q,qref(8))
 beta=F(2,base)
 forest=N*beta+(F(1,4)-beta)*leaf8+(F(1,3)-beta)*leaf6+(F(1,2)-beta)*leaf4+F(q,20)
 for K in range(10,base,2):
  assert qref is not None
  forest+=(F(2,K)-F(2,K+2))*qref(K)
 return (1+TAU)*N-TAU*m+forest-rs

def small_profiles():
 for n in range(2,11):
  for a in range(n+1):
   for b in range(n-a+1):
    z=n-a-b;m=2*a+3*b+4*z
    # every unit edge contributes a distinct unordered pair; all nonunit paths >=2
    for s in range(max(1,m-n*(n-1)//2),m+1):
     # coarsest forest <=N/2, chord reserve at least D0*s; drop other reserves
     if target(a,b,z)>(F(3,2)+TAU)*(n-1)-TAU*m-D0*s:continue
     yield a,b,z,s


@lru_cache(None)
def qlam(a,b,z,s,K):
 n=a+b+z;J=4*a+2*b
 types=[]
 for i in range(a+1):
  for j in range(b+1):
   for k in range(min(z,max(0,n//2-i-j))+1):
    t=i+j+k
    if not 2<=t<=n//2:continue
    defect=4*i+2*j
    for p in range(s+1):
     if t*(9-t)-defect-2*p<=K and (n-t)*(9-n+t)-(J-defect)-2*(s-p)<=K:
      types.append((t,i,j,k,p))
 types.sort();scored=[]
 @lru_cache(None)
 def forest(i,j,k,p):
  return max([0]+[v+forest(i-x,j-y,k-w,p-q) for v,x,y,w,q in scored if x<=i and y<=j and w<=k and q<=p])
 for t,i,j,k,p in types:
  v=1+max([forest(i-1,j,k,p) for _ in [0] if i]+[forest(i,j-1,k,p) for _ in [0] if j]+[forest(i,j,k-1,p) for _ in [0] if k])
  scored.append((v,i,j,k,p))
 return max([forest(a-1,b,z,s) for _ in [0] if a]+[forest(a,b-1,z,s) for _ in [0] if b]+[forest(a,b,z-1,s) for _ in [0] if z])

def refine(a,b,z,s):
 n=a+b+z
 qref=lambda K:qlam(a,b,z,s,K)
 vals=[];worse=None
 for es in edge_profiles(a,b,z,s):
  ub=[bound_type(a,b,z,s,es,base=B,qref=qref) for B in (10,12,14,16,18)]
  if ub[0] is None:continue
  val=min(ub)
  if worse is None or val>worse[0]:worse=(val,es,ub.index(val))
 if worse is None:return None,None
 return target(a,b,z)-worse[0],worse[1:]

from itertools import combinations, combinations_with_replacement
def nonunit_reserve(d,l):
 r=F(d+4,7*d-8);w=r/(l+r);x=1-w
 v=(1-TAU)*x-x*x/l+(l-1)*(1-F(2,d))*w
 return min(v,(l-1)*(1-F(2,d)))
@lru_cache(None)
def leafinc(d,lmax,small,dmin=8):
 v=[];r=F(dmin+4,7*dmin-8);floor=r/(lmax+r)
 for i in range(5 if d==8 and not small else 1):
  for q in range(1,d-i+1):
   t=TAU if d==8 else ell(d,8)
   c=(TAU if small else C) if d==8 else ell(d,8)
   f=lambda q:min(F(1),((d-i*t-(d-q-i)*c-q*floor)/(d-1))**(d-1))
   v.append((f(q)-f(0))/q)
 return max(v)

def length_bound(a,b,z,s,es,lens,base=10,qref=None):
 # lens contains exact finite lengths, OR one or more negative integers -L meaning unknown lengths >=L.
 n=a+b+z;N=n-1;m=2*a+3*b+4*z
 (i4,i6,i8),cts=es;m44,m46,m48,m66,m68,m88=cts
 d8=min(z,i8);allknown=all(l>0 for l in lens)
 dmin=4 if i4 else 6 if i6 else 8
 if allknown:
  k=sum(l-1 for l in lens);nu=n+k
  inc={d:leafinc(d,max(lens),n<=10,dmin if s==1 else 8) for d in DEGS}
 else:
  inc={**DLEAF,8:DLEAF8SMALL if n<=10 else DLEAF[8]}
 if n>=11:
  tmax=min(m88,3*z//2+b,z*(z-1)//2)
  H=(D1-LAM)*(m88-tmax)+LAM*max(F(0),4*(z-d8)-F(3*m48+5*m68,2))
  leaf8=min(z*P4,z*P0+F(tmax,2)*(P4-P0))+inc[8]*i8
 else:
  H=F(0);leaf8=z*F(8,9)**7+inc[8]*i8
 leaf4=min(F(a),a*Pb(4)+inc[4]*i4);leaf6=min(F(b),b*Pb(6)+inc[6]*i6);leaf8=min(F(z),leaf8)
 if n>=11:
  hmax=(min(a,8)*(ell(4,8)-C)+min(b,8)*(ell(6,8)-C))/7
  # only clean ordinary vertices; use actual number of dirty endpoints as conservative max
  hsum=max(F(0),m48*(ell(4,8)-C)+m68*(ell(6,8)-C)-d8*8*max(ell(4,8)-C,ell(6,8)-C))
  leaf8-=max(0,F(31,35)-hmax)**6*hsum
 vs=[]
 for (d,e),ct in zip(((4,4),(4,6),(4,8),(6,6),(6,8),(8,8)),cts):
  if not ct:continue
  l=ell(d,e);u=U(n,d-1-s)
  if allknown:u=min(u,U(nu,d-1))
  if d==8 and n>=11:
   c=1-u-D7
   vs.append((c,l*ct+H,u*ct,(u-TAU)*H-c*TAU*ct))
  else:
   vs.append((1+TAU-l-u,l*ct,u*ct,(l*u-TAU)*ct))
 if not m88 and H>0:return None
 dmin=4 if i4 else 6 if i6 else 8
 for l in lens:
  if l>0:
   dm=nonunit_reserve(dmin,l) if s==1 else min(nonunit_reserve(d,l) for d in DEGS if d>=dmin)
   wmax=U(n,dmin-s,l)
   if allknown:wmax=min(wmax,U(nu-l+1,dmin-1,l))
   # use lower w from contraction with d<=8, and known l
   r=F(dmin+4,7*dmin-8) if s==1 else F(1,4)
   wmin=r/(l+r)
  else:
   # l>=L>=3: D>=7/9-1/L (since retained penalty at w=1 >=(L-1)/2)
   dm=1-TAU-F(1,-l);wmin=F(0);wmax=U(n,dmin-s,-l)
  vs.append((F(0),wmin,wmax,dm))
 rs=linear_min(N,vs)
 if rs is None:return None
 q=min(qmass(a,b,z,s),max(0,n-3),max(0,(6*n-69+21*(a+b+d8))//13))
 if qref is not None:q=min(q,qref(8))
 beta=F(2,base)
 forest=N*beta+(F(1,4)-beta)*leaf8+(F(1,3)-beta)*leaf6+(F(1,2)-beta)*leaf4+F(q,20)
 for K in range(10,base,2):forest+=(F(2,K)-F(2,K+2))*qref(K)
 return (1+TAU)*N-TAU*m+forest-rs


def j0(n,edges,root):
 # Ground root, use inverse of Laplacian to extract point-root inward currents.
 vs=[i for i in range(n) if i!=root]; idx={v:i for i,v in enumerate(vs)};m=n-1
 # left block zero, right identity
 mat=[[F(0) for _ in range(m)]+[F(i==j) for j in range(m)] for i in range(m)]
 for u,v in edges:
  if u!=root:mat[idx[u]][idx[u]]+=1
  if v!=root:mat[idx[v]][idx[v]]+=1
  if u!=root and v!=root:
   mat[idx[u]][idx[v]]-=1;mat[idx[v]][idx[u]]-=1
 for i in range(m):
  p=next(j for j in range(i,m) if mat[j][i]);mat[i],mat[p]=mat[p],mat[i]
  d=mat[i][i];mat[i]=[x/d for x in mat[i]]
  for j in range(m):
   if i!=j:
    d=mat[j][i]
    if d:mat[j]=[x-d*y for x,y in zip(mat[j],mat[i])]
 inv=[r[m:] for r in mat]
 score=F(0)
 for u,v in edges:
  for x,y in ((u,v),(v,u)):
   if x==root:continue
   ix=idx[x]; p=inv[ix][ix]-(F(0) if y==root else inv[idx[y]][ix]);score+=p*p
 return score

def small_exact(n,missing):
 edges=[e for e in combinations(range(n),2) if e not in {tuple(sorted(e)) for e in missing}]
 # insert unique length-three path between 0 and 1
 edges += [(0,n),(n,n+1),(n+1,1)]
 deg=[sum(v in e for e in edges) for v in range(n+2)];assert deg==[8]*n+[2,2]
 v=j0(n+2,edges,n)
 return 3*(n*A+F(4,3)-R-v)


def main():
 assert S==F(196215121461505912213967,1035767116416614400000000)>0
 assert DLEAF=={4:F(7839,29791),6:F(146586635712,716703146875),8:F(1217718959487655983541,7967439357050880000000)}
 # Check uniform and affine nonunit-path reserves at the two length-two endpoints.
 for dmin in DEGS:
  theta,intercept={4:(F(5,36),F(13,36)),6:(F(38,117),F(40,117)),8:(F(5,12),F(1,3))}[dmin]
  assert intercept<=F(4,9) and intercept+theta<=1
  for d in DEGS:
   if d<dmin:continue
   r=F(d+4,7*d-8);w=r/(2+r);x=1-w
   v=(1-TAU)*x-x*x/2+(1-F(2,d))*w
   assert min(v,1-F(2,d))>=D0
   assert v>=intercept+theta*w and 1-F(2,d)>=intercept+theta
 # Stage 1: aggregate profile bound outside positive affine tail.
 bad1=[];ct1=0
 for p in profiles():
  ct1+=1
  if target(*p[:3])<=bound(*p):bad1.append(p)
 assert ct1==7864 and len(bad1)==1185
 print('aggregate profiles',ct1,'residuals',len(bad1))
 # Stage 2: complete unit edge-type / nonunit incidence relaxation, including all small cores.
 ps=bad1+list(small_profiles());bad2=[];infeas=0;nedges=0
 minpos=(F(100),None)
 for p in ps:
  vals=[]
  for es in edge_profiles(*p):
   nedges+=1;v=bound_type(*p,es)
   if v is not None:vals.append(v)
  if not vals:
   infeas+=1;continue
  margin=target(*p[:3])-max(vals)
  if margin<=0:bad2.append(p)
  elif margin<minpos[0]:minpos=(margin,p)
 assert len(ps)==1576 and nedges==26706 and infeas==67 and len(bad2)==66
 print('edge-type profiles',len(ps),'tuples',nedges,'infeasible',infeas,'residuals',len(bad2),'min margin',minpos)
 # Stage 3: resource-aware laminar packing and variable cut baselines.
 bad3=[];minpos=(F(100),None)
 for p in bad2:
  margin,_=refine(*p)
  if margin is None:continue
  if margin<=0:bad3.append(p)
  elif margin<minpos[0]:minpos=(margin,p)
 assert len(bad3)==28
 print('laminar residuals',len(bad3),'min margin',minpos)
 # Stage 4: all path lengths, with >=8 a single certified infinite category.
 bad4=[];nlength=0;inherited=0;minpos=(F(100),None)
 for p in bad3:
  a,b,z,s=p;qref=lambda K:qlam(*p,K)
  for lens in combinations_with_replacement([2,3,4,5,6,7,-8],s):
   nlength+=1
   if a==b==0 and s==1 and lens==(2,):
    # The original graph is then a genuine root-two high-cut cap.
    inherited+=1;continue
   vals=[]
   for es in edge_profiles(*p):
    u=[length_bound(*p,es,lens,B,qref) for B in (10,12,14,16,18)]
    if u[0] is not None:vals.append(min(u))
   if not vals:continue
   margin=target(*p[:3])-max(vals)
   if margin<=0:bad4.append((p,lens))
   elif margin<minpos[0]:minpos=(margin,(p,lens))
 assert bad4==[((0,0,9,1),(3,)),((0,0,10,1),(3,))],bad4
 print('length categories',nlength,'inherited length-two',inherited,'residuals',bad4,'min margin',minpos)
 # Stage 5: exact grounded Laplacian for the three possible tiny graphs.
 cases=[(9,[(0,1)],F(14818091,151280775)),
        (10,[(0,1),(0,2),(1,3),(4,5),(6,7),(8,9)],F(242776863,872086400)),
        (10,[(0,2),(0,3),(1,4),(1,5),(6,7),(8,9)],F(480256435,1801518516))]
 for n,missing,expected in cases:
  margin=small_exact(n,missing)
  assert margin==expected and margin>0
  print('exact tiny graph n=',n,'margin',margin)
 print('PASS: all high-cut integral metric core profiles; positive affine tail')

if __name__=='__main__':main()
