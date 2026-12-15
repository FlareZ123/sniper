#!/usr/bin/env python3
"""M309 no-rescue C=2..8, with exact local rank-state cost MDD projection.

All caps are necessary consequences of the inherited all-heavy reduction.
Every candidate table maps to a satisfying assignment; UNSAT excludes it.
"""
import argparse
import hashlib
import itertools as it
import json
import math
from rankfirst91 import CNF, A, M, N, R
from rankstate_mdd_agent91 import add_projection


def partitions(n, upper=None):
    if n == 0:
        yield ()
        return
    for a in range(min(n, n if upper is None else upper), 0, -1):
        for p in partitions(n-a, a):
            yield (a,) + p


def layer_counts(p, L):
    return tuple(sum(a >= j for a in p) for j in range(1, L+1))


def layer_regret(c, bits, sizes, budget, costs):
    """Use a fixed-pivot expression when sizes vary by <=1, inversions otherwise."""
    p = min(sizes)
    if max(sizes) <= p+1:
        for r, v in enumerate(bits):
            w = r-p
            if w:
                lit = v if w > 0 else -v
                costs.append([lit]*abs(w))
                if abs(w) > budget:
                    c.add(-lit)
    else:
        # Every zero before a one contributes one unit of exact rank regret.
        costs.extend([[c.AND(-bits[r], bits[t])] for r in range(A) for t in range(r+1,A)])


def unary_eq(c, x, y):
    for k in range(1, max(len(x), len(y))+1):
        c.iff(c.u(x,k), c.u(y,k))


def conditional_eq(c, p, x, y):
    for k in range(1, max(len(x),len(y))+1):
        a,b=c.u(x,k),c.u(y,k)
        c.add(-p,-a,b);c.add(-p,a,-b)


def lex_ge(c, x, y):
    """Lexicographic nonincreasing Boolean vectors; all rows may be relabelled."""
    assert len(x)==len(y)
    same=c.T
    for a,b in zip(x,y):
        c.add(-same,a,-b)
        same=c.AND(same,c.OR(c.AND(a,b),c.AND(-a,-b)))


def rank_cap(s, h, z, k):
    """Top-k pair and B-row incidence bounds, with the inherited star cap."""
    e=[A-i for i in h]
    q=6 if z==0 else N
    if k>=2:
        p=math.comb(k,2)
        mandatory=sum(math.comb(max(0,k-e[b]),2) for b in range(M) if b!=z)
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


