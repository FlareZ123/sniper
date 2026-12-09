from fractions import Fraction
from itertools import combinations
from math import prod
# multiplicity, ratio numerator/denominator, order, root, edge mask
GADGETS = [
 (16,8,7,1,0,0),
 (1,265,264,5,4,669),
 (1,369,368,6,0,29481),
 (2,1817,1860,6,5,1752),
 (1,2115,2116,8,5,253217320),
 (1,2523,2516,7,2,363113),
 (1,10659,10664,10,9,7721322955851),
 (1,11339,11346,8,5,69572264),
 (3,12865,12864,7,3,978680),
 (1,13115,13114,9,7,27253359578),
 (4,17836,17835,10,6,5002198179474),
 (1,90241,89981,8,5,152553937),
 (1,521478,532181,10,5,3325650143233),
 (2,552147,552448,10,4,22028526839680),
 (1,643468,643473,11,8,1804999419286406),
]

def edge_list(n, mask):
    pairs=list(combinations(range(n),2))
    assert 0<=mask<1<<len(pairs)
    return [edge for j,edge in enumerate(pairs) if mask>>j&1]

def states(n,r,edges,x):
    V=set(range(n)); N=[{v} for v in range(n)]
    assert 0<=r<n and len(edges)==len(set(edges))
    for i,j in edges:
        assert 0<=i<j<n
        N[i].add(j);N[j].add(i)
    reach={r}
    while True:
        nxt=set.union(*(N[v] for v in reach))
        if nxt==reach:break
        reach=nxt
    assert reach==V
    A=B=C=0
    for s in range(n+1):
        for S in combinations(range(n),s):
            cover=set().union(*(N[v] for v in S))
            if cover==V:
                if r in S:A+=x**s
                else:B+=x**s
            elif cover==V-{r}:C+=x**s
    return A,B,C

if __name__=='__main__':
    x=-8; ds=[];ts=[];bs=[];order=1;edges=[]
    for m,a,b,n,r,mask in GADGETS:
        E=edge_list(n,mask); A,B,C=states(n,r,E,x);D=A+B;T=D+C
        assert T!=0 and Fraction(D,T)==Fraction(a,b)
        ds += [D]*m; ts += [T]*m; bs += [B]*m
        for _ in range(m):
            edges += [(order+i,order+j) for i,j in E]+[(0,order+r)]
            order+=n
        print(m,n,r,mask,A,B,C,Fraction(D,T))
    assert len(edges)==len(set(edges)) and all(0<=i<j<order for i,j in edges)
    N=[set() for _ in range(order)]
    for i,j in edges:N[i].add(j);N[j].add(i)
    seen={0};todo=[0]
    while todo:
        for j in N[todo.pop()]-seen:seen.add(j);todo.append(j)
    assert len(seen)==order
    ratio=Fraction(prod(ds),prod(ts));value=x*prod(ts)+prod(ds)-prod(bs)
    print('order',order,'edges',len(edges),'ratio',ratio,'D(G,-8)',value)
    assert order==192 and ratio==8 and value==0
