#!/usr/bin/env python3
"""Exact replay of shared-digit rectangular interpolation (standard library).

The full permanent and rectangular deletion checks use independent subset DP.
The large-field algebraic tests use ordinary rook counts computed by the
nested-row recurrence, NOT the factorial-basis transform in the proof.
Run next to reference_row_rook_agent2.py.
"""
from itertools import product
from math import factorial
from random import Random
from reference_row_rook_agent2 import Field, permanent, basis_tree, subset_choices, inverse_matrix


def digit_component(F, S):
    p = F.p
    h = (p-1).bit_length()
    L = (p-2).bit_length()
    beta, parent, weight = basis_tree(F, S)
    m = L + (F.f-1)*h
    tau = m
    D = [[0]*(m+1) for _ in range(m)]
    d = []
    for j in range(L):
        D[j][j] = D[j][tau] = 1
        for k in range(j): D[j][k] = 1
        d.append(pow(2,j,p))
    for i in range(1,F.f):
        start = L + (i-1)*h
        dest = tau if parent[i]==0 else L+(parent[i]-1)*h
        for j in range(h):
            v = start+j
            D[v][v] = 1
            D[v][dest] = weight[i]
            for k in range(j): D[v][start+k] = 1
            d.append(F.mul[beta[i]][pow(2,j,p)])
    d.append(1)
    for j in range(m+1):
        assert permanent([row[:j]+row[j+1:] for row in D],F)==d[j]
    assert all(x in S for row in D for x in row)
    choices = subset_choices(F,d,range(m+1))
    assert len(choices)==F.q
    return D,d,choices


def nested_rooks(lengths, p):
    # Add the longest row last: after j old rooks, d-j choices remain.
    a = [1]
    for d in lengths:
        b = a+[0]
        for j,x in enumerate(a):
            b[j+1] = (b[j+1]+x*max(d-j,0)) % p
        a = b
    return a


def rectangular_colored_dp(A, c0, F):
    # Direct injection enumeration for an arbitrary rectangular board,
    # returning coeff indexed by the number of unoccupied color-0 columns.
    n = len(A[0]) if A else 0
    assert len(A)<=n
    dp={0:1}
    for row in A:
        nxt={}
        for mask,w in dp.items():
            for j,x in enumerate(row):
                if x and not (mask>>j&1):
                    M=mask|(1<<j)
                    nxt[M]=F.add[nxt.get(M,0)][F.mul[w][x]]
        dp=nxt
    out=[0]*(n-len(A)+1)
    for mask,w in dp.items():
        j=c0-(mask&((1<<c0)-1)).bit_count()
        out[j]=F.add[out[j]][w]
    return out


def homog_to_shift(a,F):
    # a[j] is coefficient of U^j V^(d-j), U=t, V=-(t+1).
    d=len(a)-1
    out=[0]*(d+1)
    powers=[[1]]
    for i in range(d):powers.append(F.convolution(powers[-1],[F.neg[1],F.neg[1]]))
    for j,x in enumerate(a):
        for k,y in enumerate(powers[d-j]):
            out[j+k]=F.add[out[j+k]][F.mul[x][y]]
    return out


