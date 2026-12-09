"""Exact order-eight cubic graph distributions and crossover bounds.
Python 3 standard library only. All assertions use integer/rational arithmetic.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import factorial, prod

REPS = (
 (14,21,35,193,194,196,56,56),  # H: twin pair, triangle, matching
 (14,13,11,7,224,208,176,112),  # two K4
 (14,49,81,97,134,138,140,112), # cube (bipartite double cover of K4)
 (14,49,81,161,134,74,164,88),
 (14,13,19,35,196,200,176,112),
 (14,21,35,81,138,196,168,112),
)

def graphs(n,d):
    g=[0]*n; r=[d]*n
    def rec(i):
        if i==n:
            if not any(r): yield tuple(g)
            return
        opts=[j for j in range(i+1,n) if r[j]>0]
        if len(opts)<r[i]: return
        for comb in combinations(opts,r[i]):
            if i==0 and comb!=tuple(range(1,d+1)): continue
            old=r[i]; r[i]=0
            for j in comb: r[j]-=1; g[i]|=1<<j; g[j]|=1<<i
            if all(0<=r[j]<=sum(r[k]>0 for k in range(i+1,n) if k!=j) for j in range(i+1,n)):
                yield from rec(i+1)
            for j in comb: r[j]+=1; g[i]^=1<<j; g[j]^=1<<i
            r[i]=old
    yield from rec(0)

def normalized_orbit(g):
    n=len(g); d=g[0].bit_count()
    assert all(x.bit_count()==d for x in g)
    assert all(not(g[i]>>i&1) and all((g[i]>>j&1)==(g[j]>>i&1) for j in range(n)) for i in range(n))
    for i in range(n):
        N=[j for j in range(n) if g[i]>>j&1]
        R=[j for j in range(n) if j!=i and j not in N]
        for p in permutations(N):
            for q in permutations(R):
                order=(i,)+p+q
                yield tuple(sum(1<<j for j,v in enumerate(order) if g[u]>>v&1) for u in order)

def distribution(g):
    # Polynomial in t, times e^(-j*t), keyed by (j,k).
    n=len(g); F=[{(0,0):Q(1)}]
    for U in range(1,1<<n):
        cnt=[(g[v]&U).bit_count() for v in range(n)]
        lam=sum(x>0 for x in cnt); H=defaultdict(Q)
        for u in range(n):
            if not (U>>u&1): continue
            a=sum(Q(1,cnt[v]) for v in range(n) if g[v]>>u&1)
            for (j,k),c in F[U^(1<<u)].items():
                c*=a
                if j==lam: H[j,k+1]+=c/(k+1)
                else:
                    r=lam-j
                    for ell in range(k+1):
                        b=c*Q((-1)**(k-ell)*factorial(k),factorial(ell)*r**(k-ell+1))
                        H[j,ell]+=b
                        if ell==0: H[lam,0]-=b
        F.append({p:v for p,v in H.items() if v})
        assert F[-1][0,0]==1 and sum(v for (j,k),v in F[-1].items() if k==0)==0
    return {p:-v for p,v in F[-1].items() if p!=(0,0)}

def subtract(A,B):
    return {p:c for p in set(A)|set(B) if (c:=A.get(p,0)-B.get(p,0))}

def mean(S): return sum(c*Q(factorial(k),j**(k+1)) for (j,k),c in S.items())

def ecoef(S,n,m):
    return sum(c*prod(range(m-k+1,m+1))*(n-j)**(m-k) for (j,k),c in S.items() if m>=k)

def signcheck(D,negative_through):
    M=250
    for m in range(M+1):
        v=ecoef(D,8,m)
        assert (v==0 if m<8 else v<0 if m<=negative_through else v>0)
    # For all m>=M, divide by 5^m. The leading part is nondecreasing.
    assert all(k<=1 for j,k in D if j==3) and D.get((3,1),0)>=0
    L=D.get((3,0),0)+D.get((3,1),0)*Q(M,5)
    R=Q(0)
    for (j,k),c in D.items():
        if j==8: assert M>k; continue
        if j==3: continue
        assert 3<j<8
        assert Q(M+1,M)**k*Q(8-j,5)<1
        R+=abs(c)*Q(M,8-j)**k*Q(8-j,5)**M
    assert L>R

# Fixed-point directed-rounding interval integration for huge b.
P=1<<192

def floorq(x): return x.numerator//x.denominator
def ceilq(x): return -floorq(-x)

def mult(a,b):
    # Nonnegative intervals, units 1/P.
    assert a[0]>=0 and b[0]>=0
    return (a[0]*b[0]//P,(a[1]*b[1]+P-1)//P)

def ipow(x,n):
    y=(P,P)
    while n:
        if n&1: y=mult(y,x)
        n//=2
        if n: x=mult(x,x)
    return y

def step_exp(L):
    # Alternating series at 1/L <= 1.
    q=sum(Q((-1)**k,L**k*factorial(k)) for k in range(50))
    return floorq(P*q),ceilq(P*(q+Q(1,L**50*factorial(50))))

def exp_powers(x):
    a=[(P,P),x]
    for j in range(2,9): a.append(mult(a[-1],x))
    return a

def qpow(t,e,b):
    h=1+3*t+Q(9,2)*t*t
    q=(max(0,P-ceilq(e[3][1]*h)), min(P,P-floorq(e[3][0]*h)))
    assert q[0]<=q[1]
    return ipow(q,2*b)

def product_bound(a,b):
    x=[u*v for u in a for v in b]
    return min(x),max(x)

def integral_bound(D,b,L=500,T=30):
    E=step_exp(L); x=(P,P); e=exp_powers(x); lo=hi=0
    a=Q(0); q0=qpow(a,e,b)
    groups={j:sorted((k,c) for (v,k),c in D.items() if v==j) for j,k in D}
    for i in range(T*L):
        z=Q(i+1,L); y=mult(x,E); f=exp_powers(y); q1=qpow(z,f,b)
        dl=du=Q(0)
        for j,G in groups.items():
            poly0=poly1=Q(0)
            for k,c in G:
                v,w=c*a**k,c*z**k
                poly0+=min(v,w); poly1+=max(v,w)
            l,u=product_bound((poly0,poly1),(f[j][0],e[j][1]))
            dl+=l; du+=u
        l,u=product_bound((floorq(dl),ceilq(du)),(q0[0],q1[1]))
        lo+=l; hi+=u
        a,x,e,q0=z,y,f,q1
    # Scale P^2, interval length 1/L. Absolute tail bound for t>=T.
    tail=Q(0)
    for (j,k),c in D.items():
        tail+=abs(c)*e[j][1]*sum(Q(factorial(k)*T**ell,factorial(ell)*j**(k-ell+1)) for ell in range(k+1))
    return Q(lo,L*P*P)-tail/P, Q(hi,L*P*P)+tail/P

def main():
    allg=set(graphs(8,3)); seen=set(); sizes=[]
    assert len(allg)==553
    for g in REPS:
        orbit=set(normalized_orbit(g)); assert not seen&orbit; seen|=orbit; sizes.append(len(orbit))
    assert allg==seen
    print('normalized orbit sizes:',sizes,flush=True)
    S=[distribution(g) for g in REPS]; assert S[1]==S[2]
    assert mean(S[0])==Q(316155709943,234101145600) and mean(S[1])==Q(30329,21952)
    assert S[0][3,1]==Q(7064651,1080000) and S[0][3,0]==Q(9543711031,194400000)
    assert all(all(k==0 for (j,k) in s if j==3) for s in S[1:])
    for i in range(6):
        for j in range(i+1,6):
            if (i,j)==(1,2): continue
            signcheck(subtract(S[i],S[j]),60 if i==0 and j in (1,2) else 15 if (i,j)==(0,3) else 7)
    print('all pairwise signs certified',flush=True)
    D=subtract(S[0],S[1])
    for b in (2*10**12,3*10**12):
        l,u=integral_bound(D,b)
        print('b:',b,'interval:',float(l),float(u),flush=True)
        assert u<0 if b==2*10**12 else l>0
    print('all exact checks passed')

if __name__=='__main__': main()
