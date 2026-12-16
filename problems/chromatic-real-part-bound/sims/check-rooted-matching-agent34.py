from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations

def add(a,b):
    z=[F(0)]*max(len(a),len(b))
    for i,c in enumerate(a): z[i]+=c
    for i,c in enumerate(b): z[i]+=c
    while len(z)>1 and z[-1]==0:z.pop()
    return tuple(z)

def scale(a,c): return tuple(c*x for x in a)
def shift(a): return (F(0),)+tuple(a)

def bell(n):
    p=(F(1),)
    for k in range(1,n):
        p=add(p,shift(tuple((k-i)*v for i,v in enumerate(p))))
    return p

def signed(p,N):
    a=[F(0)]*(N+1)
    for k,c in enumerate(p): a[N-2*k]=(-1)**k*c
    return tuple(a)

def path_weights(P,Q):
    N=len(P)+len(Q)-1
    A,B=signed(P,N),signed(Q,N-1)
    w=[]
    while len(B)>1:
        C=add(shift(B),scale(A,-1))
        assert len(C)==len(B)-1 and C[-1]>0
        w.append(C[-1]); A,B=B,scale(C,1/C[-1])
    assert A==(0,1) and B==(1,)
    return w

def path_poly(w):
    a=b=(F(1),)
    for u in w:
        a,b=b,add(b,shift(scale(a,u)))
    return b

def rank_poly(n,edges):
    adj=[0]*n
    for u,v in edges: adj[u]|=1<<v;adj[v]|=1<<u
    @lru_cache(None)
    def go(mask):
        if not mask:return (F(1),)
        v=(mask&-mask).bit_length()-1
        tail=mask^(1<<v); ns=tail&adj[v]; sub=ns
        p=(F(0),)
        while True:
            if all((sub^(1<<u))&~adj[u]==0 for u in range(n) if sub>>u&1):
                p=add(p,(F(0),)*sub.bit_count()+go(tail^sub))
            if not sub:break
            sub=(sub-1)&ns
        return p
    return go((1<<n)-1)

def match_poly(n,edges):
    adj=[[] for _ in range(n)]
    for u,v,w in edges:
        adj[u].append((v,w));adj[v].append((u,w))
    @lru_cache(None)
    def go(mask):
        if not mask:return (F(1),)
        u=(mask&-mask).bit_length()-1;tail=mask^(1<<u)
        p=go(tail)
        for v,w in adj[u]:
            if tail>>v&1:p=add(p,shift(scale(go(tail^(1<<v)),w)))
        return p
    return go((1<<n)-1)

for n in range(2,21):
    P,Q=bell(n),bell(n-1);w=path_weights(P,Q)
    assert path_poly(w)==P and path_poly(w[1:])==Q
print('19 exact rooted Bell path pairs PASS')
base=[(i,(i+1)%5) for i in range(5)]
for t in range(2,7):
    H=base+list(combinations([0]+list(range(5,5+t-1)),2))
    w=path_weights(bell(t),bell(t-1)); vs=[0]+list(range(5,5+len(w)))
    K=[(u,v,F(1)) for u,v in base]+[(u,v,z) for u,v,z in zip(vs,vs[1:],w)]
    assert rank_poly(4+t,H)==match_poly(5+len(w),K)
print('5 odd-cycle clique attachments PASS')
for l in range(6):
    H=base+[(0,5),(0,6),(1,5),(1,6),(5,6),(2,7),(3,7)]+[(7,8+i) for i in range(l)]
    K=[(u,v,F(1)) for u,v in base]+[(0,5,F(1)),(1,6,F(1)),(0,7,F(1)),(1,8,F(1)),(7,8,F(1)),(2,9,F(1)),(3,10,F(1)),(9,10,F(l))]
    assert rank_poly(8+l,H)==match_poly(11,K)
print('6 combined edge gadget cases PASS')
