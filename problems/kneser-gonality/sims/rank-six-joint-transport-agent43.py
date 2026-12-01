"""Corrected KG(15,6) certificate using joint adjacent-cut transport.

Agent 43; issue #1065. Requires Python, NumPy and SciPy. The floating solver
only proposes dual vectors; all accepted lower bounds use exact Fraction
box residuals, as in the pinned Agent 30 LP primitives. No pair-shadow
profile lift is needed in the final global replay.

From repo root: python problems/kneser-gonality/sims/rank-six-joint-transport-agent43.py
Optional: local 25 30 (inclusive), global 601 800, or structural.
"""
from pathlib import Path
from hashlib import sha1
from math import ceil
import sys

# Work both in the repository and a flat scratch directory of pinned modules.
D=Path(__file__).resolve().parent
P=D/'rank-six-agent30'
if not P.is_dir():P=D
PINS={
 'global_lp.py':{'2c11815362ffe7faa945278d05ecf1759eeb81dd','d97e61ec1188f7d21f51a6b2e6312b8d3bb6f355'},
 'gaps.py':{'a583a2eb4d3ad6f40c706450c099426f520636b5'},
 'mixed.py':{'061be9ad3e88f91bb746b2e78039591c0c245f75'},
 'profiles.py':{'23c6a4d62d637e5dd3179cd1a38380f6ef4c96a2'},
 'shadow_lift.py':{'b3124431a815525568a1a1994b84fb8174899825'},
 'strength.py':{'73bae98d860633c85fedaf9a6de0d45799d8bfbc'}}
for fn,hs in PINS.items():
 data=(P/fn).read_bytes();h=sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()
 assert h in hs,(fn,h)
sys.path.insert(0,str(P))
from global_lp import *
from gaps import sparse
from mixed import mixed
from shadow_lift import extra_shadow
from strength import strengthen
import global_lp

# Tight tolerances affect proposals only, never acceptance.
_linprog=global_lp.linprog
def precise(*args,**kw):
 kw['options'].update(dual_feasibility_tolerance=1e-10,primal_feasibility_tolerance=1e-10)
 return _linprog(*args,**kw)
global_lp.linprog=precise

# Certified strict lower bounds (hundredths) for NP(C)/m - e(C)/(5m).
BETA=dict(enumerate([
 531,514,443,377,372,354,337,320,304,287,281,274,267,260,254,
 248,242,237,232,227,222,217,212,226,223,221,218,215,213,
 210,207,204,202,199,196,194,191,188,186,277,466,663],2))
assert set(BETA)==set(range(2,44))
INTERVALS=[(22,50),(51,100),(101,124),(125,250),(251,400),(401,600),
           (601,800),(801,1000),(1001,1201)]
assert INTERVALS[0][0]==22 and INTERVALS[-1][1]==1201
assert all(b+1==c for (a,b),(c,d) in zip(INTERVALS,INTERVALS[1:]))

