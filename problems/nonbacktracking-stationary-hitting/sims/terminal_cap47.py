#!/usr/bin/env python3
"""Exact finite certificates for the one-bridge rooted terminal inequality.

All accepted inequalities and network computations use Fraction. SciPy HiGHS
only PROPOSES dual weights; a failed/invalid proposal falls through to exact
profile/graph enumeration. No solver infeasibility or floating comparison is
used to discard a mathematical case. See terminal-cap-agent47.md for the
analytic universal direct inequality, degree/parallel reduction, and the
certificate interpretation. Python 3, scipy (certificate finder only).
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from math import floor, ceil
from scipy.optimize import linprog

LAM=Q(2,5)
C0=Q(1,30)
GOAL=Q(5,6)+Q(1,1000)

def rho(k):return Q(1,2)-Q(1,k)
def theta(k,c=C0):return (rho(k)+LAM+c)/k
def par_charge(p,h,t):
    c=2*t*(1-t);d=2*t*t
    return (p+(1-Q(1,h))*(c+d*p))*(1-p)
def p_low(k,l,h=1):
    if h==k or h==l:return Q(1,h)
    R=rho(k)+rho(l)
    L=(rho(k)+Q(1,6))/(k-h)+(rho(l)+Q(1,6))/(l-h)
    return 1/(h+R/L)

def parallel_certificate():
    # g_h is increasing on [0,1/h], proved analytically.
    checked=0;least=None
    for k in range(3,25):
        for l in range(k,100):
            R=rho(k)+rho(l);t=rho(k)/R
            for h in range(2,k+1):
                p=p_low(k,l,h)
                z=par_charge(p,h,t)+LAM*p-theta(k)-theta(l)
                assert z>=Q(7,40),(k,l,h,z)
                checked+=1;least=z if least is None else min(least,z)
        # For l>=100: worst rho_l=1/2, theta_l<=theta(100),
        # one endpoint cut suffices for the uniform p lower bound.
        r=rho(k);R=r+Q(1,2);t=r/R
        for h in range(2,k+1):
            p=Q(1,h) if k==h else 1/(h+R*(k-h)/(r+Q(1,6)))
            z=par_charge(p,h,t)+LAM*p-theta(k)-theta(100)
            assert z>=Q(7,40),(k,h,z)
            checked+=1;least=min(least,z)
    # k>=25: g_h(p)>=c/2>=t(1-t), theta decreasing.
    t=rho(25)/(rho(25)+Q(1,2))
    z=t*(1-t)-2*theta(25)
    assert z>=Q(7,40)
    print('parallel certificate:',checked,'finite/tail rows; min',least,'large-degree tail',z)

def enhanced_certificate(b,K,c,par):
    # Every unique kernel path in a bridgeless component has an alternate
    # simple path with resistance <=R+2(b-2)rho(K).
    for k in range(3,K+1):
        for l in range(k,K+1):
            R=rho(k)+rho(l);lo=p_low(k,l)
            hi=1-R/(2*(R+(b-2)*rho(K)))
            if lo>hi:continue # no such path can occur
            for p in (lo,hi):
                assert p*(1-p+LAM)>=theta(k,c)+theta(l,c),(b,K,c,k,l,p)
    # For a parallel group increase theta by (c-C0)/k per incidence.
    bonus=Q(1,6)-Q(2,3)*(c-C0)
    value=b*c+LAM-theta(3,c)+par*bonus
    assert value>GOAL,(b,value)
    return value

# A dual certificate consists of theta weights by vertex type and lambda>=0.
# For each possible unique path, f(p)+lambda*p>=theta_u+theta_v
# follows from endpoint inequalities by concavity. Sum p=b-1.
def solve_exact(rows,rhs,obj,n,lam):
    result=linprog(list(map(float,obj)), A_ub=[list(map(float,row)) for row in rows],
                   b_ub=list(map(float,rhs)),bounds=[(0,None)]*n,method='highs')
    if not result.success:return None
    den=10**8
    x=[Q(floor(float(t)*den),den) for t in result.x]
    x[lam]=Q(ceil(float(result.x[lam])*den),den)
    if any(t<0 for t in x):return None
    if not all(sum(a*z for a,z in zip(row,x))<=r for row,r in zip(rows,rhs)):return None
    return x

def add_edge_rows(rows,rhs,n,lam,i,j,lo,hi):
    if lo>hi:return # inconsistent valid bounds imply no such edge
    for p in (lo,hi):
        row=[Q(0)]*n;row[i]+=1;row[j]+=1;row[lam]-=p
        rows.append(row);rhs.append(p*(1-p))

def coarse(b,r,h):
    # h counts nonroot vertices of global degree >=4, others cubic.
    ks=([3] if b-1-h else [])+(list(range(4,b)) if h else [])
    N=len(ks);root=N;lam=N+1;c3=N+2;ch=N+3;n=N+4
    rows=[];rhs=[]
    for i,k in enumerate(ks):
        row=[Q(0)]*n;row[i]=-k;row[lam]=1;row[c3 if k==3 else ch]=1
        rows.append(row);rhs.append(-rho(k))
    for i,k in enumerate(ks):
        for j in range(i,N):
            l=ks[j];R=rho(k)+rho(l);lo=p_low(k,l)
            hi=Q(b-1)/(b-1+R);cn=max(0,k+l-b)
            if cn:hi=min(hi,(R+1)/(R+1+cn*R))
            add_edge_rows(rows,rhs,n,lam,i,j,lo,hi)
    for i,k in enumerate(ks):
        R=rho(r)+rho(k);L=(rho(r)+Q(1,6))/(r-2)+(rho(k)+Q(1,6))/(k-1)
        lo=L/(R+L);hi=Q(b-1)/(b-1+R);cn=max(0,r-1+k-b)
        if cn:hi=min(hi,(R+1)/(R+1+cn*R))
        add_edge_rows(rows,rhs,n,lam,root,i,lo,hi)
    obj=[Q(0)]*n;obj[root]=-(r-1);obj[c3]=-(b-1-h);obj[ch]=-h
    # Slack variables may be negative; the finder is not a trusted step.
    result=linprog(list(map(float,obj)),A_ub=[list(map(float,row)) for row in rows],
                   b_ub=list(map(float,rhs)),bounds=[(0,None)]*(N+2)+[(None,None)]*2,method='highs')
    if not result.success:return None
    den=10**8;x=[Q(floor(float(t)*den),den) for t in result.x]
    x[lam]=Q(ceil(float(result.x[lam])*den),den)
    x[c3]=min((k*x[i]-rho(k)-x[lam] for i,k in enumerate(ks) if k==3),default=Q(0))
    x[ch]=min((k*x[i]-rho(k)-x[lam] for i,k in enumerate(ks) if k>3),default=Q(0))
    if any(t<0 for t in x[:N+2]):return None
    if not all(sum(a*z for a,z in zip(row,x))<=rr for row,rr in zip(rows,rhs)):return None
    return (b-1-h)*x[c3]+h*x[ch]+(r-1)*x[root]-rho(r)

def profile(deg):
    b=len(deg);ks=sorted(set(deg[1:]));N=len(ks);root=N;lam=N+1;n=N+2
    rs=list(map(rho,deg));d=[k-(i==0) for i,k in enumerate(deg)];tot=sum(rs)
    types=[root]+[ks.index(k) for k in deg[1:]]
    rows=[];rhs=[];seen=set()
    for u,v in combinations(range(b),2):
        key=tuple(sorted((types[u],types[v])))
        if key in seen:continue
        seen.add(key)
        R=rs[u]+rs[v];other=sorted(rs[i] for i in range(b) if i not in (u,v))
        # All remaining incident paths go to DISTINCT vertices. Their
        # conductance sum is largest for the smallest remaining rhos.
        cu=sum(1/(rs[u]+x) for x in other[:d[u]-1]);cv=sum(1/(rs[v]+x) for x in other[:d[v]-1])
        L=1/cu+1/cv;lo=L/(R+L);hi=1-R/(2*tot)
        cn=max(0,d[u]+d[v]-b)
        if cn:hi=min(hi,(R+2*other[-1])/(R+2*other[-1]+cn*R))
        add_edge_rows(rows,rhs,n,lam,types[u],types[v],lo,hi)
    obj=[Q(0)]*n;obj[lam]=b-1
    for i in range(b):obj[types[i]]-=d[i]
    x=solve_exact(rows,rhs,obj,n,lam)
    if x is None:return None
    return sum(d[i]*x[types[i]] for i in range(b))-(b-1)*x[lam]-tot

def simple_graphs(deg):
    # Exhaustive labeled upper-triangular adjacency recursion.
    n=len(deg);d=[k-(i==0) for i,k in enumerate(deg)]
    def walk(i,remain,es):
        if i==n:
            if not any(remain):yield tuple(es)
            return
        k=remain[i];available=[j for j in range(i+1,n) if remain[j]>0]
        if k<0 or k>len(available):return
        for ns in combinations(available,k):
            r=remain[:];r[i]=0
            for j in ns:r[j]-=1
            if any(r[j]>n-i-2 for j in range(i+1,n)):continue
            yield from walk(i+1,r,es+[(i,j,1) for j in ns])
    yield from walk(0,d,[])

def connected(b,es,omit=None):
    seen={0}
    while True:
        new=set(seen)
        for i,(u,v,h) in enumerate(es):
            if i==omit and h==1:continue
            if u in seen:new.add(v)
            if v in seen:new.add(u)
        if new==seen:return len(seen)==b
        seen=new

def bridgeless(b,es):return connected(b,es) and all(connected(b,es,i) for i in range(len(es)))

def inverse(a):
    n=len(a);t=[[Q(x) for x in row]+[Q(i==j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        k=next(k for k in range(i,n) if t[k][i]);t[i],t[k]=t[k],t[i]
        c=t[i][i];t[i]=[x/c for x in t[i]]
        for k in range(n):
            if k!=i:
                c=t[k][i];t[k]=[x-c*y for x,y in zip(t[k],t[i])]
    return [row[n:] for row in t]

def exact_margin(b,es):
    d=[0]*b;d[0]=1
    for u,v,h in es:d[u]+=h;d[v]+=h
    assert min(d)>=3 and bridgeless(b,es)
    rs=list(map(rho,d));L=[[Q(0)]*(b-1) for _ in range(b-1)]
    for u,v,h in es:
        c=h/(rs[u]+rs[v])
        if u:L[u-1][u-1]+=c
        if v:L[v-1][v-1]+=c
        if u and v:L[u-1][v-1]-=c;L[v-1][u-1]-=c
    G=inverse(L)
    # Independent exact check of the inverse, not a floating numerical solve.
    assert all(sum(L[i][k]*G[k][j] for k in range(b-1))==int(i==j) for i in range(b-1) for j in range(b-1))
    def entry(u,v):return G[u-1][v-1] if u and v else Q(0)
    A=Q(b-1);incoming=[Q(0)]*b;psum=Q(0)
    for u,v,h in es:
        R=rs[u]+rs[v];a=(entry(v,v)-entry(u,v))/R;ap=(entry(u,u)-entry(u,v))/R
        p=a+ap;q=1-p;t=rs[v]/R
        assert min(a,ap)>=0 and h*p<=1
        incoming[v]+=h*a;incoming[u]+=h*ap;psum+=h*p
        A-=h*(a*a+ap*ap)
        # Each of the h-1 forced subdivisions adds this nonnegative charge.
        aa=a+t*q;bb=ap+(1-t)*q
        assert aa+bb==1 and min(aa,bb)>=0
        A+=(h-1)*2*aa*bb
    assert incoming==[Q(0)]+[Q(1)]*(b-1) and psum==b-1
    return A-sum(rs)

def small_parallel():
    count=0;least=None
    for b in (2,3,4):
        pairs=list(combinations(range(b),2))
        for e in pairs:
            others=[p for p in pairs if p!=e]
            for h in ((2,3) if b<=3 else (2,)):
                for bits in product((0,1),repeat=len(others)):
                    es=sorted([(*e,h)]+[(*p,1) for p,x in zip(others,bits) if x])
                    d=[0]*b;d[0]=1
                    for u,v,t in es:d[u]+=t;d[v]+=t
                    if min(d)<3 or not bridgeless(b,es):continue
                    z=exact_margin(b,es);assert z>GOAL,(b,es,z)
                    count+=1;least=z if least is None else min(least,z)
    assert count
    print('small parallel kernels:',count,'exact labeled networks; min',least)

def small_simple():
    ncoarse=nprofile=ngraph=0;coarse_ok=profile_ok=0;residual=[];least=None;min_cert=None
    for b in range(4,12):
        for r in range(3,b+1):
            for h in range(b):
                if h and b==4:continue # no nonroot degree >=4 possible
                if h==0 and (3*(b-1)+r)%2!=1:continue
                ncoarse+=1;z=coarse(b,r,h)
                if z is not None and z>GOAL:
                    coarse_ok+=1;min_cert=z if min_cert is None else min(min_cert,z);continue
                for hi in combinations_with_replacement(range(4,b),h):
                    deg=(r,)+(3,)*(b-1-h)+hi
                    if sum(deg)%2!=1:continue
                    nprofile+=1;z=profile(deg)
                    if z is not None and z>GOAL:
                        profile_ok+=1;min_cert=z if min_cert is None else min(min_cert,z);continue
                    eligible=0
                    for es in simple_graphs(deg):
                        if not bridgeless(b,es):continue
                        eligible+=1;ngraph+=1;z=exact_margin(b,es);assert z>GOAL,(deg,es,z)
                        least=z if least is None else min(least,z)
                    residual.append((deg,eligible))
    print('simple coarse exact certificates:',coarse_ok,'/',ncoarse)
    print('simple profile exact certificates:',profile_ok,'/',nprofile)
    print('simple accepted dual certificates: minimum',min_cert)
    print('simple residual profiles:',residual)
    print('simple residual exact labeled networks:',ngraph,'min',least)

def main():
    parallel_certificate()
    for b,c in [(5,Q(3,40)),(6,Q(7,100)),(7,Q(13,200)),(8,Q(31,500))]:
        print('enhanced parallel',b,enhanced_certificate(b,b+1,c,2))
    for b,c in [(12,Q(11,200)),(13,Q(53,1000)),(14,Q(13,250)),(15,Q(1,20)),(16,Q(49,1000)),(17,Q(6,125)),(18,Q(47,1000)),(19,Q(46,1000))]:
        print('enhanced simple',b,enhanced_certificate(b,b,c,0))
    small_parallel();small_simple()
    print('PASS: all finite cases of the terminal-cap reduction')
if __name__=='__main__':main()
