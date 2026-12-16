#!/usr/bin/env python3
"""Exact scalar and projective moment certificate for exponent seven.
Normal execution requires only Python's standard library. --generate uses scipy
HiGHS to find certificates, which are always checked by exact integers.
"""
import argparse
import csv
import gzip
from collections import Counter
from functools import lru_cache
from pathlib import Path
from itertools import product, combinations

P=7
U=(901,624,223)
D=1000
SCALE=10**14
RESIDUAL={(9,2,7),(10,2,8),(11,2,8),(11,2,9),(12,2,9),(12,2,10),(13,2,10),(34,3,22),(35,3,23)}

def need(m):return (m+1)**2//4+1

def coarse(m,d,k,t):
    M=7**d; e=t*k
    den=2**e*D**e*k*k
    num=(M-1)*D**e*k*k+19*m*(M//7)*(2*U[0])**e
    return num,den

def candidates():
    for m in range(1,134):
        f=need(m)
        for d in range(2,min(m,(f-1).bit_length()-1)+1):
            M=7**d
            if 2*m>=M or f<=2**d:continue
            for k in range(3*m//5+1,m+1):
                a=m-k
                if a<d-1 or a*(M-1)<m*(M//7-1):continue
                if need(a)>=M//7 or 2*a>=M//7 or min(7,k+1)*need(a)>=f:continue
                n,h=coarse(m,d,k,1)
                if n<h:continue
                n,h=coarse(m,d,k,2)
                if M*h>(f-1)*(h+n):continue
                yield m,d,k

@lru_cache(None)
def types(m,A):
    out=[]
    for a in range(A+1):
        k=m-a
        for b in range(k+1):
            for c in range(k-b+1):
                e=k-b-c
                if (b,c,e)>min((b,c,e),(c,e,b),(e,b,c)):continue
                out.append((a,b,c,e))
    return out

def col(a,b,c,e,A):
    return (1,a,a*(a-1),b*(b-1)+c*(c-1)+e*(e-1),0,-int(a==A),0)

def linecols(M):
    v=(M//7-M//49)//6; w=2*(M//49);z=M//7
    return [(0,0,-v*P,w*P-z*Q,n,0,1) for P,Q,n in [(0,0,1),(2,2,2),(2,0,2),(6,2,3)]]

def rhs(m,M):
    N=(M-1)//6
    return (N,m*((M//7-1)//6),m*(m-1)*((M//49-1)//6),m*(m-1)*2*(M//49),m,-1,N)

def dot(x,y):return sum(a*b for a,b in zip(x,y))

@lru_cache(None)
def objective(a,b,c,e,t):
    # upper bound on the six-character orbit contribution, rational denominator 1000^(t*(b+c+e)).
    if t==0:return 0,1
    p,q,r=(u**t for u in U)
    return 2*(p**b*q**c*r**e+p**c*q**e*r**b+p**e*q**b*r**c), D**(t*(b+c+e))

def valid(m,d,k,t,y):
    M=7**d;A=m-k
    assert len(y)==7 and y[5]>=0 and y[6]>=0
    for a,b,c,e in types(m,A):
        n,h=objective(a,b,c,e,t)
        if dot(y,col(a,b,c,e,A))*h<SCALE*n:return False
    if any(dot(y,v)<0 for v in linecols(M)):return False
    s=dot(y,rhs(m,M))
    if t==0:return s<0
    if t==1:return s<SCALE
    if t==2:return (s+SCALE)*(need(m)-1)<M*SCALE
    raise ValueError(t)

def repair(m,d,k,t,y):
    """Repair arbitrary rounded approximate dual with two conservative corrections."""
    M=7**d;A=m-k
    y=list(y);y[5]=max(0,y[5]);y[6]=max(0,y[6])
    delta=0
    for a,b,c,e in types(m,A):
        n,h=objective(a,b,c,e,t)
        v=dot(y,col(a,b,c,e,A)); req=(SCALE*n+h-1)//h
        delta=max(delta,req-v)
    y[0]+=delta
    delta=0
    for v in linecols(M):
        w=dot(y,v)
        delta=max(delta,(-w+v[4]-1)//v[4])
    y[4]+=delta
    return tuple(y)

def generate(path):
    import numpy as np
    from scipy.optimize import linprog
    rows=[]; residual=[]
    for m,d,k in candidates():
        if (m,d,k) in RESIDUAL:residual.append((m,d,k));continue
        M=7**d;A=m-k
        T=types(m,A)
        V=np.array([col(*v,A) for v in T]+linecols(M),dtype=float).T
        b=np.array(rhs(m,M),dtype=float)
        # Row scaling for conditioning only; all resulting certificates exact checked.
        scales=np.maximum(np.maximum(np.max(np.abs(V),axis=1),np.abs(b)),1)
        W=V/scales[:,None]; bb=b/scales
        success=False
        for t in (2,1):
            g=np.array([n/h for n,h in (objective(*v,t) for v in T)]+[0]*4,dtype=float)
            lp=linprog(-g,A_eq=W[:5],b_eq=bb[:5],A_ub=W[5:],b_ub=bb[5:],bounds=(0,None),method='highs')
            if lp.success:
                dual=-np.r_[lp.eqlin.marginals,lp.ineqlin.marginals]/scales
                y=repair(m,d,k,t,tuple(round(float(x)*SCALE) for x in dual))
                if valid(m,d,k,t,y):rows.append((m,d,k,t,*y));success=True;break
            elif lp.status==2:
                # Explicit infeasibility certificate: solve for y with V^T y>=0 and b.y<=-1.
                F=np.vstack((-W.T,bb)); h=np.r_[np.zeros(W.shape[1]),-1.]
                fp=linprog(np.zeros(7),A_ub=F,b_ub=h,bounds=[(None,None)]*5+[(0,None)]*2,method='highs')
                if fp.success:
                    y=repair(m,d,k,0,tuple(round(float(x)*SCALE) for x in fp.x/scales))
                    if valid(m,d,k,0,y):rows.append((m,d,k,0,*y));success=True;break
        if not success:print('FAILED',m,d,k,lp.status,flush=True);residual.append((m,d,k))
    assert set(residual)==RESIDUAL,residual
    with (gzip.open(path,'wt',newline='') if str(path).endswith('.gz') else open(path,'w',newline='')) as f:
        writer=csv.writer(f,lineterminator='\n');writer.writerow(('m','d','k','t','y0','y1','y2','y3','y4','y5','y6'));writer.writerows(rows)
    print('generated',len(rows),'certificates',Counter(row[3] for row in rows),flush=True)

def plane_lower(n,j):
    u=(n+1)//2;v=n//2
    return min(7,1+max(x*(u-x)+(j-x)*(v-j+x) for x in range(max(0,j-v),min(u,j)+1)))

def check_planes():
    # Independent exhaustive proof of the restricted-sum bound used in F_7.
    for mask in range(128):
        A=[i for i in range(7) if mask>>i&1]
        for j in range(len(A)+1):
            assert len({sum(C)%7 for C in combinations(A,j)})>=min(7,j*(len(A)-j)+1)
    ans={}
    for m,d,k in sorted(RESIDUAL):
        if d!=2:continue
        a=m-k;zmin=49
        for b in range(k+1):
            for c in range(k-b+1):
                e=k-b-c;F=[0]*7
                for i,j,h in product(range(b+1),range(c+1),range(e+1)):
                    q=(i+2*j+3*h)%7
                    F[q]=max(F[q],min(7,need(a)+plane_lower(b,i)+plane_lower(c,j)+plane_lower(e,h)-3))
                zmin=min(zmin,sum(F))
        assert zmin>=min(49,need(m)),(m,d,k,zmin)
        ans[(m,k)]=zmin
    return ans

def verify(path):
    assert len(RESIDUAL)==9
    # The three distinct roots of x^3-x^2-2x+1 lie in these intervals.
    poly=lambda x,y:x**3-x*x*y-2*x*y*y+y**3
    for a,b in [(-1248,-1246),(444,446),(1800,1802)]:
        assert poly(a,1000)*poly(b,1000)<0
    assert 5**5*5**2<9**2*4**5 # (5/4)^5<(9/5)^2
    # Bases of the infinite exponential induction: see paper for step ratio.
    for m in range(134,139):
        k=3*m//5+1
        assert need(m)*U[0]**k<=D**k
    # (901/1000)^3 times ratio upper bound <= 1 at m=134 and all later.
    # Equivalent to polynomial D^3((m+1)^2+1)-901^3((m+6)^2+4)>=0;
    # expand about m=134 to check all coefficients nonnegative.
    A=D**3-U[0]**3;B=2*(135*D**3-140*U[0]**3);C=D**3*(135**2+1)-U[0]**3*(140**2+4)
    assert min(A,B,C)>=0
    # Quotient cut for k<=5 and a>=ceil(2k/3); check endpoints where elementary square bound not enough.
    for k in range(1,6):
        for a in range((2*k+2)//3,20):assert need(a+k)<=min(7,k+1)*need(a)
        # (k+1)(a+1)^2-(a+k+1)^2 is nonnegative for a>=20 by expansion.
        assert min(k,2*((k+1)*21-(21+k)),(k+1)*21**2-(21+k)**2)>=0
    with (gzip.open(path,'rt',newline='') if str(path).endswith('.gz') else open(path,newline='')) as f:
        rows=list(csv.DictReader(f)); seen=set();counts=Counter()
        for row in rows:
            m,d,k,t=(int(row[x]) for x in ('m','d','k','t')); y=tuple(int(row['y'+str(i)]) for i in range(7))
            key=(m,d,k);assert key not in seen;seen.add(key)
            assert valid(m,d,k,t,y),(key,t)
            counts[t]+=1
    expected=set(candidates());assert seen.isdisjoint(RESIDUAL);assert seen|RESIDUAL==expected,(expected-seen-RESIDUAL,seen-expected)
    print('exact candidates',len(expected),'dual certificates',len(seen),dict(counts),'residual',sorted(RESIDUAL))
    print('plane bounds',check_planes())
    # Rank 3 residuals: largest absolute residue class has >=8 indexed terms.
    # fixed-cardinality sums in each quotient fiber have >=5 distinct points in that class.
    for m,d,k in RESIDUAL:
        if d==3:assert need(m-k)==43 and k>=22 and (k+2)//3>=8 and 7*47>=need(m)
    print('PASS: exponent-seven finite certificate; exact integer arithmetic only')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--generate',action='store_true');ap.add_argument('csv',nargs='?',default=str(Path(__file__).with_name('exponent_seven_certificates.csv.gz')));args=ap.parse_args()
    if args.generate:generate(args.csv)
    verify(args.csv)
