#!/usr/bin/env python3
"""Deterministic diagnostic for the Agent12 all-slack six-round obstruction.
The proof is analytic.  This test constructs missing targets in every source
case, including two prescribed outside-block points, and independently tests
membership in the exact F6 base family by the matroid union rank formula.
No finite range is a premise of the theorem.
"""
from itertools import combinations_with_replacement
from collections import Counter
from random import Random
import argparse


def choose(S,n):
    assert 0<=n<=len(S),(n,len(S))
    return set(sorted(S)[:n])


def extend(U,S,n):
    assert U<=S and len(U)<=n<=len(S),(len(U),n,len(S))
    return U|choose(S-U,n-len(U))


def contain(U,S,n):
    """At least n elements, keeping all prescribed points."""
    return extend(U,S,max(n,len(U)))


def select_protected(A,B,R,X,Y,k,d):
    """Returns protected block P, fixed d+1-subset, and constructor label."""
    if not X&A: P,Q=A,B
    elif not X&B: P,Q=B,A
    else: P=Q=None
    if P is not None:
        S=P-Y if len(Y&P)<k-d else P
        return P,Q,choose(S,d+1),'I'
    c=len(X&R)
    if c>d:
        for P,Q in [(A,B),(B,A)]:
            forbidden=set()
            for S in (X,Y):
                if len(S&P)<k-d and (len(S&Q)<=d or len(S&R)<=d):forbidden|=S&P
            if not X&Y and len(P-X-Y)>d:forbidden|=(X|Y)&P
            if len(forbidden)<=k-d-1:return P,Q,choose(P-forbidden,d+1),'II'
        raise AssertionError('no protected block in case II')
    P,Q=(A,B) if len(X&A)>=len(X&B) else (B,A)
    x,y=len(P&X),len(Q&X);z=k-x
    assert x>2*d-c
    if y>d:
        if len(Y&P)>=k-d:return P,Q,choose(P,d+1),'IIIa-highY'
        if not X&Y and len(P-X-Y)>d:return P,Q,choose(P-X-Y,d+1),'IIIa-disj'
        S=P&X-Y
        U=choose(S,min(d+1,len(S)))
        U|=choose(P-X-Y,d+1-len(U))
        return P,Q,U,'IIIa-maxX'
    if len(Y&P)>d:
        # Protect the SMALL-X block (swap).
        U=Q&X
        pool=Q-X if len(Y&Q)>=k-d else Q-X-Y
        U|=choose(pool,d+1-y)
        return Q,P,U,'IIIb-highY'
    a=max(0,z-d);assert a<=y
    U=choose(P-X-Y,a)|choose((P&X)-Y,d+1-a)
    return P,Q,U,'IIIb-lowY'


