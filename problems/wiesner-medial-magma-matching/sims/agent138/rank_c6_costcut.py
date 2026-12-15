#!/usr/bin/env python3
"""Exact M309 no-rescue, zero-restoration SAT with fixed receiver partition.
Only positive ranks are represented; rank cost and literal table channels are exact.
"""
import argparse, itertools as it, math, json, hashlib
from rankfirst91 import CNF,A,M,N,R
C2=lambda n:n*(n-1)//2
BUDGET=6

def groups(s):
    L=[sum((b>>z)&1 for b in s)-1 for z in range(M)]
    Q=sum(C2(x) for x in L)
    assert Q<=9 and min(L)>=0 and max(L)<=4
    for digits in it.product(*(range(min(Lz,3)) if Lz else range(1) for Lz in L)):
        loss=sum(C2(Lz)-C2(Lz-g) for Lz,g in zip(L,digits))
        if loss==Q-6:
            yield sum(g*3**z for z,g in enumerate(digits))

def group_parts(L,g):
    assert g==0 or g+1<=L
    return ((g+1,)+(1,)*(L-g-1)) if g else (1,)*L

def equal(c,p,x,y):
    for k in range(1,max(len(x),len(y))+1):
        a,b=c.u(x,k),c.u(y,k)
        c.add(-p,-a,b);c.add(-p,a,-b)

def lex_ge(c,x,y):
    same=c.T
    for a,b in zip(x,y):
        c.add(-same,a,-b)
        same=c.AND(same,c.OR(c.AND(a,b),c.AND(-a,-b)))

