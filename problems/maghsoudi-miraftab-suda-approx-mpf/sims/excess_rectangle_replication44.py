#!/usr/bin/env python3
"""Literal integer checks for the rectangle-replication theorem.

No numerical approximation, Boolean matrix multiplication, SAT solver,
or presumed commutativity is used. Large-order parameter checks are
arithmetic checks; literal full-matrix cases are reported separately.
"""
import argparse
import itertools
import json
import random
from pathlib import Path


def graph(n, edges):
    result=[set() for _ in range(n)]
    for i,j in edges:
        assert 0<=i<n and 0<=j<n and i!=j
        result[i].add(j);result[j].add(i)
    return result


def graph_edges(G):
    return [(i,j)for i,row in enumerate(G)for j in sorted(row)if i<j]


def reachable(adjacency):
    if not adjacency:return True
    visited={0};todo=[0]
    while todo:
        i=todo.pop()
        row=adjacency[i]
        while row:
            bit=row&-row;row-=bit;j=bit.bit_length()-1
            if j not in visited:visited.add(j);todo.append(j)
    return len(visited)==len(adjacency)


def literal_check(H,K,Hin,Kin,p,label):
    assert p>=2
    Hin=set(Hin);Kin=set(Kin)
    assert Hin and Kin and len(Hin)<len(H) and len(Kin)<len(K)
    hcross=[(i,j)if i not in Hin else(j,i)for i,j in graph_edges(H)if(i in Hin)!=(j in Hin)]
    kcross=[(i,j)if i not in Kin else(j,i)for i,j in graph_edges(K)if(i in Kin)!=(j in Kin)]
    assert len(hcross)==len(kcross)==1
    ho,hi=hcross[0];ko,ki=kcross[0]
    points=list(itertools.product(range(len(H)),range(len(K))))
    vertices=[];images={}
    for h,q in points:
        copies=range(p)if h in Hin and q in Kin else(None,)
        images[h,q]=[]
        for z in copies:images[h,q].append(len(vertices));vertices.append((z,h,q))
    n=len(vertices);B=[0]*n;C=[0]*n;A=[0]*n
    def edge(M,i,j):
        assert i!=j
        M[i]|=1<<j;M[j]|=1<<i
    def lifted_edge(M,x,y):
        xx,yy=images[x],images[y]
        pairs=zip(xx,yy)if len(xx)>1 and len(yy)>1 else itertools.product(xx,yy)
        for i,j in pairs:edge(M,i,j)
    he=graph_edges(H);ke=graph_edges(K)
    # Red and blue factors follow their own coordinate-edge definitions.
    for h,t in he:
        for q in range(len(K)):lifted_edge(B,(h,q),(t,q))
    for q,z in ke:
        for h in range(len(H)):lifted_edge(C,(h,q),(h,z))
    # Build the target independently as the replicated direct product.
    base=[0]*len(points)
    point_index={x:i for i,x in enumerate(points)}
    for h,t in he:
        for q,z in ke:
            for x,y in (((h,q),(t,z)),((h,z),(t,q))):
                lifted_edge(A,x,y)
                edge(base,point_index[x],point_index[y])
    assert all(not(B[i]>>i&1) and not(C[i]>>i&1) and not(B[i]&C[i]) for i in range(n))
    u=images[ho,ki][0];v=images[hi,ko][0]
    errors=[]
    for i in range(n):
        for j in range(n):
            product=(B[i]&C[j]).bit_count()
            expected=(A[i]>>j)&1
            if product!=expected:errors.append((i,j,product,expected))
    assert errors==[(u,v,p,1)]
    degrees=[row.bit_count()for row in A]
    for i,(z,h,q)in enumerate(vertices):
        original=len(H[h])*len(K[q])
        expected=original if z is not None else original+(p-1)*len(H[h]&Hin)*len(K[q]&Kin)
        assert degrees[i]==expected
    a=sum(i in Hin and j in Hin for i,j in he)
    b=sum(i in Kin and j in Kin for i,j in ke)
    edges=sum(degrees)//2
    assert edges==2*len(he)*len(ke)+(p-1)*(2*a*b+2*a+2*b+1)
    assert n==len(H)*len(K)+(p-1)*len(Hin)*len(Kin)
    assert min(degrees)>=min(map(len,H))*min(map(len,K))
    connected=reachable(A)
    assert connected==reachable(base)
    assert edges%2==(p-1)%2
    return {"label":label,"H_order":len(H),"K_order":len(K),
            "inside_orders":[len(Hin),len(Kin)],"copies":p,
            "n":n,"edges":edges,"minimum_degree":min(degrees),
            "connected":connected,"ordered_entries":n*n,
            "sole_error_value":p,"distance_one_from_parity":p%2==0}


