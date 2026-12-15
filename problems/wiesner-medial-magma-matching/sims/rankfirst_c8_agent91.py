#!/usr/bin/env python3
"""C=8 direct ranked-layer CNF, with at most one restored coordinate.

Uses the exact totalizer/Boolean primitives of rankfirst91.py.
No rescue. Covers all cap-8 or cap-9 incoming multiplicity possibilities,
without enumerating mixed-row partitions or restoration positions.
"""
import argparse
import hashlib
import itertools as it
import math
from rankfirst91 import CNF, A, M, N, R

BUDGET = 4

def weighted_gap(c, bits, pivot, costs):
    # For |bits true| in {pivot,pivot+1}, equals sum(rank of true bits)-C2(count).
    # In particular using pivot=count is valid when the count is fixed.
    for r, v in enumerate(bits):
        w = r-pivot
        if w:
            lit = v if w > 0 else -v
            costs.append([lit]*abs(w))
            if abs(w) > BUDGET:
                c.add(-lit)

def encode(s, *, forbid_restoration=False):
    c=CNF()
    s=tuple(s)
    assert len(s)==M and all(s[z]>>z&1 for z in range(M))
    h=[12-mask.bit_count() for mask in s]
    arcs=[(b,z) for b in range(M) for z in range(M) if b!=z and s[b]>>z&1]
    L=[sum(z==w for b,w in arcs) for z in range(M)]
    cap=sum(math.comb(v,2) for v in L)
    assert len(arcs)==14 and sum(math.comb(v,2) for v in h)==309
    assert min(h)>=7 and cap in (8,9)
    costs=[]
    # If cap=9, precisely one receiver of indegree 2 groups its two arcs.
    # All other incoming arcs are singletons; if cap=8 all are singletons.
    group={z:(c.new() if cap==9 and L[z]==2 else c.F) for z in range(M)}
    c.exactly([[v] for v in group.values()],cap-8)
    X={(x,b,z):c.new() for x in range(A) for b,z in arcs}
    for b,z in arcs:
        c.one([X[x,b,z] for x in range(A)])
    U={}
    for z in range(M):
        doubles=[]
        for x in range(A):
            out=[X[x,b,w] for b,w in arcs if b==z]
            inc=[X[x,b,w] for b,w in arcs if w==z]
            c.amo(out)
            first=-c.any(out)
            second=c.any(inc)
            if group[z]!=c.F:
                assert len(inc)==2
                third=c.AND(*inc)
                doubles.append(third)
            else:
                c.amo(inc)
                third=c.F
            c.add(-second,first)  # exact no-rescue condition
            U[x,z]=(first,second,third)
        if group[z]!=c.F:
            c.iff(group[z],c.any(doubles))
    c.bounded([[-c.any([X[x,b,z] for b,z in arcs])] for x in range(A)],3)

    P={};F={};HR={};H={};E={};T={};loops=[];edges=[];rest=[]
    for z in range(M):
        for x in range(A):
            for r in range(A):
                P[x,z,r]=(c.T if x==r else c.F) if z==0 else c.new()
            c.one([P[x,z,r] for r in range(A)])
        for r in range(A):
            c.one([P[x,z,r] for x in range(A)])

        # H-positive ranks form a prefix of length h or h+1.
        # Extra star reserve from restoration theorem (S).
        restore_possible=(not forbid_restoration and h[z]<A
                           and h[z]-5+int(z==0)+int(L[0]>0)<=BUDGET)
        positive_limit=min(A,h[z]+int(restore_possible))
        UR=[]
        for r in range(A):
            if r>=positive_limit: first=c.F
            elif not restore_possible or r<h[z]-BUDGET: first=c.T
            else: first=c.new()
            second=c.new() if L[z]>0 and r<positive_limit else c.F
            third=c.new() if group[z]!=c.F and r<positive_limit else c.F
            UR.append([first,second,third])
            c.mono(UR[-1])
        c.exactly([[u[0]] for u in UR],h[z])
        c.exactly([[u[1]] for u in UR]+[[group[z]]],L[z])
        c.exactly([[u[2]] for u in UR]+[[-group[z]]],1)
        weighted_gap(c,[u[0] for u in UR],h[z],costs)
        weighted_gap(c,[u[1] for u in UR],L[z]-int(group[z]!=c.F),costs)
        weighted_gap(c,[u[2] for u in UR],0,costs)

        for r in range(A):
            for t in range(r,A):
                w=r-1 if r==t else r+t-5
                v=c.F if max(r,t)>=positive_limit or w>BUDGET else c.T if w< -BUDGET else c.new()
                F[z,r,t]=F[z,t,r]=v
                if w:
                    costs.append([v if w>0 else -v]*abs(w))
                (loops if r==t else edges).append([v])

        for r in range(A):
            # All 11 incident AA slots plus all 3 mixed layers: cap 14 is exact.
            HR[z,r]=c.sum([[F[z,r,t]] for t in range(A)]+[UR[r]],14) if r<positive_limit else []
            if z==0:
                c.add(-c.u(HR[z,r],7)); HR[z,r]=HR[z,r][:6]
            if r:
                for k in range(1,len(HR[z,r])+1):
                    c.add(-c.u(HR[z,r],k),c.u(HR[z,r-1],k))
            restored=c.AND(-UR[r][0],c.u(HR[z,r],1))
            if not restore_possible: c.add(-restored)
            elif h[z]-5+int(z==0)+int(L[0]>0)==BUDGET:
                # A double incoming star group raises sigma by one.
                c.add(-restored,-group[0])
            rest.append([restored])

        mx=max(len(HR[z,r]) for r in range(A))
        for x in range(A):
            H[x,z]=HR[z,x] if z==0 else [c.new() for _ in range(mx)]
            c.mono(H[x,z])
            for r in range(A):
                p=P[x,z,r]
                for a,b in zip(UR[r],U[x,z]):
                    c.add(-p,-a,b);c.add(-p,a,-b)
                for k in range(1,mx+1):
                    a=c.u(HR[z,r],k);b=c.u(H[x,z],k)
                    c.add(-p,-a,b);c.add(-p,a,-b)
        for x in range(A):
            for t in range(A):
                v=c.new();T[x,z,t]=v
                for r in range(A):
                    p=P[x,z,r];q=F[z,r,t]
                    c.add(-p,-q,v);c.add(-p,q,-v)
            for y in range(x,A):
                v=c.new();E[x,y,z]=E[y,x,z]=v
                for t in range(A):
                    p=P[y,z,t];q=T[x,z,t]
                    c.add(-p,-q,v);c.add(-p,q,-v)
    c.bounded(rest,0 if forbid_restoration else 1)
    c.exactly(loops,A);c.exactly(edges,55)
    for x in range(A):
        for y in range(x,A):
            c.one([E[x,y,z] for z in range(M)])
        c.exactly([H[x,z] for z in range(M)],N)
        for b in range(M):
            c.bounded([H[x,0]]+[H[x,z][:h[b] if z==b else int(bool(s[b]>>z&1))] for z in range(1,M)],R)
    for x,y in it.combinations(range(A),2):
        q=c.sum([[c.AND(u,v) for u,v in zip(H[x,z],H[y,z])] for z in range(M)],R+1)
        c.add(-c.u(q,R+1));c.add(c.u(q,R-BUDGET))
        costs.extend([[-c.u(q,k)] for k in range(R-BUDGET+1,R+1)])
    c.exactly(costs,BUDGET)
    return c

def main():
    p=argparse.ArgumentParser()
    p.add_argument('out'); p.add_argument('supports',nargs=8,type=int)
    p.add_argument('--no-restoration',action='store_true')
    a=p.parse_args()
    c=encode(a.supports,forbid_restoration=a.no_restoration)
    c.write(a.out)
    print(c.n,len(c.clauses),hashlib.sha256(open(a.out,'rb').read()).hexdigest())

if __name__=='__main__': main()
