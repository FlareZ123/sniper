#!/usr/bin/env python3
"""Exact certificates for binary empirical-prefix TV monotonicity, k <= 12.
Requires Python 3, SymPy, NumPy, SciPy (LP witness proposal only).
Run python df53_checker.py; optionally --write PATH to save all dual witnesses.
Every acceptance test uses integers, not the numerical LP solver.
"""
from argparse import ArgumentParser
from math import comb, lcm, prod
from functools import lru_cache
from hashlib import sha256
from sympy import ZZ, Matrix
from sympy.polys.rings import ring
import numpy as np
from scipy.optimize import linprog

R,x = ring('x', ZZ)
TAIL = {2:2,3:3,4:4,5:5,6:8,7:10,8:13,9:16,10:20,11:23,12:28}
DEN = 2**32

def fall(a,j): return prod(a-i for i in range(j))

@lru_cache(None)
def stir(r,s):
    if r==s==0: return 1
    if r==0 or s==0 or s>r: return 0
    return s*stir(r-1,s)+stir(r-1,s-1)

def matmul(A,B):
    return [[sum((a*B[l][j] for l,a in enumerate(row) if a and B[l][j]),R.zero)
             for j in range(len(B[0]))] for row in A]

def exact_operator(k):
    rs=list(range(2,k+1)); d=k-1
    def get(z):
        return [[z**i-fall(z,i) if i==j else
                 -stir(i,j)*fall(k-j,i-j)*fall(z,j) if j<i else R.zero
                 for j in rs] for i in rs]
    A=get(x); B=get(x+1); D0=prod(A[i][i] for i in range(d))
    # G = det(A) A^{-1}; exact polynomial divisions
    G=[[R.zero for j in rs] for i in rs]
    for j in range(d):
        G[j][j]=D0.exquo(A[j][j])
        for i in range(j+1,d):
            G[i][j]=(-sum(A[i][l]*G[l][j] for l in range(j,i))).exquo(A[i][i])
    assert matmul(A,G)==[[D0 if i==j else R.zero for j in range(d)] for i in range(d)]
    H=matmul(B,G)
    H=[[H[i][j]*(x+1)**(k-rs[i])*x**rs[j] for j in range(d)] for i in range(d)]
    C=Matrix([[fall(j,i)-fall(k-1,i-1)*j for j in range(1,k)] for i in rs])
    det=int(C.det()); Cstar=C.adjugate()
    if det<0: det=-det; Cstar=-Cstar
    assert det>0 and Cstar*C==det*Matrix.eye(d)
    N=matmul(matmul([[R(int(a)) for a in row] for row in Cstar.tolist()],H),
             [[R(int(a)) for a in row] for row in C.tolist()])
    return N,det*D0*(x+1)**k

def shifted(p,M):
    q=R.zero
    for i in range(p.degree(),-1,-1): q=q*(x+M)+p.get((i,),0)
    return q

def tail(k,M):
    N,D=exact_operator(k); d=k-1; A=shifted(D,M)
    pos=[R.zero]*d; neg=[R.zero]*d
    for j in range(d):
        for i in range(d):
            q=shifted(N[i][j],M)
            pos[j]+=R.from_dict({e:v for e,v in q.items() if v>0})
            neg[j]+=R.from_dict({e:-v for e,v in q.items() if v<0})
    for i in range(d):
        for j in range(d):
            q=A-pos[i]-neg[j]
            assert q and all(v>=0 for v in q.values()) and q.get((0,),0)>0,(k,M,i,j)
    return D.degree()

def C(n,k): return comb(n,k) if 0<=k<=n else 0

def matrices(n,k):
    N=n+1; D=lcm(C(N,k),N*n**k,N**k); A=[];B=[]
    for j in range(1,k):
        arow=[];brow=[]
        for a in range(1,N):
            p=C(a,j)*C(N-a,k-j)*(D//C(N,k))
            q=C(k,j)*(a*(a-1)**j*(N-a)**(k-j)+(N-a)*a**j*(n-a)**(k-j))*(D//(N*n**k))
            r=C(k,j)*a**j*(N-a)**(k-j)*(D//(N**k))
            arow.append(p-q);brow.append(p-r)
        A.append(arow); B.append(brow)
    return A,B,D

def finite(n,k,write=None):
    A,B,D=matrices(n,k);d=k-1;m=n
    Af=np.array(A,dtype=float)/D
    M=np.column_stack((-Af.T,np.ones(m)))
    cost=np.r_[np.zeros(d),-1.]
    counts=[0,0,0]; h=sha256(); minslack=None
    for mask in range(1,1<<d):
        rev=int(f'{mask:0{d}b}'[::-1],2)
        if mask>rev: continue
        S=[j for j in range(d) if mask>>j&1]
        b=[sum(B[j][i] for j in S) for i in range(m)]
        cand=[0]*d
        if max(b)<0: counts[0]+=1
        elif all(sum(A[j][i] for j in S)>b[i] for i in range(m)):
            cand=[DEN if j in S else 0 for j in range(d)]; counts[1]+=1
        else:
            # Float solution only proposes the numerator vector. All acceptance is exact.
            sol=linprog(cost,A_ub=M,b_ub=-np.array(b,dtype=float)/D,
                        bounds=[(0,1)]*d+[(None,None)],method='highs')
            assert sol.success,(n,k,mask,sol.message)
            cand=[max(0,min(DEN,round(float(z)*DEN))) for z in sol.x[:d]];counts[2]+=1
        assert all(isinstance(z,int) and 0<=z<=DEN for z in cand)
        slack=min(sum(cand[j]*A[j][i] for j in range(d))-DEN*b[i] for i in range(m))
        assert slack>0,(n,k,mask,slack,cand)
        minslack=slack if minslack is None else min(minslack,slack)
        row=f'{n},{k},{mask},'+','.join(map(str,cand))+'\n'; h.update(row.encode())
        if write: write.write(row)
    assert sum(counts)==((1<<d)+(1<<((d+1)//2)))//2-1
    return sum(counts),counts[2],minslack,h.hexdigest()

def main():
    parser=ArgumentParser(); parser.add_argument('--write'); args=parser.parse_args()
    write=open(args.write,'w') if args.write else None
    total=lp=0
    for k,M in TAIL.items():
        print('TAIL',k,M,tail(k,M),flush=True)
        for n in range(k,M):
            c,l,s,h=finite(n,k,write); total+=c; lp+=l
            print('FINITE',k,n,c,l,s,h,flush=True)
    if write: write.close()
    print('PASS',total,'events;',lp,'LP proposals;',len(TAIL),'symbolic tails')

if __name__=='__main__': main()
