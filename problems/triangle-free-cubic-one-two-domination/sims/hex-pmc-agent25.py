"""Standard-library finite replay for opposite-paired hexagon theorem."""
from itertools import product
from collections import Counter
from random import Random

def local():
    kinds=Counter(); pairs=set()
    for bits in product(range(2),repeat=6):
        d=[(bits[i]!=bits[(i-1)%6])+(bits[i]!=bits[(i+1)%6]) for i in range(6)]
        if max(d)>1: continue
        required=[bits[i]^(1-d[i]) for i in range(6)]
        types=[]
        for i in (0,2,4):
            p=(bits[i],bits[(i+3)%6]);q=(required[i],required[(i+3)%6]);pairs.add((p,q))
            types.append(('C' if p[0]==p[1] else 'M')+('C' if q[0]==q[1] else 'M')+('S' if p==q else 'O' if all(a!=b for a,b in zip(p,q)) else 'X'))
        kinds[tuple(sorted(types))]+=1
    assert kinds==Counter({('CCO',)*3:2,('CCS','MCX','MCX'):12,('MMO','MMS','MMS'):6}),kinds
    assert all(not(p[0]!=p[1] and q[0]==q[1]) or (q,p) not in pairs for p,q in pairs)
    return kinds

def diamond():
    out=set();count=0
    for bits in product(range(2),repeat=6):
        aa,bb,c,d,x,y=bits
        N=[[c,d,x],[c,d,y],[aa,bb,d],[aa,bb,c]]
        if all(sum(z!=bits[i] for z in N[i])==2 for i in range(4)):
            out.add((x,y,aa,bb));count+=1
    assert out=={(x,y,y,x) for x,y in product(range(2),repeat=2)}
    return count

def adj(n,edges):
    G=[set() for _ in range(n)]
    for u,v in edges:G[u].add(v);G[v].add(u)
    return G

def edges(G):return [(u,v) for u in range(len(G)) for v in G[u] if u<v]

def find(G,target):
    for bits in product(range(2),repeat=len(G)):
        if bits[0]:continue
        if all(sum(bits[v]!=bits[u] for v in N)==target for u,N in enumerate(G)):return bits
    return None

def replace(G):
    n=len(G);u,v=edges(G)[0]
    return adj(n+4,[e for e in edges(G) if e!=(u,v)]+[(u,n),(v,n+1),(n,n+2),(n,n+3),(n+1,n+2),(n+1,n+3),(n+2,n+3)])

def hexagon(Q):
    E=[];idx={}
    for u,N in enumerate(Q):
        assert len(N)==3
        for i,v in enumerate(sorted(N)):idx[u,v]=2*i
        E.extend((6*u+i,6*u+(i+1)%6) for i in range(6))
    for u,v in edges(Q):
        i,j=idx[u,v],idx[v,u]
        E.append((6*u+i,6*v+(j+3)%6));E.append((6*u+(i+3)%6,6*v+j))
    G=adj(6*len(Q),E)
    assert all(len(N)==3 for N in G)
    assert all((u-v)%2 for u,v in E)
    return G,idx

def witness(Q,a):
    G,idx=hexagon(Q);b=[None]*len(G)
    for u,N in enumerate(Q):
        m,=[v for v in N if a[u]==a[v]]
        for v in N:
            i=idx[u,v];b[6*u+i]=a[u]^(v==m);b[6*u+(i+3)%6]=1-b[6*u+i]
    assert all(sum(b[v]!=b[u] for v in N)==1 for u,N in enumerate(G))
    assert sum(b)*2==len(G)

def checks(G):
    Q=replace(G);a=find(G,1);b=find(Q,2)
    assert (a is None)==(b is None)
    if b is not None:witness(Q,b)
    return a is not None

def main():
    print('Local six-cycle patterns:',dict(local()))
    print('Diamond feasible full patterns:',diamond())
    K33=adj(6,product(range(3),range(3,6)))
    cube=adj(8,((i,i^(1<<j)) for i in range(8) for j in range(3) if i<(i^(1<<j))))
    assert checks(K33)==False and checks(cube)==True
    rng=Random(25);yes=no=0
    for r in (3,4,5):
        for _ in range(40):
            while True:
                rows=[rng.sample(range(r),r) for _ in range(3)]
                if all(len({row[i] for row in rows})==3 for i in range(r)):break
            G=adj(2*r,((i,r+row[i]) for row in rows for i in range(r)))
            if checks(G):yes+=1
            else:no+=1
    print('Exact small reduction checks:',yes,no)

if __name__=='__main__':main()
