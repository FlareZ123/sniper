#!/usr/bin/env python3
"""Finite diagnostics of the exact biregular fort-count interpolation theorem."""
from itertools import combinations
from fractions import Fraction
from collections import Counter
from biregular_forts_agent43 import no_articulation_after
from bounded_degree_forts_agent43 import graph, minimal_stopping


def network(L):
    # U = set of signal nodes, W its complement; port tuple on U side.
    if L==1:
        return 5,{0,1,2},(0,1,2),[(u,w) for u in range(3) for w in (3,4)]
    n,U,ports,edges=network(L-1)
    # New outer U=0,1,2; direct W=3; reversed copy of previous network.
    return n+4,{0,1,2}|{4+v for v in range(n) if v not in U},(0,1,2),[(u,3) for u in range(3)]+[(u,4+ports[u]) for u in range(3)]+[(4+u,4+w) for u,w in edges]


def local_weights(L):
    A=B=1;C=0
    for _ in range(L):
        A,B,C=4+36*A,8+8*B+96*A,C+48*A
    assert 35*A==39*36**L-4
    assert 245*B==936*36**L-795*8**L+104
    return A,B,C


def enumerate_weights(L):
    n,U,ports,edges=network(L)
    # Enumerate edge sets independently; classify connected path, tree, cycle.
    A=[0]*3;B=C=0;portpairs=list(combinations(ports,2))
    for mask in range(1,1<<len(edges)):
        k=mask.bit_count()
        if k>n:continue
        adj=[[] for _ in range(n)];verts=set()
        for i,(u,v) in enumerate(edges):
            if mask>>i&1:adj[u].append(v);adj[v].append(u);verts|={u,v}
        if k not in (len(verts)-1,len(verts)):continue
        leaves={v for v in verts if len(adj[v])==1}
        cyc=k==len(verts) and all(len(adj[v])==2 for v in verts)
        tree=k==len(verts)-1 and leaves<=set(ports)
        if not (cyc or tree):continue
        seen={next(iter(verts))};q=list(seen)
        for u in q:
            for v in adj[u]:
                if v not in seen:seen.add(v);q.append(v)
        if seen!=verts:continue
        if cyc:C+=1<<k
        if tree:
            if len(leaves)==2 and max(map(len,adj))<=2:
                for j,p in enumerate(portpairs):
                    if leaves==set(p):A[j]+=1<<k
            if set(ports)<=verts:B+=1<<k
    assert len(set(A))==1
    return A[0],B,C


def expand(rows,L):
    n=len(rows);nn,U,ports,edges=network(L)
    assert all(len(r)==3 for r in rows)
    assert Counter(v for r in rows for v in r)=={v:3 for v in range(n)}
    rr=[[] for _ in rows];total=0
    for c in range(n):
        label={}
        for u in sorted(U):label[u]=(total,);total+=1
        for w in sorted(set(range(nn))-U):label[w]=(total,total+1);total+=2
        for j,i in enumerate(r for r in range(n) if c in rows[r]):rr[i].append(label[ports[j]][0])
        for u,w in edges:
            if u not in U:u,w=w,u
            rr.append(list(label[u]+label[w]))
    rr=[tuple(r) for r in rr]
    assert len(rr)==total==n*(6*L+1)
    assert all(len(r)==3 for r in rr)
    assert Counter(v for r in rr for v in r)=={v:3 for v in range(total)}
    return total,rr


def transpose(rows):
    return [tuple(i for i,r in enumerate(rows) if j in r) for j in range(len(rows))]


def distribution(rows):
    n=len(rows);p=Counter(s.bit_count() for s in minimal_stopping(n,rows));q=Counter()
    for s in minimal_stopping(n,transpose(rows)):
        ds=[sum(bool(s>>v&1) for v in r) for r in transpose(rows)]
        # ds for each original column: number of selected original row neighbors.
        assert 1 not in ds
        a=ds.count(2);b=ds.count(3);assert a%3==0 and 2*a+3*b==3*s.bit_count()
        q[a,b]+=1<<s.bit_count()
    return p,q


def expected(rows,L):
    n=len(rows);p,q=distribution(rows);A,B,C=local_weights(L)
    col=2*L*n+sum(v*(4**L)**k for k,v in p.items())
    row=n*C+sum(v*A**a*B**b for (a,b),v in q.items())
    return col,row


def solve(mat,rhs):
    a=[[Fraction(x) for x in row]+[Fraction(y)] for row,y in zip(mat,rhs)]
    n=len(a[0])-1;k=0
    for j in range(n):
        i=next((i for i in range(k,len(a)) if a[i][j]),None)
        assert i is not None
        a[k],a[i]=a[i],a[k];x=a[k][j];a[k]=[v/x for v in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                x=a[i][j];a[i]=[u-x*v for u,v in zip(a[i],a[k])]
        k+=1
    assert all(not any(row) for row in a[n:])
    return [a[i][-1] for i in range(n)]


def recover(n,values):
    inds=[(a,b) for a in range(0,n+1,3) for b in range(n+1-a) if a+b]
    bases={4**k for k in range(1,n+1)}|{36**i*8**j for i in range(n+1) for j in range(n+1-i)}
    Lmax=len(bases);matrix=[];rhs=[]
    for L in range(1,Lmax+1):
        A,B,C=local_weights(L)
        matrix.append([4**(k*L) for k in range(1,n+1)]+[A**a*B**b for a,b in inds])
        rhs.append(values(L)-n*(8*L+1+C))
    sol=solve(matrix,rhs)
    return dict(zip(range(1,n+1),sol[:n])),dict(zip(inds,sol[n:]))


def main():
    for L in range(1,4):
        assert enumerate_weights(L)==local_weights(L)
        print('network',L,local_weights(L),flush=True)
    cases=[[(0,1,2)]*3,[tuple(j for j in range(4) if j!=i) for i in range(4)]]
    for rows in cases:
        n=len(rows);p,q=distribution(rows)
        def oracle(L):
            col,row=expected(rows,L)
            return col+row+n*(6*L+1)
        pp,qq=recover(n,oracle)
        assert all(v==p[k] for k,v in pp.items()) and all(v==q[k] for k,v in qq.items())
        for L in (1,2,3):
            nn,rr=expand(rows,L);a=graph(nn,rr)
            assert all(no_articulation_after(a,v) for v in range(-1,len(a)))
        print('base',n,'P',dict(p),'R',dict(q),'L1 expected',expected(rows,1),flush=True)
    # Synthetic coefficient interpolation, independent of realizability.
    for n in range(1,9):
        p={k:3*k+1 for k in range(1,n+1)}
        q={(a,b):2*a+5*b+1 for a in range(0,n+1,3) for b in range(n+1-a) if a+b}
        def oracle(L):
            A,B,C=local_weights(L)
            return n*(8*L+1+C)+sum(v*4**(k*L) for k,v in p.items())+sum(v*A**a*B**b for (a,b),v in q.items())
        pp,qq=recover(n,oracle)
        assert pp==p and qq==q
    print('PASS 3 exhaustive networks, 6 exact 3-connectivity graphs, 2 real and 8 synthetic rational interpolations')

if __name__=='__main__':main()
