"""Finite independent checks of the all-orders Q9.2 proof (not a proof)."""
from itertools import combinations
from math import comb
import sys

def graph(n, t):
    adj = [set() for _ in range(2*n)]
    def add(a,b):
        adj[a].add(b); adj[b].add(a)
    for i in range(n):
        add(2*i,2*i+1)
        for r in range(2):
            add(2*i+r,2*((i+1)%n)+(r^(t if i==n-1 else 0)))
    return adj

def disconnect(adj, cut):
    reached=set(cut); v=next(x for x in range(len(adj)) if x not in reached)
    reached.add(v); todo=[v]
    while todo:
        for w in adj[todo.pop()]-reached:
            reached.add(w); todo.append(w)
    return len(reached)<len(adj)

def rank2(cols):
    piv={}
    for c in cols:
        while c:
            i=c.bit_length()-1
            if i in piv: c^=piv[i]
            else: piv[i]=c; break
    return len(piv)

def check(n,t):
    G=graph(n,t); V=set(range(2*n)); N=2*n
    R={frozenset((2*i,2*i+1)) for i in range(n)}
    P={frozenset((u,v^1)) for u,ns in enumerate(G) for v in ns if u//2!=v//2}
    H=P|R
    paths={frozenset(G[v]) for v in V}
    assert {frozenset(T) for T in combinations(V,3) if disconnect(G,T)}==paths
    A={frozenset(G[v]|{w}) for v in V for w in V-G[v]-{v}}
    B=set()
    for e,f in combinations(H,2):
        if e&f: continue
        ci={v//2 for v in e}; cj={v//2 for v in f}
        if e in R and f in R:
            i=next(iter(ci));j=next(iter(cj))
            if (i-j)%n in (1,n-1): continue
        elif e in P and f in P and ci&cj: continue
        B.add(e|f)
    Fs={frozenset(T) for T in combinations(V,4) if disconnect(G,T)}
    assert Fs==A|B
    F=[tuple(sorted(T)) for T in Fs]
    T={u for f in F for u in combinations(f,3)}
    E={u for f in F for u in combinations(f,2)}
    bip=(n+t)%2==0
    delta=10 if bip and n==5 else 4 if bip and n==6 else 0
    assert len(A)==4*n*n-10*n and len(B)==(9*n*n-23*n)//2 and len(A&B)==6*n
    assert (len(E),len(T),len(F))==(comb(N,2),10*n*(n-3)+delta,n*(17*n-55)//2)
    ei={e:i for i,e in enumerate(E)};ti={f:i for i,f in enumerate(T)}
    r2=rank2(sum(1<<ei[e] for e in combinations(f,2)) for f in T)
    r3=rank2(sum(1<<ti[e] for e in combinations(f,3)) for f in F)
    b1=len(E)-N+1-r2;b2=len(T)-r2-r3;b3=len(F)-r3
    assert (b1,b2,b3)==(0,int(bip),comb(n,2)+1+int(bip)-delta)
    if bip:
        def color(v): return (v%2)^(v//2%2)
        def g(i,j): return 0 if i==j else 2*((j-i)%n)-n
        def z(f):
            order=sorted(range(3),key=lambda k:color(f[k]))
            sign=(-1)**sum(order[i]>order[j] for i in range(3) for j in range(i+1,3))
            a,b,c=[f[k] for k in order]
            return sign*(g(b//2,c//2)-g(a//2,c//2)) if [color(v) for v in (a,b,c)]==[0,0,1] else 0
        assert all(sum((-1)**i*z(f[:i]+f[i+1:]) for i in range(4))==0 for f in F)
        a=lambda i:2*(i%n)+(i%n)%2
        b=lambda i:a(i)^1
        tetra=(a(0),a(1),b(1),b(2))
        assert sum((-1)**i*z(tetra[:i]+tetra[i+1:]) for i in range(4))==-n
    print(n,t,len(E),len(T),len(F),b1,b2,b3)

if __name__=='__main__':
    for n in range(5,int(sys.argv[1])+1 if len(sys.argv)>1 else 15):
        for t in (0,1): check(n,t)
