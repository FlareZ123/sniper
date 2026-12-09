#!/usr/bin/env python3
"""Exact independent diagnostics for planar all-label detection (no dependencies)."""
from itertools import product, permutations, combinations
from math import gcd, factorial

W1 = ('00001','00202','01021','10020','10101')
W2 = ('00001','00011','01022','02000','10000')
WORDS = sorted(set(W1+W2))

def canon(xs):
    seen = {}
    return tuple(seen.setdefault(x, len(seen)) for x in xs)

P = sorted({canon(t) for t in product(range(3), repeat=3)})
U = [(-1)**len(set(t))*factorial(len(set(t))) for t in P]
V = [-len(set(t)) for t in P]

def matrix(drop):
    A = [[0]*5 for _ in P]
    for i, t in enumerate(P):
        a = t[drop]
        b,c = [t[k] for k in range(3) if k != drop]
        r = len(set(t))
        for d in range(r+1):
            mu = 1 if d < r else -r
            A[i][P.index(canon((b,c,d)))] += mu*len({a,b,d})*len({a,c,d})
    return A

M = [matrix(i) for i in range(3)]

def dot(a,b): return sum(x*y for x,y in zip(a,b))
def mv(A,v): return [dot(row,v) for row in A]
def vm(v,A): return [dot(v,col) for col in zip(*A)]
def det(A):
    n = len(A)
    return sum((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n)) *
               prod([A[i][p[i]] for i in range(n)]) for p in permutations(range(n)))
def prod(xs):
    r=1
    for x in xs:r*=x
    return r

def col(w):
    v = V[:]
    for d in reversed(w): v = mv(M[int(d)],v)
    return v
def score(w):return dot(U,col(w))

def triangulation(w):
    active = (0,1,2)
    faces = [active]
    for v,d in enumerate(map(int,w),3):
        a = active[d]
        b,c = [active[k] for k in range(3) if k != d]
        faces.extend([(a,b,v),(a,c,v)])
        active = (b,c,v)
    faces.append(active)
    return faces

def radial(w):
    f = triangulation(w)
    x = len(w)+3
    adj = [set() for _ in range(x+len(f))]
    for i,t in enumerate(f,x):
        assert len(set(t))==3
        for v in t:adj[i].add(v);adj[v].add(i)
    return adj

def connected(adj,removed=()):
    r=set(removed)
    start=next(i for i in range(len(adj)) if i not in r)
    seen={start};todo=[start]
    while todo:
        a=todo.pop()
        for b in adj[a]-r-seen:seen.add(b);todo.append(b)
    return len(seen)==len(adj)-len(r)

def partitions(n):
    if n==0:yield ()
    else:
        for t in partitions(n-1):
            for k in range(max(t,default=-1)+2):yield t+(k,)

def direct(w):
    """Independent exact coefficient via all set partitions of original vertices."""
    f=triangulation(w);x=len(w)+3
    ans=0
    for t in partitions(x):
        r=max(t)+1
        ans+=(-1)**(r-1+len(f))*factorial(r-1)*prod([len({t[a],t[b],t[c]}) for a,b,c in f])
    return ans

assert M[0]==[[1,-4,0,0,0],[0,0,2,4,-12],[0,0,4,2,-12],[4,-14,0,0,0],[0,0,6,6,-23]]
assert det(M[0])==-24
d1,d2=[det(list(zip(*(col(w) for w in words)))) for words in (W1,W2)]
assert (d1,d2)==(-6015917177295066848821248,4447103512323910116704256)
assert gcd(d1,d2)==2**17*3**2
row=U[:]; seq=[]
for m in range(15):
    seq.append(tuple(x%3 for x in row));row=vm(row,M[0])
assert seq[14]==seq[1]
assert [dot(seq[i],V)%3 for i in (2,4,10)]==[1,1,2]
assert [3**i%13 for i in (1,2,3)]==[3,9,1]
for w in WORDS:
    deg=[5,4,3]
    for d in map(int,w):
        deg=[v+1 for v in deg];assert max(deg)<=7;deg.pop(d);deg.append(3)

small=['0'*k for k in range(1,7)]+['0'+w for w in WORDS]
for w in small:
    assert direct(w)==score(w),(w,direct(w),score(w))
    adj=radial(w);x=len(w)+3
    assert len(adj)==3*x-4 and sum(map(len,adj))==2*(2*len(adj)-4)
    assert min(map(len,adj))==3 and max(map(len,adj))<=7
    if x>=4:
        for k in range(3):
            for cut in combinations(range(len(adj)),k):assert connected(adj,cut),(w,cut)

# All-prime checks on finite representative sample; not an assumption of the proof.
count=0
for p in (5,7,11,13,17,19,23,37,43,379):
    row=[x%p for x in U]
    for m in range(501):
        assert any(dot(row,col(w))%p for w in WORDS),(p,m)
        row=[x%p for x in vm(row,M[0])];count+=1
print('PASS: determinants, cap-7 words, mod-3 orbit,',len(small),'literal partition/graph checks,',count,'modular prefixes')
