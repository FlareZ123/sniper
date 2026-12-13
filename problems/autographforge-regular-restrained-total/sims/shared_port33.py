"""Exact local/assembly checker for Agent33's shared-port cycle theorem.
No external dependencies. Run python3 shared_port33.py.
The arbitrary-t mathematical argument is in shared-port-cycle-agent33.md.
"""
from itertools import product

N = (29,170,101,75,209,166,92,178)
A, B, X, Y = (13,208,2,32)

def pc(x): return x.bit_count()

def cost(f): return (f & 1 != 0) + (f & 2 != 0) + (f & 12 != 0)

def demand(f): return sum(m for j,m in enumerate((A,B,X,Y)) if f>>j&1)

def cover(s):
    z=0
    for v,n in enumerate(N):
        if s>>v&1: z |= n
    return z

def local_table():
    assert all(n>>v&1 and pc(n)==4 for v,n in enumerate(N))
    assert all((N[i]>>j&1)==(N[j]>>i&1) for i in range(8) for j in range(8))
    table=[]
    for f in range(16):
        d=demand(f)
        opts=[pc(s) for s in range(256) if cover(s)&d==d]
        table.append(min(opts))
        assert table[-1]>=cost(f)
    return table

def touched(p): return sum(bool(p>>j&1 or p>>((j+1)%4)&1) for j in range(4))

def local_rows(table):
    for mask in range(1<<12):
        p=mask&15
        whole=mask>>4
        b=0
        for j in range(4):
            flags=(whole>>(2*j)&3) | ((p>>j&1)<<2) | ((p>>((j+1)%4)&1)<<3)
            b+=table[flags]
        assert b>=pc(mask)+(0<p<15)
    for p in range(16):
        assert touched(p)>=pc(p)+(0<p<15)

def graph(t):
    assert t>=1
    g=[set() for _ in range(45*t)]
    def add(x,y):
        assert x!=y and y not in g[x]
        g[x].add(y);g[y].add(x)
    def c(i): return 45*i
    def p(i,j): return 45*i+1+j
    def h(i,j,k): return 45*i+5+2*j+k
    def b(i,j,v): return 45*i+13+8*j+v
    hubs=set(); centers=set()
    for i in range(t):
        centers.add(c(i))
        for j in range(4):
            hubs.update((p(i,j),h(i,j,0),h(i,j,1)))
            add(c(i),p(i,j))
            add(h(i,j,0),h(i,j,1))
            for v in range(8):
                for w in range(v+1,8):
                    if N[v]>>w&1: add(b(i,j,v),b(i,j,w))
                label = h(i,j,0) if A>>v&1 else h(i,j,1) if B>>v&1 else p(i,j) if v==1 else p(i,(j+1)%4)
                add(b(i,j,v),label)
        add(p(i,0),p((i+1)%t,1))
        add(p(i,2),p(i,3))
    assert all(len(n)==4 for n in g)
    seen={0}; stack=[0]
    while stack:
        v=stack.pop()
        for u in g[v]-seen: seen.add(u);stack.append(u)
    assert len(seen)==45*t
    assert len(hubs)==12*t and all(n&hubs for n in g)
    r=hubs|centers
    assert len(r)==13*t and all((g[v]&r) and (g[v]-r) for v in range(len(g)) if v not in r)
    # Near-efficient TDS: only each center has four D-neighbors.
    assert all(len(g[v]&hubs)==(4 if v in centers else 1) for v in range(len(g)))
    return g,hubs,centers

if __name__=='__main__':
    table=local_table()
    local_rows(table)
    for t in range(1,101): graph(t)
    print('PASS 4096 literal local subset/demand pairs; 4096 row masks; 16 cycle masks; 100 assemblies')
    print('local exact minima:',table)
