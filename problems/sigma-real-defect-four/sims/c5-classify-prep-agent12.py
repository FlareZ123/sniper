#!/usr/bin/env python3
"""Exact degree cutoff and sample generation for the C5 classification.
Usage: python c5-classify-prep-agent12.py OUTPUT_DIRECTORY
Dependencies: adjacent c5-finite-agent12.py, numpy and sympy.
All inequalities and root isolation are exact.
"""
from pathlib import Path
import runpy,sys
assert len(sys.argv)==2
out=Path(sys.argv[1]);out.mkdir(parents=True,exist_ok=True)
base=runpy.run_path(str(Path(__file__).with_name('c5-finite-agent12.py')))
reps,qpoly,var,vid,q,add,sub,scale=[base[k] for k in ('reps','qpoly','var','vid','q','add','sub','scale')]
from itertools import product
from fractions import Fraction
pairs=[(0,1),(0,2),(1,2)];pi={p:k for k,p in enumerate(pairs)}
def val(p,n,d):return sum(a*n**i*d**(len(p)-1-i) for i,a in enumerate(p))
pts=sorted({Fraction(i,40) for i in range(1,240)}|{Fraction(29,8),Fraction(3,2),Fraction(7,2)})
# precompute homogeneous evaluations
from functools import lru_cache
@lru_cache(None)
def evals(p):return tuple(val(p,f.numerator,f.denominator) for f in pts)
qvs=evals(q)
ptind={f:i for i,f in enumerate(pts)}
lowpts={0:[Fraction(1,2),Fraction(2)],1:[Fraction(5,4),Fraction(2)],2:[Fraction(3,2),Fraction(3)],3:[Fraction(2),Fraction(7,2)],4:[Fraction(2),Fraction(15,4)],5:[Fraction(2),Fraction(4)]}
special=0;checks=0;D=17
for v in reps:
 A=[qpoly(v,1<<i) for i in range(3)];P=[qpoly(v,(1<<i)|(1<<j)) for i,j in pairs];W=qpoly(v,7)
 delta={(i,j):int(not v>>vid[(i+5,j+5)]&1) for i,j in pairs};h=max(0,sum(delta.values())-1)
 attachments=[(i,j) for i,j in var if i<5 and v>>vid[i,j]&1]
 if len({j for i,j in attachments})<=1 or len({i for i,j in attachments})<=1: special+=1;continue
 for i in range(3):
  j,k=[x for x in range(3) if x!=i];ij,ik,jk=tuple(sorted((i,j))),tuple(sorted((i,k))),(j,k)
  da,db,dc=delta[ij],delta[ik],delta[jk];a=sum(v>>vid[l,i+5]&1 for l in range(5))
  for di in range(6):
   Y=max(6,di+a+2);qY=val(q,Y,1);AY=[val(b,Y,1) for b in A];assert AY[i]>di*qY
   bnum=AY[j]*AY[k]-val(P[pi[jk]],Y,1)*qY
   assert qY>0 and all(x<=Y*qY for x in AY)
   assert D>Y and ((D-Y)**2-dc*D)*qY*qY>bnum
   aev=[evals(b) for b in A];pev=[evals(b) for b in P];wev=evals(W)
   def good(f,D):
    n,d=f.numerator,f.denominator;ind=ptind[f]
    qv=qvs[ind];av=[b[ind] for b in aev];pv=[b[ind] for b in pev];wv=wev[ind]
    Q=av[i]-di*qv*d;sg=(Q>0)-(Q<0)
    if not sg:return 0
    den=abs(Q)*d*d
    c20=-sg*(pv[pi[ij]]-di*av[j]*d)*d
    c30=-sg*(pv[pi[ik]]-di*av[k]*d)*d
    cc0=sg*(wv-di*pv[pi[jk]]*d)
    # all overlap patterns with bounded center i represented by x=m_ij,y=m_ik,z=m_ijk
    # t_jk<=min(dj-x,dk-y); choose one bound uniformly for all patterns
    for orient in (0,1):
     yes=True
     for x,y,z in [(0,0,0),(di,0,0),(0,di,0),(0,0,di)]:
      c2=c20+sg*da*(x+z)*qv*d**3
      c3=c30+sg*db*(y+z)*qv*d**3
      cc=cc0-sg*(da*(x+z)*av[k]*d*d+db*(y+z)*av[j]*d*d+h*z*qv*d**3)
      cc+=dc*den*(x if orient==1 else y)
      if not all(den*D*D+(c2*b2+c3*b3)*D+cc*b2*b3-dc*den*(b2,b3)[orient]*D>0 for b2,b3 in ((0,0),(1,0),(0,1),(1,1))):yes=False;break
     if yes:return sg
    return 0
   f0,f1=(Fraction(3,2),Fraction(7,2)) if a else lowpts[di]
   # first try standard points, then explore nearby root interval sign points
   if not (good(f0,D)==1 and good(f1,D)==-1):
    p0=next((f for f in [f0]+sorted((f for f in pts if 0<f<f1),key=lambda f:abs(f-f0)) if good(f,D)==1),None)
    assert p0 is not None
    p1=next((f for f in [f1]+sorted((f for f in pts if p0<f<Y),key=lambda f:abs(f-f1)) if p0<f<Y and good(f,D)==-1),None)
    assert p1 is not None
   checks+=1
assert checks==92304 and special==56
print('D2=17: certified',checks,'cases',flush=True)

