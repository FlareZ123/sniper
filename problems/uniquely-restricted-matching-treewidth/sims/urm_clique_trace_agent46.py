#!/usr/bin/env python3
"""URM by compressed bridge-deletion traces of clique expressions.
Diagnostic implementation; standard Python, no graph library needed.
Expression: ('v',label), ('u',left,right), ('r',i,j,child), ('j',i,j,child).
"""
from functools import lru_cache
from itertools import combinations
import argparse, random, time

def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l

def pair(a,b): return (a,b) if a<=b else (b,a)

def irredundant(e,k):
    # Top-down map: F is all label pairs that are completely joined later.
    def go(t,F):
        op=t[0]
        if op=='v': return t
        if op=='u': return ('u',go(t[1],F),go(t[2],F))
        i,j,c=t[1:]; p=pair(i,j)
        if op=='j':
            child=go(c,F|{p})
            return child if p in F else ('j',i,j,child)
        if op=='r':
            m=[j if a==i else a for a in range(k)]
            return ('r',i,j,go(c,{(a,b) for a in range(k) for b in range(a+1,k) if m[a]!=m[b] and pair(m[a],m[b]) in F}))
        raise ValueError(op)
    return go(e,frozenset())

def eval_expr(e,k,check_irredundant=False):
    op=e[0]
    if op=='v': return [e[1]],[0]
    if op=='u':
        x,a=eval_expr(e[1],k,check_irredundant);y,b=eval_expr(e[2],k,check_irredundant)
        return x+y,a+[r<<len(x) for r in b]
    i,j,c=e[1:]; labels,adj=eval_expr(c,k,check_irredundant)
    if op=='r': return [j if a==i else a for a in labels],adj
    if op!='j' or i==j:raise ValueError(e)
    I=[v for v,a in enumerate(labels) if a==i];J=[v for v,a in enumerate(labels) if a==j]
    for v in I:
        for w in J:
            if check_irredundant: assert not ((adj[v]>>w)&1), ('redundant',e,v,w)
            adj[v]|=1<<w;adj[w]|=1<<v
    return labels,adj

def oracle(adj):
    n=len(adj)
    @lru_cache(None)
    def count(S):
        if not S:return 1
        v=(S&-S).bit_length()-1;T=S^(1<<v);r=0
        for w in bits(adj[v]&T):
            r+=count(T^(1<<w))
            if r>=2:return 2
        return r
    for s in range(n-(n%2),-1,-2):
        if any(count(sum(1<<v for v in X))==1 for X in combinations(range(n),s)):return s//2
    raise AssertionError