def bridged_cliques(outside,inside):
    assert outside>=1 and inside>=1
    n=outside+inside
    edges=list(itertools.combinations(range(outside),2))
    edges+=list(itertools.combinations(range(outside,n),2))
    edges.append((0,outside))
    return graph(n,edges),set(range(outside,n))


def icbrt(n):
    assert n>=0
    low=0;high=1<<((n.bit_length()+2)//3)
    while low+1<high:
        middle=(low+high)//2
        if middle**3<=n:low=middle
        else:high=middle
    assert low**3<=n<(low+1)**3
    return low


def parameters(n):
    assert n>=216
    r=icbrt(n)//2
    s=(n-6*r*r)//(5*r+2)
    N=n-(5*r+2)*s
    Ar=2*r+1;Br=3*r+1
    e=(-2*N)%Ar
    assert (N-Br*e)%Ar==0
    f=(N-Br*e)//Ar
    a,c=r+1,r;b,d=s+f,s+e
    assert r>=3 and s>=3 and e>=0 and f>=0 and N>=6*r*r
    assert a*b+a*d+c*b+2*c*d==n
    return {"n":n,"r":r,"s":s,"N":N,"e":e,"f":f,
            "H_out":a,"H_in":c,"K_out":b,"K_in":d,
            "degree_lower_bound":(r-1)*(s-1)}


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path)
    args=parser.parse_args();records=[]
    for r,p in ((3,2),(4,2),(5,2),(8,2),(12,2),(3,3),(4,4),(8,4)):
        H,Hin=bridged_cliques(r,r);K,Kin=bridged_cliques(r,r)
        result=literal_check(H,K,Hin,Kin,p,f'equal_cliques_r{r}_p{p}')
        assert result['n']==(p+3)*r*r and result['minimum_degree']==(r-1)**2
        records.append(result)
    for q,p in ((3,2),(4,8),(6,24)):
        H,Hin=bridged_cliques(1,q);K,Kin=bridged_cliques(1,q)
        result=literal_check(H,K,Hin,Kin,p,f'leaf_frame_q{q}_p{p}')
        assert result['n']==p*q*q+2*q+1 and result['minimum_degree']==min(p,(q-1)**2)
        records.append(result)
    arithmetic_orders=list(range(216,5001))+[10**j+d for j in (6,9,12,18)for d in (-1,0,1)]
    arithmetic=[parameters(n)for n in arithmetic_orders]
    for n in list(range(216,226))+[231,250,343,512,729,1000]:
        par=parameters(n)
        H,Hin=bridged_cliques(par['H_out'],par['H_in'])
        K,Kin=bridged_cliques(par['K_out'],par['K_in'])
        result=literal_check(H,K,Hin,Kin,2,f'all_order_{n}')
        assert result['n']==n and result['connected']
        assert result['minimum_degree']>=par['degree_lower_bound']
        records.append(result)
    rng=random.Random(44)
    for case in range(24):
        factors=[]
        for _ in range(2):
            outside=rng.randrange(1,4);inside=rng.randrange(1,4);n=outside+inside
            edges=[(i,j)for i,j in itertools.combinations(range(n),2)
                   if(i<outside)==(j<outside)and rng.randrange(2)]
            edges.append((0,outside))
            factors.append((graph(n,edges),set(range(outside,n))))
        (H,Hin),(K,Kin)=factors
        records.append(literal_check(H,K,Hin,Kin,rng.randrange(2,5),f'arbitrary_parts_{case}'))
    result={"status":"PASS","literal_cases":len(records),
            "ordered_entries":sum(x['ordered_entries']for x in records),
            "arithmetic_cases":len(arithmetic),"records":records,
            "large_parameter_examples":[x for x in arithmetic if x['n']>5000]}
    text=json.dumps(result,indent=2)+'\n'
    if args.output:args.output.write_text(text)
    print(json.dumps({k:v for k,v in result.items()if k not in('records','large_parameter_examples')},indent=2))


if __name__=='__main__':main()
