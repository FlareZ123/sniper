#!/usr/bin/env python3
"""Exact local Smith checks and explicit graph generator for the A30 m=4 amplifier.

Requires sympy. These are diagnostics of the local presentations, not a
large-graph Smith computation; the uniform proof is in the manuscript.
"""
from collections import defaultdict, Counter
from itertools import product
import argparse
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def amplifier_profile(b, cap=3):
    """Monomial relations on x^cap=y^4=z^4=0, X3(2)_y, L1(b)_z."""
    assert b > 0 and 1 <= cap <= 4
    pairs = list(product(range(2), repeat=2))  # g=0/1 v/w, h=0/1 V/U
    exps = list(product(range(cap), range(4), range(4)))
    rows = defaultdict(list)
    for (g, h), (x, y, z) in product(pairs, exps):
        rows[x+y+z+g+h].append((x,y,z,g,h))
    idx = {d: {q:i for i,q in enumerate(rr)} for d,rr in rows.items()}
    rel = []
    for g,h in pairs:
        for a,c in ((0,1),(0,2),(1,2)):
            r=[]
            for i in range(4):
                e=[0,0,0];e[a]=i;e[c]=3-i
                r.append((tuple(e)+(g,h),1))
            rel.append(r)
        # The m-kernel generator of the triangle, degree 5.
        rel.append([((3,i,2-i,g,h),1) for i in range(3)])
    for h in range(2):
        rel.extend([[((0,3,0,0,h),1),((0,2,0,1,h),-2)],
                    [((0,3,0,1,h),1)]])
    for g in range(2):
        rel.extend([[((0,0,0,g,1),b)],
                    [((0,0,1,g,1),1),((0,0,2,g,0),1)]])
    cols=defaultdict(set)
    for r in rel:
        for e in exps:
            d=sum(r[0][0])+sum(e)
            if d not in idx:continue
            v=defaultdict(int)
            for (x,y,z,g,h),c in r:
                q=(x+e[0],y+e[1],z+e[2],g,h)
                j=idx[d].get(q)
                if j is not None:v[j]+=c
            col=tuple(sorted((j,c) for j,c in v.items() if c))
            if col:cols[d].add(col)
    result={}
    for d,rr in rows.items():
        a=Matrix.zeros(len(rr),len(cols[d]))
        for j,c in enumerate(sorted(cols[d])):
            for i,v in c:a[i,j]=v
        s=smith_normal_form(a,domain=ZZ)
        diag=[abs(int(s[i,i])) for i in range(min(s.shape)) if s[i,i]]
        result[d]=(len(rr)-len(diag),tuple(t for t in diag if t>1))
    return result


def graph(k, triangle_only=False):
    """Return vertices, edges, blocks, root of the actual undecorated cactus."""
    assert k>=0
    n=1;edges=[];blocks=[]
    def attach(root,size):
        nonlocal n
        assert 0<=root<n and size in (2,3)
        v=list(range(n,n+size-1));n+=size-1
        block=(root,*v);blocks.append(block)
        for i in range(size):
            for j in range(i):edges.append(tuple(sorted((block[i],block[j]))))
        return v
    root=0
    y,z=attach(root,3)
    for r in (root,y,z):attach(r,3)  # base Y3(2)[8]
    for _ in range(k):
        v=attach(root,3 if triangle_only else 2)
        z=v[0]  # edge transfer, or the B branch of a triangle
        x,y=attach(z,3)
        attach(x,3)  # K3[2]
        a,c=attach(y,3)
        attach(a,3);attach(c,3)  # X3(2)[5]
        root=x
    return n,edges,blocks,root


def check():
    for b in (1,2,4,8,16,32,64,256,1024):
        p=amplifier_profile(b,3)
        assert 2*b in p[4][1],(b,p)
        # The largest entry of this particular local module is exactly 2b.
        assert max((t for _,ts in p.values() for t in ts),default=1)==2*b
        print('b=',b,'grade4=',p[4],'all torsion=',Counter(t for _,ts in p.values() for t in ts))
    for k in (0,1,2,3,10,100):
        for tri in (False,True):
            n,edges,blocks,root=graph(k,tri)
            assert n==9+(12 if tri else 11)*k
            assert len(edges)==len(set(edges))
            deg=Counter(v for edge in edges for v in edge)
            assert max(deg.values())<=(6 if tri else 5)
            # By construction, each new block shares exactly one old vertex.
            used={0}
            for block in blocks:
                assert len(set(block)&used)==1
                used.update(block)
            assert used==set(range(n)) and root in used
    print('PASS: 9 exact Smith profiles; 12 graph instances; uniform proof separate.')


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--k',type=int,help='print a graph edge list instead of running checks')
    ap.add_argument('--triangle-only',action='store_true')
    args=ap.parse_args()
    if args.k is None:check()
    else:
        n,edges,blocks,root=graph(args.k,args.triangle_only)
        print(n,len(edges),'root',root,'torsion degree',10+10*args.k,'order',2**(args.k+3))
        for u,v in edges:print(u,v)
