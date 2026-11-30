#!/usr/bin/env python3
"""Independent exact bipartite marked-branch certificates; standard library only."""
from fractions import Fraction
from pathlib import Path
import json
import sys

def branch(n,p,cols,mark):
    if n==1:
        assert p==0 and not cols and mark==1
        return []
    assert 0<p<n and len(cols)==n-p and all(0<c<1<<p for c in cols)
    edges=[(i,p+j) for j,c in enumerate(cols) for i in range(p) if c>>i&1]
    assert 0<mark<(1<<n) and (mark<(1<<p) or mark&((1<<p)-1)==0)
    adj=[set() for _ in range(n)]
    for i,j in edges:adj[i].add(j);adj[j].add(i)
    reached={0};todo=[0]
    while todo:
        i=todo.pop()
        for j in adj[i]-reached:reached.add(j);todo.append(j)
    assert len(reached)==n
    return edges

def eval_branch(n,p,cols,mark,x):
    edges=branch(n,p,cols,mark)
    nb=[{i} for i in range(n)]
    for i,j in edges:nb[i].add(j);nb[j].add(i)
    allv=set(range(n));required=allv-{i for i in allv if mark>>i&1}
    D=T=0
    for mask in range(1<<n):
        selected=[i for i in allv if mask>>i&1]
        cover=set().union(*(nb[i] for i in selected))
        w=x**len(selected)
        if required<=cover:T+=w
        if cover==allv:D+=w
    return D,T

def verify(data,write_graph=None):
    m=data['m'];assert m>=4 and m%2==0
    x=-m;Dprod=Tprod=1;order=2;edge_count=1;types=0
    edges=[(0,1)]
    for k,ratio,(n,p,cols,mark,d,t) in data['cert']:
        assert k>0 and isinstance(k,int)
        assert (d,t)==eval_branch(n,p,cols,mark,x) and d!=0 and t!=0
        assert Fraction(d,t)==Fraction(ratio)
        E=branch(n,p,cols,mark)
        for _ in range(k):
            edges.extend((order+i,order+j) for i,j in E)
            edges.extend((0,order+i) for i in range(n) if mark>>i&1)
            order+=n
        edge_count+=k*(len(E)+mark.bit_count())
        Dprod*=d**k;Tprod*=t**k;types+=1
    assert order==data['cost']+2 and len(edges)==edge_count
    assert Dprod==(m-1)*Tprod and x*((1+x)*Tprod+Dprod)==0
    adj=[[] for _ in range(order)]
    for i,j in edges:
        assert i!=j and j not in adj[i]
        adj[i].append(j);adj[j].append(i)
    colour={0:0};todo=[0]
    while todo:
        i=todo.pop()
        for j in adj[i]:
            if j in colour:assert colour[i]!=colour[j]
            else:colour[j]=1-colour[i];todo.append(j)
    assert len(colour)==order
    if write_graph is not None:
        with open(write_graph,'w') as f:
            print(order,len(edges),file=f)
            for i,j in edges:print(i,j,file=f)
    print(f'x={x}, n={order}, e={edge_count}, types={types}, product={Fraction(Dprod,Tprod)}, max_degree={max(map(len,adj))}: PASS')

if __name__=='__main__':
    source=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('bipartite-integer-root-certificates-agent20.json')
    data=json.loads(source.read_text())
    for d in data if isinstance(data,list) else [data]:
        verify(d,(sys.argv[2] if len(sys.argv)>2 else None))