class Solver:
    def __init__(self,k,check=True):
        self.k=k;self.q=2*k;self.z=(0,)*self.q;self.peak=0;self.total=0;self.check=check;self.hidden=0;self.dominated=0;self.reconnect=0;self.sync=0
    def OR(self,a,b):return tuple(x|y for x,y in zip(a,b))
    def normalize(self,U,P,E,O):
        """Trace = (pending mask, initial relation, visible events, first obligations).
        Event (pending group mask, cut relation, after relation); group 0 means owned.
        Obligation (a,b,slot); slots 2i gap before event i, 2i+1 cut at i.
        A hidden block's first obligations share its constant relation at the gap.
        """
        E2=[];slots={0:0};before=P
        for i,(g,C,A) in enumerate(E):
            if self.check:
                assert all(not(c&~b or a&~c) for b,c,a in zip(before,C,A))
                assert not g or C==before
            j=len(E2)
            if not g and before==C==A:
                slots[2*i+1]=slots[2*i+2]=2*j;self.hidden+=1
            else:
                E2.append((g,C,A));slots[2*i+1]=2*j+1;slots[2*i+2]=2*j+2
            before=A
        if self.check:assert before==self.z
        first={}
        for a,b,s in O:
            p=pair(a,b);t=slots[s]
            self.dominated+=p in first
            first[p]=min(t,first.get(p,t))
        out=(U,P,tuple(E2),tuple((a,b,s) for (a,b),s in sorted(first.items())))
        if self.check:
            u=0
            for g,_,_ in E2:
                assert not u&g and g.bit_count()<=2;u|=g
            assert u==U
            for a,b,s in out[3]:
                R=self.at(out,s);assert (R[a]>>a)&1 and (R[b]>>b)&1
        return out
    def at(self,T,s):
        _,P,E,_=T
        if s==0:return P
        return E[s//2][1] if s%2 else E[s//2-1][2]
    @lru_cache(None)
    def proj(self,P,m):
        R=[0]*self.q
        for a in range(self.q):
            for b in bits(P[a]):R[m[a]]|=1<<m[b]
        return tuple(R)
    def project(self,T,m,U,groupmap):
        _,P,E,O=T
        return self.normalize(U,self.proj(P,m),[(groupmap(g),self.proj(C,m),self.proj(A,m)) for g,C,A in E],[(m[a],m[b],s) for a,b,s in O])
    @lru_cache(None)
    def add(self,P,J):
        """Add all edges between each distinct type pair in J.
        Return updated relation, type-expansion masks, active-component IDs (-1 inactive).
        """
        q=self.q;active=0;H=[0]*q
        for a,b in J:
            if (P[a]>>a)&1 and (P[b]>>b)&1:
                active|=(1<<a)|(1<<b);H[a]|=1<<b;H[b]|=1<<a
        for a in bits(active):H[a]|=P[a]&active
        R=list(P);f=[1<<a for a in range(q)];comp=[-1]*q;remain=active
        while remain:
            seed=remain&-remain;A=seed;todo=seed
            while todo:
                x=(todo&-todo);todo^=x;a=x.bit_length()-1
                new=H[a]&~A;A|=new;todo|=new
            remain&=~A;U=0
            for a in bits(A):U|=P[a]
            for a in bits(A):f[a]=U;comp[a]=seed.bit_length()-1
            for a in bits(U):R[a]|=U
        return tuple(R),tuple(f),tuple(comp)
    def combine(self,T1,T2):
        U1,P1,E1,O1=T1;U2,P2,E2,O2=T2
        if U1&U2:return
        M1={};M2={}
        for a,b,s in O1:M1.setdefault(s,[]).append((a,b))
        for a,b,s in O2:M2.setdefault(s,[]).append((a,b))
        def go(i,j,P,Q,E,O):
            m=len(E)
            if i==len(E1) and j==len(E2):
                oo=O+[(a,b,2*m) for a,b in M1.get(2*i,[])]+[(a,b,2*m) for a,b in M2.get(2*j,[])]
                yield self.normalize(U1|U2,self.OR(P1,P2),E,oo);return
            if i<len(E1):
                g,C,A=E1[i];oo=O+[(a,b,2*m) for a,b in M1.get(2*i,[])]+[(a,b,2*m+1) for a,b in M1.get(2*i+1,[])]
                yield from go(i+1,j,A,Q,E+[(g,self.OR(C,Q),self.OR(A,Q))],oo)
            if j<len(E2):
                g,C,A=E2[j];oo=O+[(a,b,2*m) for a,b in M2.get(2*j,[])]+[(a,b,2*m+1) for a,b in M2.get(2*j+1,[])]
                yield from go(i,j+1,P,A,E+[(g,self.OR(P,C),self.OR(P,A))],oo)
            if i<len(E1) and j<len(E2):
                g,C,A=E1[i];h,D,B=E2[j]
                if g.bit_count()==h.bit_count()==1:
                    self.sync+=1
                    oo=O+[(a,b,2*m) for a,b in M1.get(2*i,[])+M2.get(2*j,[])]+[(a,b,2*m+1) for a,b in M1.get(2*i+1,[])+M2.get(2*j+1,[])]
                    yield from go(i+1,j+1,A,B,E+[(g|h,self.OR(C,D),self.OR(A,B))],oo)
        yield from go(0,0,P1,P2,[],[])
    def joins(self,T,i,j):
        U,P,E,O=T;k=self.k
        I=[i,k+i];J0=[j,k+j]
        J=tuple(sorted(pair(a,b) for a in I for b in J0))
        # In an irredundant expression, no previously chosen edge is re-added.
        Q=self.add(P,J)[0];EE=[(g,self.add(C,J)[0],self.add(A,J)[0]) for g,C,A in E];OO=[]
        for a,b,s in O:
            _,f,c=self.add(self.at(T,s),J)
            if c[a]>=0 and c[a]==c[b]:
                self.reconnect+=1;return
            OO.extend((x,y,s) for x in bits(f[a]) for y in bits(f[b]))
        yield self.normalize(U,Q,EE,OO),0
        want=(1<<i)|(1<<j)
        if U&want!=want:return
        z=next((x for x,(g,_,_) in enumerate(E) if g==want),None)
        if z is None:return
        e=pair(k+i,k+j);Jcut=tuple(p for p in J if p!=e)
        before=self.at(T,2*z);C=self.add(before,Jcut)[0]
        if (C[k+i]>>(k+j))&1:return
        _,_,A=EE[z];FF=list(EE);FF[z]=(0,C,A)
        OO2=OO+[(a,b,2*z+1) for a in bits(C[k+i]) for b in bits(C[k+j])]
        m=list(range(self.q));m[k+i]=i;m[k+j]=j;m=tuple(m)
        # Do not normalize before clearing these tags: the raw event is now owned.
        yield self.normalize(U^want,self.proj(Q,m),[(g,self.proj(C0,m),self.proj(A0,m)) for g,C0,A0 in FF],[(m[a],m[b],s) for a,b,s in OO2]),1
    def dp(self,e):
        op=e[0];out={}
        def put(T,s):
            if s>out.get(T,-1):out[T]=s
        if op=='v':
            i=e[1];P=list(self.z);P[self.k+i]=1<<(self.k+i);P=tuple(P)
            put((0,self.z,(),()),0);put(self.normalize(1<<i,P,[(1<<i,P,self.z)],[]),0)
        elif op=='u':
            d1=self.dp(e[1]);d2=self.dp(e[2])
            for a,s in d1.items():
                for b,t in d2.items():
                    if not a[0]&b[0]:
                        for c in self.combine(a,b):put(c,s+t)
        elif op=='r':
            i,j,c=e[1:];d=self.dp(c)
            if i==j:return d
            m=list(range(self.q));m[i]=j;m[self.k+i]=self.k+j;m=tuple(m)
            def gm(g):return (g^(1<<i))|(1<<j) if g&(1<<i) else g
            for T,s in d.items():
                U=T[0]
                if U&(1<<i) and U&(1<<j):continue
                put(self.project(T,m,gm(U),gm),s)
        elif op=='j':
            i,j,c=e[1:];d=self.dp(c)
            for T,s in d.items():
                for S,t in self.joins(T,i,j):put(S,s+t)
        else:raise ValueError(e)
        self.peak=max(self.peak,len(out));self.total+=len(out)
        return out
    def solve(self,e):
        d=self.dp(irredundant(e,self.k));return max(s for T,s in d.items() if not T[0])

def graph_expr(n,edges):
    e=('v',0)
    for i in range(1,n):e=('u',e,('v',i))
    for i,j in edges:e=('j',i,j,e)
    return e

def random_expr(n,k,rng):
    def gen(n):
        if n==1:t=('v',rng.randrange(k))
        else:
            m=rng.randrange(1,n);t=('u',gen(m),gen(n-m))
        for _ in range(rng.randrange(0,5)):
            i,j=rng.sample(range(k),2)
            t=('j' if rng.random()<0.65 else 'r',i,j,t)
        return t
    return gen(n)

def check(e,k):
    orig=eval_expr(e,k)[1];norm=eval_expr(irredundant(e,k),k,True)[1]
    assert orig==norm,('normalization',e,orig,norm)
    s=Solver(k);actual=s.solve(e);expected=oracle(orig)
    assert actual==expected,('mismatch',e,k,actual,expected,orig)
    # lru caches reference the solver; clear at end to cap memory.
    s.add.cache_clear();s.proj.cache_clear()
    return s.peak,s.total,s.hidden,s.dominated,s.reconnect,s.sync

def main():
    p=argparse.ArgumentParser();p.add_argument('--exhaustive-n',type=int,default=4);p.add_argument('--random',type=int,default=250);p.add_argument('--max-random-n',type=int,default=7);p.add_argument('--seed',type=int,default=20261205);a=p.parse_args();rng=random.Random(a.seed);start=time.monotonic();cnt=0;peak=0;total=0;hidden=dominated=reconnect=sync=0
    for n in range(1,a.exhaustive_n+1):
        E=list(combinations(range(n),2));N=1<<len(E)
        for m in range(N):
            x,y,h,d,r,z=check(graph_expr(n,[e for i,e in enumerate(E) if (m>>i)&1]),n);peak=max(peak,x);total+=y;hidden+=h;dominated+=d;reconnect+=r;sync+=z;cnt+=1
        print(f'all labeled graphs n={n}: {N} PASS; cumulative={cnt}, peak={peak}, time={time.monotonic()-start:.3f}s',flush=True)
    for i in range(a.random):
        k=rng.randrange(2,5);n=rng.randrange(2,a.max_random_n+1);x,y,h,d,r,z=check(random_expr(n,k,rng),k);peak=max(peak,x);total+=y;hidden+=h;dominated+=d;reconnect+=r;sync+=z
        if (i+1)%50==0:print(f'random {i+1} PASS; peak={peak}, time={time.monotonic()-start:.3f}s',flush=True)
    print(f'PASS exhaustive={cnt} random={a.random} seed={a.seed} peak={peak} total_states={total} hidden_events={hidden} dominated_obligations={dominated} rejected_reconnections={reconnect} synchronized_events={sync} time={time.monotonic()-start:.3f}s')
if __name__=='__main__':main()
