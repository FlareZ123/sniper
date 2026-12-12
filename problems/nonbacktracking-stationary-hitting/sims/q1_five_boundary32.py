#!/usr/bin/env python3
"""Exact five-spoke boundary certificate, Agent 32.
Only standard-library Fraction/integer arithmetic; test directions were
discovered numerically but all exclusions are replayed by exact elimination.
Requires sibling q1_four_spoke32.py for exact matrix/linear algebra helpers.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import Counter
from q1_four_spoke32 import add, scale, sub, inverse, feasible

N=5
pairs=list(combinations(range(N),2))
V=2+len(pairs)
U=[tuple(Q(i==j) for j in range(V)) for i in range(V)]
ONE,EPS=U[:2]
ZERO=(Q(0),)*V
DIRECTIONS=[v for v in product((-1,0,1),repeat=N) if any(v) and sum(x!=0 for x in v)<=2 and next(x for x in v if x)!=-1]

def const(x):return scale(x,ONE)
def conduct(b,r):return 1/(1-Q(1,b)-Q(1,r))
def firstcap(b,r):
    c=conduct(b,r)
    return c-c*c*(Q(2,3)-Q(1,r))/r

def profiles(d):
    ds=[b for b in range(3,d) if d*(2*b-6)<15*(b-1)]
    for bs in combinations_with_replacement(ds,N):
        w=min(bs)
        if 8*w<=3*(w-1)*(w-2):continue
        R=[1-Q(1,d)-Q(1,b) for b in bs]
        C=[1/r for r in R]
        if any(Q(1,d)+Q(1,b)<=1/(sum(C)-c)+(Q(2,3)-Q(1,b))/(b-1) for b,c in zip(bs,C)):continue
        yield bs

def data(d,bs):
    R=[1-Q(1,d)-Q(1,b) for b in bs];c=[1/r for r in R];S=sum(c)
    hcaps=[max(firstcap(b,z) for z in range(3,d)) for b in bs]
    mincaps=[]
    for i in range(len(bs)):
        x=R[i]*(1-R[i])-1/S
        if x<=0:return None
        mincaps.append((1-c[i]/S)**2/x-c[i]+c[i]**2/S)
    return c,hcaps,mincaps

def profile_cap(d,bs):
    z=data(d,bs)
    if z is None:return False
    c,hs,ls=z
    for i,b in enumerate(bs):
        gains=[]
        for j,k in enumerate(bs):
            if j==i:continue
            a=conduct(b,k)-hs[i]
            if a>0:gains += [a]*(min(k-1,b-1) if b==k else 1)
        if (b-1)*hs[i]+sum(sorted(gains,reverse=True)[:b-1])<=ls[i]:return False
    return True

def mults(d,bs):
    c,hs,ls=data(d,bs)
    gains=[(conduct(bs[i],bs[j])-hs[i],conduct(bs[i],bs[j])-hs[j]) for i,j in pairs]
    deg=[0]*N;cap=[(b-1)*h for b,h in zip(bs,hs)];es=[]
    def go(k):
        if k==len(pairs):
            if any(a<=b for a,b in zip(cap,ls)):return
            adj=[set() for _ in range(N)]
            for (i,j),m in zip(pairs,es):
                if m:adj[i].add(j);adj[j].add(i)
            seen=set()
            for i in range(N):
                if i in seen:continue
                S={i};stack=[i]
                while stack:
                    v=stack.pop()
                    for w in adj[v]-S:S.add(w);stack.append(w)
                seen|=S
                if len(S)<N and all(deg[v]==bs[v]-1 for v in S):return
            if all(b==3 for b in bs) and sum(deg)==10:return
            yield tuple(es),tuple(deg);return
        i,j=pairs[k];M=min(bs[i]-1-deg[i],bs[j]-1-deg[j])
        if bs[i]!=bs[j]:M=min(M,1)
        gi,gj=gains[k]
        for m in range(M+1):
            deg[i]+=m;deg[j]+=m;cap[i]+=m*gi;cap[j]+=m*gj;es.append(m)
            ok=True
            for v in (i,j):
                if not any(v in p for p in pairs[k+1:]) and cap[v]<=ls[v]:ok=False
            if ok:yield from go(k+1)
            es.pop();cap[i]-=m*gi;cap[j]-=m*gj;deg[i]-=m;deg[j]-=m
    yield from go(0)

def pindices(bs):
    P={ij:k for k,ij in enumerate(pairs)}
    return [tuple(P[tuple(sorted((p[i],p[j])))] for i,j in pairs) for p in permutations(range(N)) if tuple(bs[i] for i in p)==bs]
def canon(es,ps):return all(es<=tuple(es[k] for k in p) for p in ps)
def label_configs(ms,bs):
    opts=[[0] if not m else ([2] if m>1 else ([1,2] if bs[i]==bs[j] else [1])) for m,(i,j) in zip(ms,pairs)]
    ps=[p for p in pindices(bs) if tuple(ms[k] for k in p)==ms]
    for es in product(*opts):
        if canon(es,ps):yield es
def cases(d):
    for bs in profiles(d):
        if not profile_cap(d,bs):continue
        ps=pindices(bs)
        for ms,ds in mults(d,bs):
            if not canon(ms,ps):continue
            for es in label_configs(ms,bs):yield bs,ms,es,ds

def rref(eq):
    a=[list(r) for r in eq];k=0;piv=[]
    for col in range(1,V):
        z=next((i for i in range(k,len(a)) if a[i][col]),None)
        if z is None:continue
        a[k],a[z]=a[z],a[k];v=a[k][col];a[k]=[x/v for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][col]:
                v=a[i][col];a[i]=[x-v*y for x,y in zip(a[i],a[k])]
        piv.append(col);k+=1
    if any(row[0] and not any(row[1:]) for row in a):return None
    free=[j for j in range(1,V) if j not in piv];n=1+len(free)
    T=[(Q(1),)+(Q(0),)*(n-1)]+[(Q(0),)*n for _ in range(V-1)]
    for k,j in enumerate(free,1):T[j]=tuple(Q(i==k) for i in range(n))
    for k,j in enumerate(piv):T[j]=tuple(-a[k][i] for i in [0]+free)
    return T
def transform(row,T):
    terms=[scale(x,t) for x,t in zip(row,T) if x]
    return add(*terms) if terms else (Q(0),)*len(T[0])
def quadratic(M,v):
    return add(*(scale(v[i]*v[j],M[i][j]) for i in range(N) for j in range(N) if v[i] and v[j]))

def make(d,bs,ms,ells,ds):
    R=[1-Q(1,d)-Q(1,b) for b in bs];c,hcaps,mincaps=data(d,bs);S=sum(c)
    G=[[ZERO for _ in range(N)] for _ in range(N)];eq=[]
    for i in range(N):G[i][i]=scale(R[i],sub(const(1-R[i]),EPS))
    for k,(i,j) in enumerate(pairs):G[i][j]=G[j][i]=scale(R[i]*R[j],U[k+2])
    for i in range(N):eq.append(sub(add(*(scale(c[j],G[i][j]) for j in range(N))),ONE))
    # Convex relaxation may be averaged over degree/label-preserving automorphisms.
    for perm in pindices(bs):
        if tuple(ms[k] for k in perm)!=ms or tuple(ells[k] for k in perm)!=ells:continue
        for k,j in enumerate(perm):
            if k!=j:eq.append(sub(U[k+2],U[j+2]))
    rows=[(EPS,True),(sub(const(Q(2*N,d*(sum(bs)+N))),EPS),False)]
    w=min(bs);Ri=1-Q(1,d)-Q(1,w);Qi=Q(2,3)-Q(1,w)
    left=Q(N-1,3)-(w-1)*(1-Q(1,w)-Q(N,d))
    right=N*(w-1)+(N-1)*Qi/Ri
    rows.append((sub(const(left),scale(right,EPS)),False))
    for i,j in pairs:
        rows.extend((z,False) for z in [G[i][j],sub(G[i][i],G[i][j]),sub(G[j][j],G[i][j])])
    L=[[Q(0) for _ in range(N)] for _ in range(N)]
    for (i,j),m,ell in zip(pairs,ms,ells):
        if m:
            rij=1-Q(1,bs[i])-Q(1,bs[j]);a=m/rij
            L[i][i]+=a;L[j][j]+=a;L[i][j]-=a;L[j][i]-=a
            eq.append(sub(sub(add(G[i][i],G[j][j]),scale(2,G[i][j])),scale(rij,sub(const(1-rij),scale(ell,EPS)))))
    hs=[b-1-deg for b,deg in zip(bs,ds)]
    maxcs=[h/(Q(2,3)-Q(1,b)) for h,b in zip(hs,bs)]
    caps=[L[i][i]+hs[i]*hcaps[i] for i in range(N)]
    Mmin=[[L[i][j]+(c[i] if i==j else 0) for j in range(N)] for i in range(N)]
    Mmax=[[Mmin[i][j]+(maxcs[i] if i==j else 0) for j in range(N)] for i in range(N)]
    # Known rows at saturated boundary vertices; maximum-principle constraints otherwise.
    for i in range(N):
        for j in range(N):
            v=sub(add(*(scale(Mmin[i][k],G[k][j]) for k in range(N))),ONE if i==j else ZERO)
            if not hs[i]:eq.append(v)
            else:
                rows.append((add(v,scale(maxcs[i],G[i][j])),False))
                rows.append((sub(scale(maxcs[i],sub(G[j][j],G[i][j])),v),False))
    # Exact one-hidden-edge row energy, relaxed only over its degree/label.
    for i in range(N):
        if hs[i]!=1:continue
        a=Mmin[i];energy=add(*(scale(a[j]*a[k],G[j][k]) for j in range(N) for k in range(N) if a[j] and a[k]))
        terms=[ell*conduct(bs[i],r) for r in range(3,d) for ell in ([1,2] if r==bs[i] else [1])]
        rem=sub(const(Mmin[i][i]-1),energy)
        rows.append((sub(rem,scale(min(terms),EPS)),False))
        rows.append((sub(scale(max(terms),EPS),rem),False))
    T=rref(eq)
    if T is None:return 'eq',None
    if not any(T[1][1:]):
        e=T[1][0]
        if e<=0 or (1/e).denominator!=1 or (N/(e*d)).denominator!=1:return 'integrality',None
    rows=[(transform(row,T),strict) for row,strict in rows]
    G=[[transform(G[i][j],T) for j in range(N)] for i in range(N)]
    dim=len(T[0])-1;one=(Q(1),)+(Q(0),)*dim;mats=[]
    def mat(sign,a):mats.append([[add(scale(sign,G[i][j]),scale(a[i][j],one)) for j in range(N)] for i in range(N)])
    invmax=inverse(Mmax);invmin=inverse(Mmin)
    mat(1,[[-v for v in row] for row in invmax]);mat(-1,invmin)
    for i in range(N):
        u=[Q(k==i)-c[i]/S for k in range(N)];den=c[i]+caps[i]-c[i]**2/S
        mat(1,[[-1/S-u[k]*u[j]/den for j in range(N)] for k in range(N)])
    return 'ok',(rows,mats,dim)

# Fixed additional PSD directions. Every nonzero direct graph in this table
# consists of a single edge at the final lexicographic pair (3,4).
EXTRA={
(10,(3,3,3,3,3),2):[(2,(10000,-3379,-3379,-1621,-1621)),(3,(3379,-10000,3379,1621,1621)),(4,(3379,3379,-10000,1621,1621))],
(10,(3,3,3,4,4),1):[(0,(-6483,-6483,-6483,10000,10000)),(2,(10000,-1960,-1960,-3487,-3487)),(3,(1960,-10000,1960,3487,3487)),(4,(1960,1960,-10000,3487,3487)),(5,(-2343,-2343,-2343,10000,-1939)),(6,(2343,2343,2343,1939,-10000))],
(10,(3,3,3,4,4),2):[(0,(-6491,-6491,-6491,10000,10000)),(5,(-2232,-2232,-2232,10000,-2319)),(6,(-2232,-2232,-2232,-2319,10000))],
(10,(3,3,3,4,5),0):[(0,(-1937,-1937,-1937,-4938,10000)),(6,(1928,1928,1928,2651,-10000)),(0,(-3508,-3508,-3508,-517,10000)),(6,(2078,2078,2078,2134,-10000))],
(10,(3,3,3,4,5),1):[(0,(-6136,-6136,-6136,8248,10000)),(6,(2411,2411,2411,989,-10000))],
(10,(3,3,4,4,4),1):[(0,(6761,6761,5648,-10000,-10000)),(4,(2184,2184,-10000,2494,2494))],
(10,(3,3,4,4,4),2):[(0,(6531,6531,6088,-10000,-10000)),(4,(2191,2191,-10000,2487,2487))],
(10,(3,4,4,4,4),1):[(0,(-5686,-6533,-6533,10000,10000)),(3,(1532,-10000,3117,2563,2563)),(4,(1532,3117,-10000,2563,2563))],
(10,(3,4,4,4,4),2):[(0,(-5618,-6565,-6565,10000,10000)),(3,(1550,-10000,3114,2554,2554)),(4,(1550,3114,-10000,2554,2554))],
(11,(3,3,3,3,3),2):[(2,(10000,-3355,-3355,-1645,-1645)),(3,(3355,-10000,3355,1645,1645)),(4,(3355,3355,-10000,1645,1645))],
(11,(3,3,3,4,4),1):[(0,(-6479,-6479,-6479,10000,10000)),(2,(10000,-1881,-1881,-3571,-3571)),(3,(1881,-10000,1881,3571,3571)),(4,(1881,1881,-10000,3571,3571)),(5,(-2394,-2394,-2394,10000,-1779)),(6,(2394,2394,2394,1779,-10000))],
(11,(3,3,3,4,4),2):[(0,(-6483,-6483,-6483,10000,10000)),(5,(-2338,-2338,-2338,10000,-1971)),(6,(2338,2338,2338,1971,-10000))],
(12,(3,3,3,4,4),1):[(0,(-6477,-6477,-6477,10000,10000)),(2,(10000,-1812,-1812,-3643,-3643)),(3,(1812,-10000,1812,3643,3643)),(4,(1812,1812,-10000,3643,3643)),(5,(-2437,-2437,-2437,10000,-1643)),(6,(2437,2437,2437,1643,-10000))],
(12,(3,3,3,4,4),2):[(0,(-6477,-6477,-6477,10000,10000)),(2,(10000,-1822,-1822,-3632,-3632)),(3,(1822,-10000,1822,3632,3632)),(4,(1822,1822,-10000,3632,3632)),(5,(2429,2429,2429,-10000,1672)),(6,(-2429,-2429,-2429,-1672,10000))]
}

def check_case(d,case):
    ty,dat=make(d,*case)
    if ty!='ok':return ty
    rows,mats,dim=dat
    for M in mats:
        for v in DIRECTIONS:rows.append((quadratic(M,v),False))
    if not feasible(rows,dim):return 'linear'
    bs,ms,es,ds=case
    if not any(ms[:-1]) and ms[-1] in (0,1):
        for mi,v in EXTRA.get((d,bs,es[-1]),[]):rows.append((quadratic(mats[mi],v),False))
    if not feasible(rows,dim):return 'extra'
    return 'residual'

def run():
    counts=Counter();res=[]
    for d in range(10,105):
        c=Counter()
        for case in cases(d):
            ty=check_case(d,case);c[ty]+=1
            if ty=='residual':res.append((d,case))
        counts.update(c)
        if c:print(d,dict(c),flush=True)
    print('TOTAL',dict(counts),flush=True)
    return res

if __name__=='__main__':
    for r in run():print('RESIDUAL',r)
