"""Polynomial forced-equality closure for a fixed unsigned eigenvector support."""
from itertools import product, combinations
from fractions import Fraction
from spectral_angle import grid_test, sccs, permissive, row_unsigned


def exact_support(A,S,q=None):
    n=len(A); S=set(S)
    if not S: return False
    rows=[[j for j in S if A[i][j]] for i in range(n)]
    if any(not rows[i] for i in S) or any(len(rows[i])==1 for i in range(n) if i not in S): return False
    label=list(range(n)); h=[0]*n
    def norm(a): return a if q is None else a%q
    def key(i,shift=0): return (label[i],norm(h[i]+shift))
    def equal(u,v,k):
        # force phase_v = phase_u + k theta
        if label[u]==label[v]:
            return 0 if norm(h[v]-h[u]-k)==0 else -1
        c,d=label[u],label[v]; off=h[u]+k-h[v]
        for j in S:
            if label[j]==d:
                h[j]=norm(h[j]+off); label[j]=c
        return 1
    while True:
        changed=False
        for i,row in enumerate(rows):
            if not row: continue
            D={}
            for j in row: D.setdefault(key(j),[]).append(j)
            if len(D)==1:
                if i not in S: continue
                k=equal(i,row[0],1)
            elif len(D)==2:
                if i not in S:
                    force=any(len(C)==1 for C in D.values())
                else:
                    target=key(i,1)
                    force=target in D and any(len(C)==1 for K,C in D.items() if K!=target)
                if not force: continue
                x,y=[C[0] for C in D.values()]
                k=equal(x,y,0)
            else: continue
            if k<0: return False
            changed |= k==1
        if not changed: return True


def exact_component(A,q=None):
    n=len(A)
    if exact_support(A,range(n),q): return True
    return any(exact_support(A,S,q) for s in range(1,n) for S in combinations(range(n),s))


def exact(A,q=None):
    return any(exact_component(C,q) for C in sccs(A))


def brute_support(A,S,t):
    t=Fraction(t); S=tuple(S); n=len(A); s=len(S); M=t.denominator*s; shift=t.numerator*s
    if not s: return False
    for tail in product(range(M),repeat=s-1):
        x=dict(zip(S,(0,)+tail))
        if all(row_unsigned([x[j] for j in S if A[i][j]],(x[i]+shift)%M if i in x else None,M,True) for i in range(n)):
            return True
    return False


def tests():
    count=0
    for n in range(1,4):
        for bits in product((0,1),repeat=n*n):
            A=[bits[i*n:(i+1)*n] for i in range(n)]
            for q in range(2,n+2):
                Q=q if q<=n else None
                for s in range(1,n+1):
                    for S in combinations(range(n),s):
                        assert exact_support(A,S,Q)==brute_support(A,S,Fraction(1,q)),(A,S,q)
                        count+=1
    print('fixed support closure vs exhaustive phase grid:',count,'checks')
    import random
    random.seed(42136)
    count=0
    for n in (4,5):
        for j in range(1000):
            A=[[random.randrange(2) for _ in range(n)] for _ in range(n)]
            for q in range(2,n+2):
                Q=q if q<=n else None
                S=tuple(i for i in range(n) if random.randrange(2))
                if 1<=len(S)<=3:
                    assert exact_support(A,S,Q)==brute_support(A,S,Fraction(1,q)),(A,S,q)
                    count+=1
    print('random larger patterns vs phase grid:',count,'checks')


def find_zero_support_necessity():
    for n in (2,3,4):
        count=0
        for bits in product((0,1),repeat=n*n):
            A=[bits[i*n:(i+1)*n] for i in range(n)]
            if len(list(sccs(A)))!=1: continue
            for q in range(2,n+2):
                Q=q if q<=n else None
                if not exact_support(A,range(n),Q) and exact_component(A,Q):
                    print('full support is not always possible:',A,'q=',Q)
                    for s in range(1,n):
                        for S in combinations(range(n),s):
                            if exact_support(A,S,Q): print('witness support',S)
                    return
                count+=1
        print('full-support search order',n,'checks',count)
    print('no example up to order 4')

if __name__=='__main__':
    tests()
    find_zero_support_necessity()
