"""Strong odd-modular coloring and CRT/interval missing-midpoint construction."""
from itertools import combinations
from math import prod, isqrt


def strong_modular(base, j):
    """Color Z/base**j; E={0,1,base,...,base**(j-1)}.

    All centers are color 0, every distinct neighbor of a center is color 1,
    and for x+y=2e mod L, x!=y implies different colors.
    """
    assert base >= 5 and base % 2 and j >= 1
    path = [0]
    for i in range(base//2):
        path.append((2*(i+1)) % base)
        path.append((-2*(i+1)) % base)
    assert len(set(path)) == base and path[-1] == 1
    L = base**j
    if j == 1:
        C = [None]*L
        for i,r in enumerate(path): C[r]=i%2
        return [0,1], C
    F, low = strong_modular(base,j-1)
    E = [0,1] + [base*e for e in F if e]
    C=[None]*L
    for u,c in enumerate(low):
        x=base*u
        C[x]=c
        C[(2-x)%L] = 2 if c==1 else 1
    for i,r in enumerate(path[2:-1],2):
        for x in range(r,L,base): C[x]=i%2
    for u in range(L//base):
        # Matching u -> -u, with a unique loop at 0.
        C[1+base*u]=0 if 2*u<L//base else 2
    assert all(c in (0,1,2) for c in C)
    return E,C


def interval(Q):
    """Centers 0,1,3,... strictly below Q/2; binary matching induction."""
    E=[0]
    b=[0]*Q
    assigned=[False]*Q
    assigned[0]=True
    while 2*(2*E[-1]+1)<Q:
        e=2*E[-1]+1
        E.append(e)
        assert not assigned[e]
        assigned[e]=True
        for x in range(e):
            y=2*e-x
            assert not (assigned[x] and assigned[y])
            if assigned[x]: b[y]=1-b[x]
            elif assigned[y]: b[x]=1-b[y]
            else: b[y]=1
            assigned[x]=assigned[y]=True
    return E,b


def primes_from_five():
    p=5
    while True:
        if all(p%q for q in range(2,isqrt(p)+1)):
            yield p
        p+=2


def construction(d,t):
    """2d+2 t-cliques, all integer labels [0,(2d+2)t), explicit missing centers."""
    assert d>=1
    root=1
    while (root+1)**d<=t: root+=1
    Q=root-root%2
    assert Q>=2
    Fs=[]; Cs=[]; moduli=[]
    primes=primes_from_five()
    for _ in range(d-1):
        p=next(primes); j=0; L=1
        while L*p<=root: L*=p; j+=1
        assert j>=1
        F,C=strong_modular(p,j)
        Fs.append(set(F)); Cs.append(C); moduli.append(L)
    M=prod(moduli); N=Q*M; assert N<=t
    Et,b=interval(Q)
    C=[]; A=[[] for _ in range(2*d+2)]
    for x in range(N):
        typ=None
        # First noncenter coordinate. A loop's distinct neighbors get the
        # top active color in this layer, unavailable to all deeper layers.
        for i,(L,F,g) in enumerate(zip(moduli,Fs,Cs)):
            z=x%L
            if z not in F:
                c=g[z]; typ=[0,d-i,1][c]; break
        if typ is None:
            q,r=divmod(x,M)
            typ=b[q]
            if q in Et: C.append(x)
        A[2*typ+x%2].append(x)
    for p in (0,1):
        x=N+p
        for i in range(p,len(A),2):
            while len(A[i])<t:
                A[i].append(x); x+=2
        assert x==len(A)*t+p
    assert len(C)==len(Et)*prod(map(len,Fs)) and all(2*c<N for c in C)
    return A,C


def modular_check():
    n_inc=0;n_nei=0
    for p in range(5,20,2):
        L=p;j=1
        while L<=20000:
            E,C=strong_modular(p,j)
            assert len(E)==j+1 and all(C[e]==0 for e in E)
            for e in E:
                for x in range(L):
                    y=(2*e-x)%L
                    if x==y: assert x==e
                    else: assert C[x]!=C[y]
                    n_inc+=1
                for f in E:
                    if e!=f:
                        assert C[(2*e-f)%L]==1
                        n_nei+=1
            L*=p;j+=1
    return n_inc,n_nei


def product_check():
    n=0;checks=0
    for d,tests in [(1,range(2,101)),(2,range(25,151)),(3,range(343,401)),(4,[11**4,13**4]),(5,[13**5])]:
        for t in tests:
            A,C=construction(d,t)
            assert len(A)==2*d+2 and all(len(a)==t for a in A)
            assert sorted(x for a in A for x in a)==list(range(len(A)*t))
            for a in A:
                assert all(x%2==a[0]%2 for x in a)
                if t<=500:
                    S=set(C)
                    for x,y in combinations(a,2):
                        assert (x+y)//2 not in S
                        checks+=1
                else:
                    # No high padding label can restore a protected center.
                    S=set(a)
                    for c in C:
                        for x in a:
                            if x>=c: break
                            assert 2*c-x not in S
                            checks+=1
            n+=1
    return n,checks

if __name__=='__main__':
    print('modular checks:',modular_check(),flush=True)
    print('partition checks:',product_check(),flush=True)
