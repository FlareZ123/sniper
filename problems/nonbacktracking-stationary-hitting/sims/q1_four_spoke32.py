#!/usr/bin/env python3
"""Exact elimination of four-spoke boundary profiles, except analytic cases.

All rows are rational consequences of electrical identities. Extra integer test
directions were suggested during exploration by floating-point eigenvectors, but
this replay has no numerical dependencies. Infeasibility is proved by exact
Fourier-Motzkin elimination or inconsistent exact equalities.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product, permutations
from math import gcd,lcm
from functools import reduce
import sys,time

N=4
pairs=list(combinations(range(N),2))
ZERO=(Q(0),)*4
ONE=(Q(1),Q(0),Q(0),Q(0))
EPS=(Q(0),Q(1),Q(0),Q(0))
X=(Q(0),Q(0),Q(1),Q(0))
Y=(Q(0),Q(0),Q(0),Q(1))

def add(*xs):return tuple(map(sum,zip(*xs)))
def scale(a,x):return tuple(a*v for v in x)
def sub(x,y):return add(x,scale(-1,y))
def const(a):return scale(a,ONE)

def profiles(d):
    for bs in combinations_with_replacement(range(3,d),4):
        if any(d*(2*b-5)>=12*(b-1) for b in bs):continue
        w=min(bs)
        if 6*w<=3*(w-1)*(w-2):continue
        if Q(1,d)+Q(1,w) <= (1-Q(1,d)-Q(1,w))/3+(Q(2,3)-Q(1,w))/(w-1):continue
        yield bs

def degree_permutations(bs):
    return [p for p in permutations(range(4)) if tuple(bs[i] for i in p)==bs]

def canonical(es,ps):
    E={k:v for k,v in zip(pairs,es)}
    return all(es<=tuple(E[tuple(sorted((p[i],p[j])))] for i,j in pairs) for p in ps)

def graphs(bs):
    deg=[0]*4;es=[]
    def go(k):
        if k==len(pairs):
            yield tuple(es),tuple(deg);return
        i,j=pairs[k];M=min(bs[i]-1-deg[i],bs[j]-1-deg[j]);
        if bs[i]!=bs[j]:M=min(M,1)
        for m in range(M+1):
            deg[i]+=m;deg[j]+=m
            for ell in ([0] if not m else ([1] if bs[i]!=bs[j] else ([1,2] if m==1 else [2]))):
                es.append((m,ell));yield from go(k+1);es.pop()
            deg[i]-=m;deg[j]-=m
    yield from go(0)

def inverse(G):
    n=len(G)
    a=[list(row)+[Q(i==j) for j in range(n)] for i,row in enumerate(G)]
    for j in range(n):
        k=next(i for i in range(j,n) if a[i][j])
        a[j],a[k]=a[k],a[j];f=a[j][j];a[j]=[x/f for x in a[j]]
        for i in range(n):
            if i!=j:
                f=a[i][j];a[i]=[x-f*y for x,y in zip(a[i],a[j])]
    return [row[n:] for row in a]

def make(d,bs,es,ds):
    R=[1-Q(1,d)-Q(1,b) for b in bs];c=[1/r for r in R]
    r=[add(ONE,scale(ci,EPS)) for ci in c]
    g={(0,1):X,(0,2):Y,(0,3):sub(sub(r[0],X),Y)}
    for j in (1,2,3):
        a,b=[i for i in (1,2,3) if i!=j]
        g[(a,b)]=sub(g[(0,j)],scale(Q(1,2),sub(add(r[0],r[j]),add(r[a],r[b]))))
    G=[[ZERO for _ in range(4)] for _ in range(4)]
    for i in range(4):G[i][i]=scale(R[i],sub(const(1-R[i]),EPS))
    for i,j in pairs:G[i][j]=G[j][i]=scale(R[i]*R[j],g[(i,j)])
    rows=[(EPS,True),(sub(const(Q(8,d*(sum(bs)+4))),EPS),False)];eq=[]
    for i,j in pairs:
        rows.extend((z,False) for z in [G[i][j],sub(G[i][i],G[i][j]),sub(G[j][j],G[i][j])])
    L=[[Q(0) for _ in range(4)] for _ in range(4)]
    for (i,j),(m,ell) in zip(pairs,es):
        if m:
            rij=1-Q(1,bs[i])-Q(1,bs[j]);a=m/rij
            L[i][i]+=a;L[j][j]+=a;L[i][j]-=a;L[j][i]-=a
            eq.append(sub(sub(add(G[i][i],G[j][j]),scale(2,G[i][j])),scale(rij,sub(const(1-rij),scale(ell,EPS)))))
    caps=[];maxcs=[]
    for i,b in enumerate(bs):
        h=b-1-ds[i];maxc=1/(Q(2,3)-Q(1,b));maxcs.append(h*maxc)
        mc=max(1/(1-Q(1,b)-Q(1,z))-(1/(1-Q(1,b)-Q(1,z)))**2*(Q(2,3)-Q(1,z))/z for z in range(3,d))
        caps.append(L[i][i]+h*mc)
    Mmin=[[L[i][j]+(c[i] if i==j else 0) for j in range(4)] for i in range(4)]
    Mmax=[[Mmin[i][j]+(maxcs[i] if i==j else 0) for j in range(4)] for i in range(4)]
    Hlow=inverse(Mmax);Hhigh=inverse(Mmin);mats=[]
    def constraint(sign, constant):
        mats.append([[add(scale(sign,G[i][j]),const(constant[i][j])) for j in range(4)] for i in range(4)])
    constraint(1,[[-v for v in row] for row in Hlow]);constraint(-1,Hhigh)
    for i in range(4):
        a=[[Q(0) for _ in range(4)] for _ in range(4)];a[i][i]=-1/(c[i]+caps[i]);constraint(1,a)
    return G,rows,eq,mats

def quadratic(M,v):
    return add(*(scale(v[i]*v[j],M[i][j]) for i in range(4) for j in range(4) if v[i] and v[j]))

def rref(eq):
    """Return substitution [1,eps,x,y] as affine rows in free vars, or None."""
    a=[list(row) for row in eq];piv=[];k=0
    for col in range(1,4):
        r=next((i for i in range(k,len(a)) if a[i][col]),None)
        if r is None:continue
        a[k],a[r]=a[r],a[k];v=a[k][col];a[k]=[x/v for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][col]:
                v=a[i][col];a[i]=[x-v*y for x,y in zip(a[i],a[k])]
        piv.append(col);k+=1
    if any(row[0] and not any(row[1:]) for row in a):return None
    free=[j for j in range(1,4) if j not in piv];n=1+len(free)
    T=[(Q(1),)+(Q(0),)*(n-1)]+[(Q(0),)*n for _ in range(3)]
    for k,j in enumerate(free,1):T[j]=tuple(Q(i==k) for i in range(n))
    for k,j in enumerate(piv):T[j]=tuple(-a[k][i] for i in [0]+free)
    return T

def transform(row,T):return add(*(scale(x,t) for x,t in zip(row,T)))

def primitive(row):
    den=lcm(*(x.denominator for x in row));z=tuple(int(x*den) for x in row);g=reduce(gcd,z,0)
    return tuple(x//g for x in z) if g else z

def prune(rows):
    """Integer rows, strict flag. Remove positive rescalings/weaker parallel rows."""
    out={}
    for a,strict in rows:
        if not any(a[1:]):
            if a[0]<0 or (strict and a[0]==0):return None
            continue
        g=reduce(gcd,a[1:],0);v=tuple(x//g for x in a[1:]);c=Q(a[0],g)
        old=out.get(v)
        if old is None or c<old[0] or (c==old[0] and strict and not old[1]):out[v]=(c,strict)
    return [(tuple([c.numerator]+[x*c.denominator for x in v]),s) for v,(c,s) in out.items()]

def feasible(rows,dim):
    """Exact strict/non-strict Fourier-Motzkin. True means not excluded."""
    cur=prune([(primitive(a),s) for a,s in rows])
    if cur is None:return False
    for n in range(dim,0,-1):
        if not cur:return True
        j=min(range(1,n+1),key=lambda j:sum(a[j]>0 for a,s in cur)*sum(a[j]<0 for a,s in cur))
        pos=[(a,s) for a,s in cur if a[j]>0];neg=[(a,s) for a,s in cur if a[j]<0]
        zero=[(a[:j]+a[j+1:],s) for a,s in cur if a[j]==0]
        combined=zero
        for a,s in pos:
            for b,t in neg:
                v=tuple(a[j]*y-b[j]*x for k,(x,y) in enumerate(zip(a,b)) if k!=j)
                if not any(v[1:]) and (v[0]<0 or (v[0]==0 and (s or t))):return False
                g=reduce(gcd,v,0)
                combined.append((tuple(x//g for x in v) if g else v,s or t))
        cur=prune(combined)
        if cur is None:return False
    return True

def initial_directions():
    # all vectors with coordinates {-1,0,1}, modulo overall sign
    for v in product((-1,0,1),repeat=4):
        if any(v) and sum(x!=0 for x in v)<=2 and next(x for x in v if x)!=-1:yield v

DIRECTIONS=list(initial_directions())

# Fixed integer directions, no solver used in the replay.
EXTRA={(8, (3, 3, 3, 4), ((0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (1, 1))): [(0, (-75999, -75999, 67031, 100000))], (8, (3, 3, 3, 4), ((0, 0), (0, 0), (0, 0), (0, 0), (1, 1), (1, 1))): [(0, (-100000, 36661, 36661, 50940))], (8, (3, 3, 4, 4), ((0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0))): [(0, (100000, 100000, -94099, -94099)), (2, (100000, -5792, -31483, -31483)), (3, (-5792, 100000, -31483, -31483)), (4, (-26827, -26827, 100000, -23195)), (5, (-26827, -26827, -23195, 100000))], (10, (3, 3, 3, 3), ((0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0))): [(2, (100000, -23338, -23338, -23338)), (3, (-23338, 100000, -23338, -23338)), (4, (-23338, -23338, 100000, -23338)), (5, (-23338, -23338, -23338, 100000))], (10, (3, 3, 3, 3), ((0, 0), (0, 0), (1, 1), (1, 1), (0, 0), (0, 0))): [(0, (-100000, 100000, 100000, -100000))], (10, (3, 3, 3, 3), ((0, 0), (0, 0), (1, 2), (1, 2), (0, 0), (0, 0))): [(0, (-100000, 100000, 100000, -100000))], (11, (3, 3, 3, 3), ((0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0))): [(2, (100000, -23447, -23447, -23447)), (3, (-23447, 100000, -23447, -23447)), (4, (-23447, -23447, 100000, -23447)), (5, (-23447, -23447, -23447, 100000))]}

def check_case(d,bs,es,ds):
    G,rows,eq,mats=make(d,bs,es,ds)
    T=rref(eq)
    if T is None:return 'eq'
    dim=len(T[0])-1
    if not any(T[1][1:]):
        e=T[1][0]
        if e<=0 or (1/e).denominator!=1 or (4/(e*d)).denominator!=1:return 'integrality'
    rows=[(transform(row,T),strict) for row,strict in rows]
    # exact elementary PSD tests first
    for M in mats:
        for v in DIRECTIONS:
            rows.append((transform(quadratic(M,v),T),False))
    if d==8 and bs==(3,3,3,4) and not any(ds):
        rows.append((transform(quadratic(mats[0],(-51,-51,-51,143)),T),False))
    if not feasible(rows,dim):return 'linear'
    if not dim:return 'residual'
    for mi,v in EXTRA.get((d,bs,es),[]):
        rows.append((transform(quadratic(mats[mi],v),T),False))
    if not feasible(rows,dim):return 'extra_integer_test'
    return 'residual'

def main():
    from collections import Counter
    ds=list(map(int,sys.argv[1:])) or list(range(8,24))
    total=Counter();start=time.time();res=[]
    for d in ds:
        cnt=Counter()
        for bs in profiles(d):
            ps=degree_permutations(bs)
            for es,deg in graphs(bs):
                if not canonical(es,ps):
                    cnt['permutation']+=1
                    continue
                if d in (8,9) and bs==(3,3,3,3):
                    status='analytic'
                else:status=check_case(d,bs,es,deg)
                cnt[status]+=1
                if status=='residual':res.append((d,bs,es,deg));print('RESIDUAL',res[-1],flush=True)
        total.update(cnt);print('d',d,dict(cnt),'elapsed',round(time.time()-start,2),flush=True)
    print('TOTAL',dict(total),'seconds',round(time.time()-start,2),flush=True)
    if res:raise SystemExit(1)

if __name__=='__main__':main()
