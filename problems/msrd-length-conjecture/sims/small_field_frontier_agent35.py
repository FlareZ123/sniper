#!/usr/bin/env python3
"""Exact small-field MSRD frontier, A35. Python 3, no dependencies.

Usage: python small_field_frontier_agent35.py [8|9|16-four|16-two|16-one|16-rank3|27|all]
Each census uses the determinant selection criterion for dimension four.
"""
from itertools import combinations, product
from functools import lru_cache
import sys

class Field:
    def __init__(self,p,m,mod):
        self.p,self.m,self.Q=p,m,p**m
        Q=self.Q
        def digits(a):
            v=[]
            for _ in range(m): v.append(a%p); a//=p
            return v
        def enc(v): return sum(x*p**i for i,x in enumerate(v))
        def add(a,b): return enc([(x+y)%p for x,y in zip(digits(a),digits(b))])
        def mul(a,b):
            c=[0]*(2*m-1)
            for i,x in enumerate(digits(a)):
                for j,y in enumerate(digits(b)): c[i+j]=(c[i+j]+x*y)%p
            for i in range(2*m-2,m-1,-1):
                for j in range(m): c[i-m+j]=(c[i-m+j]-c[i]*mod[j])%p
            return enc(c[:m])
        self.A=[[add(a,b) for b in range(Q)] for a in range(Q)]
        self.M=[[mul(a,b) for b in range(Q)] for a in range(Q)]
        self.neg=[next(b for b in range(Q) if self.A[a][b]==0) for a in range(Q)]
        self.I=[0]+[next(b for b in range(1,Q) if self.M[a][b]==1) for a in range(1,Q)]
    def power(self,a,n):
        y=1
        while n:
            if n&1:y=self.M[y][a]
            a=self.M[a][a];n//=2
        return y
    def sc(self,s,v):return tuple(self.M[s][x] for x in v)
    def add(self,v,w):return tuple(self.A[x][y] for x,y in zip(v,w))
    def norm(self,v):
        c=next((x for x in v if x),0)
        return self.sc(self.I[c],v) if c else v
    def lin(self,vs,cs):
        y=(0,)*len(vs[0])
        for v,c in zip(vs,cs):y=self.add(y,self.sc(c,v))
        return y
    def dot(self,a,b):
        A,M=self.A,self.M
        return A[A[M[a[0]][b[0]]][M[a[1]][b[1]]]][A[M[a[2]][b[2]]][M[a[3]][b[3]]]]
    def det3(self,a,b,c):
        A,M,N=self.A,self.M,self.neg
        x=M[a[0]][A[M[b[1]][c[2]]][N[M[b[2]][c[1]]]]]
        y=M[a[1]][A[M[b[2]][c[0]]][N[M[b[0]][c[2]]]]]
        z=M[a[2]][A[M[b[0]][c[1]]][N[M[b[1]][c[0]]]]]
        return A[A[x][y]][z]
    def normal(self,a,b,c):
        v=tuple(self.det3([a[i] for i in range(4) if i!=j],[b[i] for i in range(4) if i!=j],[c[i] for i in range(4) if i!=j]) for j in range(4))
        return self.norm(tuple(self.neg[x] if j%2 else x for j,x in enumerate(v)))

def bits(n):
    while n:
        l=n&-n;yield l.bit_length()-1;n^=l

def projective(q,d):
    return [(0,)*i+(1,)+z for i in range(d) for z in product(range(q),repeat=d-i-1)]

def rank3_pairs(q):
    D=projective(q,3)
    return [tuple([v for v in D if sum(x*y for x,y in zip(n,v))%q==0][:2]) for n in D]

E=[tuple(int(i==j) for i in range(4)) for j in range(4)]

def old_geometry(F,B,kind):
    # Each listed representative is a basis for a possible selection span.
    P=[(1,t,0,0) for t in B]+[E[1]]
    R=[(0,0,1,t) for t in B]+[E[3]]
    if kind=='two':
        one=P+R;two=[tuple(E[:2]),tuple(E[2:])]+list(product(P,R))
        three=[(*E[:2],v) for v in R]+[(v,*E[2:]) for v in P]
    elif kind=='one':
        one=P+E[2:];two=[tuple(E[:2]),tuple(E[2:])]+list(product(P,E[2:]))
        three=[(*E[:2],v) for v in E[2:]]+[(v,*E[2:]) for v in P]
    elif kind=='rank3':
        D=[v+(0,) for v in projective(2,3)]
        P2=[(a+(0,),b+(0,)) for a,b in rank3_pairs(2)]
        one=D+[E[3]];two=P2+[(v,E[3]) for v in D]
        three=[tuple(E[:3])]+[(a,b,E[3]) for a,b in P2]
    else: raise ValueError(kind)
    return one,two,three

def candidate_points(F,three):
    ns={F.normal(*v) for v in three};assert all(any(n) for n in ns)
    return [v for a,b,c in product(range(F.Q),repeat=3) if all(F.dot(n,v:=(1,a,b,c)) for n in ns)]

