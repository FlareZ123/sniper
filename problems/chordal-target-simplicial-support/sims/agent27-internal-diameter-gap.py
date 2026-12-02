"""Exact arithmetic and graph certificates; Python 3.10+, standard library only."""
from collections import deque
from fractions import Fraction as F
from itertools import combinations

def cert(m,n):
    r=n.bit_length()-1
    delta=F(12*(m-2),7*(m*m-8))
    a=F(12*m,7*(m*m-8)); b=F(9*(m*m-16),7*(m*m-8)*(n-1)); g=1+delta-a-b
    rows=[(F(2,m),1,1),(F(1,m),1,2),(F(m,n),1,F(2,n)),(F(2*m,n),1,F(1,n)),(F(m,4),F(1,4),F(n,4))]
    if r%2==0: rows.append((F(m,2*n),1,F(1,2)))
    assert min(a,b,g)>=0
    dots=[a*x+g*y+b*z for x,y,z in rows]
    assert min(dots)>=1 and dots[0]==dots[4]==1
    assert delta>F(3,2*m+1) and delta>F(1,m) and delta<F(2,m+2)

def graph():
    G={v:set() for v in ('x','v','vp','u')}
    for a,b in combinations(G,2): G[a].add(b); G[b].add(a)
    order=list(G)
    for v,N in [('y',['x','v','vp']),('t',['y','v','vp']),('yp',['v','vp','u']),('z',['vp','yp']),('w1',['yp','z']),('s',['w1','z']),('c',['v','yp']),('b',['v','c']),('w2',['c','yp'])]:
        add(G,v,N);order.append(v)
    return G,order

def add(G,v,N):
    assert v not in G and all(b in G[a] for a,b in combinations(N,2))
    G[v]=set(N)
    for a in N: G[a].add(v)

def bfs(G,s):
    d={s:0}; q=deque([s])
    while q:
        v=q.popleft()
        for w in G[v]-d.keys():d[w]=d[v]+1;q.append(w)
    assert len(d)==len(G)
    return d

def check_family(h,G,order,s,w):
    p=h-1;m=2**p
    D={v:bfs(G,v) for v in G}
    assert max(max(d.values()) for d in D.values())==h and max(D['x'].values())==p
    simp={v for v,N in G.items() if all(b in G[a] for a,b in combinations(N,2))}
    assert simp=={s,'t','b','w2'}
    assert {frozenset((a,b)) for a,b in combinations(simp,2) if D[a][b]==h}=={frozenset((s,'b'))}
    rank={v:i for i,v in enumerate(order)}
    assert all(all(b in G[a] for a,b in combinations([a for a in G[v] if rank[a]<rank[v]],2)) for v in G)
    H={s};q=deque([s])
    while q:
        v=q.popleft()
        for a in G[v]-H:
            if D['x'][a]>=2:H.add(a);q.append(a)
    assert 'b' in H and 't' not in H
    assert [D['x'][v] for v in ['t',w,'w2']]==[2,p,3]
    weights={'t':4*(m-2),w:7*(m-4),'w2':3*(m-2)}
    W=lambda v:sum(a*2**D[v][z] for z,a in weights.items())
    Q=7*(m*m-8)
    assert W(s)==W('t')==W('b')==Q and W('w2')<Q
    assert F(W('x'),Q)==1+F(12*(m-2),Q)

if __name__=='__main__':
    count=0
    for p in range(3,100):
        for r in range(2,p+1):cert(2**p,2**r);count+=1
    G,order=graph();s,w='s','w1'
    for h in range(4,51):
        check_family(h,G,order,s,w)
        wp,sp='w1_'+str(h+1),'s_'+str(h+1)
        add(G,wp,[w,s]);order.append(wp)
        add(G,sp,[s,wp]);order.append(sp)
        s,w=sp,wp
    print(count,'exact coefficient regimes; 47 chordal witness graphs PASS')
