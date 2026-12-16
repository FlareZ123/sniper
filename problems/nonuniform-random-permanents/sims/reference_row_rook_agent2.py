#!/usr/bin/env python3
"""Exact replay of the reference-row rectangular interpolation theorem.

All field arithmetic and full permanents are evaluated independently by
subset DP; only the construction uses the path-count and Lagrange formulas.
No external libraries. Run under Python 3.
"""
from itertools import product
from random import Random
from math import factorial


class Field:
    def __init__(self, p, modulus=(0, 1)):
        self.p, self.modulus = p, tuple(modulus)
        self.f, self.q = len(modulus)-1, p**(len(modulus)-1)
        assert modulus[-1] == 1
        def digits(x):
            v = []
            for _ in range(self.f):
                v.append(x % p); x //= p
            return v
        def encode(v):
            return sum((a % p)*p**i for i, a in enumerate(v))
        ds = [digits(x) for x in range(self.q)]
        self.add = [[encode([a+b for a,b in zip(u,v)]) for v in ds] for u in ds]
        self.neg = [encode([-a for a in u]) for u in ds]
        def multiply(u, v):
            c = [0]*(2*self.f-1)
            for i,a in enumerate(u):
                for j,b in enumerate(v): c[i+j] += a*b
            for i in range(len(c)-1, self.f-1, -1):
                a = c[i] % p
                for j in range(self.f): c[i-self.f+j] -= a*modulus[j]
            return encode(c[:self.f])
        self.mul = [[multiply(u,v) for v in ds] for u in ds]
        self.inv = [None] + [self.mul[a].index(1) for a in range(1,self.q)]
    def sub(self,a,b): return self.add[a][self.neg[b]]
    def sum(self, values):
        s=0
        for x in values: s=self.add[s][x]
        return s
    def power(self,a,n):
        r=1
        while n:
            if n&1:r=self.mul[r][a]
            a=self.mul[a][a];n//=2
        return r
    def polynomial(self, coefs, x):
        y=0
        for a in reversed(coefs): y=self.add[self.mul[y][x]][a]
        return y
    def convolution(self,u,v):
        z=[0]*(len(u)+len(v)-1)
        for i,a in enumerate(u):
            for j,b in enumerate(v): z[i+j]=self.add[z[i+j]][self.mul[a][b]]
        return z


def permanent(A,F):
    n=len(A)
    assert all(len(r)==n for r in A)
    dp=[0]*(1<<n);dp[0]=1;full=(1<<n)-1
    add,mul=F.add,F.mul
    for mask,d in enumerate(dp):
        if not d or mask==full:continue
        row=A[mask.bit_count()];left=full^mask
        while left:
            bit=left&-left;left-=bit;j=bit.bit_length()-1
            if row[j]:dp[mask|bit]=add[dp[mask|bit]][mul[d][row[j]]]
    return dp[-1]


def subset_choices(F,d,allowed):
    seen={0:0}
    for j in allowed:
        for val,mask in list(seen.items()):
            seen.setdefault(F.add[val][d[j]],mask|(1<<j))
    return seen


def basis_tree(F,S):
    beta=[1];parent=[-1];weight=[1];span=set(range(F.p))
    while len(beta)<F.f:
        found=None
        for i,b in enumerate(beta):
            for s in S:
                c=F.mul[b][s]
                if c not in span:
                    found=i,s,c;break
            if found:break
        assert found is not None, 'alphabet does not generate field'
        i,s,c=found;parent.append(i);weight.append(s);beta.append(c)
        span={F.add[x][F.mul[a][c]] for x in span for a in range(F.p)}
    return beta,parent,weight


def component(F,S):
    p=F.p
    if F.f==1:
        L=(p-2).bit_length()
        D=[[int(j<=i) for j in range(L+1)] for i in range(1,L+1)]
        d=[1]+[pow(2,j-1,p) for j in range(1,L+1)]
        adjustable=list(range(L+1))
    else:
        h=(p-1).bit_length()
        beta,parent,weight=basis_tree(F,S)
        m=F.f*h;terminal=m
        D=[[0]*(m+1) for _ in range(m)]
        d=[]
        for i in range(F.f):
            for j in range(h):
                v=i*h+j;D[v][v]=1
                dest=terminal if i==0 else parent[i]*h
                D[v][dest]=weight[i]
                for k in range(j):D[v][i*h+k]=1
                d.append(F.mul[beta[i]][pow(2,j,p)])
        d.append(1)
        adjustable=[terminal]+list(range(1,h))
    m=len(D)
    assert len(d)==m+1 and all(len(r)==m+1 for r in D)
    assert all(x in S for row in D for x in row)
    assert all(D[i][j] in (0,1) for i in range(m) for j in adjustable)
    # Independent exact rectangular cofactors, not a path recurrence.
    for j in range(m+1):
        actual=permanent([row[:j]+row[j+1:] for row in D],F)
        assert actual==d[j],(F.p,F.f,j,actual,d[j])
    C=F.sum(d);assert C!=0
    color=subset_choices(F,d,adjustable)
    choices=subset_choices(F,d,range(m+1))
    assert all(b in color for b in range(p))
    assert len(choices)==F.q
    return D,d,C,[color[b] for b in range(p)],choices


