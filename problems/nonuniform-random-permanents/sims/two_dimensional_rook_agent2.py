#!/usr/bin/env python3
"""Exact replay of adaptive two-dimensional digit rook interpolation.

Uses the existing field/linear-algebra and colored-rook diagnostics, plus a
separate literal row-skip DP for the entire reverse rook coefficient vector.
"""
from itertools import product
from math import factorial
from random import Random
from reference_row_rook_agent2 import Field, basis_tree, inverse_matrix, permanent
from shared_digit_rook_agent2 import nested_rooks, rectangular_colored_dp, homog_to_shift


class Algebra(Field):
    """Finite commutative F_p-algebra from a monomial multiplication table.

    Products of basis elements are either zero or another basis element.
    Only prime-field elements are inverted by the interpolation algorithm.
    """
    def __init__(self,p,table):
        self.p=p;self.f=len(table);self.q=p**self.f
        ds=[digits(self,x) for x in range(self.q)]
        def enc(a):return sum((v%p)*p**i for i,v in enumerate(a))
        self.add=[[enc([a+b for a,b in zip(u,v)]) for v in ds] for u in ds]
        self.neg=[enc([-a for a in u]) for u in ds]
        def mul(u,v):
            c=[0]*self.f
            for i,a in enumerate(u):
                for j,b in enumerate(v):
                    k=table[i][j]
                    if k is not None:c[k]+=a*b
            return enc(c)
        self.mul=[[mul(u,v) for v in ds] for u in ds]
        self.inv=[None]+[row.index(1) if 1 in row else None for row in self.mul[1:]]
        assert all(self.mul[1][x]==x for x in range(self.q))


def matvec(A,x,F):
    return [F.sum(F.mul[a][b] for a,b in zip(row,x)) for row in A]


def rook_vector(A,F):
    # Independent DP over row skip/occupancy masks, all partial matchings.
    n=len(A);assert all(len(row)==n for row in A)
    dp={0:1}
    for row in A:
        nxt=dict(dp)
        for mask,c in dp.items():
            if not c:continue
            for j,x in enumerate(row):
                if x and not (mask>>j&1):
                    u=mask|(1<<j);nxt[u]=F.add[nxt.get(u,0)][F.mul[c][x]]
        dp=nxt
    out=[0]*(n+1)
    for mask,c in dp.items():
        j=n-mask.bit_count();out[j]=F.add[out[j]][c]
    return out


def digits(F,x):
    a=[]
    for _ in range(F.f):a.append(x%F.p);x//=F.p
    return a


class Constructor:
    def __init__(self,F,S,h):
        self.F=F;self.S=set(S);p=F.p;H=(p-1).bit_length();assert 1<=h<=H
        b=(H+h-1)//h;R=0 if b==1 else h*(b-1)+1
        self.h,self.b,self.R=h,b,R
        self.beta,self.parent,self.weight=basis_tree(F,S)
        self.base_size=R+b*(F.f-1);self.m=self.base_size+p*h;self.tau=self.m
        self.n=self.m+2*p-1;self.w=self.m+1
        self.D0=[[0]*self.w for _ in range(self.m)]
        for j in range(self.m):self.D0[j][j]=1
        for j in range(R):
            self.D0[j][self.tau]=1
            for k in range(j):self.D0[j][k]=1
        self.cols=[]
        for k in range(b):
            root=self.tau if k==0 else h*k
            ids=[root]+[R+k*(F.f-1)+j for j in range(F.f-1)]
            self.cols.append(ids)
            for j in range(1,F.f):self.D0[ids[j]][ids[self.parent[j]]]=self.weight[j]
        self.groups=[]
        for i in range(p):
            ids=list(range(self.base_size+i*h,self.base_size+(i+1)*h));self.groups.append(ids)
            for j in range(h):
                for k in range(j+1,h):self.D0[ids[j]][ids[k]]=1
        self.base_d=self.paths(self.D0)
        self.C0=F.sum(self.base_d)
        for k,ids in enumerate(self.cols):
            for j,v in enumerate(ids):assert self.base_d[v]==F.mul[pow(2,h*k,p)][self.beta[j]]
        self.prime=Field(p)
        coords=[digits(F,x) for x in self.beta]
        self.Binv=inverse_matrix(list(map(list,zip(*coords))),self.prime)
        self.ext=[[1]*(p-1)+[int(j<=i) for j in range(1,p)] for i in range(p)]
        fact=[factorial(i)%p for i in range(p)]
        self.H=[]
        for i in range(p):
            r=nested_rooks([j for j in range(p) if j!=i],p)
            self.H.append([r[j]*fact[-1]*pow(fact[j],-1,p)%p for j in range(p)])
        r=nested_rooks(list(range(p)),p)
        self.A=[0]+[r[j]*fact[-1]*pow(fact[j-1],-1,p)%p for j in range(1,p)]
        self.rect=0
        if p<=7:
            for i in range(p):
                assert rectangular_colored_dp(self.ext[:i]+self.ext[i+1:],p-1,F)==self.H[i];self.rect+=1
            assert [0]+rectangular_colored_dp(self.ext,p-1,F)==self.A;self.rect+=1
        self.P=[homog_to_shift([F.add[x][y] for x,y in zip(H,self.A)],F) for H in self.H]
        self.inv=inverse_matrix(list(map(list,zip(*self.P))),F)
        self.shift_base=homog_to_shift([F.mul[self.C0][x] for x in self.A],F)
        self.scalar=(factorial(p-1)*(-1)**(p-1))%p
        self.ref=[0]*(self.w+p-1)+[1]*(p-1)
    def paths(self,D):
        # Generic DFS on the actual off-diagonal adjacency, detects cycles.
        F=self.F;vis=set();memo={self.tau:1}
        def go(i):
            if i in memo:return memo[i]
            assert i not in vis;vis.add(i)
            s=F.sum(F.mul[x][go(j)] for j,x in enumerate(D[i]) if j!=i and x)
            vis.remove(i);memo[i]=s;return s
        return [go(i) for i in range(self.w)]
    def build(self,target,cofactor=False):
        F=self.F;p=F.p
        shift=[F.mul[factorial(j)%p][x] for j,x in enumerate(target)]
        rhs=[F.sub(F.mul[F.inv[self.scalar]][x],y) for x,y in zip(shift,self.shift_base)]
        q=matvec(self.inv,rhs,F)
        D=[row.copy() for row in self.D0]
        for i,val in enumerate(q):
            coeff=matvec(self.Binv,digits(F,val),self.prime)
            assert F.sum(F.mul[c][b] for c,b in zip(coeff,self.beta))==val
            for k,ids in enumerate(self.cols):
                for j,u in enumerate(self.groups[i]):
                    for l,v in enumerate(ids):D[u][v]=(coeff[l]>>(self.h*k+j))&1
        d=self.paths(D)
        assert [F.sum(d[u] for u in G) for G in self.groups]==q
        assert F.sum(d)==F.add[self.C0][F.sum(q)]
        Q=[F.add[F.mul[F.sum(d)][a]][F.sum(F.mul[q[i]][self.H[i][j]] for i in range(p))] for j,a in enumerate(self.A)]
        assert [F.mul[self.scalar][x] for x in homog_to_shift(Q,F)]==shift
        if cofactor:
            for j,x in enumerate(d):assert permanent([row[:j]+row[j+1:] for row in D],F)==x
        rows=[row+[0]*(2*p-2) for row in D]
        for i in range(p):
            digit=[0]*self.w
            for j in self.groups[i]:digit[j]=1
            rows.append(digit+self.ext[i])
        B=[[1-x if v else x for x,v in zip(row,self.ref)] for row in rows]+[self.ref.copy() for _ in range(p-1)]
        assert len(B)==self.n and all(len(row)==self.n for row in B)
        assert all(x in self.S for row in B for x in row)
        return B


