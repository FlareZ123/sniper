"""Literal diagnostic of bipartite subcubic ZTD separation (A54)."""
from itertools import combinations

EDGES = [(0,5),(0,7),(1,6),(1,7),(1,8),(2,6),(2,8),(2,9),
         (3,5),(3,6),(3,8),(4,7),(4,9)]
E = [{0,3,5},{1},{2,4,7,9},{0,3,5},{2,4,7,9},{5},{6},
     {2,4,7,9},{8},{2,4,7,9}]
ROWS = ["2332202222","3333222222","2223022220","2332202222",
        "2223022220","2332223332","3222223332","2223022220",
        "3222223332","2223022220"]
ACTIVATE = [(5,3),(5,5),(0,7),(4,9),(4,4),(7,1),(6,2),(6,6),(1,8)]
PAIR = [(6,3),(5,0),(5,5),(6,6),(3,8),(1,7),(0,10),(2,9),(4,4)]

def bits(xs): return sum(1 << x for x in set(xs))
def adj(n, edges):
    a = [0]*n
    for u,v in edges:
        assert u!=v
        a[u] |= 1<<v; a[v] |= 1<<u
    return a
def allwhite(a): return (1<<len(a))-1
def closure(a,S):
    w = allwhite(a)^S
    while True:
        d=0
        for i,row in enumerate(a):
            m=row&w
            if m.bit_count()==1: d|=m
            elif not m and w>>i&1: d|=1<<i
        if not d: return w
        w &= ~d
def replay(a,S,moves):
    w=allwhite(a)^S
    for i,j in moves:
        assert w>>j&1
        assert (a[i]&w)==(0 if i==j else 1<<j)
        w ^= 1<<j
    return w
def conn(a,w):
    if not w:return False
    r=w&-w
    while True:
        t=r
        for i,row in enumerate(a):
            if r>>i&1:t|=row&w
        if t==r:return r==w
        r=t
def fort(a,w):
    return bool(w) and all((c:=(row&w).bit_count())!=1 and
        (c or not (w>>i&1)) for i,row in enumerate(a))
def bipartite(a):
    colors={0:0};stack=[0]
    while stack:
        i=stack.pop()
        for j in range(len(a)):
            if a[i]>>j&1:
                if j in colors:
                    if colors[j]==colors[i]:return False
                else:colors[j]=1-colors[i];stack.append(j)
    return len(colors)==len(a)
def build(r, base=False):
    m=2 if base else 4
    edges=[];blocks=[];targets=[];pairs=[];N=0
    for i in range(r):
        b=N;N+=12*m
        T=[b+j for j in range(m)];W=[b+m+j for j in range(m)]
        blocks.append(list(range(b,N)));targets.append(T)
        for j in range(m):
            edges.extend([(T[j],W[j]),(T[(j+1)%m],W[j])])
            g=b+2*m+10*j
            edges.extend((g+u,g+v) for u,v in EDGES);edges.append((T[j],g))
        pairs.append((b+2*m+1,b+2*m+2))
    if not base:
        C=list(range(N,N+r));N+=r
        B=list(range(N,N+r));N+=r
        for i in range(r):
            edges.extend([(C[i],blocks[i][4]),(C[i],blocks[i][6]),(B[i],C[i])])
        for i in range(r-1):
            d,l=N,N+1;N+=2
            edges.extend([(B[i],d),(B[i+1],d),(d,l)])
    return adj(N,edges),blocks,targets,pairs
def check(r,base=False):
    a,B,T,P=build(r,base);m=2 if base else 4
    assert len(a)==(24 if base else 52*r-2)
    assert max(x.bit_count() for x in a)==3
    assert conn(a,allwhite(a)) and bipartite(a)
    nf=0
    for block,t in zip(B,T):
        w=bits(block);assert fort(a,w);nf+=1
        for s in set(block)-set(t):
            f=w^(1<<s)
            if not base and s in [block[4],block[6]]:
                f=w^bits([block[4],block[6]])
            elif s>=block[2*m]:
                g=block[2*m]+10*((s-block[2*m])//10)
                f=w^bits(g+v for v in E[s-g])
            assert fort(a,f) and not f>>s&1;nf+=1
        for s in t:assert not conn(a,allwhite(a)^(1<<s))
    U=bits(t[0] for t in T);C=bits(s for p in P for s in p)
    assert not closure(a,U) and not closure(a,C)
    assert conn(a,allwhite(a)^C)
    if base:
        for s in range(len(a)):
            assert (closure(a,1<<s)==0)==(s in T[0])
    return nf
def main():
    a=adj(11,EDGES+[(0,10)])
    for s in range(10):
        w=allwhite(a)^bits(E[s]);assert s in E[s]
        counts=[(row&w).bit_count() for row in a[:10]]
        assert ''.join(map(str,counts))==ROWS[s]
        assert all(c!=1 and (c or not w>>i&1) for i,c in enumerate(counts))
    assert replay(a,bits([0,10]),ACTIVATE)==0
    assert replay(a,bits([1,2]),PAIR)==0
    assert conn(a,allwhite(a)^bits([1,2]))
    base=check(1,True)
    total=sum(check(r) for r in range(1,21))
    assert total==9450
    print(f"PASS local table and two schedules; base {base} forts; "
          f"{total} family forts and 40 family closures, r=1..20")
if __name__=="__main__":main()