def inverse_matrix(A,F):
    n=len(A);B=[list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(A)]
    for j in range(n):
        i=next(i for i in range(j,n) if B[i][j]);B[j],B[i]=B[i],B[j]
        v=F.inv[B[j][j]];B[j]=[F.mul[v][x] for x in B[j]]
        for i in range(n):
            if i==j or not B[i][j]:continue
            v=B[i][j];B[i]=[F.sub(x,F.mul[v][y]) for x,y in zip(B[i],B[j])]
    assert all(B[i][:n]==[int(i==j) for j in range(n)] for i in range(n))
    return [row[n:] for row in B]


class Constructor:
    def __init__(self,F,S):
        self.F,self.S=F,tuple(S);p=F.p
        D,d,C,colors,choices=component(F,self.S)
        self.D,self.d,self.C,self.colors,self.choices=D,d,C,colors,choices
        self.width=len(d);self.n=p*self.width
        ref=[int(mask>>j&1) for mask in colors for j in range(self.width)]
        self.ref=ref
        self.scalar=(factorial(p-1)*(-1 if sum(ref)%2 else 1))%p
        # All degree-(p-1) products with one distinct line omitted.
        L=[[F.neg[b],F.sub(C,(2*b)%p)] for b in range(p)]
        P=[]
        for b in range(p):
            g=[1]
            for a,l in enumerate(L):
                if a!=b:g=F.convolution(g,l)
            P.append(g)
        self.P=P
        self.inv=inverse_matrix(list(map(list,zip(*P))),F)
        old=[ref.copy() for _ in range(p-1)]
        for b in range(p):
            for row in D:
                r=[0]*self.n;r[b*self.width:(b+1)*self.width]=row
                old.append([1-x if v else x for x,v in zip(r,ref)])
        self.old=old
        assert len(old)==self.n-1
    def build(self,target):
        F,p=self.F,self.F.p
        # target is the desired reverse rook coefficient vector.
        shift=[F.mul[factorial(j)%p][x] for j,x in enumerate(target)]
        y=[F.mul[F.inv[self.scalar]][x] for x in shift]
        q=[F.sum(F.mul[a][b] for a,b in zip(row,y)) for row in self.inv]
        assert [F.sum(F.mul[q[b]][self.P[b][j]] for b in range(p)) for j in range(p)]==y
        row=[int(self.choices[c]>>j&1) for c in q for j in range(self.width)]
        B=self.old+[[1-x if v else x for x,v in zip(row,self.ref)]]
        assert len(B)==self.n and all(x in self.S for r in B for x in r)
        # Independent check of selected column weights and component interpolation.
        for b in range(p):
            assert F.sum(self.d[j] for j in range(self.width) if row[b*self.width+j])==q[b]
        return B,shift
    def direct(self,target):
        B,shift=self.build(target);F=self.F
        # Since deg per(B+tJ)<p, p distinct t values certify the whole polynomial.
        for t in range(F.p):
            actual=permanent([[F.add[x][t] for x in row] for row in B],F)
            assert actual==F.polynomial(shift,t),(F.p,F.f,self.n,target,t,actual,F.polynomial(shift,t))


def main():
    rng=Random(20261203);direct_targets=direct_evals=algebra_targets=cofactor_checks=0
    cases=[]
    for p in (2,3,5,7,11,13,17,19,23,29,31,37,43,61,97):
        cases.append((Field(p),(0,1)))
    for p,modulus in [(2,(1,1,1)),(2,(1,1,0,1)),(3,(1,0,1)),(3,(2,2,0,1)),(5,(2,0,1)),(7,(1,0,1))]:
        F=Field(p,modulus);cases.append((F,(0,1,p)))
    # Primitive x in F_64; subfields of orders 4 and 8 jointly generate F_64.
    F=Field(2,(1,1,0,0,0,0,1));cases.append((F,(0,1,F.power(2,21),F.power(2,9))))
    for F,S in cases:
        C=Constructor(F,S);cofactor_checks+=C.width
        nt=64 if F.p<=31 else 12
        targets=[[rng.randrange(F.q) for _ in range(F.p)] for _ in range(nt)]
        for target in targets:C.build(target);algebra_targets+=1
        if F.p in (2,3) and F.f==1:
            ds=list(product(range(F.q),repeat=F.p))
        elif C.n<=16:
            ds=targets[:5 if C.n>=13 else 16]
        else:ds=[]
        for target in ds:C.direct(list(target));direct_targets+=1;direct_evals+=F.p
        print(f'p={F.p:2d} f={F.f} alphabet={S} n={C.n:4d} cofactors={C.width:2d} algebra={nt:2d} direct={len(ds):2d}',flush=True)
    print('PASS',f'components={len(cases)} cofactor_checks={cofactor_checks} algebra_targets={algebra_targets} direct_targets={direct_targets} direct_evaluations={direct_evals}',flush=True)


if __name__=='__main__':main()
