#!/usr/bin/env python3
"""Maximal row-twin negative Lehman subsystem at order 25.
Uses 4-regular singleton-colour multigraph normalization, not an assumed resolution.
"""
from itertools import combinations, permutations
import sys
N,T,S=25,10,5

class CNF:
    def __init__(self): self.n=0; self.cl=[]
    def var(self): self.n+=1; return self.n
    def add(self,*xs):
        if any(x is True for x in xs): return
        self.cl.append(tuple(dict.fromkeys(x for x in xs if x is not False)))
    def exact(self,xs,k):
        k-=sum(x is True for x in xs)
        xs=[x for x in xs if x is not True and x is not False]
        if k<0 or k>len(xs): self.add();return
        if k==0:
            for x in xs:self.add(-x)
            return
        if k==len(xs):
            for x in xs:self.add(x)
            return
        # All rows length<=25; simple DP iff >=j so no ambiguous auxiliary models.
        dp=[True]+[False]*(k+1)
        for i,x in enumerate(xs,1):
            nd=[True]
            for j in range(1,k+2):
                if j>i:nd.append(False);continue
                a,b=dp[j],dp[j-1];z=self.var()
                self.add(neg(a),z);self.add(-x,neg(b),z)
                self.add(-z,a,x);self.add(-z,a,b);nd.append(z)
            dp=nd
        self.add(dp[k]);self.add(neg(dp[k+1]))
    def conj(self,a,b):
        if a is False or b is False:return False
        if a is True:return b
        if b is True:return a
        z=self.var();self.add(-z,a);self.add(-z,b);self.add(-a,-b,z);return z
    def dump(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')

def neg(a):
    if a is True:return False
    if a is False:return True
    return -a

def shapes():
    pairs=list(combinations(range(5),2));idx={p:i for i,p in enumerate(pairs)}
    ps=[[idx[tuple(sorted((p[x],p[y])))] for x,y in pairs] for p in permutations(range(5))]
    out=[]
    def rec(i,d,a):
        if i==10:
            if any(d):return
            if all(tuple(a)<=tuple(a[j] for j in p) for p in ps):out.append([p for p,k in zip(pairs,a) for _ in range(k)])
            return
        x,y=pairs[i]
        for k in range(min(d[x],d[y])+1):
            d[x]-=k;d[y]-=k;a.append(k)
            if (i<3 or d[0]==0) and (i<6 or d[1]==0) and (i<8 or d[2]==0):rec(i+1,d,a)
            a.pop();d[x]+=k;d[y]+=k
    rec(0,[4]*5,[]);return out

def gen(edges,dual=True):
    s=CNF()
    color=[z for e in edges for z in e]+list(range(S))
    # Compressed twin rows of V; singleton V rows are fixed by the colour.
    v=[[True if j<20 and j//2==e else s.var() for j in range(N)] for e in range(T)]
    # K rows of a twin pair have common part Q_e plus respective own diagonal bit.
    q=[[False if color[j] in edges[e] else s.var() for j in range(N)] for e in range(T)]
    r=[[s.var() for j in range(N)] for z in range(S)]
    def K(i,j):return (True if i==j else q[i//2][j]) if i<20 else r[i-20][j]
    def A(i,j):return False if i==j else (v[i//2][j] if i<20 else color[j]==i-20)
    for e in range(T):s.exact(v[e],5);s.exact(q[e],5)
    for z in range(S):s.exact(r[z],6)
    for j in range(N):
        s.exact([v[e][j] for e in range(T)],2)
        s.exact([q[e][j] for e in range(T)],2)
        s.exact([r[z][j] for z in range(S)],1 if j<20 else 2)
        for e,f in combinations(range(T),2):
            if set(edges[e])&set(edges[f]):s.add(neg(q[e][j]),neg(q[f][j]))
    # Columns belonging to a row-twin pair intersect only in that pair.
    for e in range(T):
        for f in range(T):
            if f!=e:s.add(neg(v[f][2*e]),neg(v[f][2*e+1]))
        # Every K row uses at most one label of a twin pair, because A
        # contains both in at least one column and KA <= J.
        for i in range(N):s.add(neg(K(i,2*e)),neg(K(i,2*e+1)))
    # AK restricted to one row of each twin pair, after cancelling partner units:
    # Q_e + sum_{j outside pair e, V_ej=1} K_j = 1 - e_(2e) - e_(2e+1).
    # Use exact cardinality for transparent completeness.
    for e in range(T):
        for h in range(N):
            xs=[q[e][h]]+[s.conj(v[e][j],K(j,h)) for j in range(N) if j//2!=e or j>=20]
            s.exact(xs,0 if h in (2*e,2*e+1) else 1)
    if dual:
        # Singleton rows of AK were imposed by the matching condition;
        # KA is redundant but materially strengthens propagation.
        for i in range(N):
            for h in range(N):s.exact([s.conj(K(i,j),A(j,h)) for j in range(N)],0 if i==h else 1)
    return s,v,q,r,color

def read_model(path):
    return set(int(x) for line in open(path) if line.startswith('v ') for x in line.split()[1:] if int(x)>0)

def verify(v,q,r,color,truth):
    def b(x):return int(x if isinstance(x,bool) else x in truth)
    V=[[b(v[i//2][j]) if i<20 else int(color[j]==i-20) for j in range(N)] for i in range(N)]
    K=[[int(i==j) or b(q[i//2][j]) if i<20 else b(r[i-20][j]) for j in range(N)] for i in range(N)]
    A=[[V[i][j]-int(i==j) for j in range(N)] for i in range(N)]
    for M,d in [(V,5),(K,6),(A,4)]:
        assert all(sum(x)==d for x in M)
        assert all(sum(M[i][j] for i in range(N))==d for j in range(N))
        assert all(set(x)<={0,1} for x in M)
    for i in range(N):
        for j in range(N):
            assert sum(A[i][k]*K[k][j] for k in range(N))==int(i!=j)
            assert sum(K[i][k]*A[k][j] for k in range(N))==int(i!=j)
    print('SAT witness verified: V and K row masks')
    for M in (V,K):print(' '.join(str(sum(x<<j for j,x in enumerate(row))) for row in M))

if __name__=='__main__':
    kind=int(sys.argv[1]);edges=shapes()[kind]
    s,v,q,r,color=gen(edges)
    if len(sys.argv)>3 and sys.argv[3]=='check':verify(v,q,r,color,read_model(sys.argv[2]))
    else:
        s.dump(sys.argv[2]);print(kind,edges,s.n,len(s.cl))
