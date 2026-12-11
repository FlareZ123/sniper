#!/usr/bin/env python3
"""Exact certificate for the sharp five-vertex path D-stability threshold.
Python 3 + SymPy + NumPy; polynomial arithmetic and sign bounds are integer-only.
No pickle, random sampling, floating-point optimization, or external data.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import reduce
from itertools import product
from math import comb, lcm
import numpy as np
import sympy as s

# 1. Generate abstract fourth-Hurwitz coefficients and actual principal minors.
cs=[defaultdict(list) for _ in range(6)]
for i in range(1,32):
    cs[i.bit_count()][tuple((i>>j)&1 for j in range(5))].append((1, () if i.bit_count()==1 else (i,)))
def mul(L,R):
    out=defaultdict(list)
    for e,x in L.items():
        for f,y in R.items():
            g=tuple(a+b for a,b in zip(e,f))
            out[g].extend((a*b,tuple(sorted(v+w))) for a,v in x for b,w in y)
    return out
H4=defaultdict(lambda:defaultdict(int))
for k,*args in [(1,1,2,3,4),(-1,3,3,4),(-1,1,1,4,4),(2,1,4,5),(-1,1,2,2,5),(1,2,3,5),(-1,5,5)]:
    for e,terms in reduce(mul,(cs[j] for j in args)).items():
        for v,t in terms:H4[e][t]+=k*v
H4={e:{t:k for t,k in K.items() if k} for e,K in H4.items()}
H4={e:K for e,K in H4.items() if K}
assert len(H4)==291
c,q,a,b,u=s.symbols('c q a b u');r=1-c;H=1+r
vs=(c,q,a,b,u);poly=lambda x:s.Poly(x,*vs)
B=s.Matrix([[1,r,q,q,0],[r,1,0,1,1],[c*c*a,0,1,r,r],[c*u,c*u,r,1,r],[0,c*c*b,r,r,1]])
m={i:poly(B.extract(S,S).det()) for i in range(1,32) for S in [[j for j in range(5) if i>>j&1]]}
assert m[23]==poly(c*c*(H*H-(r*r+q)*a-(1+r*r*q)*b+c*c*q*a*b))
assert m[14]==poly(c*(H-u)) and m[7]==poly(c*H-c*c*q*a) and m[19]==poly(c*H-c*c*b)
# Five necessary normalized constraints; the matching chart enforces the sixth.
constraints=[(31,3,H*(1+2*r)-(2*r*r+q-q*u)*a-(1+2*r*r*q-q*u)*b-(1+q)*u-(2*r-1)*c*q*a*b),
             (29,2,1+2*r-q*u-c*q*a),(30,2,1+2*r-u-c*b),
             (15,2,H*H-(r*r+c*q-c*q*u)*a-(1+c*q)*u),
             (27,2,H*H-(r*r*q+c-c*q*u)*b-(c+q)*u)]
for i,k,g in constraints:assert m[i]==poly(c**k*g)
# Extract common principal minor factors, then the lowest c power.
keys={};crit=None;critical_e=(3,1,4,1,1)
for e,K in H4.items():
    fac=reduce(lambda x,y:x&y,(Counter(v) for v in K))
    P=poly(0)
    for v,k in K.items():
        f=poly(k)
        for i in (Counter(v)-fac).elements():f*=m[i]
        P+=f
    assert not P.is_zero
    d=min(ij[0] for ij,k in P.terms())
    K=tuple(sorted(((ij[0]-d,*ij[1:]),int(k)) for ij,k in P.terms()))
    keys[K]=e
    if e==critical_e:
        crit=K
        assert fac==Counter({5:1}) and d==3
        assert P==m[7]*m[29]+m[13]*m[23]+m[21]*m[15]-m[5]*m[31]
    if e==(2,2,2,2,2):assert not fac
assert len(keys)==143 and crit is not None
assert keys[crit]==critical_e

# 2. Scaled exact Bernstein coefficient conversion on a rational box.
# The output entries equal actual coefficients times one positive integer.
def box_bern(p,box):
    d=tuple(map(int,p.degree_list()));arr=np.zeros(tuple(n+1 for n in d),dtype=object)
    for ij,k in p.terms():arr[ij]=int(k)
    for ax,n in enumerate(d):
        if n==0:continue
        lo,hi=map(F,box[ax]);den=lcm(lo.denominator,hi.denominator)
        A=int(lo*den);D=int((hi-lo)*den)
        mat=np.array([[comb(j,i)*A**(j-i)*D**i*den**(n-j) if i<=j else 0 for j in range(n+1)] for i in range(n+1)],dtype=object)
        z=np.moveaxis(arr,ax,0);sh=z.shape
        arr=np.moveaxis((mat@z.reshape(n+1,-1)).reshape(sh),0,ax)
        L=lcm(*(comb(n,j) for j in range(n+1)))
        mat=np.array([[comb(i,j)*(L//comb(n,j)) if j<=i else 0 for j in range(n+1)] for i in range(n+1)],dtype=object)
        z=np.moveaxis(arr,ax,0);sh=z.shape
        arr=np.moveaxis((mat@z.reshape(n+1,-1)).reshape(sh),0,ax)
    return arr

# 3. Exact local lemma for the unique possibly vanishing quotient.
p=s.Poly.from_dict(dict(crit),vs).as_expr();M,U=s.symbols('M U')
D=r*r+q-c*c*q*b;A=H*H-(1+r*r*q)*b-M
locvs=(c,q,b,M,U);lp=lambda x:s.Poly(x,*locvs)
pnum=lp(s.cancel(p.subs({a:A/D,u:H-U})*D**2))
lnum=lp((1+2*r-q*(H-U))*D-c*q*A);dp=lp(D)
box=[(F(2,5),F(803,2000)),(F(9,10),F(93,100)),(0,F(1,20)),(0,F(1,20)),(0,F(1,20))]
localchecks=0
for num,kind in [(pnum,'P'),(pnum-lnum*dp,'P-L')]:
    for w in (q,b,M,U):
        t=num.diff(w)*dp-2*num*dp.diff(w)
        if kind=='P' and w==q:t=-t
        arr=box_bern(t,box)
        assert arr.min()>0,(kind,w)
        localchecks+=arr.size
# At b=M=U=0, L vanishes at the positive root of F0.
rr,qq=s.symbols('rr qq');F0=(1+rr)*qq**2-rr*qq-rr**2*(2*rr+1)
G0=(2*rr**2+5*rr+2)*qq**2-(2*rr**3+6*rr**2+2*rr)*qq-rr*(2*rr+1)
T=4*rr**4+8*rr**3-4*rr**2-3*rr+1
assert s.factor(s.resultant(F0,G0,qq)-rr**2*(rr+1)**3*(2*rr+1)*T)==0
assert T.subs(rr,s.Rational(1197,2000))<0<T.subs(rr,s.Rational(3,5))
assert F0.subs({rr:s.Rational(1197,2000),qq:s.Rational(9,10)})<0
assert F0.subs({rr:s.Rational(3,5),qq:s.Rational(93,100)})>0
assert F0.subs({rr:s.Rational(3,5),qq:s.Rational(1831,2000)})<0<G0.subs({rr:s.Rational(3,5),qq:s.Rational(1831,2000)})
# L at matching boundary b=M=0,u=H is -F0/(q+r^2).
L0=s.cancel((1+2*r-q*H-c*q*H*H/(r*r+q)).subs({c:1-rr,q:qq}))
assert s.cancel(L0+F0/(rr*rr+qq))==0
# Under leaf-face z=K/q-A and matching-face a=H^2/(q+r^2), P has sign G0.
qbd=H*H/(r*r+q);ubd=(1+2*r)/q-c*qbd
pp=s.cancel(p.subs({a:qbd,b:0,u:ubd}).subs({c:1-rr,q:qq}))
assert s.cancel(pp-rr**4*(qq+1)*G0/(qq*(qq+rr*rr)**2))==0
print('Local derivative certificate:',localchecks,'positive integer Bernstein coefficients; threshold identities PASS',flush=True)

# 4. Matching chart on unit cube: a=A/R, b=B/S, u=H*v.
x,y,v=s.symbols('x y v');cv=(c,q,x,y,v);cp=lambda x:s.Poly(x,*cv)
R=r*r+q;S=(1+r*r*q)*R-c*c*q*H*H*x
R,S,A,B,U=map(cp,(R,S,H*H*x,H*H*(1-x)*y*R,H*v))
maxdeg=tuple(max(ij[i] for K in keys for ij,k in K) for i in range(5))
Rp=[R**i for i in range(maxdeg[2]+1)];Sp=[S**i for i in range(maxdeg[3]+1)]
Ap=[A**i for i in range(maxdeg[2]+1)];Bp=[B**i for i in range(maxdeg[3]+1)];Up=[U**i for i in range(maxdeg[4]+1)]
def chart(K):
    n=max(ij[2] for ij,k in K);m=max(ij[3] for ij,k in K);groups={}
    for (ic,iq,ia,ib,iu),k in K:groups.setdefault((ia,ib,iu),{})[(ic,iq,0,0,0)]=k
    out=cp(0)
    for (ia,ib,iu),g in groups.items():out+=s.Poly.from_dict(g,cv)*Ap[ia]*Bp[ib]*Up[iu]*Rp[n-ia]*Sp[m-ib]
    return out
# Positive denominator clearing is justified in the proof, R>0 and S>0.
# Initial coefficients use c=cmax*C, then exact outward integer rounding.
Cmax=F(803,2000);grid=[(0,Cmax)]+[(0,1)]*4;Q=1<<52
def initial(p,lower):
    t=box_bern(p,grid);scale=max(abs(t.min()),abs(t.max()));assert scale>0
    return np.asarray(t*Q//scale if lower else -((-t*Q)//scale),dtype=np.int64)
def split(p,ax,lower):
    z=np.moveaxis(p,ax,0);n=z.shape[0]-1
    if n==0:return p,p
    L=np.empty_like(z);R=np.empty_like(z);L[0]=z[0];R[n]=z[n]
    for i in range(1,n+1):
        z=(z[1:]+z[:-1]+(0 if lower else 1))//2
        L[i]=z[0];R[n-i]=z[-1]
    return np.moveaxis(L,0,ax),np.moveaxis(R,0,ax)
cons=[initial(chart(tuple((ij,int(k)) for ij,k in poly(g).terms())),False) for _,_,g in constraints]

# 5. Adaptive exact certification. Each box is positive, infeasible by a
# necessary constraint, in the proved local region, or bisected in full.
def check(p,cons,critical):
    stack=[(p,cons,(0,)*5,(0,)*5)];nodes=good=bad=local=deep=0
    while stack:
        f,g,ix,depth=stack.pop();nodes+=1;deep=max(deep,sum(depth))
        if f.min()>0:good+=1;continue
        if any(h.max()<0 for h in g):bad+=1;continue
        if critical:
            lo=[F(i,1<<d) for i,d in zip(ix,depth)];hi=[F(i+1,1<<d) for i,d in zip(ix,depth)]
            if Cmax*lo[0]>=F(2,5) and lo[1]>=F(9,10) and hi[1]<=F(93,100) and lo[2]>=F(99,100) and lo[4]>=F(98,100):
                local+=1;continue
        assert nodes<200000 and sum(depth)<100,('unresolved box',ix,depth)
        scores=[]
        for ax,n in enumerate(f.shape):
            sc=0
            if n>1:
                z=np.diff(f,axis=ax);sc=max(abs(int(z.min())),abs(int(z.max())))*(n-1)
            if sc==0:
                for h in g:
                    if h.shape[ax]>1 and h.min()<0:
                        z=np.diff(h,axis=ax);sc=max(sc,max(abs(int(z.min())),abs(int(z.max())))*(h.shape[ax]-1)//8)
            scores.append(sc)
        ax=max(range(5),key=lambda j:scores[j]);assert scores[ax]>0
        L,R=split(f,ax,True)
        # Dropping constraints is always safe (enlarges the domain).
        cc=[split(h,ax,False) for h in g if h.min()<0]
        d=list(depth);d[ax]+=1;d=tuple(d);k=list(ix);k[ax]*=2;k=tuple(k);kk=list(k);kk[ax]+=1;kk=tuple(kk)
        stack.append((R,[p[1] for p in cc],kk,d));stack.append((L,[p[0] for p in cc],k,d))
    assert good+bad+local==(nodes+1)//2
    return nodes,good,bad,local,deep
stats=[]
for K,e in keys.items():
    out=check(initial(chart(K),True),cons,K==crit);stats.append(out)
    if K==crit:print('Critical quotient: nodes,positive,infeasible,local,depth',out,flush=True)
print('PASS: 143 distinct quotients; total nodes,positive,infeasible,local',tuple(sum(v[i] for v in stats) for i in range(4)), 'maxdepth',max(v[4] for v in stats))
