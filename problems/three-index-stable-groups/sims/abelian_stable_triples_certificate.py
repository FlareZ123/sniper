"""Complete finite certificate: stable triples in arbitrary finite abelian groups.
Only Python standard library. The local exchange proves that quotient orders >42
are impossible; the finite enumeration then yields 23 affine types, max order 19.
"""
from itertools import combinations, permutations
from collections import Counter
from math import gcd

Z=(0,0)
D={Z,(1,0),(-1,0),(0,1),(0,-1),(1,-1),(-1,1)}
P=(Z,(1,0),(0,1))
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def identity(a):return a
def signed(v):return v if v[0]>0 or (v[0]==0 and v[1]>=0) else (-v[0],-v[1])

def obstruction(T):
    I,J,S=T
    return {signed(sub(sub(a,b),d)) for U in (I|S,J|S) for a,b in combinations(U,2) for d in D}

def modv(v):
    a,b=signed(v)
    def norm(w):
        x,y=w
        if a:
            k=x//a;return x-k*a,y-k*b
        return x,y%b
    return norm

def checker(T,norm):
    I,J,S=T;d={norm(a) for a in D}
    def closed(U):return {norm(add(v,w)) for v in U for w in d}
    assert I.isdisjoint(S) and J.isdisjoint(S)
    assert len(I)!=len(J)
    for U in (I|S,J|S):
        assert len({norm(a) for a in U})==len(U)
        assert all(norm(sub(a,b)) not in d for a,b in combinations(U,2))
    assert closed(I|S)==closed(J|S)

def find_trade(norm):
    d={norm(a) for a in D};z=norm(Z)
    def closed(U):return {norm(add(v,w)) for v in U for w in d}
    def adj(a,b):return norm(sub(a,b)) in d
    for u,v in combinations(sorted(d-{z}),2):
        if adj(u,v):continue
        I={z};J={u,v};NI=closed(I);NJ=closed(J);U=NI|NJ;delta=NI^NJ
        candidates={w:closed({w})-U for w in delta}
        def dfs(need,S):
            if not need:return S
            avail={w:{b for b in candidates[w] if not any(adj(b,s) for s in S)} for w in need}
            w=min(avail,key=lambda t:(len(avail[t]),t))
            for b in sorted(avail[w]):
                out=dfs(need-closed({b}),S|{b})
                if out is not None:return out
            return None
        S=dfs(delta,set())
        if S is not None:
            T=I,J,S;checker(T,norm);return T
    raise AssertionError('no local exchange')