def singleton_census(F,B,kind,u,expected):
    one,two,three=old_geometry(F,B,kind)
    V=candidate_points(F,three);assert u in V
    def compatible(a,b):return all(F.dot(F.normal(x,y,a),b) for x,y in two)
    V=[u]+[v for v in V if v!=u and compatible(u,v)]
    N=len(V);FULL=(1<<N)-1
    @lru_cache(None)
    def mask(n):return sum(1<<j for j,v in enumerate(V) if F.dot(n,v))
    @lru_cache(None)
    def pairmask(i,j):
        m=FULL
        for w in one:m &= mask(F.normal(V[i],V[j],w))
        return m
    edges=[]
    for i,a in enumerate(V):
        m=FULL
        for x,y in two:m &= mask(F.normal(a,x,y))
        edges.append(m & (FULL ^ ((1<<(i+1))-1)))
    counts=[0]*20;witness={}
    def rec(S,C):
        counts[len(S)]+=1;witness.setdefault(len(S),S)
        for i in bits(C):
            D=C&edges[i]
            for j in S:D &= pairmask(j,i)
            for j,k in combinations(S,2):D &= mask(F.normal(V[j],V[k],V[i]))
            rec(S+[i],D)
    rec([0],edges[0])
    out=(N,sum(e.bit_count() for e in edges),counts[:max(witness)+1])
    print('singleton',F.Q,B,kind,u,out,'max witness',[V[i] for i in witness[max(witness)]],flush=True)
    assert out==expected,(out,expected)

def four16(F,B):
    # Third full rank-two block after two fixed full rank-two blocks.
    one,two,three=old_geometry(F,B,'two')
    V=candidate_points(F,three);Vset=set(V);assert len(V)==2160
    u=(1,2,1,2);assert u in Vset
    P=[(1,t,0,0) for t in B]+[E[1]]
    R=[(0,0,1,t) for t in B]+[E[3]]
    scalars=[]
    for s in range(1,16):
        if not any(F.M[s][F.I[t]] in B for t in scalars):scalars.append(s)
    seen={};n_pair=0
    for v in V:
        if v==u or not all(F.dot(F.normal(a,b,u),v) for a,b in two):continue
        n_pair+=1
        for s in scalars:
            w=F.sc(s,v)
            ps=tuple(sorted({F.norm(F.add(u,F.sc(t,w))) for t in B}|{F.norm(w)}))
            if len(ps)==5 and all(p in Vset for p in ps):seen.setdefault(ps,(u,w))
    @lru_cache(None)
    def mask(n):return sum(1<<j for j,v in enumerate(V) if F.dot(n,v))
    hist={}
    for ps,(u,w) in seen.items():
        blocks=[P,R,ps];bases=[tuple(E[:2]),tuple(E[2:]),(u,w)]
        ns=set()
        for i,j in product(range(3),repeat=2):
            if i!=j:ns.update(F.normal(*bases[i],v) for v in blocks[j])
        ns.update(F.normal(a,b,c) for a,b,c in product(*blocks))
        m=(1<<len(V))-1
        for n in ns:m &= mask(n)
        z=m.bit_count();hist[z]=hist.get(z,0)+1
    print('four16: pairs, third-block point sets, extra-point histogram',n_pair,len(seen),hist,flush=True)
    assert (n_pair,len(seen),hist)==(210,25,{2:25})

def full27():
    F=Field(3,3,[2,2,0]);Q=27;D=projective(3,3);P2=rank3_pairs(3)
    U3=[(0,0,x,y) for x,y in projective(3,2)];B3=tuple(E[2:])
    enc=lambda d:sum(x*3**i for i,x in enumerate(d))
    for s,t in product((1,2),repeat=2):
        B1=[(x,F.power(x,3**s),F.power(x,3**(3-s)),F.M[3][F.power(x,3**(3-s))]) for x in (1,3,9)]
        U1=[F.lin(B1,d) for d in D]
        P1=[(F.lin(B1,a),F.lin(B1,b)) for a,b in P2]
        old2=P1+[B3]+list(product(U1,U3))
        old3=[tuple(B1)]+[(a,b,c) for a,b in P1 for c in U3]+[(a,*B3) for a in U1]
        ns={F.normal(*v) for v in old3};assert len(ns)==66 and all(any(n) for n in ns)
        G={}
        for d in D:
            y=enc(d);a=F.neg[F.power(y,3**t)]
            G[d]={(y,a,z,w) for z,w in product(range(Q),repeat=2) if all(F.dot(n,(y,a,z,w)) for n in ns)}
        assert set(map(len,G.values()))=={38}
        good=0
        for v,w in product(G[(1,0,0)],G[(0,1,0)]):
            if any(F.add(v,F.sc(e,w)) not in G[(1,e,0)] for e in (1,2)):continue
            if not all(F.dot(F.normal(a,b,v),w) for a,b in old2):continue
            good+=1
        print('full27',s,t,'38 lifts per parameter; compatible first basis pairs',good,flush=True)
        assert good==0

def main(mode):
    if mode in ('8','all'):
        singleton_census(Field(2,3,[1,1,0]),[0,1],'one',(1,2,1,1),(61,372,[0,1,60]))
    if mode in ('9','all'):
        singleton_census(Field(3,2,[1,0]),[0,1,2],'one',(1,3,1,1),(61,312,[0,1,60]))
    F=Field(2,4,[1,1,0,0]);B=[a for a in range(16) if F.power(a,4)==a];assert B==[0,1,6,7]
    if mode in ('16-four','all'):four16(F,B)
    if mode in ('16-two','all'):singleton_census(F,B,'two',(1,2,1,2),(211,2160,[0,1,210,525,200]))
    if mode in ('16-one','all'):singleton_census(F,B,'one',(1,2,1,1),(991,172440,[0,1,990,73020,142120,2100,420]))
    if mode in ('16-rank3','all'):singleton_census(F,[0,1],'rank3',(1,2,4,1),(721,70758,[0,1,720,22740,10920]))
    if mode in ('27','all'):full27()

if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else 'all')
