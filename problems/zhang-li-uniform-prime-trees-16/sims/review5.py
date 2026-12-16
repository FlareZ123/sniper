#!/usr/bin/env python3
"""Independent verifier of A25's certificate. No NetworkX, prime-mask formula,
search pruning, reduced hosts, or reliance on a canonical code from the solver.
Use tree centers and an exact formal-series tree count; all edge masks come
from literal gcd on every residue, using positive representatives 1..P.
"""
from math import gcd, prod, isqrt
from pathlib import Path
import sys


def counts(N):
    # Rooted nonplane trees via R=x*prod_{k>=1}(1-x^k)^(-r_k).
    r=[0]*(N+1)
    r[1]=1
    for n in range(2,N+1):
        s=sum(r[n-k]*sum(d*r[d] for d in range(1,k+1) if k%d==0)
              for k in range(1,n))
        assert s%(n-1)==0
        r[n]=s//(n-1)
    # Unrooted counts via rooted/edge-rooted tree dissymmetry.
    u=[0]*(N+1)
    for n in range(1,N+1):
        c=sum(r[i]*r[n-i] for i in range(1,n))-(r[n//2] if n%2==0 else 0)
        assert c%2==0
        u[n]=r[n]-c//2
    return u


def parse(code,n):
    adj=[]
    edges=[]
    stack=[]
    for x in code:
        if x=='(':
            v=len(adj)
            adj.append([])
            if stack:
                u=stack[-1]
                edges.append((u,v))
                adj[u].append(v); adj[v].append(u)
            else:
                assert v==0
            stack.append(v)
        else:
            assert x==')' and stack
            stack.pop()
    assert len(adj)==n and len(edges)==n-1 and not stack
    # Parser gives each nonroot one earlier parent; hence connected, acyclic.
    return adj,edges


def center_code(adj):
    alive=set(range(len(adj)))
    while len(alive)>2:
        leaves={v for v in alive if sum(w in alive for w in adj[v])==1}
        assert leaves and len(leaves)<len(alive)
        alive-=leaves
    def rooted(v,p):
        return '('+''.join(sorted(rooted(w,v) for w in adj[v] if w!=p))+')'
    if len(alive)==1:
        v,=alive
        return 'v'+rooted(v,-1)
    v,w=sorted(alive)
    assert w in adj[v]
    return 'e'+''.join(sorted((rooted(v,w),rooted(w,v))))


def edge_masks(n):
    P=prod(p for p in range(2,n) if all(p%d for d in range(2,isqrt(p)+1)))
    U=(1<<P)-1
    good={}
    for i in range(n):
        for j in range(i+1,n):
            bits=bytearray((P+7)//8)
            for k in range(P):
                a=k+1  # includes residue zero as a=P, never a=0
                if gcd(a+i,a+j)==1:
                    bits[k//8]|=1<<(k%8)
            good[i,j]=good[j,i]=int.from_bytes(bits,'little')
    return P,U,good


def main(filename):
    N=16
    expected=counts(N)
    seen={n:set() for n in range(1,N+1)}
    witnesses=[0]*(N+1)
    checked=[0]*(N+1)
    data={n:edge_masks(n) for n in seen}
    for line in Path(filename).open(encoding='ascii'):
        x,c,*ps=line.split(); n=int(x)
        assert 1<=n<=N and ps
        adj,edges=parse(c,n)
        key=center_code(adj)
        assert key not in seen[n],(n,c,'duplicate isomorphism class')
        seen[n].add(key)
        P,U,good=data[n]
        covered=0
        for s in ps:
            lab=tuple(int(x,16) for x in s)
            assert len(lab)==n and set(lab)==set(range(n))
            for labels in (lab, tuple(n-1-x for x in lab)):
                valid=U
                for u,v in edges:
                    valid &= good[labels[u],labels[v]]
                covered |= valid
        assert covered==U,(n,c,'uncovered residues',P-covered.bit_count())
        witnesses[n]+=len(ps)
        checked[n]+=P
    for n in seen:
        assert len(seen[n])==expected[n],(n,len(seen[n]),expected[n])
        print(n,len(seen[n]),witnesses[n],data[n][0],checked[n],'PASS',flush=True)
    print('TOTAL',sum(map(len,seen.values())),sum(witnesses),sum(checked),flush=True)


if __name__=='__main__':
    main(sys.argv[1])