def verify_order_bound():
    T=({Z},{(-1,0),(0,1)},{(-2,3),(-1,-2),(-3,2),(1,-2),(0,3),(2,0),(-3,0)})
    checker(T,identity)
    F=obstruction(T);assert Z not in F and len(F)==63
    # Include every possible shortest lattice relation along the obstructing line.
    candidates=set()
    for a,b in F:
        g=gcd(a,b)
        for k in range(1,g+1):
            if g%k==0:candidates.add((a//k,b//k))
    candidates-=D
    assert len(candidates)==60
    bound=0
    for v in sorted(candidates):
        norm=modv(v);T=find_trade(norm);Fv=obstruction(T)
        assert all(norm(w)!=Z for w in Fv)
        b=max(abs(v[0]*w[1]-v[1]*w[0]) for w in Fv)
        bound=max(bound,b)
    assert bound==42
    print('local exchange: 63 obstructions, 60 rank-one cases, index bound',bound)
    return bound

def norm_hnf(a,b,c):
    def norm(w):
        x,y=w;q,r=divmod(y,c);return ((x-q*b)%a,r)
    return norm

def graph(a,b,c):
    norm=norm_hnf(a,b,c);ds={norm(v) for v in D}
    def enc(x,y):return x*c+y
    N=[sum(1<<enc(*norm((x+u,y+v))) for u,v in ds) for x in range(a) for y in range(c)]
    return N

def hnfs(N):
    for n in range(3,N+1):
        for a in range(2,n+1):
            if n%a:continue
            c=n//a
            for b in range(a):
                norm=norm_hnf(a,b,c)
                if len({norm(v) for v in P})==3:yield a,b,c

def orbit(a,b,c):
    norm=norm_hnf(a,b,c);n=a*c;out=set()
    for p,q,r in permutations(P):
        u=sub(q,p);v=sub(r,p)
        def h(x,y):return norm((x*u[0]+y*v[0],x*u[1]+y*v[1]))
        d=1
        while h(d,0)!=Z:d+=1
        assert n%d==0
        e=n//d;bb=next(i for i in range(d) if h(i,e)==Z)
        out.add((d,bb,e))
    return out

def packing(N,B):
    covered=0
    for v,row in enumerate(N):
        if B>>v&1:
            if row&B!=1<<v:return False
            covered|=row
    return covered==(1<<len(N))-1

def literal_sizes(N):
    # Used for every quotient of order <=19; all subsets containing 0.
    avail=((1<<len(N))-1)^N[0];S=avail;out=set()
    while True:
        B=S|1
        if packing(N,B):out.add(B.bit_count())
        if not S:break
        S=(S-1)&avail
    assert out
    return out

def witnesses(N):
    # Bron-Kerbosch in the complement graph, only to find two literal witnesses.
    n=len(N);F=(1<<n)-1;C=[F^v for v in N];out={}
    def rec(R,P,X):
        if not (P|X):
            assert packing(N,R);out[R.bit_count()]=R
            return len(out)>1
        U=P|X;u=max((i for i in range(n) if U>>i&1),key=lambda j:(P&C[j]).bit_count())
        V=P&~C[u]
        while V:
            v=V&-V;j=v.bit_length()-1
            if rec(R|v,P&C[j],X&C[j]):return True
            V^=v;P^=v;X|=v
        return False
    rec(1,C[0],0)
    assert len(out)>1
    return set(out)

EXPECTED={
    (3,1,1):1,(2,0,2):1,(2,1,2):1,(5,1,1):1,
    (2,0,3):1,(3,2,2):2,(7,1,1):2,(7,2,1):1,
    (2,0,4):2,(2,1,4):2,(4,1,2):2,(4,3,2):2,
    (3,0,3):3,(3,1,3):2,(2,0,5):2,(5,1,2):2,
    (11,1,1):3,(11,2,1):2,(13,3,1):3,(2,0,7):3,
    (5,3,3):3,(4,2,4):4,(19,7,1):4,
}
CYCLIC_WEIGHTS={3:2,4:6,5:12,6:18,7:30,8:36,9:36,10:48,11:90,13:24,14:36,15:48,19:36}

def verify_classification(bound):
    seen=set();good={};raw=0;counts=Counter();weights=Counter();noncyclic=Counter()
    for abc in hnfs(bound):
        raw+=1;orb=orbit(*abc);rep=min(orb)
        if rep in seen:continue
        seen.add(rep);a,b,c=rep;n=a*c;N=graph(*rep)
        sizes=literal_sizes(N) if n<=19 else witnesses(N)
        if len(sizes)==1:
            k=next(iter(sizes));good[rep]=k;counts[n]+=1
            d=gcd(a,b,c);e=n//d
            if d==1:weights[e]+=len(orb)*sum(gcd(i,e)==1 for i in range(e))
            else:noncyclic[(d,e)]+=len(orb)
            print('stable',rep,'order',n,'index',k,'orbit',len(orb))
    assert (raw,len(seen),len(good))==(1356,289,23)
    assert good==EXPECTED
    assert dict(weights)==CYCLIC_WEIGHTS and sum(weights.values())==422
    assert dict(noncyclic)=={(2,2):1,(2,4):3,(2,8):3,(3,3):1}
    print('lattice classification:',raw,'HNF kernels,',len(seen),'orbits,',len(good),'stable')
    print('cyclic weights',dict(sorted(weights.items())))
    print('ALL PASS')

if __name__=='__main__':verify_classification(verify_order_bound())
