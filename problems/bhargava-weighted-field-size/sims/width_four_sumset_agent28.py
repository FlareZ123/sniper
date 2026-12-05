#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the width-four two-comb theorem.
No external dependencies.  Run with Python 3.  Field labels in GF(16) use
F_2[t]/(t^4+t+1).  The analytic proof does not depend on these checks.
"""
from itertools import combinations
from math import isqrt


def mu(N, a, b):
    ds = {d for i in range(1, isqrt(N) + 1) if N % i == 0 for d in (i, N // i)}
    return min(((a+d-1)//d + (b+d-1)//d - 1)*d for d in ds)


def middle(q, a, b):
    if a+b > q:
        return None
    ans = 1+mu(q,a,b)
    if a+b < q:
        ans = min(ans, 2+mu(q-1,a,b))
    return ans


class Field:
    def __init__(self,p,m=1,mod=None):
        self.p,self.m,self.q=p,m,p**m
        self.mod=mod
        q=self.q
        def digits(x):
            d=[]
            for _ in range(m): d.append(x%p); x//=p
            return d
        def enc(d): return sum(t*p**i for i,t in enumerate(d))
        self.add = [[enc([(x+y)%p for x,y in zip(digits(a),digits(b))]) for b in range(q)] for a in range(q)]
        self.neg = [next(b for b in range(q) if self.add[a][b]==0) for a in range(q)]
        def mul(a,b):
            if m==1:return a*b%p
            d=[0]*(2*m-1)
            for i,x in enumerate(digits(a)):
                for j,y in enumerate(digits(b)):d[i+j]=(d[i+j]+x*y)%p
            for i in range(2*m-2,m-1,-1):
                for j in range(m):d[i-m+j]=(d[i-m+j]-d[i]*mod[j])%p
            return enc(d[:m])
        self.mul = [[mul(a,b) for b in range(q)] for a in range(q)]
        self.inv=[0]+[next(b for b in range(1,q) if self.mul[a][b]==1) for a in range(1,q)]
        self.sub=[[self.add[a][self.neg[b]] for b in range(q)] for a in range(q)]
        self.div=[[0]+[self.mul[a][self.inv[b]] for b in range(1,q)] for a in range(q)]


def minset_diagnostics():
    # For q<=11, literal disjoint-set search for both normal forms.
    checked=0
    for F in (Field(2,2,[1,1]),Field(5),Field(7),Field(2,3,[1,1,0]),Field(3,2,[1,0]),Field(11)):
        q=F.q
        for a in range(2,q//2+1):
            for b in range(a,q-a+1):
                A0=B0=q+1
                for A in combinations(range(q),a):
                    for B in combinations([x for x in range(q) if x not in A],b):
                        A0=min(A0,1+len({F.sub[y][x] for x in A for y in B}))
                        if 0 not in A and 0 not in B:
                            B0=min(B0,2+len({F.div[x][y] for x in A for y in B}))
                assert A0==1+mu(q,a,b),(q,a,b,A0)
                if a+b<q: assert B0==2+mu(q-1,a,b),(q,a,b,B0)
                assert min(A0,B0)==middle(q,a,b)
                checked+=1
    print('Literal additive/multiplicative minima:',checked,'parameter triples PASS',flush=True)


# A tree is represented for objective checking by (number of leaves, all
# local count functions as (leaf mask, value table)).  Each node's A list
# is calculated by the sorted marginal merge, independently of minors.
def table(inc):
    ans=[0]
    for t in inc:ans.append(ans[-1]+t)
    return ans


def add_local(A, functions, inc):
    return [x+y for x,y in zip(A,inc)], functions+[((1<<len(A))-1,table(inc))]


def comb(F, labels):
    n=len(labels)
    assert n>=2 and len(set(labels))==n
    M=[[1,1],list(labels[:2])]
    A=[0,0]
    functions=[(1,[0,0]),(2,[0,0]),(3,[0,0,0])]
    for k in range(3,n+1):
        z=labels[k-1]
        M=[M[0]+[1],M[1]+[z],[0]*(k-1)+[1]]+[row+[0] for row in M[2:]]
        B=[0,0,0]+A[2:]
        functions.append((1<<(k-1),[0,0]))
        A,functions=add_local(B,functions,[0,0]+[-i for i in range(1,k-1)])
    return M,A,functions


def mixed_core(F, X, Y, multiplicative=True):
    M,A,fa=comb(F,X); N,B,fb=comb(F,Y)
    a,b=len(X),len(Y); n=a+b
    assert len(set(X+Y))==n
    U=[row+[0]*b for row in M];V=[[0]*a+row for row in N]
    rows=[[F.add[x][y] for x,y in zip(U[0],V[0])], [F.add[x][y] for x,y in zip(U[1],V[1])]]
    if multiplicative:
        assert 0 not in X+Y
        rows += [V[1],V[0]]
        D={0,1}|{F.div[y][F.sub[y][x]] for x in X for y in Y}
    else:
        rows += [V[0],V[1]]
        D={0}|{F.inv[F.sub[y][x]] for x in X for y in Y}
    tail={}
    for t,row in zip(A[2:],U[2:]):tail.setdefault(t,[]).append(row)
    for t,row in zip(B[2:],V[2:]):tail.setdefault(t,[]).append(row)
    marg=[0]*4
    for t in sorted(tail,reverse=True):
        rr=tail[t];marg.extend([t]*len(rr))
        assert len(rr)<=2
        rows += rr if len(rr)==1 else [[F.add[x][y] for x,y in zip(*rr)],rr[1]]
    functions=fa+[(m<<a,f) for m,f in fb]
    A,functions=add_local(marg,functions,[0,-1,-1]+[-i for i in range(2,n-1)])
    assert len(rows)==n and A[:4]==[0,-1,-1,-2]
    return rows,A,functions,D


def attach(F,M,A,functions,D,t):
    for _ in range(t):
        n=len(M)
        z=next(x for x in range(F.q) if x not in D)
        M=[M[0]+[0],M[1]+[1],M[2]+[z],[0]*n+[1]]+[row+[0] for row in M[3:]]
        functions.append((1<<n,[0,-1]))
        A,functions=add_local([0,-1,-1,-1]+A[3:],functions,[0,0,0]+[-i for i in range(1,n-1)])
        D=D|{z}
        assert A[:4]==[0,-1,-1,-2] and len(M)==n+1
    return M,A,functions,D


def independent(F,M,cols):
    k=len(cols)
    if not k:return True
    a=[[M[i][j] for j in cols] for i in range(k)]
    mul,sub,inv=F.mul,F.sub,F.inv
    for i in range(k):
        pivot=next((j for j in range(i,k) if a[j][i]),None)
        if pivot is None:return False
        a[i],a[pivot]=a[pivot],a[i]
        p=inv[a[i][i]]
        for j in range(i+1,k):
            if a[j][i]:
                c=mul[a[j][i]][p]; row=a[j]; prow=a[i]
                for h in range(i+1,k):row[h]=sub[row[h]][mul[c][prow[h]]]
                row[i]=0
    return True


def verify_flag(F,M,A,functions):
    n=len(M); opt=table(A); feasible=0
    for mask in range(1<<n):
        cols=[j for j in range(n) if mask>>j&1]
        k=len(cols)
        value=sum(v[(mask&m).bit_count()] for m,v in functions)
        good=(value==opt[k]); feasible+=good
        assert independent(F,M,cols)==good,(mask,k,value,opt[k])
    print('Literal full-flag objective/minor decisions:',1<<n,'PASS; feasible',feasible,flush=True)


def actual_middle_slopes(F,M,A,functions):
    n=len(M); D=set();opt=table(A)
    for i in range(n):
        if sum(v[((1<<i)&m).bit_count()] for m,v in functions)!=opt[1]:continue
        assert M[0][i]
        for j in range(n):
            if j==i:continue
            mask=(1<<i)|(1<<j)
            if sum(v[(mask&m).bit_count()] for m,v in functions)!=opt[2]:continue
            c=F.div[M[0][j]][M[0][i]]
            x=F.sub[M[1][j]][F.mul[c][M[1][i]]]
            y=F.sub[M[2][j]][F.mul[c][M[2][i]]]
            assert x
            D.add(F.div[y][x])
    return D


def witness():
    F=Field(2,4,[1,1,0,0])
    powers=[1]
    for _ in range(14):powers.append(F.mul[powers[-1]][2])
    assert len(set(powers))==15 and F.mul[powers[-1]][2]==1
    H=[powers[3*i] for i in range(5)]; X=H[:4]; Y=[F.mul[2][x] for x in H]
    M,A,functions,D=mixed_core(F,X,Y)
    assert len(D)==7 and D==actual_middle_slopes(F,M,A,functions)
    print('GF(16) labels A,B:',X,Y,'core slopes',sorted(D),flush=True)
    M,A,functions,D=attach(F,M,A,functions,D,9)
    assert len(D)==16 and D==actual_middle_slopes(F,M,A,functions)
    verify_flag(F,M,A,functions)
    for q in (2,3,4,5,7,8,9,11,13,16,17,19,23,25):
        d=middle(q,4,5); feasible=d is not None and d+9<=q
        assert feasible==(q==16 or q>=18),(q,d,feasible)
    assert 1+mu(17,4,5)==9 and 2+mu(16,4,5)==10
    print('Spectrum: F16 and all q>=18; F17 excluded by both sumset forms PASS',flush=True)


if __name__=='__main__':
    minset_diagnostics()
    witness()
