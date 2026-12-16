"""Sparse reversible f-critical encoding of monotone circuits, exact finite checks."""
from itertools import product, combinations
import random

def build(r, gates, eps_den=2):
    q = r + len(gates)
    out = q - 1
    wires = [(u, v) for v, (_, pred) in enumerate(gates, r) for u in pred]
    fan = [0] * q
    for u, v in wires:
        fan[u] += 1
    fan[out] += 1
    W = [d + 1 for d in fan]
    A = W[:r] + [W[v] * (len(pred) - t) + fan[v] + 1 for v, (t, pred) in enumerate(gates, r)]
    wire_sizes = [4 * W[v] + 1 for u, v in wires]
    B = 4 + sum(A) + sum(wire_sizes) + sum(W[:r])
    C = q + sum(wire_sizes) + 1
    L = max(4 * max(W[:r]) + 4, eps_den * (B + C))
    G = [set() for _ in range(q)]
    f = A[:]
    color = [1] * q
    forced = []
    def add(threshold, parity):
        i = len(G)
        G.append(set()); f.append(threshold); color.append(parity)
        return i
    def edge(u,v):
        assert u != v and v not in G[u] and color[u] != color[v]
        G[u].add(v); G[v].add(u)
    def leaf(u):
        v = add(2, 1-color[u]); edge(u,v); forced.append(v)
    def path(length):
        P = [add(1, i % 2) for i in range(length)]
        for u,v in zip(P,P[1:]): edge(u,v)
        return P
    anchors = [add(0, 1-i%2) for i in range(4)]
    forced.extend(anchors)
    for i in range(q):
        for _ in range(A[i]): leaf(i)
    wire_paths = []
    for (u,v), size in zip(wires,wire_sizes):
        P = path(size); wire_paths.append(P)
        edge(u,P[0])
        for j in range(1,W[v]+1): edge(v,P[4*j])
        for x in P: leaf(x)
    input_paths = []
    for i in range(r):
        P = path(L); input_paths.append(P)
        for j,x in enumerate(P):
            if j%4 == 0 and j//4 < W[i]: edge(i,x); leaf(x)
            else: edge(anchors[j%4],x)
    demand = add(1,0); edge(out,demand)
    for a in anchors: f[a] = len(G[a])+1
    assert len(forced)==B and len(G)==B+C+r*L
    residual = [set(N) for N in G]
    alive = set(range(len(G)))
    def remove(v):
        assert len(residual[v]) <= 2
        for u in residual[v]: residual[u].remove(v)
        alive.remove(v)
    for v in range(len(G)):
        if len(G[v]) == 1: remove(v)
    for P in wire_paths+input_paths:
        for v in P:
            if v in alive: remove(v)
    assert all(not residual[v] for v in alive)
    seen=set()
    for N in G:
        for a,b in combinations(sorted(N),2):
            assert (a,b) not in seen; seen.add((a,b))
    visited={0}; stack=[0]
    while stack:
        for v in G[stack.pop()]:
            if v not in visited: visited.add(v); stack.append(v)
    assert len(visited)==len(G)
    return G,f,forced,wire_paths,input_paths,demand,wires,B,C,L

def value(bits,gates):
    x=list(bits)
    for t,pred in gates: x.append(sum(x[u] for u in pred)>=t)
    return bool(x[-1])

def peel(G,f,A):
    T=set(A)
    for _ in G:
        T={v for v in T if sum(u in T for u in G[v])>=len(G[v])+1-f[v]}
    return T if all(v in T or sum(u in T for u in G[v])>=f[v] for v in range(len(G))) else None

def check(r,gates):
    G,f,forced,wp,ip,demand,wires,B,C,L=build(r,gates)
    q=r+len(gates)
    masks=[sum(1<<u for u in N) for N in G]
    fixed=sum(1<<u for u in forced)
    modules=[[u] for u in range(q)]+wp+ip+[[demand]]
    mod_masks=[sum(1<<u for u in P) for P in modules]
    order=list(range(q))+[demand]+[P[0] for P in wp+ip]+list(range(q,len(G)))
    counts=0; valid=0; opt=len(G)+1
    for state in range(1<<len(modules)):
        S=fixed
        for j,m in enumerate(mod_masks):
            if state>>j&1:S|=m
        ok=True
        for v in order:
            p=(S&masks[v]).bit_count()
            if p < (len(G[v])+1-f[v] if S>>v&1 else f[v]):
                ok=False;break
        counts+=1
        if not ok:continue
        valid+=1
        x=[bool(S>>i&1) for i in range(r)]
        assert value(x,gates)
        assert all(x[i]==bool(S>>ip[i][0]&1) for i in range(r))
        opt=min(opt,S.bit_count())
    tau=min(sum(bits) for bits in product([0,1],repeat=r) if value(bits,gates))
    assert B+L*tau <= opt <= B+L*tau+C
    assert (opt-B)//L==tau
    for bits in product([0,1],repeat=r):
        if not value(bits,gates):continue
        x=list(bits)
        for t,pred in gates:x.append(sum(x[u] for u in pred)>=t)
        S=set(forced)|{i for i in range(q) if x[i]}
        S.update(v for i,P in enumerate(ip) if x[i] for v in P)
        for j,(u,v) in enumerate(wires):
            if x[u] and x[v]:S.update(wp[j])
        assert peel(G,f,S)==S
    return counts,valid,len(G)

def check_peeling():
    rng=random.Random(9); cases=0
    for n in range(1,9):
        for _ in range(30):
            G=[set() for _ in range(n)]
            for i in range(n):
                for j in range(i):
                    if rng.random()<0.45:G[i].add(j);G[j].add(i)
            f=[rng.randint(1,len(N)+1) for N in G]
            feasible=[]
            for mask in range(1<<n):
                S={i for i in range(n) if mask>>i&1}
                if all(sum(u in S for u in G[v])>=(len(G[v])+1-f[v] if v in S else f[v]) for v in range(n)):
                    feasible.append(S)
            for mask in range(1<<n):
                A={i for i in range(n) if mask>>i&1}
                T=peel(G,f,A)
                contained=[S for S in feasible if S<=A]
                assert (T is not None)==bool(contained)
                if T is not None:assert T==set().union(*contained)
                cases+=1
    return cases

if __name__=='__main__':
    circuits=[(1,[]),(1,[(1,(0,))])]
    for t in (1,2):circuits.append((2,[(t,(0,1))]))
    for a,b in product([1,2],repeat=2):
        circuits.append((3,[(a,(0,1)),(b,(2,3))]))
        circuits.append((2,[(a,(0,1)),(b,(0,2))]))
        circuits.append((2,[(a,(0,1)),(b,(1,2))]))
    for a,b,c in product([1,2],repeat=3):circuits.append((2,[(a,(0,1)),(b,(0,2)),(c,(2,3))]))
    nc=nv=0;maxn=0
    for r,g in circuits:
        a,b,n=check(r,g);nc+=a;nv+=b;maxn=max(maxn,n)
    print('circuits, canonical states, critical states, largest graph:',len(circuits),nc,nv,maxn)
    print('peeling allowed-set tests:',check_peeling())
