#!/usr/bin/env python3
"""Necessary one-target projection of a stabilized three-clique losing relation.

Parameters n,b,c,d,ub,vb,u0,v0,t: target size, source sizes,
first row minimum d, column minima U/V, row minima U/V, opposite maximum
footprint t (zero means no fixed footprint). The distinguished witness is x=d.
"""
from itertools import combinations, product
import argparse
class CNF:
    def __init__(self):self.n=0;self.clauses=[];self.gates=[];self.cache={}
    def var(self):self.n+=1;return self.n
    def cl(self,*ls):self.clauses.append(tuple(ls))
    def gate(self,kind,ls):
        ls=tuple(sorted(set(ls)))
        if len(ls)==1:return ls[0]
        key=(kind,ls)
        if key in self.cache:return self.cache[key]
        z=self.var();self.cache[key]=z;self.gates.append((z,kind,ls))
        if kind:
            self.cl(z,*(-x for x in ls))
            for x in ls:self.cl(-z,x)
        else:
            self.cl(-z,*ls)
            for x in ls:self.cl(z,-x)
        return z
    def AND(self,ls):return self.gate(True,ls)
    def OR(self,ls):return self.gate(False,ls)
    def imp(self,x,y):return self.OR((-x,y))
    def at(self,ls,k):
        ls=list(ls)
        if k<=0:return self.AND([])
        if k>len(ls):return self.OR([])
        if k==1:return self.OR(ls)
        # exact threshold DP with cached gates
        if len(ls)==k:return self.AND(ls)
        if k>len(ls)-k+1:return -self.at([-x for x in ls],len(ls)-k+1)
        dp=[self.AND([])]+[self.OR([])]*k
        for i,x in enumerate(ls):
            for j in range(min(k,i+1),0,-1):dp[j]=self.OR((dp[j],self.AND((dp[j-1],x))))
        return dp[k]
    def atleast(self,ls,k):
        ls=list(ls)
        if k<=0:return
        if k>len(ls):self.cl();return
        from math import comb
        if comb(len(ls),len(ls)-k+1)<=60:
            for sub in combinations(ls,len(ls)-k+1):self.cl(*sub)
        else:self.cl(self.at(ls,k))
    def lex(self,a,b):
        eq=self.AND([])
        for x,y in zip(a,b):
            self.cl(-eq,-x,y)
            eq=self.AND((eq,self.OR((self.AND((x,y)),self.AND((-x,-y))))))
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.clauses)}\n')
            for cl in self.clauses:f.write(' '.join(map(str,cl))+' 0\n')
    def eval(self,primary):
        val=dict(primary)
        def lit(x):return val[abs(x)]==(x>0)
        for z,kind,ls in self.gates:val[z]=(all if kind else any)(lit(x) for x in ls)
        assert len(val)==self.n,(len(val),self.n)
        for i,cl in enumerate(self.clauses):
            if not any(lit(x) for x in cl):raise ValueError((i,cl))
        print('CONTROL',self.n,len(self.clauses))

