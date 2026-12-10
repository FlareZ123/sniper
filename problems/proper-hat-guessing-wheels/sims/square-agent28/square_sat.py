#!/usr/bin/env python3
"""Exact normalized square-pattern system; all indices zero-based.
CNF with root canonicalization under simultaneous relabelling only.
SAT models can be checked independently by check_model (no SAT assumptions).
"""
import argparse, itertools, json, pathlib

class CNF:
    def __init__(self): self.n=0; self.cl=[]
    def var(self): self.n+=1; return self.n
    def add(self,*lits):
        if any(x is True for x in lits): return
        self.cl.append(tuple(x for x in lits if x is not False))
    def exact(self,xs,k):
        # dp[j] iff >= j among processed variables, j=0..k+1.
        dp=[True]+[False]*(k+1)
        for i,x in enumerate(xs,1):
            nd=[True]
            for j in range(1,k+2):
                if j>i: nd.append(False); continue
                a,b=dp[j],dp[j-1]; z=self.var()
                # z <-> a or (x and b)
                self.add(neg(a),z); self.add(-x,neg(b),z)
                self.add(-z,a,x); self.add(-z,a,b)
                nd.append(z)
            dp=nd
        self.add(dp[k]); self.add(neg(dp[k+1]))
    def one(self,xs):
        self.add(*xs)
        if len(xs)<=1:return
        if len(xs)<6:
            for a,b in itertools.combinations(xs,2): self.add(-a,-b)
            return
        s=[self.var() for _ in xs[:-1]]
        self.add(-xs[0],s[0]); self.add(-xs[-1],-s[-1])
        for i in range(1,len(xs)-1):
            self.add(-xs[i],s[i]); self.add(-s[i-1],s[i]); self.add(-xs[i],-s[i-1])
    def conj(self,a,b):
        z=self.var(); self.add(-z,a); self.add(-z,b); self.add(-a,-b,z); return z
    def lex_ge(self,a,b):
        # forbid first differing bit 0,1. Prefix equality is exact.
        eq=True
        for x,y in zip(a,b):
            self.add(neg(eq),x,-y)
            z=self.var()
            self.add(-z,eq); self.add(-z,-x,y); self.add(-z,x,-y)
            self.add(neg(eq),x,y,z); self.add(neg(eq),-x,-y,z)
            eq=z
    def dump(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            for c in self.cl: f.write(' '.join(map(str,c))+' 0\n')

def neg(a):
    if a is True: return False
    if a is False: return True
    return -a

def gen(c,reverse=False,extra=False,lex=True):
    n=c*c; b=c-1; s=CNF(); mats=[[[s.var() for _ in range(n)] for _ in range(n)] for _ in range(4)]
    G,A,C,K=mats
    def fix(m,i,j,val):s.add(m[i][j] if val else -m[i][j])
    for i in range(n):
        fix(G,i,i,0); fix(A,i,i,0); fix(C,i,i,1)
    for m,w in zip(mats,[b,b,c+1,c+1]):
        for i in range(n):s.exact(m[i],w);s.exact([m[j][i] for j in range(n)],w)
    def near(X,Y):
        for i in range(n):
            for j in range(n):
                if i==j:
                    for k in range(n):s.add(-X[i][k],-Y[k][i])
                else:s.one([s.conj(X[i][k],Y[k][j]) for k in range(n)])
    near(G,C);near(A,K)
    if reverse:near(C,G);near(K,A)
    for i in range(n):
        for j in range(n):
            if i==j:
                for k in range(n):s.add(-G[i][k],-A[k][i])
            else:s.one([G[i][j],A[i][j]]+[s.conj(G[i][k],A[k][j]) for k in range(n) if k not in (i,j)])
    if extra:
        # (C-I)(I+A)=J. Diagonal of C-I is zero.
        for i in range(n):
            for j in range(n):
                terms=[] if i==j else [C[i][j]]
                terms += [s.conj(C[i][k],A[k][j]) for k in range(n) if k!=i and k!=j]
                s.one(terms)
    # root simultaneous-label normal form
    X=list(range(1,c));Y=list(range(c,2*c-1));Z=[list(range(2*c-1+i*b,2*c-1+(i+1)*b)) for i in range(b)]
    for j in range(n):fix(G,0,j,j in X);fix(A,0,j,j in Y)
    for x,z in zip(X,Z):
        for j in range(n):fix(A,x,j,j in z)
    if lex:
        def bits(j):return [M[j][0] for M in mats]+[M[0][j] for M in mats]+[K[j][j]]
        for block in [X,Y,*Z]:
            for i,j in zip(block,block[1:]):s.lex_ge(bits(i),bits(j))
    return s,mats

def parse_model(path,c):
    n=c*c; truth=set()
    for line in open(path):
        if line.startswith('v '): truth.update(int(x) for x in line.split()[1:] if int(x)>0)
    if not truth: raise ValueError('no SAT model')
    return [[[int(1+m*n*n+i*n+j in truth) for j in range(n)] for i in range(n)] for m in range(4)]

def check_model(mats,c):
    n=c*c;G,A,C,K=mats
    for M,d in zip(mats,[c-1,c-1,c+1,c+1]):
        assert len(M)==n and all(len(r)==n and set(r)<={0,1} for r in M)
        assert all(sum(r)==d for r in M)
        assert all(sum(M[i][j] for i in range(n))==d for j in range(n))
    assert all(G[i][i]==A[i][i]==0 and C[i][i]==1 for i in range(n))
    for i in range(n):
        for j in range(n):
            e=int(i!=j)
            assert sum(G[i][k]*C[k][j] for k in range(n))==e
            assert sum(A[i][k]*K[k][j] for k in range(n))==e
            assert G[i][j]+A[i][j]+sum(G[i][k]*A[k][j] for k in range(n))==e
    return True

def main():
    p=argparse.ArgumentParser();p.add_argument('c',type=int);p.add_argument('path');p.add_argument('--reverse',action='store_true');p.add_argument('--extra',action='store_true');p.add_argument('--no-lex',action='store_true');p.add_argument('--check',action='store_true');a=p.parse_args()
    if a.check:
        m=parse_model(a.path,a.c); assert check_model(m,a.c);print('Exact normalized system verified');print(json.dumps(m,separators=(',',':')));return
    s,_=gen(a.c,a.reverse,a.extra,not a.no_lex);s.dump(a.path);print(f'{s.n} variables, {len(s.cl)} clauses')
if __name__=='__main__':main()