def main():
    rng=Random(20261203);cases=[]
    for p in (2,3,5,7,11,13,17,31,43,97):cases.append((Field(p),(0,1)))
    for p,mod in ((2,(1,1,1)),(2,(1,1,0,1)),(3,(1,0,1)),(3,(2,2,0,1)),(5,(2,0,1)),(7,(1,0,1)),(11,(1,0,1))):
        cases.append((Field(p,mod),(0,1,p)))
    F=Field(2,(1,1,0,0,0,0,1));cases.append((F,(0,1,F.power(2,21),F.power(2,9))))
    for p,f in ((2,2),(2,3),(3,2),(5,2)):
        cases.append((Algebra(p,[[i+j if i+j<f else None for j in range(f)] for i in range(f)]),(0,1,p)))
    for p in (2,3,5):
        cases.append((Algebra(p,[[0,1],[1,1]]),(0,1,p)))
    # F_2[x,y]/(x^2,y^2), basis 1,x,y,xy, two necessary generators.
    cases.append((Algebra(2,[[i|j if not i&j else None for j in range(4)] for i in range(4)]),(0,1,2,4)))
    algebra=direct=cofs=rect=constructors=0
    for F,S in cases:
        H=(F.p-1).bit_length()
        for h in range(1,H+1):
            C=Constructor(F,S,h);constructors+=1;rect+=C.rect
            targets=[[rng.randrange(F.q) for _ in range(F.p)] for _ in range(24 if F.p<=17 else 5)]
            if F.p==2 and F.q<=8:targets=[list(t) for t in product(range(F.q),repeat=F.p)]
            elif F.p==3 and F.f==1:targets=[list(t) for t in product(range(F.q),repeat=F.p)]
            for t,target in enumerate(targets):
                cf=t<3 and C.m<=12
                B=C.build(target,cf);algebra+=1;cofs+=C.w if cf else 0
                if C.n<=9 or C.n<=13 and t<8 or C.n<=17 and t<2:
                    assert rook_vector(B,F)[:F.p]==target;direct+=1
            print(f'{type(F).__name__} p={F.p:2d} f={F.f} h={h} b={C.b} n={C.n:4d} targets={len(targets)}',flush=True)
    bound_checks=0
    for p in range(2,257):
        H=(p-1).bit_length()
        for f in (1,2,3,5,10,30,100,300,1000,10000):
            Ns=[2*p-1+p*h+(f-1)*((H+h-1)//h)+(0 if h>=H else h*((H+h-1)//h-1)+1) for h in range(1,H+1)]
            k=min(Ns)-(3*p+f+H-2)
            assert k<=0 or k*k<=4*p*(f-1)*H
            bound_checks+=1
    print('PASS',f'constructors={constructors} algebra_targets={algebra} rook_vectors={direct} cofactor_checks={cofs} rectangular_checks={rect} bound_checks={bound_checks}',flush=True)


if __name__=='__main__':main()
