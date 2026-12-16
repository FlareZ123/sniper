"""Construct an injective magic labelling of C_m square C_n in a finite abelian group.
Input moduli specify a direct product of cyclic groups. The group has order mn.
Only integer arithmetic, with explicit finite subgroup operations.
"""
from itertools import product
from math import gcd,lcm,prod

def construct(m,n,mods):
    assert min(m,n)>=3 and m*n%2==0 and prod(mods)==m*n
    d=gcd(m,n); L=lcm(m,n); e=gcd(d,2); k=d//e
    R=L//(2*(d//gcd(d,4)))
    if lcm(*mods)%R: return None
    G=list(product(*map(range,mods))); zero=G[0]
    def add(x,y): return tuple((a+b)%p for a,b,p in zip(x,y,mods))
    def mul(t,x): return tuple(t*a%p for a,p in zip(x,mods))
    def sub(x,y): return add(x,mul(-1,y))
    def order(x): return lcm(*(p//gcd(a,p) for a,p in zip(x,mods)))
    h0=next(x for x in G if order(x)==R)
    H={mul(t,h0) for t in range(R)}; J=set(H)
    # Enlarge H by prime-index extensions until |J|=L/2.
    while len(J)<L//2:
        ratio=L//2//len(J); p=next(p for p in range(2,ratio+1) if ratio%p==0)
        x=next(x for x in G if x not in J and mul(p,x) in J)
        J={add(j,mul(u,x)) for j in J for u in range(p)}
    def representatives(group,subgroup):
        remain=set(group); reps=[]
        while remain:
            a=min(remain); reps.append(a)
            remain.difference_update(add(a,z) for z in subgroup)
        return reps
    Z=representatives(J,H); Q=representatives(G,J)
    cos={add(a,z):a for a in Q for z in J}
    b=next(a for a in Q if a not in {cos[mul(2,q)] for q in Q})
    remain=set(Q); pairs=[]
    while remain:
        a=min(remain); v=cos[sub(b,a)]
        assert v!=a
        remain.remove(a); remain.remove(v); pairs.append(a)
    s=next(t for t in range(0,L,m) if t%n==d%n)
    h=(2//e)*s-k
    assert gcd(h,L)==k
    A={}
    for c in range(e):
        a=pairs[c*k]; X=[None]*L
        if k%2==0:
            mu=mul(2,b)
            for parity in (0,1):
                remain=set(range(parity,L,2))
                for z in Z:
                    t0=min(remain)
                    for u in range(R):
                        t=(t0+u*h)%L; remain.remove(t)
                        X[t]=add(add(a if parity==0 else sub(b,a),z),mul((-1)**parity*u,h0))
                assert not remain
        else:
            mu=add(mul(2,b),h0)
            remain=set(range(0,L,2))
            for z in Z:
                t0=min(remain)
                for u in range(R):
                    t=(t0+2*u*h)%L; remain.remove(t)
                    X[t]=add(add(a,z),mul(u,h0))
                    X[(t+h)%L]=sub(b,X[t])
            assert not remain
        assert None not in X
        for ell in range(k):
            j=c+2*ell; sign=(-1)**ell; T=zero if ell%2==0 else mu
            z=zero if ell==0 else sub(pairs[c*k+ell],mul(sign,X[ell%L]))
            for t in range(L):
                v=(t%m,(t+j)%n)
                assert v not in A
                A[v]=add(mul(sign,X[(t+ell)%L]),z if t%2==0 else sub(T,z))
    assert len(A)==m*n and set(A.values())==set(G)
    for i,j in A:
        w=zero
        for v in (((i-1)%m,j),((i+1)%m,j),(i,(j-1)%n),(i,(j+1)%n)):
            w=add(w,A[v])
        assert w==mu,(m,n,mods,(i,j),w,mu)
    return A

def partitions(n,lo=1):
    if n==0: yield ()
    for k in range(lo,n+1):
        for p in partitions(n-k,k): yield (k,)+p

def groups(n):
    fs=[]; p=2
    while n>1:
        a=0
        while n%p==0: n//=p; a+=1
        if a: fs.append([tuple(p**b for b in part) for part in partitions(a)])
        p+=1
    for parts in product(*fs): yield sum(parts,())

def selftest(limit=16):
    counts={}; reject=0
    for m in range(3,limit+1):
        for n in range(m,limit+1):
            if m*n%2: continue
            for mods in groups(m*n):
                A=construct(m,n,mods)
                if A is None: reject+=1
                else:
                    k=gcd(m,n)%4; counts[k]=counts.get(k,0)+1
    print('positive cases by gcd mod 4:',counts,'negative cases:',reject)

if __name__=='__main__': selftest()
