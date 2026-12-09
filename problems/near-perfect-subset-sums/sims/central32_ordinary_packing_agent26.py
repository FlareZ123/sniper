"""Exact first-incidence certificate; pipe central32_c42_agent83 0 into this file.
Pure Python, arbitrary-precision integer arithmetic. No higher-moment enumeration.
"""
from collections import defaultdict
from itertools import combinations, product
from math import comb, prod
import sys

R, M = 32, 42
N = comb(64, R)
C = N // M
P = (11, 17, 19, 37, 41, 43, 47, 53, 59, 61)
assert N == 2 * 9 * 49 * prod(P)

def affine(D, b, p):
    """Return particular solution and kernel basis, or None if inconsistent."""
    a = [[x % p for x in row] + [v % p] for row, v in zip(D, b)]
    d = len(D[0]); piv = []
    for j in range(d):
        k = len(piv)
        i = next((i for i in range(k, len(a)) if a[i][j]), None)
        if i is None:
            continue
        a[i], a[k] = a[k], a[i]
        u = pow(a[k][j], -1, p)
        a[k] = [u*x % p for x in a[k]]
        for i in range(len(a)):
            if i != k and a[i][j]:
                u = a[i][j]
                a[i] = [(x-u*y) % p for x,y in zip(a[i],a[k])]
        piv.append(j)
    if any(row[-1] for row in a[len(piv):]):
        return None
    s = [0]*d
    for k,j in enumerate(piv): s[j] = a[k][-1]
    K = []
    for j in range(d):
        if j in piv: continue
        v = [0]*d; v[j] = 1
        for k,i in enumerate(piv): v[i] = -a[k][j] % p
        K.append(v)
    assert all((sum(x*y for x,y in zip(row,s))-v)%p == 0 for row,v in zip(D,b))
    assert all(sum(x*y for x,y in zip(row,v))%p == 0 for row in D for v in K)
    return s,K

def counts(b):
    assert len(b)==21 and all(0<=x<=3+(i==0) for i,x in enumerate(b))
    n=[0]*M
    for i,x in enumerate(b):
        n[i+21*(i%2)] = 3+(i==0)-x
        n[i+21*(1-i%2)] = x
    return n

def incidence(n, mod=None):
    """D[y,j] counts R-subsets of projected sum y through one fixed index j."""
    a = [[0]*M for _ in range(R+1)]; a[0][0]=1
    labs=[i for i in range(M) if n[i]]
    for i in labs:
        for _ in range(n[i]):
            for k in range(R,0,-1):
                a[k]=[x+a[k-1][(y-i)%M] for y,x in enumerate(a[k])]
                if mod: a[k]=[x%mod for x in a[k]]
    assert a[R] == [C if mod is None else C%mod]*M
    cols=[]
    for i in labs:
        s=a[0][:]
        for k in range(1,R):
            s=[x-s[(y-i)%M] for y,x in enumerate(a[k])]
            if mod: s=[x%mod for x in s]
        cols.append([s[(y-i)%M] for y in range(M)])
    return labs, list(map(list,zip(*cols)))

def lift(n,labs,D,p):
    q=p*p; low=[n[i]*(i%p) for i in labs]
    rhs=[(C*(y%p)-sum(x*z for x,z in zip(row,low)))%q for y,row in enumerate(D)]
    assert all(x%p==0 for x in rhs)
    return affine(D,[x//p for x in rhs],p)

def reflect(b): return all(b[i]==b[-i%21] for i in range(21))

def unsigned_packing(b):
    """Fixed 3 of 7 row-one choices; complementary K-sum is constant by proof."""
    h=defaultdict(list)
    for a in product(*[(i,21-i) for i in range(1,11)]):
        if sum(i%3==1 for i in a)!=3: continue
        h[(3*sum(a)%21,sum(b[i] for i in a)%2)].append(a)
    assert sum(map(len,h.values()))==280
    return max(map(len,h.values()))

def signed_packing(n, primary):
    labs,D=incidence(n)
    K=[affine(D,[0]*M,p)[1] for p in P]
    # Fourteen positive 3-fibres outside row zero.
    I=[j for j,i in enumerate(labs) if i%3]
    assert len(I)==14 and all(n[labs[j]]==3 and labs[j]%2==0 for j in I)
    if primary:
        s,L=lift(n,labs,D,primary)
        low=[n[i]*(i%primary) for i in labs]
    h=defaultdict(list)
    for J in combinations(I,7):
        sig=(3*sum(labs[j] for j in J)%M,tuple(sum(v[j] for j in J)%p for p,ker in zip(P,K) for v in ker))
        if primary:
            p=primary
            sig+=(sum(low[j]+p*s[j] for j in J)%(p*p),tuple(sum(v[j] for j in J)%p for v in L))
        h[sig].append(sum(1<<I.index(j) for j in J))
    return max(h.values(),key=len)

def main():
    expected={(1,1,1,2,2,2,2),(1,1,2,1,2,2,2),(2,1,1,1,2,2,2),
              (2,1,1,2,2,1,2),(2,1,1,2,2,2,1),(3,1,1,1,1,2,2),(3,1,1,1,2,1,2)}
    seen=set(); other=0; total=asym=survivors=0
    for line in sys.stdin:
        ex,*b=map(int,line.split()); assert ex==0
        total+=1
        if reflect(b): continue
        asym+=1
        n=counts(b); labs,D=incidence(n,441)
        if any(lift(n,labs,D,p) is None for p in (3,7)): continue
        survivors+=1
        rows=tuple(sum(b[u::3]) for u in range(3))
        if rows==(11,10,10):
            k=unsigned_packing(b); assert k==24 and k>21
            other+=1; print('unsigned packing:',k,'> 21',b,flush=True)
        else:
            assert rows==(11,0,0)
            v=tuple(b[::3]); assert v in expected and v not in seen; seen.add(v)
            p=7 if v==(1,1,2,1,2,2,2) else 0
            masks=signed_packing(n,p); cap=3 if p else 21
            assert len(masks)==(13 if p else 37) and len(masks)>cap
            print('signed packing:',len(masks),'>',cap,v,'masks',sorted(masks),flush=True)
    assert (total,asym,survivors,other)==(74814,924,9,2) and seen==expected
    print('PASS: 73,890 reflected + 915 inconsistent + 9 packing exclusions = 74,814.')

if __name__=='__main__': main()