from itertools import permutations
from collections import Counter
from fractions import Fraction
import sympy as sp
pairs=[(0,1),(0,2),(1,2)]
S={};Qset=set();Qtypes=set()
for v in reps:
 attachments=[(i,j) for i,j in var if i<5 and v>>vid[i,j]&1]
 if len({j for i,j in attachments})<=1 or len({i for i,j in attachments})<=1:continue
 for p in permutations(range(3)):
  A=tuple(qpoly(v,1<<i) for i in p); P=tuple(qpoly(v,(1<<p[i])|(1<<p[j])) for i,j in pairs);W=qpoly(v,7)
  e=tuple(int(not v>>vid[tuple(sorted((p[i]+5,p[j]+5)))]&1) for i,j in pairs)
  sig=A+P+(W,e);S.setdefault(sig,(v,p));Qtypes.add((A[0],A[1],P[0],e[0]))
for A,B,P,e in Qtypes:
 for d1 in range(6):
  for d2 in range(d1,17):
   for t12 in range(d1+1 if e else 1):
    Q=add(sub(sub(P,scale(B,d1)),scale(A,d2)),scale(q,d1*d2-e*t12));Qset.add(Q)
print('Q types',len(Qtypes),'sigs',len(S),'unique Q',len(Qset),flush=True)
with (out/'c5_signatures.txt').open('w') as f:
 f.write(str(len(S))+'\n')
 for s,(v,p) in S.items():f.write(' '.join(map(str,[v,*p,*[x for t in s for x in t]]))+'\n')
y=sp.Symbol('y')
def ev(p,n,d):return sum(c*n**i*d**(len(p)-1-i) for i,c in enumerate(p))
def sample(Q):
 # remove zero roots, squarefree part; exact polynomial division check performed
 n0=next(i for i,c in enumerate(Q) if c)
 R=Q[n0:]; rr=sp.Poly.from_list(list(reversed(R)),y,domain=sp.ZZ)
 sf=rr.sqf_part().monic(); P=tuple(int(c) for c in reversed(sf.all_coeffs()));deg=len(P)-1
 assert sf.degree()==deg and P[-1]==1 and tuple(sf.all_coeffs())==tuple(reversed(P))
 # Exact root isolation supplies candidate rational points; only signs are needed.
 isol=sf.intervals(eps=sp.Rational(1,10**8))
 assert len(isol)==deg and all(m==1 and ab[0]>0 for ab,m in isol)
 roots=[Fraction((ab[0]+ab[1])/2) for ab,m in isol]
 groups=[]; maxroot=roots[-1] if roots else 0
 for j in range(deg+1):
  lo=roots[j-1] if j else 0
  hi=roots[j] if j<deg else maxroot+16
  candidates=[]
  for k in range(1,8):
   a=lo+(hi-lo)*Fraction(k,8)
   f=Fraction(round(a*1000),1000)
   if f>0 and (ev(P,f.numerator,f.denominator)>0)==((deg-j)%2==0) and ev(P,f.numerator,f.denominator)!=0:candidates.append(f)
  if j==deg:
   for d in (Fraction(1,4),Fraction(1,2),1,2,3,4,6,8):
    f=Fraction(round((maxroot+d)*1000),1000)
    if f>0 and ev(P,f.numerator,f.denominator)>0:candidates.append(f)
  groups.append(sorted(set(candidates)))
 if any(not g for g in groups) or any(max(a)>=min(b) for a,b in zip(groups,groups[1:])):
  # fallback exact isolation and rational midpoints (more costly, rarely needed)
  isol=sf.intervals(eps=sp.Rational(1,100000))
  assert len(isol)==deg and all(m==1 for ab,m in isol)
  groups=[]
  for j in range(deg+1):
   lo=isol[j-1][0][1] if j else 0
   hi=isol[j][0][0] if j<deg else isol[-1][0][1]+16
   if lo==hi:
    raise RuntimeError(('touching interval',Q,isol))
   f=Fraction(lo+(hi-lo)/2)
   groups.append([f])
 assert all(groups) and all(max(a)<min(b) for a,b in zip(groups,groups[1:]))
 for j,g in enumerate(groups):
  assert all(f>0 and ev(P,f.numerator,f.denominator)*(-1)**(deg-j)>0 and ev(Q,f.numerator,f.denominator)!=0 for f in g)
 return P,groups
count=Counter();maxden=0;maxnum=0
with (out/'c5_qsamples.txt').open('w') as f:
 f.write(str(len(Qset))+'\n')
 for idx,Q in enumerate(sorted(Qset)):
  P,groups=sample(Q);count[len(P)-1]+=1
  maxden=max(maxden,max(g.denominator for gs in groups for g in gs));maxnum=max(maxnum,max(g.numerator for gs in groups for g in gs))
  f.write(' '.join(map(str,[*Q,len(P),*P,len(groups),*[x for gs in groups for x in [len(gs),*[j for g in gs for j in (g.numerator,g.denominator)]]]]))+'\n')
  if idx%4000==0:print('prepared',idx,'maxden',maxden,flush=True)
assert count=={4:18159,3:98} and maxden<=1000 and maxnum<=100000
assert [v for v in reps if qpoly(v,7)==(-1,11,-38,36,-11,1)]==[37524]
print('sample counts',count,'maxden',maxden,'maxnum',maxnum,flush=True)