class SharedConstructor:
    def __init__(self,F,S):
        self.F,self.S=F,tuple(S)
        p=F.p
        D,d,choices=digit_component(F,S)
        self.D,self.d,self.choices=D,d,choices
        self.m=len(D);self.n=self.m+2*p-1
        self.w=self.m+1
        self.ext=[[1]*(p-1)+[int(j<=i) for j in range(1,p)] for i in range(p)]
        fact=[factorial(i)%p for i in range(p)]
        self.H=[]
        for i in range(p):
            r=nested_rooks([j for j in range(p) if j!=i],p)
            self.H.append([r[j]*fact[-1]*pow(fact[j],-1,p)%p for j in range(p)])
        r=nested_rooks(list(range(p)),p)
        self.Hfull=[r[j]*fact[-1]*pow(fact[j-1],-1,p)%p for j in range(1,p)]
        # Independent direct rectangular enumeration of H_i and Hfull.
        self.rect_checks=0
        if p<=7:
            for i in range(p):
                assert rectangular_colored_dp(self.ext[:i]+self.ext[i+1:],p-1,F)==self.H[i]
                self.rect_checks+=1
            assert rectangular_colored_dp(self.ext,p-1,F)==self.Hfull
            self.rect_checks+=1
        self.P=[homog_to_shift(h,F) for h in self.H]
        self.inv=inverse_matrix(list(map(list,zip(*self.P))),F)
        C=F.sum(d)
        self.base=homog_to_shift([0]+[F.mul[C][x] for x in self.Hfull],F)
        self.scalar=(factorial(p-1)*(-1)**(p-1))%p
        self.ref=[0]*(self.w+p-1)+[1]*(p-1)
    def build(self,target):
        F,p=self.F,self.F.p
        shift=[F.mul[factorial(j)%p][x] for j,x in enumerate(target)]
        rhs=[F.sub(F.mul[F.inv[self.scalar]][x],b) for x,b in zip(shift,self.base)]
        q=[F.sum(F.mul[a][b] for a,b in zip(row,rhs)) for row in self.inv]
        assert [F.sum(F.mul[q[i]][self.P[i][j]] for i in range(p)) for j in range(p)]==rhs
        rows=[row+[0]*(2*p-2) for row in self.D]
        for i in range(p):
            digit=[int(self.choices[q[i]]>>j&1) for j in range(self.w)]
            assert F.sum(x for x,bit in zip(self.d,digit) if bit)==q[i]
            rows.append(digit+self.ext[i])
        B=[[1-x if v else x for x,v in zip(row,self.ref)] for row in rows]+[self.ref.copy() for _ in range(p-1)]
        assert len(B)==self.n and all(len(row)==self.n for row in B)
        assert all(x in self.S for row in B for x in row)
        return B,shift
    def direct(self,target):
        B,shift=self.build(target);F=self.F
        for t in range(F.p):
            actual=permanent([[F.add[x][t] for x in row] for row in B],F)
            assert actual==F.polynomial(shift,t),(F.p,F.f,target,t,actual,F.polynomial(shift,t))


def main():
    rng=Random(20261203);cases=[]
    for p in (2,3,5,7,11,13,17,19,23,29,31,37,43,61,97):cases.append((Field(p),(0,1)))
    for p,modulus in [(2,(1,1,1)),(2,(1,1,0,1)),(3,(1,0,1)),(3,(2,2,0,1)),(5,(2,0,1)),(7,(1,0,1))]:
        F=Field(p,modulus);cases.append((F,(0,1,p)))
    F=Field(2,(1,1,0,0,0,0,1));cases.append((F,(0,1,F.power(2,21),F.power(2,9))))
    cofs=rect=algebra=direct=evals=0
    for F,S in cases:
        C=SharedConstructor(F,S);cofs+=C.w;rect+=C.rect_checks
        nt=64 if F.p<=31 else 12
        targets=[[rng.randrange(F.q) for _ in range(F.p)] for _ in range(nt)]
        for target in targets:C.build(target);algebra+=1
        if F.p==2 and F.q<=8 or F.p==3 and F.f==1:
            ds=list(product(range(F.q),repeat=F.p))
        elif C.n<=16:ds=targets[:16 if C.n<=12 else 5]
        else:ds=[]
        for target in ds:C.direct(list(target));direct+=1;evals+=F.p
        print(f'p={F.p:2d} f={F.f} alphabet={S} n={C.n:4d} cofactors={C.w:2d} rectangular={C.rect_checks:2d} algebra={nt:2d} direct={len(ds):2d}',flush=True)
    print('PASS',f'components={len(cases)} cofactor_checks={cofs} rectangular_checks={rect} algebra_targets={algebra} direct_targets={direct} direct_evaluations={evals}',flush=True)


if __name__=='__main__':main()