def rank_cap(s,h,z,k):
    e=[A-i for i in h]
    q=6 if z==0 else N
    if k>=2:
        p=C2(k)
        mandatory=sum(C2(max(0,k-e[b])) for b in range(M) if b!=z)
        q=min(q,(R*p-mandatory)//p)
    if z:
        mandatory=max(0,k-e[0])+sum(max(0,k-e[b]) for b in range(1,M) if b!=z and s[z]>>b&1)
        p=(R*k-mandatory)//k
        if p<h[z]:q=min(q,p)
    else:
        for b in range(M):
            mandatory=sum(max(0,k-e[w]) for w in range(1,M) if s[b]>>w&1)
            q=min(q,(R*k-mandatory)//k)
    return q

def encode(s,code,allowed=None):
    c=CNF();s=tuple(s)
    assert len(s)==M and all(s[z]>>z&1 for z in range(M))
    assert all((s[z]&s[w]).bit_count()<=1 for z in range(M) for w in range(z+1,M))
    h=[12-mask.bit_count() for mask in s]
    arcs=[(b,z) for b in range(M) for z in range(M) if b!=z and s[b]>>z&1]
    L=[sum(z==w for b,w in arcs) for z in range(M)]
    assert len(arcs)==14 and sum(C2(v) for v in h)==309 and h[0]==7 and L[0]==1
    assert code in set(groups(s))
    parts=[group_parts(L[z],code//3**z%3) for z in range(M)]
    layer=[[sum(v>=j for v in p) for j in range(1,max(p,default=0)+1)] for p in parts]
    assert sum(C2(v) for row in layer for v in row)==6
    X={(x,b,z):c.new() for x in range(A) for b,z in arcs}
    for b,z in arcs:c.one([X[x,b,z] for x in range(A)])
    U={};defaults=[]
    for x in range(A):
        defaults.append(-c.any([X[x,b,z] for b,z in arcs]))
        for z in range(M):
            out=[X[x,b,w] for b,w in arcs if b==z]
            inc=[X[x,b,w] for b,w in arcs if w==z]
            c.amo(out)
            first=-c.any(out)
            k=len(layer[z]);higher=c.sum([[v] for v in inc],k+1)
            c.add(-c.u(higher,k+1));c.add(-c.u(higher,1),first)
            U[x,z]=[first]+[c.u(higher,j) for j in range(1,k+1)]
    c.bounded([[v] for v in defaults],3)
    P={};F={};HR={};H={};E={};T={};loops=[];edges=[];costs=[]
    for z in range(M):
        local=[];b=BUDGET-int(z!=0)
        for x in range(A):
            for r in range(h[z]):P[x,z,r]=(c.T if x==r else c.F) if z==0 else c.new()
            c.one([-U[x,z][0]]+[P[x,z,r] for r in range(h[z])])
        for r in range(h[z]):c.one([P[x,z,r] for x in range(A)])
        UR=[[c.T]+[c.new() for j in layer[z]] for r in range(h[z])]
        for row in UR:c.mono(row)
        for j,t in enumerate(layer[z],1):
            bits=[row[j] for row in UR];c.exactly([[v] for v in bits],t)
            for r,v in enumerate(bits):
                w=r-t
                if w:
                    lit=v if w>0 else -v
                    if abs(w)>b:c.add(-lit)
                    local.append([lit]*abs(w))
        for r in range(h[z]):
            for t in range(r,h[z]):
                w=r-1 if r==t else r+t-5
                v=c.F if w>b else c.T if w< -b else c.new()
                F[z,r,t]=F[z,t,r]=v
                if w:local.append([v if w>0 else -v]*abs(w))
                (loops if r==t else edges).append([v])
        # The local rank regret is bounded separately, with the star reserve.
        cost=c.sum(local,b+1);c.add(-c.u(cost,b+1))
        if z==0:c.add(c.u(cost,1))
        costs.append(cost[:b])
        for r in range(h[z]):
            full=c.sum([[F[z,r,t]] for t in range(h[z])]+[UR[r]],h[z]+1+len(layer[z]))
            cap=rank_cap(s,h,z,r+1);assert cap>=1
            c.add(-c.u(full,cap+1));HR[z,r]=full[:cap]
            if r:
                for k,v in enumerate(HR[z,r],1):c.add(-v,c.u(HR[z,r-1],k))
        if z:
            for r in range(h[z]-1):
                strict=c.any([c.AND(a,-c.u(HR[z,r+1],k)) for k,a in enumerate(HR[z,r],1)])
                for x in range(A):
                    for y in range(x):c.add(-P[x,z,r],-P[y,z,r+1],strict)
        mx=max(len(HR[z,r]) for r in range(h[z]))
        for x in range(A):
            H[x,z]=HR[z,x] if z==0 and x<h[z] else [] if z==0 else [U[x,z][0]]+[c.new() for _ in range(mx-1)]
            c.mono(H[x,z])
            for r in range(h[z]):
                p=P[x,z,r];equal(c,p,UR[r],U[x,z]);equal(c,p,HR[z,r],H[x,z])
        for x in range(A):
            first=U[x,z][0]
            for t in range(h[z]):
                v=T[x,z,t]=c.new();c.add(-v,first)
                for r in range(h[z]):
                    p=P[x,z,r];q=F[z,r,t];c.add(-p,-q,v);c.add(-p,q,-v)
            for y in range(x,A):
                v=E[x,y,z]=E[y,x,z]=c.new();c.add(-v,first);c.add(-v,U[y,z][0])
                for t in range(h[z]):
                    p=P[y,z,t];q=T[x,z,t];c.add(-p,-q,v);c.add(-p,q,-v)
    if allowed is not None:
        assert len(costs)==M
        def visit(z,left,vec):
            if z==M:
                ident=left
                for k in vec:ident=ident*7+k
                if ident not in allowed:
                    c.add(*(lit for w,k in enumerate(vec) for lit in (-c.u(costs[w],k),c.u(costs[w],k+1))))
                return
            for k in range(int(z==0),left+1):visit(z+1,left-k,vec+[k])
        visit(0,BUDGET,[])
    c.exactly(loops,A);c.exactly(edges,55)
    for x in range(A):
        for y in range(x,A):c.one([E[x,y,z] for z in range(M)])
        c.exactly([H[x,z] for z in range(M)],N)
        for b in range(M):
            c.bounded([H[x,0]]+[H[x,z][:h[b] if z==b else int(bool(s[b]>>z&1))] for z in range(1,M)],R)
        for z in range(M):
            full=c.sum([[E[x,y,z]] for y in range(A)]+[U[x,z]],A+len(U[x,z]))
            equal(c,c.T,full,H[x,z])
    for x in range(A-1):
        left=[];right=[]
        for z in range(M):
            for k in range(1,max(len(H[x,z]),len(H[x+1,z]))+1):
                left.append(c.u(H[x,z],k));right.append(c.u(H[x+1,z],k))
        for z in range(M):left.extend(U[x,z]);right.extend(U[x+1,z])
        left.extend(X[x,b,z] for b,z in arcs);right.extend(X[x+1,b,z] for b,z in arcs)
        lex_ge(c,left,right)
    for z in range(M):
        c.bounded([[c.AND(defaults[x],c.u(H[x,z],2))] for x in range(A)],2)
        c.bounded([[c.AND(defaults[x],c.u(H[x,z],3))] for x in range(A)],1)
    for x,y in it.combinations(range(A),2):
        mins=[[c.AND(u,v) for u,v in zip(H[x,z],H[y,z])] for z in range(M)]
        q=c.sum(mins,R+1);c.add(-c.u(q,R+1));c.add(c.u(q,R-BUDGET+1))
        costs.extend([[-c.u(q,k)] for k in range(R-BUDGET+2,R+1)])
        c.add(-defaults[x],-defaults[y],c.u(q,R))
        mixed=[[c.AND(u,v) for u,v in zip(U[x,z],U[y,z])] for z in range(M)]
        for z in range(M):
            lo=c.sum([mins[z]]+[mixed[w] for w in range(M) if w!=z],R)
            c.add(E[x,y,z],-c.u(lo,R))
            c.add(-defaults[x],-defaults[y],-c.u(H[x,z],2),-c.u(H[y,z],2),E[x,y,z])
    c.exactly(costs,BUDGET)
    c.arcvars=X;c.edgevars=E;c.supports=s;c.excess=6
    return c

def main():
    p=argparse.ArgumentParser();p.add_argument('census');p.add_argument('index',type=int);p.add_argument('code',type=int);p.add_argument('out');p.add_argument('--pack');a=p.parse_args()
    s=tuple(map(int,open(a.census).read().splitlines()[a.index].split()))
    allowed=None
    if a.pack:
        rec=[list(map(str,l.split())) for l in open(a.pack) if l.strip()]
        row=next(l for l in rec if int(l[0])==a.index and int(l[1])==a.code and int(l[2])==-1)
        assert int(row[4])==math.comb(13,8) and int(row[5])==len(row[8:])
        allowed=set(map(int,row[8:]));assert len(allowed)==int(row[5])
    c=encode(s,a.code,allowed);c.write(a.out)
    print(c.n,len(c.clauses),hashlib.sha256(open(a.out,'rb').read()).hexdigest())
if __name__=='__main__':main()