def build(n,b,c,d,ub,vb,u0,v0,t=0,mode=3,fix=True):
    F=CNF(); A,B,C=range(n),range(b),range(c)
    R=[[[F.var() for a in A] for i in I] for I in (B,C)]
    P=[[[F.var() for i in I] for a in A] for I in (B,C)]
    U,V=R;Y,Z=P
    for M,L,rmin,cmin in zip(R,P,(u0,v0),(ub,vb)):
        for i,row in enumerate(M):
            F.atleast(row,max(d,rmin));F.atleast([-v for v in row],2)
            F.cl(*(L[x][i] for x in A))
            for x in A:F.cl(-row[x],-L[x][i])
        for x,col in enumerate(zip(*M)):
            F.atleast(col,cmin);F.atleast([-v for v in col],2);F.atleast(L[x],2)
    if fix:
        for a in A:F.cl(U[0][a] if a<d else -U[0][a])
        F.cl(Y[d][0]);order=[d]+[a for a in A if a!=d]
        # Maximize V followed by U[1:], row-major; U uses d first.
        for M,O in [(V,A),(U[1:],order)]:
            for r,s in zip(M,M[1:]):F.lex([s[a] for a in O],[r[a] for a in O])
        for a in [*range(d-1),*range(d+1,n-1)]:
            F.lex([r[a+1] for r in V+U[1:]],[r[a] for r in V+U[1:]])
        for i in range(1,ub+1):F.cl(U[i][d])
        F.cl(V[0][0])
        for v in V:
            F.cl(*(-x for x in v[:d]));F.cl(*v[d:]);F.cl(*(-x for x in v[d:]))
            if t:F.atleast([-x for x in v[:d]],d-t)
        if t:
            for a in range(d):F.cl(V[0][a] if a<t else -V[0][a])
    for i,j in product(B,C):
        F.cl(*(F.AND((U[i][a],-V[j][a])) for a in A))
        F.cl(*(F.AND((V[j][a],-U[i][a])) for a in A))
    # Projection response incidence, one or two actual distinct source rows.
    ones=[];twos=[]
    for M,L in zip(R,P):
        O={};T={}
        for a,x in product(A,repeat=2):
            if a==x:continue
            opts=[F.AND((r[a],L[x][i])) for i,r in enumerate(M)]
            O[a,x]=F.OR(opts);T[a,x]=F.at(opts,2)
        ones.append(O);twos.append(T)
    G=[]
    for k,M in enumerate(R):
        good={}
        for i,r in enumerate(M):
            for a in A:
                good[i,a]=F.AND([-r[a]]+[F.imp(r[x],v[a,x]) for x in A if a!=x for v in (twos[k],ones[1-k])])
            F.atleast([good[i,a] for a in A],2)
        for a in A:F.cl(*(good[i,a] for i in range(len(M))))
        G.append(good)
    for i,j in product(B,C):F.cl(*(F.AND((G[0][i,a],G[1][j,a])) for a in A))
    # Ordinary transfers and common-guard rotated transfers.
    for k,(M,L,N) in enumerate(zip(R,P,R[::-1])):
        I,J=range(len(M)),range(len(N));Q={};D={}
        for r,w in product(I,repeat=2):
            if r==w:continue
            active=F.OR(F.AND((L[x][r],M[w][x])) for x in A)
            left=[F.AND((M[r][a],G[k][w,a])) for a in A]
            F.cl(-active,F.at(left,2))
            if mode&2:
                D[r,w]=F.at([F.AND((M[r][a],-M[w][a])) for a in A],2)
                F.cl(-active,D[r,w])
            for j in J:
                q=F.OR(F.AND((l,G[1-k][j,a])) for a,l in enumerate(left));Q[r,w,j]=q
                F.cl(-active,q)
        if mode&1:
            for x,r in product(A,I):
                g=[F.AND(F.imp(N[j][x],Q[r,w,j]) for j in J) for w in I if w!=r]
                F.cl(-L[x][r],F.at(g,2))
        if mode&2:
            # Three-transfer condition in both directions of this cross matrix.
            for W in (M,list(zip(*M))):
                H=range(len(W));K=range(len(W[0]));diff={}
                for y,a in product(H,repeat=2):
                    if y==a:continue
                    diff[y,a]=F.at([F.AND((W[a][p],-W[y][p])) for p in K],2)
                for y,x in product(H,K):
                    opts=[]
                    for a in H:
                        if a==y:continue
                        intersect=F.OR(F.AND((W[a][p],W[y][p])) for p in K if p!=x)
                        opts.append(F.AND((-W[a][x],diff[y,a],intersect)))
                    F.cl(-W[y][x],*opts)
    return F,(R,P)

def control():
    n=13;A=range(n);D={0,1,4,6}
    def e(i,a,j,b):return ((b-a) if (j-i)%3==1 else (a-b))%n in D
    def safe(i,r,j,h):return not e(i,r,(i+1)%3,j) and not e(i,r,(i+2)%3,h)
    F,(R,P)=build(n,n,n,4,4,4,4,4,mode=3,fix=False)
    val={}
    for k,(M,L) in enumerate(zip(R,P),1):
        for i,a in product(A,A):
            val[M[i][a]]=e(k,i,0,a)
            val[L[a][i]]=any((not e(k,i,0,a)) and not e(k,i,3-k,j) for j in A)
    F.eval(val)
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('params',nargs='*',type=int);p.add_argument('--out');p.add_argument('--mode',type=int,default=3);p.add_argument('--control',action='store_true');a=p.parse_args()
    if a.control:control()
    else:
        F,_=build(*a.params,mode=a.mode);F.write(a.out);print(F.n,len(F.clauses),flush=True)