def encode(s, excess, *, cuts=False):
    c=CNF();budget=12-excess
    assert 2<=excess<=8
    s=tuple(s);assert len(s)==M and all(s[z]>>z&1 for z in range(M))
    assert all((s[z]&s[w]).bit_count()<=1 for z in range(M) for w in range(z+1,M))
    h=[12-mask.bit_count() for mask in s]
    arcs=[(b,z) for b in range(M) for z in range(M) if b!=z and s[b]>>z&1]
    L=[sum(z==w for b,w in arcs) for z in range(M)]
    caps=[math.comb(v,2) for v in L];cap=sum(caps);loss=cap-excess
    assert len(arcs)==14 and sum(math.comb(v,2) for v in h)==309
    assert min(h)>=7 and max(L)<=4 and 0<=loss<=7 and cap<=9
    maxrest=1 if excess>=7 else 2
    costs=[];parts={};loss_costs=[];restore_costs=[];state_costs=[]
    for z in range(M):
        opts=[]
        for p in partitions(L[z]):
            counts=layer_counts(p,L[z]);d=caps[z]-sum(math.comb(t,2) for t in counts)
            if d<=loss:
                opts.append((p,counts,d))
        parts[z]=[(c.T if len(opts)==1 else c.new(),p,counts,d) for p,counts,d in opts]
        c.one([v for v,p,counts,d in parts[z]])
        loss_costs.extend([[v]*d for v,p,counts,d in parts[z] if d])
    c.exactly(loss_costs,loss)
    sigma_min=int(L[0]>0)
    restore_costs.extend([[v]*max(p,default=0) for v,p,counts,d in parts[0] if p])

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
            maxgroup=max(max(p,default=0) for v,p,counts,d in parts[z])
            higher=c.sum([[v] for v in inc],maxgroup+1)
            c.add(-c.u(higher,maxgroup+1))
            c.add(-c.u(higher,1),first)  # no rescue
            U[x,z]=[first]+[c.u(higher,k) for k in range(1,maxgroup+1)]
    c.bounded([[v] for v in defaults],3)

    P={};F={};HR={};H={};E={};T={};loops=[];edges=[];rest=[]
    for z in range(M):
        for x in range(A):
            for r in range(A):P[x,z,r]=(c.T if x==r else c.F) if z==0 else c.new()
            c.one([P[x,z,r] for r in range(A)])
        for r in range(A):c.one([P[x,z,r] for x in range(A)])
        maxf=max(f for f in range(min(A-h[z],maxrest)+1)
                 if f*(h[z]-5+int(z==0))+math.comb(f,2)+sigma_min<=budget)
        positive_limit=h[z]+maxf
        maxgroup=len(U[0,z])-1
        UR=[]
        for r in range(A):
            first=c.F if r>=positive_limit else c.T if not maxf or r<h[z]-budget else c.new()
            row=[first]+[c.new() if r<positive_limit else c.F for k in range(maxgroup)]
            c.mono(row);UR.append(row)
        c.exactly([[u[0]] for u in UR],h[z])
        layer_regret(c,[u[0] for u in UR],{h[z]},budget,costs)
        for j in range(1,maxgroup+1):
            bits=[u[j] for u in UR]
            sizes={counts[j-1] for v,p,counts,d in parts[z]}
            if len(sizes)==1:
                c.exactly([[v] for v in bits],next(iter(sizes)))
            else:
                count=c.sum([[v] for v in bits],max(sizes)+1)
                for v,p,counts,d in parts[z]:
                    q=counts[j-1]
                    c.add(-v,c.u(count,q));c.add(-v,-c.u(count,q+1))
            layer_regret(c,bits,sizes,budget,costs)

        for r in range(A):
            for t in range(r,A):
                w=r-1 if r==t else r+t-5
                v=c.F if max(r,t)>=positive_limit or w>budget else c.T if w< -budget else c.new()
                F[z,r,t]=F[z,t,r]=v
                if w:costs.append([v if w>0 else -v]*abs(w))
                (loops if r==t else edges).append([v])
        rz=[]
        for r in range(A):
            full=c.sum([[F[z,r,t]] for t in range(A)]+[UR[r]],A+1+maxgroup) if r<positive_limit else []
            capr=rank_cap(s,h,z,r+1)
            assert capr>=0
            c.add(-c.u(full,capr+1));HR[z,r]=full[:capr]
            if r:
                for k in range(1,len(HR[z,r])+1):c.add(-c.u(HR[z,r],k),c.u(HR[z,r-1],k))
            restored=c.AND(-UR[r][0],c.u(HR[z,r],1));rz.append(restored);rest.append([restored])
            if not maxf:c.add(-restored)
            restore_costs.append([restored]*(h[z]-5+int(z==0)))
        c.bounded([[v] for v in rz],maxf)
        if maxf>=2:restore_costs.extend([[c.AND(a,b)] for a,b in it.combinations(rz,2)])
        state_costs.append(add_projection(c,HR,UR,z,h[z],positive_limit,parts[z],budget,
                                          tuple(rank_cap(s,h,z,k) for k in range(1,A+1))))
        if cuts and z:
            # Canonical rank bijection: equal H values are ordered by physical index.
            for r in range(A-1):
                strict=c.any([c.AND(a,-c.u(HR[z,r+1],k)) for k,a in enumerate(HR[z,r],1)])
                for x in range(A):
                    for y in range(x):c.add(-P[x,z,r],-P[y,z,r+1],strict)
        mx=max(len(HR[z,r]) for r in range(A))
        for x in range(A):
            H[x,z]=HR[z,x] if z==0 else [c.new() for _ in range(mx)]
            c.mono(H[x,z])
            for r in range(A):
                p=P[x,z,r]
                conditional_eq(c,p,UR[r],U[x,z]);conditional_eq(c,p,HR[z,r],H[x,z])
        for x in range(A):
            for t in range(A):
                v=c.new();T[x,z,t]=v
                for r in range(A):
                    p=P[x,z,r];q=F[z,r,t];c.add(-p,-q,v);c.add(-p,q,-v)
            for y in range(x,A):
                v=c.new();E[x,y,z]=E[y,x,z]=v
                for t in range(A):
                    p=P[y,z,t];q=T[x,z,t];c.add(-p,-q,v);c.add(-p,q,-v)
    c.bounded(rest,maxrest)
    c.exactly(loops,A);c.exactly(edges,55)
    for x in range(A):
        for y in range(x,A):c.one([E[x,y,z] for z in range(M)])
        c.exactly([H[x,z] for z in range(M)],N)
        for b in range(M):
            c.bounded([H[x,0]]+[H[x,z][:h[b] if z==b else int(bool(s[b]>>z&1))] for z in range(1,M)],R)
        if cuts:
            for z in range(M):
                # Independent physical-degree channel strengthens propagation.
                full=c.sum([[E[x,y,z]] for y in range(A)]+[U[x,z]],A+len(U[x,z]))
                unary_eq(c,full,H[x,z])
    if cuts:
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
        q=c.sum(mins,R+1)
        c.add(-c.u(q,R+1));c.add(c.u(q,R-budget))
        deficits=[[-c.u(q,k)] for k in range(R-budget+1,R+1)]
        costs.extend(deficits);restore_costs.extend(deficits);state_costs.extend(deficits)
        if cuts:
            c.add(-defaults[x],-defaults[y],c.u(q,R))
            mixed=[[c.AND(u,v) for u,v in zip(U[x,z],U[y,z])] for z in range(M)]
            for z in range(M):
                # A non-z physical edge adds one to the mixed minimum in its own colour.
                lo=c.sum([mins[z]]+[mixed[w] for w in range(M) if w!=z],R)
                c.add(E[x,y,z],-c.u(lo,R))
    c.exactly(costs,budget)
    c.bounded(restore_costs,budget)
    c.bounded(state_costs,budget)
    c.arcvars=X;c.edgevars=E;c.supports=s;c.excess=excess
    return c


