#!/usr/bin/env python3
"""Direct three-layer cap for the symmetric carry 2h=d mod m; no search."""


def construct(m,d):
    assert m>=7 and m%2==1 and d>=3 and d%2==1
    k=(m-1)//2; t=d//4
    if d%4==1:
        J={0,*range(2,2*t+1,2)}
        E=set(range(d))-set(range(2*t+2,d-1,2))
        omitted_B={0,2}; omitted_D=set(range(3,2*t+1))
    else:
        J={0,*range(3,2*t+2,2)}
        E=set(range(d))-set(range(2*t+3,d-1,2))
        omitted_B={0}; omitted_D=set(range(2*t+2,d-1))
    vertices={(x,j)for x in range(m)for j in range(d)}
    adj={v:[]for v in vertices}
    def edge(v,w):
        assert v!=w and w not in adj[v]
        assert ((v[0]+w[0])%m,(v[1]+w[1])%d) in {(1,0),(m-1,0),(0,1)}
        adj[v].append(w);adj[w].append(v)
    def V(i,sgn,j):return (sgn*i%m,j%d)
    for j in range(d):
        for sgn in (1,-1):edge((0,j),V(1,sgn,-j))
    for i in range(1,k):
        use=J if i==k-2 else E if i==k-1 else set()
        for j in use:edge(V(i,1,j),V(i,-1,1-j))
        for j in range(d):
            for sgn in (1,-1):
                v=V(i,sgn,j)
                assert 1<=len(adj[v])<=2
                if len(adj[v])==1:edge(v,V(i+1,-sgn,-j))
    for j in set(range(d))-omitted_B:edge(V(k,1,j),V(k,-1,1-j))
    # The outer alternating path D-edge at step j has sign (-1)^j.
    for j in set(range(1,d))-omitted_D:
        sgn=1 if j%2==0 else -1
        edge(V(k,sgn,j),V(k,sgn,-j))
    start,end=V(k,1,0),V(k,-1,0)
    assert all(len(adj[v])==(1 if v in (start,end) else 2)for v in vertices)
    p=[start]; seen={start};prev=None
    while p[-1]!=end:
        v=next(w for w in adj[p[-1]]if w!=prev)
        assert v not in seen;seen.add(v);prev=p[-1];p.append(v)
    assert seen==vertices,(m,d,len(seen))
    return p


def small_exception():
    # Original coordinates i*a+j*b, m=5,d=3,h=4.
    p=[(0,0),(1,0),(4,1),(3,2),(3,1),(2,0),(4,0),(1,1),(0,2),(1,2),(0,1),(2,2),(4,2),(2,1),(3,0)]
    assert len(set(p))==15 and p[0]==(0,0)and p[-1]==(3,0)
    for (x,j),(y,k) in zip(p,p[1:]):
        c,r=divmod(j+k,3)
        assert ((x+y+4*c)%5,r)in {(0,0),(1,0),(0,1)}


def main():
    count=vertices=0
    for m in range(7,62,2):
        for d in range(3,82,2):
            p=construct(m,d);count+=1;vertices+=len(p)
    for m,d in [(1001,3),(7,1001),(101,501),(501,101),(1001,101)]:
        p=construct(m,d);count+=1;vertices+=len(p)
    small_exception()
    print(f'PASS {count} direct centered constructions, {vertices:,} vertices, and m=5,d=3 exception')

if __name__=='__main__':main()
