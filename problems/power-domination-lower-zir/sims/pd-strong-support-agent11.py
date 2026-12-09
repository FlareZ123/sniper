#!/usr/bin/env python3
"""Independent exact bit-mask checks for strong supports and cactus PD gaps."""
from functools import lru_cache
from itertools import combinations
import networkx as nx

class Masks:
    def __init__(self,G):
        self.V=list(G); self.i={v:i for i,v in enumerate(self.V)}
        self.n=len(self.V); self.U=(1<<self.n)-1
        self.N=tuple(self.mask(G[v]) for v in self.V)
        self.close=lru_cache(None)(self._close)
        self.zir=lru_cache(None)(self._zir)
    def mask(self,V):
        return sum(1<<self.i[v] for v in set(V))
    @staticmethod
    def bits(a):
        while a:
            b=a&-a; a-=b; yield b
    def _close(self,a):
        while True:
            add=0
            for b in self.bits(a):
                w=self.N[b.bit_length()-1]&~a
                if w and not w&(w-1): add|=w
            if not add:return a
            a|=add
    def _zir(self,a):
        return all(not self.close(a^b)&b for b in self.bits(a))
    def maximal(self,a):
        return self.zir(a) and all(not self.zir(a|b) for b in self.bits(self.U^a))
    def pd(self,a):
        b=a
        for x in self.bits(a): b|=self.N[x.bit_length()-1]
        return self.close(b)==self.U
    def fort(self,F):
        f=self.mask(F)
        return bool(f) and all((self.N[b.bit_length()-1]&f).bit_count()!=1 for b in self.bits(self.U^f))

def gadget(m,j=0):
    assert m>=2
    G=nx.Graph(); S=[]; D=[]; core=[]
    for i in range(2*m):
        s,p,d=(j,'s',i),(j,'p',i),(j,'d',i)
        w=(j,'w',i//2)
        G.add_edges_from([(s,p),(p,d),(p,w),(d,(j,'l',2*i)),(d,(j,'l',2*i+1)),(s,(j,'s', (i+1)%(2*m) if i%2 else (i-1)%(2*m)))])
        S.append(s);D.append(d);core.extend([s,w])
    return G,S,D,set(core)

def assemble(m,q,kind):
    G=nx.Graph(); S=[]; D=[]; C=[]
    for j in range(q):
        H,s,d,c=gadget(m,j); G.update(H);S+=s;D+=d;C.append(c)
    if kind=='bridge':
        for j in range(q-1):G.add_edge((j,'d',0),(j+1,'d',1))
        return G,S,D,C,[]
    k=1 if kind=='one' else 2
    spine=[('x',i) for i in range(k*q+2)];G.add_edges_from(zip(spine,spine[1:]))
    for j in range(q):
        for i in range(k):G.add_edge(spine[k*j+i+1],(j,'s',i))
    return G,S+[spine[0]],D,C,spine

def mandatory_extras(G,S,D,upper,expected,brute=False):
    M=Masks(G); assert M.maximal(M.mask(S));assert M.pd(M.mask(D+upper))
    assert len(upper)==expected
    if brute:
        pool=[v for v in G if v not in D and G.degree(v)>1]
        d=M.mask(D)
        for k in range(expected):
            for T in combinations(pool,k):assert not M.pd(d|M.mask(T)),(G,T)
    return M

def main():
    H,S,D,_=gadget(2); M=Masks(H)
    counts=[]; maxcounts=[]
    for k in range(5):
        z=a=0
        for T in combinations(H,k):
            b=M.mask(T)
            if M.zir(b):
                z+=1;a+=M.maximal(b)
            if k<=4: assert not M.pd(b)
        counts.append(z);maxcounts.append(a)
    assert M.pd(M.mask(D+[(0,'p',0)]))
    print('original: ZIr by size',counts,'maximal',maxcounts,'PD=5')
    assert counts==[1,22,223,1370,5463] and maxcounts==[0,0,0,0,5]
    atlas=0; maximal=0
    for G in nx.graph_atlas_g():
        M=Masks(G); strong=sum(sum(G.degree(u)==1 for u in G[v])>=2 for v in G)
        for a in range(1<<len(G)):
            if M.maximal(a):
                maximal+=1;assert a.bit_count()>=strong,(G,a,strong)
        atlas+=1
    print('strong-support bound:',atlas,'atlas graphs,',maximal,'maximal sets')
    cases=0
    for m in (2,3,4,6):
        for q in range(1,5):
            G,S,D,C,X=assemble(m,q,'bridge')
            assert nx.is_connected(G) and max(dict(G.degree()).values())<=4
            mandatory_extras(G,S,D,[(j,'p',0) for j in range(q)],q,brute=m==2 and q<=3);cases+=1
            G,S,D,C,X=assemble(m,q,'one')
            assert nx.is_connected(G) and max(dict(G.degree()).values())<=3
            assert nx.girth(G)==5*m
            assert nx.is_bipartite(G)==(m%2==0)
            n=len(X);r=n%3
            idx=list(range(1,n,3))
            if r==1:idx.append(n-1)
            upper=[X[i] for i in idx]
            mandatory_extras(G,S,D,upper,(n+2)//3,brute=m==2 and q<=3);cases+=1
    forts=0
    for q in range(1,9):
        G,S,D,C,X=assemble(2,q,'two')
        assert nx.is_connected(G) and max(dict(G.degree()).values())<=3
        upper=[X[2*j+1] for j in range(0,q,2)]
        if q%2==0:upper.append(X[-1])
        M=mandatory_extras(G,S,D,upper,q//2+1,brute=q<=3);cases+=1
        F=[C[0]|{X[0],X[1]},C[-1]|{X[-2],X[-1]}]
        F.extend(C[j]|C[j+1]|{X[2*j+2],X[2*j+3]} for j in range(q-1))
        for f in F:assert M.fort(f);forts+=1
    print('family checks:',cases,'two-attachment boundary forts:',forts)
if __name__=='__main__':main()
