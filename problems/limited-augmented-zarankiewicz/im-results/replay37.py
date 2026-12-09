#!/usr/bin/env python3
"""Replay profile37 JSONL certificates without calling an optimizer.
The model generator and sparse integer representation are shared with
profile37.py; every dual, orbit, refinement and branch is checked afresh.
Run with assertions enabled, after generating the certificates.
"""
from profile37 import Geometry, csc_matrix, vstack, hstack, np
from fractions import Fraction as Q
from itertools import product
from math import lcm
import json,sys


def verified_dual(A,B,be,bu,c,cert):
    M=vstack([A,B],format='csc');rhs=be+bu
    assert len(cert)==len(rhs) and len(c)==M.shape[1]
    q=[Q(s) for s in cert];assert all(v>=0 for v in q[len(be):])
    D=lcm(*(x.denominator for x in q));u=[int(v*D) for v in q]
    for j,cj in enumerate(c):
        s=sum(u[int(i)]*int(a) for i,a in zip(M.indices[M.indptr[j]:M.indptr[j+1]],M.data[M.indptr[j]:M.indptr[j+1]]))
        assert s>=D*int(cj),(j,s,D*int(cj))
    return Q(sum(v*int(b) for v,b in zip(u,rhs)),D)


def read(name):
    with open(name) as f:return [json.loads(l) for l in f]


def replay(n,prefix):
    G=Geometry(n);bound=-38 if n==5 else -15
    def verify_intercept(status,reported,cert):
        A,B,be,bu,p,r,N=G.model(status);c=8*p-9*r if n==5 else 2*p-3*r
        b=verified_dual(A,B,be,bu,c,cert);assert b==Q(reported);return b
    records=read(prefix+'-intercept.jsonl');orbit=G.orbits(n==6)
    assert [tuple(x[0]) for x in records]==orbit
    verified=[(tuple(s),verify_intercept(s,b,c)) for s,b,c in records]
    if n==6:
        refined=[]
        for s,b in verified:
            if b<bound:continue
            idx=[i for i,v in enumerate(s) if v==3]
            for vals in product((0,1),repeat=len(idx)):
                t=list(s)
                for i,v in zip(idx,vals):t[i]=v
                refined.append(tuple(t))
        records=read(prefix+'-refined.jsonl')
        assert [tuple(x[0]) for x in records]==refined
        verified=[(s,b) for s,b in verified if b<bound]+[(tuple(s),verify_intercept(s,b,c)) for s,b,c in records]
    assert max(b for s,b in verified)<=bound
    m,target=(23,21) if n==5 else (19,21);threshold=(8*target-9*m) if n==5 else (2*target-3*m)
    expected=sorted({min(tuple(s[i] for i in p) for p in G.perm) for s,b in verified if b>=threshold})
    branches=read(prefix+'-exception.jsonl');assert [tuple(t[0]) for t in branches]==expected
    total=0
    for s,mm,tt,nodes,trace in branches:
        assert (mm,tt)==(m,target)
        A,B,be,bu,p,r,N=G.model(s)
        A=vstack([A,csc_matrix(r.reshape(1,-1))],format='csc');be=be+[m]
        B=vstack([B,csc_matrix((-p).reshape(1,-1))],format='csc');bu=bu+[-target]
        itr=iter(trace);count=0
        def visit(B,bu):
            nonlocal count
            count+=1;kind,a,b=next(itr)
            if kind=='leaf':
                if a=='infeasible':
                    C=vstack([A,-A,B],format='csc');rd=be+[-v for v in be]+bu
                    C=hstack([C,csc_matrix(-np.ones((len(rd),1),dtype=np.int64))],format='csc')
                    obj=[0]*len(p)+[-1]
                    assert verified_dual(csc_matrix((0,len(obj)),dtype=np.int64),C,[],rd,obj,b)<0
                else:
                    assert verified_dual(A,B,be,bu,p,b)==Q(a)<target
                return
            assert kind=='split' and type(a) is int and 0<=a<len(p) and type(b) is int
            row=csc_matrix(([1],([0],[a])),shape=(1,len(p)),dtype=np.int64)
            visit(vstack([B,row],format='csc'),bu+[b]);visit(vstack([B,-row],format='csc'),bu+[-b-1])
        visit(B,bu);assert next(itr,None) is None and count==nodes;total+=count
    print('PASS replay',n,len(verified),'final status bounds',len(branches),'exception orbits',total,'nodes')

if __name__=='__main__':
    assert __debug__;n=int(sys.argv[1]);replay(n,sys.argv[2] if len(sys.argv)>2 else f'profile{n}')
