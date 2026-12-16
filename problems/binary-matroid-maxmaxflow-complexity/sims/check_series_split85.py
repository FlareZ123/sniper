#!/usr/bin/env python3
"""Finite diagnostics of the all-field direct cubic row expansion.
Uses exact arithmetic over GF(2), GF(3), GF(4), GF(5), GF(9).
Does not substitute finite tests for the analytic 3-connectivity proof.
"""
from itertools import combinations, product
from collections import Counter
from random import Random


class Field:
    def __init__(self, p, k=1):
        self.p, self.k, self.q = p, k, p**k
        q = self.q
        if k == 1:
            self.add = [[(a+b)%p for b in range(q)] for a in range(q)]
            self.mul = [[a*b%p for b in range(q)] for a in range(q)]
        else:
            # GF(4): T^2 = T+1; GF(9): T^2 = -1.
            assert (p,k) in [(2,2),(3,2)]
            self.add = [[((a%p+b%p)%p)+p*((a//p+b//p)%p) for b in range(q)] for a in range(q)]
            t0,t1 = (1,1) if p == 2 else (p-1,0)
            self.mul = [[((a%p*(b%p)+t0*(a//p)*(b//p))%p)+p*((a%p*(b//p)+(a//p)*(b%p)+t1*(a//p)*(b//p))%p) for b in range(q)] for a in range(q)]
        self.neg = [next(b for b in range(q) if self.add[a][b] == 0) for a in range(q)]
        self.inv = [0]+[next(b for b in range(q) if self.mul[a][b] == 1) for a in range(1,q)]
        for a,b,c in product(range(q), repeat=3):
            assert self.mul[a][self.add[b][c]] == self.add[self.mul[a][b]][self.mul[a][c]]
            assert self.mul[a][self.mul[b][c]] == self.mul[self.mul[a][b]][c]
    def axpy(self, a, b, t):
        for j,c in b.items():
            x=self.add[a.get(j,0)][self.mul[t][c]]
            if x: a[j]=x
            else: a.pop(j,None)
        return a
    def scale(self, a, t):
        return {j:self.mul[c][t] for j,c in a.items()} if t else {}
    def canonical(self,a):
        assert a
        return tuple(sorted(self.scale(a,self.inv[a[min(a)]]).items()))
    def dot(self,a,x):
        v=0
        for j,c in a.items(): v=self.add[v][self.mul[c][x[j]]]
        return v
    def rank(self,C):
        P={}
        for c in C:
            v=c.copy()
            while v:
                j=max(v)
                if j in P: self.axpy(v,P[j],self.neg[v[j]])
                else:
                    P[j]=self.scale(v,self.inv[v[j]]); break
        return len(P)
    def row_basis(self,R):
        P={};keep=[]
        for i,c in enumerate(R):
            v=c.copy()
            while v:
                j=max(v)
                if j in P: self.axpy(v,P[j],self.neg[v[j]])
                else:
                    P[j]=self.scale(v,self.inv[v[j]]); keep.append(i);break
        return keep
    def coefficients(self,R,w):
        P={}
        for i,c in enumerate(R):
            v=c.copy(); a={i:1}
            while v:
                j=max(v)
                if j in P:
                    u,b=P[j]; t=self.neg[v[j]]
                    self.axpy(v,u,t); self.axpy(a,b,t)
                else:
                    t=self.inv[v[j]]; P[j]=(self.scale(v,t),self.scale(a,t));break
            else: raise AssertionError('dependent row basis')
        v=w.copy(); a={}
        while v:
            j=max(v); u,b=P[j]; t=v[j]
            self.axpy(v,u,self.neg[t]); self.axpy(a,b,t)
        return [a.get(i,0) for i in range(len(R))]


def rows(C,r):
    R=[{} for _ in range(r)]
    for i,c in enumerate(C):
        for j,a in c.items(): R[j][i]=a
    return R

def encode(F,C,x):
    return [F.dot(c,x) for c in C]

def weight(x): return sum(a!=0 for a in x)

def worddict(x): return {i:a for i,a in enumerate(x) if a}

def sparse_simple(F,C):
    assert all(0<len(c)<=3 for c in C)
    assert len({F.canonical(c) for c in C})==len(C)


def source(F,n,E,include_marker=True):
    C=[{0:1}] if include_marker else []; r=n+1; chains=[]
    for terms,b in E:
        Z=[]
        if not terms:
            if b:
                C += [{r:1},{r:1,0:F.neg[b]}]; r+=1
            chains.append(Z); continue
        for j,(u,a) in enumerate(terms):
            c={r:1,u+1:F.neg[a]}
            if j: c[Z[-1]]=F.neg[1]
            C.append(c);Z.append(r);r+=1
        c={Z[-1]:1}
        if b:c[0]=F.neg[b]
        C.append(c);chains.append(Z)
    sparse_simple(F,C)
    keep=F.row_basis(rows(C,r)); pos={j:i for i,j in enumerate(keep)}
    D=[{pos[j]:a for j,a in c.items() if j in pos} for c in C]
    sparse_simple(F,D)
    assert keep[0]==0 and F.rank(D)==len(keep)
    if include_marker: assert D[0]=={0:1}
    else: assert F.rank(rows(C,r)[1:])==len(keep)-1
    return C,r,D,keep,chains


def wheel(F,C,r):
    N=len(C);D=[c.copy() for c in C]; anchors=[]
    for i,c in enumerate(C):
        j=min(c); anchors.append({j:c[j]})
    for i,c in enumerate(C):
        u,v,w=r+3*i,r+3*i+1,r+3*i+2
        un=r+3*((i+1)%N);p=anchors[i]; pn=anchors[(i+1)%N]
        su=F.axpy({u:1},p,F.neg[1]); sv=F.axpy({v:1},p,F.neg[1])
        vr=F.axpy({v:1,w:F.neg[1]},p,F.neg[1]); wr=F.axpy({w:1,un:F.neg[1]},pn,1)
        D += [su,sv,{w:1},{u:1,v:F.neg[1]},vr,wr,F.axpy(c.copy(),su,1),F.axpy(c.copy(),sv,1)]
    sparse_simple(F,D)
    assert len(D)==9*N and D[0]==C[0] and F.rank(D)==r+3*N
    return D,r+3*N,anchors


def wheel_extend(F,a,anchors):
    return a+[b for p in anchors for b in (F.dot(p,a),F.dot(p,a),0)]


def gadget(d):
    # Two links for d=3, one for d>=4; every cycle's ports are fully occupied.
    assert d>=3; mult=2 if d==3 else 1; L=mult*(d-1)+1
    E=[(i*L+j,i*L+(j+1)%L) for i in range(d) for j in range(L)]
    p=[1]*d
    for i,j in combinations(range(d),2):
        for _ in range(mult):
            E.append((i*L+p[i],j*L+p[j])); p[i]+=1;p[j]+=1
    assert p==[L]*d
    return d*L,E,[i*L for i in range(d)],L


def expand(F,C,r):
    R=rows(C,r);D=[{0:c[0]} if 0 in c else {} for c in C];off=1;blocks=[]
    for j in range(1,r):
        row=R[j];d=len(row);assert d>=3
        N,E,T,L=gadget(d);tt=[off+t for t in T]; eq=[];pairs=[]
        for (i,c),t in zip(row.items(),tt):D[i][t]=c
        for u,v in E:
            eq.append(len(D));D.append({off+u:1,off+v:F.neg[1]})
        for i in range(d):pairs.append([eq[i*L],eq[i*L+L-1]])
        blocks.append((off,N,tt,eq,pairs,L));off+=N
    sparse_simple(F,D);assert F.rank(D)==off
    assert all(len(rr)==3 for rr in rows(D,off)[1:])
    return D,off,blocks


def extend(a,blocks):
    return [a[0]]+[a[j] for j,(_,N,*_) in enumerate(blocks,1) for _ in range(N)]


def round_to(a,blocks,plurality=False):
    b=[a[0]]
    for off,N,T,J,pairs,L in blocks:
        if plurality:
            b.append(Counter(a[t] for t in T).most_common(1)[0][0]);continue
        reference=next((a[t] for t in T if all(a[u]==a[t] for u in range(t,t+L))),a[T[0]])
        b.append(reference)
    return b


def lambda_at(F,C,X,r):
    S=set(X)
    return F.rank(C[i] for i in S)+F.rank(c for i,c in enumerate(C) if i not in S)-r


def connected(V,E,deleted):
    dead=set(deleted);alive=set(V)-dead
    if not alive: return True
    A={u:[] for u in alive}
    for u,v in E:
        if u in alive and v in alive:A[u].append(v);A[v].append(u)
    s=next(iter(alive));seen={s};q=[s]
    while q:
        for v in A[q.pop()]:
            if v not in seen:seen.add(v);q.append(v)
    return seen==alive


def violation(F,x,E):
    return sum(F.dot(dict(terms),x)!=b for terms,b in E)


def test_system(F,n,E,rng,include_marker=True):
    shift=int(include_marker)
    C0,r0,C,keep,chains=source(F,n,E,include_marker); r=len(keep)
    W,rw,anchors=wheel(F,C,r); D,rd,blocks=expand(F,W,rw)
    CR=rows(C,r); checks=0;ext=0
    opt=10**9
    for x in product(range(F.q),repeat=n):
        a=[1]+list(x)+[0]*(r0-n-1)
        for (terms,b),Z in zip(E,chains):
            v=0
            for (j,c),z in zip(terms,Z):v=F.add[v][F.mul[c][x[j]]];a[z]=v
        s=encode(F,C0,a); cost=violation(F,x,E);opt=min(opt,cost)
        assert weight(s)==shift+cost
        a0=F.coefficients(CR,worddict(s));assert a0[0]==1 and encode(F,C,a0)==s
        w=encode(F,W,wheel_extend(F,a0,anchors)); assert weight(w)==3*weight(s)
        t=encode(F,D,extend(wheel_extend(F,a0,anchors),blocks)); assert weight(t)==weight(w)
        ext+=1
    for _ in range(80):
        a=[rng.randrange(F.q) for _ in range(rd)]; a[0]=1
        t=encode(F,D,a)
        for plurality in (False,True):
            b=round_to(a,blocks,plurality);w=encode(F,W,b)
            assert weight(w)<=weight(t)
            s=encode(F,C,b[:r]);assert 3*weight(s)<=weight(w) and weight(s)>=shift+opt
    for off,N,T,J,pairs,L in blocks:
        tests=[J,J+[0],J[:2],J[:-1],J[1:]]
        for pair in pairs[:2]:tests += [pair,[i for i in J if i not in pair]]
        tests += [rng.sample(J,rng.randrange(2,len(J))) for _ in range(2)]
        for X in tests:
            assert lambda_at(F,D,X,rd)>=2,(F.q,rd,X)
            checks+=1
    for _ in range(10):
        X=rng.sample(range(len(D)),rng.randrange(2,len(D)-1))
        assert lambda_at(F,D,X,rd)>=2;checks+=1
    return checks,ext,rd,len(D)


def test_graphs(rng):
    deletions=0;cutchecks=0
    for d in range(3,10):
        N,E,T,L=gadget(d); V=set(range(N))-set(T)
        E0=[(u,v) for u,v in E if u in V and v in V]+[(t+1,t+L-1) for t in T]
        assert len({tuple(sorted(e)) for e in E0})==len(E0)
        assert set(Counter(u for e in E0 for u in e).values())=={3}
        for k in range(3):
            for S in combinations(sorted(V),k):
                assert connected(V,E0,S);deletions+=1
        if d==3:
            # Every bipartition with both projected sides >=2 is 3-connected in
            # the suppressed graph. Check all equality partitions exactly.
            # Rank in a graph = |V|-number of connected components; DSU below.
            M=len(E);assert M==21
            series=[(1<<(i*L))|(1<<(i*L+L-1)) for i in range(d)]
            def rankmask(mask):
                parent=list(range(N));r=0
                def find(x):
                    while parent[x]!=x:x=parent[x]
                    return x
                while mask:
                    z=mask&-mask;u,v=E[z.bit_length()-1];mask^=z
                    a,b=find(u),find(v)
                    if a!=b:parent[a]=b;r+=1
                return r
            full=(1<<M)-1
            for X in range(1,1<<(M-1)):
                Y=full^X
                if X.bit_count()<2 or Y.bit_count()<2:continue
                lam=rankmask(X)+rankmask(Y)-(N-1)
                assert lam>=1
                if lam==1:assert X in series or Y in series,(X,Y,lam)
                cutchecks+=1
    return deletions,cutchecks


if __name__=='__main__':
    rng=Random(851210); graphchecks,eqseps=test_graphs(rng)
    print(f'{graphchecks} suppressed-gadget vertex deletions; {eqseps} exhaustive d=3 equality separations: PASS',flush=True)
    seps=extensions=systems=cols=0;maxrank=0;unmarked_systems=0;unmarked_seps=0;unmarked_extensions=0
    for F in (Field(2),Field(3),Field(2,2),Field(5),Field(3,2)):
        cases=[(1,[]),(1,[([],1)]),(1,[([(0,1)],0),([(0,F.q-1)],1)]),
               (2,[([(0,F.q-1),(1,1)],1),([(0,1)],0),([(1,1)],0)])]
        for _ in range(3):
            n=rng.randrange(1,3)
            E=[([(j,rng.randrange(1,F.q)) for j in sorted(rng.sample(range(n),rng.randrange(n+1)))],rng.randrange(F.q)) for _ in range(rng.randrange(1,4))]
            cases.append((n,E))
        for n,E in cases:
            s,e,r,c=test_system(F,n,E,rng);seps+=s;extensions+=e;maxrank=max(maxrank,r);cols+=c;systems+=1
            if min(violation(F,x,E) for x in product(range(F.q),repeat=n))>0:
                s,e,r,c=test_system(F,n,E,rng,False);unmarked_systems+=1;unmarked_seps+=s;unmarked_extensions+=e
        # Feasible branch of the marker-free reduction: K4 with one row omitted.
        K4=[{u:1,v:F.neg[1]} if v<3 else {u:1} for u,v in combinations(range(4),2)]
        assert F.rank(K4)==3 and min(weight(encode(F,K4,x)) for x in product(range(F.q),repeat=3) if any(x))==3
        assert all(len(rr)==3 for rr in rows(K4,3))
        print(f'GF({F.q}): {len(cases)} systems PASS',flush=True)
    print(f'{systems} systems, {seps} literal rank separations, {extensions} exact uniform extensions, {80*2*systems} rounding checks, {cols} columns, max rank {maxrank}: PASS',flush=True)
    print(f'{unmarked_systems} positive-distance marker-free systems, {unmarked_seps} separations, {unmarked_extensions} exact uniform extensions, {160*unmarked_systems} rounding checks; five K4 feasible-branch code spaces: PASS',flush=True)
