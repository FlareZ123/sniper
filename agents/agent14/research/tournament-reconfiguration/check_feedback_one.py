#!/usr/bin/env python3
"""Finite literal checks of the A14 feedback-vertex-one gateway theorem."""
from itertools import product, combinations
from random import Random
from check_gateway_reachability import literal

def mask(xs):
    return sum(1<<i for i in xs)

def tup(z):
    return tuple(i for i in range(z.bit_length()) if z>>i&1)

def le(a,b):
    return len(a)==len(b) and all(x<=y for x,y in zip(a,b))

class Hub:
    # Exceptional vertex is N; word[i]=1 iff x->i.
    def __init__(self,word):
        self.word=tuple(word);self.N=len(word);self.x=1<<self.N
        self.O=tuple(i for i,b in enumerate(word) if b)
        self.I=tuple(i for i,b in enumerate(word) if not b)
        self.adj=tuple(sum(1<<j for j in range(i+1,self.N)) |
                       (0 if word[i] else self.x) for i in range(self.N))+(mask(self.O),)
        assert word[0] and not word[-1]
    def comp(self,z):
        inds=tup(z); seen_o=False
        for i in inds:
            if self.word[i]:seen_o=True
            elif seen_o:return False
        return True
    def exchange(self,U,u,w):
        target=U^(1<<u)^(1<<w)
        assert self.comp(U) and self.comp(target)
        N=self.N
        if u<w: moves=[(u,w)]
        elif not self.word[u] and self.word[w]:moves=[(N,w),(u,N)]
        elif not self.word[u] and not self.word[w]:moves=[(N,0),(0,w),(u,N)]
        elif self.word[u] and self.word[w]:moves=[(N,w),(u,N-1),(N-1,N)]
        else:moves=[(N,0),(0,w),(u,N-1),(N-1,N)]
        s=self.x|U
        for a,b in moves:
            assert s>>a&1 and not s>>b&1 and self.adj[a]>>b&1
            s^=(1<<a)|(1<<b)
            if s&self.x:assert self.comp(s^self.x)
        assert s==self.x|target
    def preprocess(self,k):
        cs=[]
        for t in range(self.N+1):
            c=tuple(i for i in range(self.N) if (i<t and not self.word[i]) or (i>=t and self.word[i]))
            if len(c)>=k-1:cs.append(c)
        es=[];ds=[]
        for c in cs:
            e=[];d=[]
            for v in self.O:
                r=tuple(i for i in c if i!=v)
                if len(r)>=k-1:e.append(tuple(sorted(r[:k-1]+(v,))))
            for u in self.I:
                r=tuple(i for i in c if i!=u)
                if len(r)>=k-1:d.append(tuple(sorted(r[len(r)-(k-1):]+(u,))))
            es.append(e);ds.append(d)
        adj=[]
        for i,c in enumerate(cs):
            adj.append(tuple(j for j,b in enumerate(cs) if len(set(c)&set(b))>=k-2 or
                             any(le(e,d) for e in es[i] for d in ds[j])))
        return [mask(c) for c in cs],es,ds,adj
    def reachable(self,k,s,ss,data):
        if k<=1:return set(ss)
        cs,es,ds,adj=data
        if s&self.x:
            u=s^self.x
            start=[j for j,c in enumerate(cs) if u&~c==0]
        else:
            a=tup(s)
            start=[j for j,d in enumerate(ds) if any(le(a,b) for b in d)]
        todo=list(start);seen=set(start)
        for i in todo:
            for j in adj[i]:
                if j not in seen:seen.add(j);todo.append(j)
        ans=set()
        for b in ss:
            if b&self.x:
                u=b^self.x
                if any(u&~cs[j]==0 for j in seen):ans.add(b)
            else:
                y=tup(b)
                if (not s&self.x and le(tup(s),y)) or any(le(e,y) for j in seen for e in es[j]):
                    ans.add(b)
        return ans

def check(word):
    h=Hub(word);pairs=0;ex=0;configs=0
    for U in range(1<<h.N):
        if h.comp(U):
            for u in tup(U):
                for w in range(h.N):
                    if U>>w&1==0 and h.comp(U^(1<<u)^(1<<w)):
                        h.exchange(U,u,w);ex+=1
    for k in range(h.N+2):
        r=literal(h.adj,k)
        data=h.preprocess(k) if k>=2 else None
        for s,expected in r.items():
            got=h.reachable(k,s,r,data)
            assert got==expected,("reach",word,k,s,sorted(got^expected))
            pairs+=len(r);configs+=1
    return configs,pairs,ex

def main():
    words=states=pairs=ex=0
    for N in range(2,9):
        for middle in product((0,1),repeat=N-2):
            a,b,c=check((1,)+middle+(0,));words+=1;states+=a;pairs+=b;ex+=c
    rng=Random(1415)
    for N in (9,10):
        for _ in range(12):
            a,b,c=check((1,)+tuple(rng.randrange(2) for _ in range(N-2))+(0,))
            words+=1;states+=a;pairs+=b;ex+=c
    print("PASS words",words,"source configurations",states,"ordered pairs",pairs,"explicit exchanges",ex)

if __name__=="__main__":main()
