"""Exact certificate and independent checks for marked degree-two chains.
Run Python 3 (standard library only). No random search is needed for closure.
"""
from collections import Counter, deque
from itertools import product
from math import gcd
import random

def mul(A, B):
    out = []
    for r in A:
        w = 0
        while r:
            l = r & -r
            w |= B[l.bit_length() - 1]
            r -= l
        out.append(w)
    return tuple(out)

def census(k, returning=False):
    P = list(product(range(k), repeat=2))
    I = tuple(1 << i for i in range(k*k))
    D = tuple(1 << i if a != b else 0 for i, (a,b) in enumerate(P))
    T = [tuple(sum(1 << (k*b+c) for c in range(k)
                   if c != a and (not m or c != b)) for a,b in P)
         for m in (0,1)]
    W, q = {}, deque()
    def add(A, w):
        if A not in W:
            W[A] = w
            q.append(A)
    for m, A in enumerate((I,D)):
        if returning:
            for j, B in enumerate(T):
                add(mul(A,B), str(m)+str(j))
        else:
            add(A, str(m))
    while q:
        A = q.popleft()
        for j, B in enumerate(T):
            add(mul(A,B), W[A]+str(j))
    assert all(mul(A,B) in W for A in W for B in T)
    return W

def pair(S, n=None):
    return next(((i,j) for i in sorted(S) for j in sorted(S)
                 if j > i+1 and (n is None or j-i < n-1)), None)

def bare_possible(n, U):
    r = n % 3
    return r == 0 or (r == 1 and bool(U)) or (r == 2 and pair(U,n) is not None)

def pendant(n, U, a, b, c):
    """Return an exact path word, or None, for boundary (a,c),(c,b)."""
    assert n >= 3 and a != b
    if c == b:
        rev = pendant(n, {n-i for i in U}, b,a,c)
        return None if rev is None else rev[::-1]
    r = n % 3
    if c != a:
        S = U & set(range(2,n-1))
        Z = () if r == 0 else ((min(S),) if S and r == 1 else pair(S) if r == 2 else None)
        if Z is None:
            return None
        t = (c-a)%3
        d = [0 if i in Z else t for i in range(1,n)]
    else:
        if 1 not in U:
            return None
        S = U & set(range(3,n-1))
        t = (b-a)%3
        Z = () if r == 0 else ((min(S),) if S and r == 1 else pair(S) if r == 2 else None)
        if Z is not None:
            d = [0 if i == 1 or i in Z else t for i in range(1,n)]
        else:
            j = next((i for i in S if i%3 == 1),None) if r == 2 else None
            if j is None:
                return None
            d = [0 if i in (1,j) else -t if i<j else t for i in range(1,n)]
    e = [a]
    for x in d:
        e.append((e[-1]+x)%3)
    assert (e[0],e[1],e[-2],e[-1]) == (a,c,c,b)
    assert all(e[i-1] != e[i+1] for i in range(1,n-1))
    assert all(e[i-1] != e[i] for i in range(1,n) if i not in U)
    return e

def exact_small():
    checks = 0
    for n in range(3,10):
        full = (1<<n)-1
        bare, boundary = set(), [set() for _ in range(3)]
        for e in product(range(3), repeat=n):
            if any(e[i-1] == e[(i+1)%n] for i in range(1,n-1)):
                continue
            z = sum(1<<i for i in range(n) if e[i-1]==e[i])
            if e[-1] != e[1] and e[-2] != e[0]:
                bare.add(z)
            if e[0]==0 and e[-1]==1 and e[1]==e[-2]:
                boundary[e[1]].add(z & (full-1))
        for mask in range(1<<n):
            U={i for i in range(n) if (mask>>i)&1}
            assert bare_possible(n,U) == any(z&~mask==0 for z in bare)
            for c in range(3):
                assert (pendant(n,U,0,1,c) is not None) == any(z&~mask==0 for z in boundary[c])
                checks += 1
    return checks

def rainbow_reservoir(A,B,edges,cycles,rng):
    # Each cycle is represented by (length, unmarked internal positions).
    # Every B vertex with a core edge must have a reserve.
    degree = Counter(v for e in edges for v in e)
    low = {v for v in B if len(cycles[v]) == 1}
    high = {v for v in B if len(cycles[v]) >= 2}
    assert all(not degree[v] or v in low|high for v in B)
    core = {e:2 for e in edges}
    for u in A:
        E = [e for e in edges if e[0]==u and e[1] in high]
        if E and len(cycles[u])%2==0:
            core[E[0]]=1
    omissions = {u:[0]*len(cycles[u]) for u in A}
    for v in B:
        k=len(cycles[v])
        if k==1:
            omissions[v]=[2]
        elif k>=2:
            c1=sum(core[e]==1 for e in edges if e[1]==v)
            # Omit 1 on one special cycle iff needed; all other special omit 2.
            omissions[v]=[1 if (c1+k)%2 else 2,2]+[0]*(k-2)
        else:
            omissions[v]=[]
    G=[(u,v,col) for (u,v),col in core.items()]
    nextv=max(A+B,default=-1)+1
    for u in A+B:
        for (n,U),c in zip(cycles[u],omissions[u]):
            a,b=[i for i in range(3) if i!=c]
            e=pendant(n,U,a,b,c)
            assert e is not None
            V=[u]+list(range(nextv,nextv+n-1))
            nextv+=n-1
            G.extend((V[i],V[(i+1)%n],e[i]) for i in range(n))
    p=Counter((v,c) for u,w,c in G for v in (u,w))
    assert all(gcd(*(abs(p[u,i]-p[v,i]) for i in range(3)))==1 for u,v,c in G)
    return len(G)

def main():
    expected={2:(13,6),3:(131,11),4:(34,7),5:(22,6)}
    returning_counts={2:13,3:130,4:32,5:20}
    for k in range(2,6):
        for returning in (False,True):
            W=census(k,returning)
            count,lim=len(W),max(map(len,W.values()))+1
            print(k,returning,count,lim,sorted(Counter(map(len,W.values())).items()))
            if not returning:
                assert (count,lim)==expected[k]
            else:
                assert (count,lim)==(returning_counts[k],expected[k][1])
    print('small exhaustive boundary checks',exact_small())
    rng=random.Random(106);tot=0
    for _ in range(500):
        na,nb=rng.randint(1,10),rng.randint(1,10)
        A=list(range(na));B=list(range(na,na+nb))
        E=[(u,v) for u in A for v in B if rng.random()<0.45]
        C={}
        for u in A+B:
            C[u]=[]
            for _ in range(rng.randint(int(u in B),4)):
                n=rng.choice([3,4]+list(range(6,31)))
                U=set(rng.sample(range(1,n),rng.randint(0,n-1)))
                if pendant(n,U,0,1,2) is None:
                    U=set(range(1,n))
                C[u].append((n,U))
        tot+=rainbow_reservoir(A,B,E,C,rng)
    print('rainbow reservoir actual edge checks',tot)

if __name__=='__main__':
    main()