def decode_model(c, output):
    """Independent literal witness check if SAT is returned."""
    vals={int(v) for line in output.splitlines() if line.startswith('v ')
          for v in line[2:].split() if v!='0'}
    assert vals and all(any(v in vals for v in cl) for cl in c.clauses)
    ab=[[b for b in range(M)] for x in range(A)]
    for (x,b,z),v in c.arcvars.items():
        if v in vals:ab[x][b]=z
    aa=[]
    for x in range(A):
        row=[]
        for y in range(A):
            selected=[z for z in range(M) if c.edgevars[x,y,z] in vals]
            assert len(selected)==1;row.append(selected[0])
        aa.append(row)
    assert all(aa[x][y]==aa[y][x] for x in range(A) for y in range(A))
    assert all({z for z in range(M) if any(ab[x][b]==z for x in range(A))}
               =={z for z in range(M) if c.supports[b]>>z&1} for b in range(M))
    uu=[[row.count(z) for z in range(M)] for row in ab]
    assert all(not uu[x][z] or ab[x][z]==z for x in range(A) for z in range(M))
    assert sum(min(uu[x][z],uu[y][z]) for x,y in it.combinations(range(A),2)
               for z in range(M))==309+c.excess
    table=[aa[x]+ab[x] for x in range(A)]+[[ab[x][b] for x in range(A)]+[0]*M for b in range(M)]
    hh=[[row.count(z) for z in range(M)] for row in table]
    assert max(sum(min(hh[x][z],hh[y][z]) for z in range(M))
               for x,y in it.combinations(range(N),2))<=R
    return {'table':table,'histograms':hh,'supports':c.supports,'C':c.excess,
            'note':'Entries 0..7 represent image elements 11..18; BB is constant 0.'}


def main():
    p=argparse.ArgumentParser()
    p.add_argument('out');p.add_argument('excess',type=int)
    p.add_argument('supports',nargs=8,type=int);p.add_argument('--heavy-cuts',action='store_true')
    a=p.parse_args();c=encode(a.supports,a.excess,cuts=a.heavy_cuts);c.write(a.out)
    print(c.n,len(c.clauses),hashlib.sha256(open(a.out,'rb').read()).hexdigest())

if __name__=='__main__':main()