def build_target(P,Q,R,X,Y,U,case,k,d,prescribed):
    """U is fixed for the entire family; prescribed <=2 in Q union R."""
    assert U<=P and len(U)==d+1 and len(prescribed)<=2 and prescribed<=Q|R
    preQ=prescribed&Q; preR=prescribed&R
    c=len(X&R); D=(P|Q)-X; XC=X&(P|Q)
    def finish(V,W):
        T=U|V|W
        assert V<=Q and W<=R and len(T)==k and prescribed<=T
        assert d+1<=len(V)<k-d,(case,k,d,len(V))
        assert len(T&P)==d+1
        return T
    if case in ('I','II'):
        must=set(prescribed)
        for S in ((Y,) if case=='I' else (X,Y)):
            if not U&S:must|=choose(S-P,1)
        V0=must&Q;W0=must&R
        V=extend(V0,Q,d+1);W=extend(W0,R,k-2*d-2)
        T=finish(V,W)
        # In case II avoid at most the two manual sources by changing Q.
        if case=='II' and (T==X or T==Y):
            for a in sorted(V-V0):
                for b in sorted(Q-V):
                    T2=finish(V-{a}|{b},W)
                    if T2!=X and T2!=Y:return T2
            raise AssertionError('no alternative target')
        return T
    if case.startswith('IIIa'):
        a=len(U&X);assert len(Q&X)>d and len(Q-X)>d
        V=contain(preQ&X,Q&X,d+1-a)|contain(preQ-X,Q-X,a)
        W0=set(preR)
        if not (U|V)&Y:
            # choose a Y point outside P, keeping quota flexible.
            if Y&Q:V|=choose(Y&Q,1)
            else:W0|=choose(Y&R,1)
        W=extend(W0,R,k-len(U)-len(V))
        T=finish(V,W)
        assert len(T&D)>d and len(T&XC)>d and T&Y
        return T
    if case=='IIIb-highY':
        # The protected P here is the small-X block, Q the large-X block.
        y=len(X&P); assert 1<=y<=d and len(Y&Q)>d and X&P<=U
        h=0 if len(Y&P)>=k-d else len(X&P&Y)
        V=set(preQ)|choose(Q-X,y)|choose(Q-Y,h)
        if not (U|V)&Y:V|=choose(Y&Q,1)
        V=contain(V,Q,d+1)
        W0=set(preR)
        if not X&Y:W0|=choose(R-X-Y,d+1)
        W=extend(W0,R,k-len(U)-len(V))
        T=finish(V,W)
        assert len(T&D)>d and T&X and T&Y
        if len(Y&P)<k-d:assert len((T&(P|Q))-Y)>d
        if not X&Y:assert len(T&R-X-Y)>d
        return T
    assert case=='IIIb-lowY'
    y=len(X&Q);z=len(P-X);a=max(0,z-d);h=len(Q&X&Y);b=y-h;s=a-b
    Vx=(Q&X)-Y | (preQ&X&Y)
    Vx=contain(Vx,Q&X,a)
    Vd=contain(preQ-X,Q-X,d+1-a)
    V=Vx|Vd
    W0=set(preR)
    if s>0:W0|=choose(R-Y,h)
    if not (U|V|W0)&Y:
        if Y&Q:V|=choose(Y&Q,1)
        else:W0|=choose(Y&R,1)
    W=extend(W0,R,k-len(U)-len(V))
    T=finish(V,W)
    assert len(T&D)>d and len(T&XC)>d and len(P-X-T)<=d and not U&Y and T&Y
    assert len((T&XC)-Y)+max(0,len((T&R)-Y)-(d-c))>d
    return T


class ExactF6:
    """Independent numerical rank-clause recurrence (all pair types included)."""
    def __init__(self,A,B,R,X,Y,k,d):
        cells=[]
        for S in (A,B,R):
            for x in (False,True):
                for y in (False,True):
                    C={u for u in S if (u in X)==x and (u in Y)==y}
                    if C:cells.append(C)
        self.cells=cells;self.k=k;self.d=d;self.all=(1<<len(cells))-1
        def mask(S):return sum(1<<i for i,C in enumerate(cells) if C<=S)
        self.cap=[0]*(self.all+1)
        for m in range(1,self.all+1):
            bit=m&-m;self.cap[m]=self.cap[m^bit]+len(cells[bit.bit_length()-1])
        a,b,x,y=map(mask,(A,B,X,Y))
        f3=[]
        for s in (a,b,x):self.add(f3,self.manual(s))
        self.add(f3,self.force(self.manual(a),self.manual(b)))
        f4=f3[:];self.add(f4,self.manual(y));self.prop(f3,f4)
        f5=f4[:];self.prop(f4,f5)
        self.f5=f5
        # All final pair constraints. Removing duplicate (mask, bound) pairs is harmless.
        self.pairs=[]
        for p,q in combinations_with_replacement(f5,2):
            constraints={}
            for m,u in p:
                for n,v in q:
                    j=m&n;bound=self.cap[j]-d-u-v
                    constraints[j]=max(bound,constraints.get(j,0))
            self.pairs.append(tuple((j,b) for j,b in constraints.items() if b>0))
    def norm(self,p):
        q={0:0,self.all:self.k}
        for m,c in p:q[m]=min(c,q.get(m,c))
        pairs=sorted(q.items());out=[]
        for i,(m,c) in enumerate(pairs):
            if not any(j!=i and v+self.cap[m&~n]<=c and (c+self.cap[n&~m]>v or j<i)
                       for j,(n,v) in enumerate(pairs)):out.append((m,c))
        return tuple(out)
    def manual(self,s):return self.norm([(self.all^s,0)])
    def force(self,p,q):
        if p is None or q is None:return None
        out=[]
        for m,u in p:
            for n,v in q:
                j=self.all^(m&n);c=u+v+self.cap[j]-2*self.k
                if c<0:return None
                if c<self.k and c<self.cap[j]:out.append((j,c))
        return self.norm(out)
    def subset(self,p,q):
        return all(any(u+self.cap[n&~m]<=v for m,u in p) for n,v in q)
    def add(self,F,p):
        if p is None:return
        if any(self.subset(p,q) for q in F):return
        F[:]=[q for q in F if not self.subset(q,p)];F.append(p)
    def prop(self,F,G):
        for p,q in combinations_with_replacement(F,2):self.add(G,self.force(p,q))
    def burned(self,T):
        a=[len(T&C) for C in self.cells];occ={0:0}
        def o(m):
            if m not in occ:
                b=m&-m;occ[m]=a[b.bit_length()-1]+o(m^b)
            return occ[m]
        if any(all(o(m)<=c for m,c in p) for p in self.f5):return True
        return any(all(o(m)>=b for m,b in p) for p in self.pairs)


