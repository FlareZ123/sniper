"""Exact arithmetic and finite obstructions for prime horizontal graph-axis covers.
Python 3.8+, standard library only. Run ramification241.cpp separately.
"""
from collections import Counter
from itertools import product
from math import gcd,isqrt

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def factors(n):
    return [d for d in range(2,n+1) if n%d==0 and prime(d)]
def order(a,n):
    assert gcd(a,n)==1
    if n==1:return 1
    x=a%n;j=1
    while x!=1:x=x*a%n;j+=1
    return j
def orbit_size(Q,a,k):
    seen=set();bits=1
    for x in range(Q):
        if x in seen:continue
        y=x;h=0
        while y not in seen:seen.add(y);h+=1;y=a*y%Q
        bits|=bits<<h
    return (bits>>k)&1

def census(P):
    stats=Counter();out=[]
    for p in range(7,P+1,2):
        if not prime(p):continue
        r=(p-1)//2;k=r-1;L=order(2,p);a=-r
        for q in range(max(3,k|1),(3*p+1)//2,2):
            if gcd(p,q)!=1 or 256*p*q<=99*(q+r+1)**2:continue
            stats['raw']+=1
            Q=gcd(q,1-pow(a,L,q))
            if Q<k:continue
            stats['gcd']+=1
            l=order(a,Q)
            if L//l>3:continue
            stats['kernel']+=1
            if not orbit_size(Q,a,k):continue
            stats['orbit']+=1
            out.append((p,q,Q,L,l,(p-1)//L))
    return out,stats

def orbit_data(p):
    seen=set();reps=[];orb=[-1]*p;exp=[-1]*p
    for u in range(1,p):
        if u in seen:continue
        o=len(reps);reps.append(u);x=u;j=0
        while x not in seen:
            seen.add(x);orb[x]=o;exp[x]=j;x=2*x%p;j+=1
    return reps,orb,exp

def hist_valid(F,p,Q,ell,a,reps):
    hist=None
    for u in reps:
        h=[0]*ell
        for x in range(1,p):
            y=(u-x)%p
            if x<y:h[(F[x]+F[y]-F[u])%ell]+=1
        if max(h)>Q//ell or any(h[v]!=h[a*v%ell] for v in range(ell)) or (hist is not None and h!=hist):return False
        hist=h
    return True

def projections(p,Q,ell):
    a=(-(p-1)//2)%ell;reps,orb,exp=orbit_data(p)
    coeff=[0]+[pow(a,-exp[x],ell) for x in range(1,p)]
    count=good=0
    for ss in product(range(ell),repeat=len(reps)-1):
        z=(0 if a==1 else 1,)+ss
        F=[0]+[coeff[x]*z[orb[x]]%ell for x in range(1,p)]
        if len(set(F[1:]))<=1:continue
        count+=1;good+=hist_valid(F,p,Q,ell,a,reps)
    return count,good

def primitive_root(p):
    return next(g for g in range(2,p) if order(g,p)==p-1)
def index_projections(p,Q,ell,n):
    a=(-(p-1)//2)%ell;g=primitive_root(p);x=1;logs={}
    for j in range(p-1):logs[x]=j%n;x=x*g%p
    step=logs[2];orbit=[-1]*n;coef=[0]*n;reps=[]
    for u in range(n):
        if orbit[u]>=0:continue
        i=len(reps);reps.append(u);x=u;j=0
        while orbit[x]<0:
            orbit[x]=i;coef[x]=pow(a,-j,ell);j+=1;x=(x+step)%n
        if x!=u or pow(a,j,ell)!=1:return 0,0,g,step
    count=good=0
    for ss in product(range(ell),repeat=len(reps)-1):
        z=(1,)+ss
        F=[0]+[coef[logs[x]]*z[orbit[logs[x]]]%ell for x in range(1,p)]
        count+=1;good+=hist_valid(F,p,Q,ell,a,[pow(g,i,p) for i in reps])
    return count,good,g,step

def multiplicity_bound(c,p,j,degree):
    A=[0]*(degree+1);A[1]=1
    for _ in range(j):
        B=[c*x%p for x in A]
        for i in range(1,degree+1):
            for k in range(1,degree+1-i):B[i+k]=(B[i+k]+A[i]*A[k])%p
        A=B
    A[1]=(A[1]-1)%p
    return next((i for i in range(1,degree+1) if A[i]),degree+1)

def check683(Q):
    p=683;ell=23;k=(p-3)//2
    sq={x*x%ell for x in range(1,ell)};ns=set(range(1,ell))-sq
    H=Counter((x+y)%ell for x in sq for y in ns)
    # Constant coefficient minus any nonzero coefficient gives eta0*eta1.
    assert len(set(H[j] for j in range(1,ell)))==1
    assert H[0]-H[1]==6
    roots=[x for x in range(p) if (x*x+x+6)%p==0];assert roots==[90,592]
    candidates=[]
    for g0 in range(32):
        for g1 in range(32-g0):
            g2=31-g0-g1
            for w1 in range(Q//ell+1):
                w2=30-w1
                if not 0<=w2<=Q//ell:continue
                cs=[2*(22*g0-10+(2*g1-w1)*x+(2*g2-w2)*y)%p for x,y in (roots,roots[::-1])]
                if all(pow(c,11,p)==1 for c in cs):
                    candidates.append((g0,g1,g2,w1,w2,cs))
    print('683',Q,'derivative candidates',len(candidates),candidates)
    assert all(row[-1]==[1,1] for row in candidates)
    assert multiplicity_bound(1,p,11,2)==2

if __name__=='__main__':
    rows,stats=census(1000)
    print('census',stats,rows)
    assert rows==[(17,15,15,8,4,2),(37,35,35,36,12,1),(109,65,65,36,12,3),(109,143,143,36,12,3),(241,287,287,24,8,10),(257,255,255,16,8,16),(683,345,345,22,22,31),(683,391,391,22,22,31),(683,437,437,22,11,31)]
    for p,q,Q,L,l,g in rows:
        assert Q==q and q//3<(p-3)//2
    for p,Q in [(17,15),(37,35),(109,65),(109,143)]:
        for ell in factors(Q):
            result=projections(p,Q,ell);print('projection',p,Q,ell,result);assert result[1]==0
    assert order(8,17)==8 and order(16,17)==2 # p=257
    assert pow(2,120,241)==1 and order(2,241)==24
    result=index_projections(241,287,7,4);print('index projection',241,287,7,4,result);assert result[:2]==(7,0)
    for Q in (345,391,437):check683(Q)
    print('PASS')