def structural():
 x=ceil(Q(3003*5005,49*2002));assert x==154
 for expected in [52,46]:
  x=ceil(Q(3003)/(84-sparse(15,6,x-1)));assert x<=expected;x=expected
 cap=0
 for m in range(1,46):
  for a in range(m):
   r=m-a-1;e=min(m*a//2,m*m//4,a+min(a,28)*r+r*r//4)
   if a>=r-1:e=min(e,a*(m-a))
   if 84*m-2*e<3003:cap=max(cap,a)
 assert cap<=35
 print('PASS structural: bad shore order <=45, max degree <=35',flush=True)

def joint_transport(L,S,m):
 """Use a 7-set S0, x outside it, and T0=[15]-(S0+x).
 a,b = occupancies in S0, T0+x; c,d = occupancies in S0+x,T0.
 Y counts oriented transitions divided by m, with reverse types identified.
 """
 F=S['F'];X=S['X'];J=S['J'];K=S['K'];N=5005;nc=C(15,7)
 H=defaultdict(list)
 for (a,b,u,hh),i in X.items():
  if L.bounds[i][1]==0:continue
  if b==0:H[a,b,0].append((i,-8));continue
  if u<8:H[a,b,0].append((i,u-8))
  for d,z in enumerate(hh,1):
   if z:H[a,b,d].append((i,-z))
 Y={};M=defaultdict(list);maxe=int(Q(m,2)*sparse(15,6,m))
 for a,b,d in sorted(H):
  for c in range(a,min(a+21,28)+1):
   q=(a,b,c,d);rev=(d,c,b,a)
   if rev<q or (d,c,a) not in H:continue
   if a+b>m or c+d>m or b+c>m:continue
   if a and d:
    if a*b+(c-a)*d+m-c-b>maxe:continue
   elif a and b and a*b+m-a-b>maxe:continue
   elif c and d and c*d+m-c-d>maxe:continue
   i=L.var(('transport',)+q,hi=Q(nc*8,F));Y[q]=i;M[a,b,d].append(i)
   if q!=rev:M[d,c,a].append(i)
 for key in sorted(set(H)|set(M)):L.add([(i,1)for i in M[key]]+H[key],0,True)
 def tt(fn):
  out=[]
  for (a,b,c,d),i in Y.items():
   v=fn(a,b,c,d)
   if (a,b,c,d)!=(d,c,b,a):v+=fn(d,c,b,a)
   if v:out.append((i,v))
  return out
 # Two newly counted groups meet precisely at x. Each ordered intersection-one
 # pair is visible in C(4,2)=6 transitions. Both good cuts join all these pairs.
 L.add(tt(lambda a,b,c,d:(c-a)*(b-d))+[(J[1],-6)],0,True)
 L.add(tt(lambda a,b,c,d:(c-a)*(b-d) if a and d else 0)+[(K[1],-6)])
 # Exact permutation packing: endpoint event or a good middle cut with neither endpoint.
 L.add(tt(lambda a,b,c,d:-Q(N,8*nc)*(1-Q(a,7))*(1-Q(d,7)) if a*b or c*d else 0)
       +[(S['NP'],1),(S['E'],Q(1,42))],2,True)
 return Y

def local(m):
 L,S=base(m)
 for (a,b,u,hh),i in S['X'].items():
  if a*b and a+b>m:L.bounds[i]=(Q(0),Q(0))
 L.add([(S['E'],2)],sparse(15,6,m))
 if m>=44:
  res,val=L.solve(True);assert res.success and val is not None and val>0,(m,val)
  print('PASS impossible order',m,'margin >=',Q(int(val*10**10),10**10),flush=True);return
 if m>=25:joint_transport(L,S,m)
 L.c[S['NP']]=1;L.c[S['E']]=-Q(1,5)
 res,val=L.solve();assert res.success and val is not None and val>Q(BETA[m],100),(m,val)
 print('PASS local',m,'beta',Q(BETA[m],100),'margin >=',Q(int((val-Q(BETA[m],100))*10**10),10**10),flush=True)

def compact(L):
 """Project graphical cut histograms to (a,b,u); drop nonconstant rows.
 All X counts have sum nc/F, hence each projected cut variable <= nc/F.
 This is a relaxation, not an additional constraint on true families.
 """
 J=LP();groups=defaultdict(list)
 for i,n in enumerate(L.names):groups[n[:4] if isinstance(n,tuple) and n[0]=='x' else ('old',i)].append(i)
 mp={};sz={}
 for key,inds in groups.items():
  a=inds[0]
  if key[0]=='x':
   assert all(L.bounds[i]==(Q(0),Q(C(15,7),2003)) and L.c[i]==0 for i in inds)
  j=J.var(key,c=L.c[a],lo=L.bounds[a][0],hi=L.bounds[a][1]);sz[j]=len(inds)
  for i in inds:mp[i]=j
 for rs,eq in [(L.eq,True),(L.le,False)]:
  for r,b in rs:
   vals={};cts=Counter();ok=True
   for i,a in r.items():
    j=mp[i];cts[j]+=1
    if j in vals and vals[j]!=a:ok=False;break
    vals[j]=a
   if ok and all(cts[j]==sz[j] for j in cts):J.add(vals.items(),b,eq)
 return J

def packing(L,S,H):
 terms=[(S['I'],2),(S['NP'],-1)]
 for (r,s),i in H['M'].items():
  m=r+s
  if m<=1:continue
  e=[(H['U'][r,s],Q(1,5)),(H['V'][r,s],Q(1,5))]
  j=L.var(('pack',r,s),hi=Q(N,F));terms.append((j,1))
  L.add([(i,Q(BETA[m],100)*m)]+e+[(j,-1)])
  L.add([(i,2*m),(H['U'][r,s],-Q(1,42)),(H['V'][r,s],-Q(1,42)),(j,-1)])
  L.add([(i,Q(N,462)),(j,-1)])
  if r==1 or (r==2 and s==0):
   d=m-1
   if d>35:L.bounds[i]=(Q(0),Q(0));continue
   z=shadow(d,9,3,1);s2=shadow(d,9,3,2)
   cost=2+Q(4,3)*(z+d)+Q(7,6)*s2
   L.add([(i,cost),(j,-1)])
 L.add(terms)

def coordinate_products(L,S,H):
 # x_i,y_i count outsiders and retained star sets through i != center.
 # Nonnegative affine slacks ax*x+ay*y+b+c*t. Multiply any two and sum over 14 i.
 d=C(14-6,6);b=C(14-7,5)
 beta=int(C(14,6)*(b+sparse(14,6,43))/(b+d));ell=F-beta
 slacks=[(1,0,0,0),(0,1,0,0),(-1,0,0,1),(-1,0,1287,0),
         (0,-1,715,0),(0,-1,F,-1),(0,1,1287-F,1),
         (-1,-1,F,-1),(1,1,-ell,0),(1,0,C(13,6),-1)]
 for a1,a2,a3,a4 in slacks:
  for b1,b2,b3,b4 in slacks:
   xx=a1*b1;yy=a2*b2;xy=a1*b2+a2*b1
   x0=a1*b3+a3*b1;xt=a1*b4+a4*b1
   y0=a2*b3+a3*b2;yt=a2*b4+a4*b2
   c0=a3*b3;ct=a3*b4+a4*b3;ct2=a4*b4
   row=[(i,-xx*j) for j,i in enumerate(H['A']) if j]
   row += [(i,-yy*j) for j,i in enumerate(H['B']) if j]
   row += [(i,-xy*j) for j,i in enumerate(H['Cx']) if j]
   row += [(H['T'],-(6*x0-5*y0+5*F*yt+14*ct)),(H['T2'],-(6*xt-5*yt+14*ct2))]
   L.add(row,5*y0+Q(14*c0,F))

def global_check(lo,hi):
 L,S=base()
 # Repair the exact incorrect coefficient from Agent30's old global replay.
 row,rhs=L.le[1];assert rhs==Q(N,F)-Q(69,50)
 assert row in ({S['E']:Q(18,50),S['I']:Q(31,50)},{S['E']:Q(9,50),S['I']:Q(31,50)})
 L.le[1]=({S['E']:Q(9,50),S['I']:Q(31,50)},rhs)
 H=mixed(L,S,lo,hi);extra_shadow(L,H,lo,hi);strengthen(L,S,H)
 packing(L,S,H);coordinate_products(L,S,H)
 L=compact(L);print('projected',len(L.c),len(L.eq),len(L.le),flush=True)
 res,val=L.solve(True);assert res.success and val is not None and val>0,(lo,hi,val)
 print('PASS global',lo,hi,'margin >=',Q(int(val*10**12),10**12),flush=True)

if __name__=='__main__':
 args=sys.argv[1:]
 if args==['structural']:structural()
 elif args and args[0]=='local':
  lo,hi=map(int,args[1:]);assert 2<=lo<=hi<=45
  for m in range(lo,hi+1):local(m)
 elif args and args[0]=='global':
  lo,hi=map(int,args[1:]);assert 22<=lo<=hi<=1201;global_check(lo,hi)
 else:
  assert not args
  structural()
  for m in range(2,46):local(m)
  for lo,hi in INTERVALS:global_check(lo,hi)
  print('PASS ALL: exact local and global certificates',flush=True)