def random_subset(rng,S,n):return set(rng.sample(sorted(S),n))


def random_schedule(rng,k,d):
    A=set(range(k));B=set(range(k,2*k));R=set(range(2*k,3*k+d));E=A|B|R
    # Deliberately sample all X occupancy regimes, including boundary values.
    typ=rng.randrange(8)
    if typ==0:x,y,c=0,k-rng.randrange(k+1),0;c=k-y
    elif typ==1:x,y,c=0,0,k
    elif typ in (2,3):
        c=rng.choice([0,1,d-1,d]);y=rng.choice([1,d-1,d,d+1,min(2*d,k-c-1)])
        y=min(y,k-c-1);x=k-c-y
    elif typ==4:
        c=rng.randrange(d+1,k-1);y=rng.randrange(1,k-c);x=k-c-y
    elif typ==5:
        c=rng.randrange(0,d+1);y=rng.randrange(1,k-c);x=k-c-y
    else:
        c=rng.randrange(k+1);x=rng.randrange(k-c+1);y=k-c-x
    if rng.randrange(2):x,y=y,x
    X=random_subset(rng,A,x)|random_subset(rng,B,y)|random_subset(rng,R,c)
    typ=rng.randrange(6)
    if typ==0:Y=random_subset(rng,E-X,k)
    elif typ==1:Y=random_subset(rng,E,k)
    elif typ==2:
        p=rng.choice([0,1,d-1,d,d+1,k-d-1,k-d,k-d+1,k]);q=rng.randrange(k-p+1)
        if rng.randrange(2):p,q=q,p
        Y=random_subset(rng,A,p)|random_subset(rng,B,q)|random_subset(rng,R,k-p-q)
    elif typ==3:
        # Favor overlap with X or with its complement.
        t=rng.choice([0,1,d,d+1,k-d,k-1,k]);Y=random_subset(rng,X,t)|random_subset(rng,E-X,k-t)
    elif typ==4:
        S=rng.choice([A,B,R]);p=rng.choice([0,d,d+1,k-d,k]);Y=random_subset(rng,S,p)|random_subset(rng,E-S,k-p)
    else:
        Y=random_subset(rng,E,k)
    return A,B,R,X,Y


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--schedules',type=int,default=3000);ap.add_argument('--pairs',type=int,default=20);ap.add_argument('--seed',type=int,default=12062026);args=ap.parse_args()
    rng=Random(args.seed);counts=Counter();targets=0;max_templates=0
    for i in range(args.schedules):
        d=rng.choice([5,6,7,8,10,15,20,50]);k=rng.choice([4*d+2,4*d+3,5*d,6*d+4,9*d+1])
        A,B,R,X,Y=random_schedule(rng,k,d)
        P,Q,U,case=select_protected(A,B,R,X,Y,k,d)
        exact=ExactF6(A,B,R,X,Y,k,d);max_templates=max(max_templates,len(exact.f5))
        for j in range(args.pairs):
            prescribed=random_subset(rng,Q|R,2)
            try:
                T=build_target(P,Q,R,X,Y,U,case,k,d,prescribed)
                assert not exact.burned(T),'target unexpectedly burned'
            except Exception:
                print('FAIL',i,j,k,d,case,'A=',sorted(A),'B=',sorted(B),'R=',sorted(R),'X=',sorted(X),'Y=',sorted(Y),'U=',sorted(U),'prescribed=',sorted(prescribed),flush=True);raise
            targets+=1
        counts[case]+=1
        if (i+1)%500==0:print('checked',i+1,'schedules',targets,'targets',dict(counts),flush=True)
    print('PASS',args.schedules,'schedules',targets,'missing targets with prescribed pairs',dict(sorted(counts.items())),'max F5 templates',max_templates,flush=True)

if __name__=='__main__':main()
