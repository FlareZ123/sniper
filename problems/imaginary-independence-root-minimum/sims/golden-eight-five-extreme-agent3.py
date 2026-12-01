"""Exact residual-union certificates for five-private extreme Taylor categories."""
from pathlib import Path
import importlib.util
import math
from itertools import product
from math import comb
from fractions import Fraction
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
spec=importlib.util.spec_from_file_location('convex',Path(__file__).with_name('golden-eight-convex-agent3.py'))
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
S=v.S;times=v.times;basis=v.basis

def model(groups, base_atoms, bans, K, cap, first=None, convex=True):
    groups=tuple(groups)
    types=list(product(*(range(m+1) for m in groups)))[1:]
    def miss(s,t):
        out=1
        for g,a,b in zip(groups,s,t):
            out*=comb(g-b,a) if a<=g-b else 0
        return out
    M={s:math.prod(comb(g,a) for g,a in zip(groups,s)) for s in types}
    def base(s):
        return sum(n*(M[t]-miss(t,s)) for t,n in base_atoms.items())
    baseN=sum(n*M[t] for t,n in base_atoms.items())
    basetot=sum(sum(t)*n*M[t] for t,n in base_atoms.items())
    hi=[23-base(tuple(int(i==j) for j in range(len(groups)))) for i in range(len(groups))]
    nmin=K-baseN;nmax=cap-baseN
    assert nmin>=0 and min(hi)>=0
    L={s:max(0,max(2,sum(s)+1)-base(s)) for s in types}
    H={s:min(nmax,sum(a*b for a,b in zip(s,hi))) for s in types}
    L[groups]=max(L[groups],nmin)
    cols={}
    for s in types:
        assert L[s]<=H[s],(s,L[s],H[s])
        for d in range(L[s],H[s]+1):cols[s,d]=len(cols)
    atoms={s:len(cols)+i for i,s in enumerate(types)}
    nv=len(cols)+len(atoms)+1;slack=nv-1
    eq=[];eb=[];ub=[];ubv=[]
    def EQ(a,b=0):eq.append(a);eb.append(b)
    def UB(a,b=0):ub.append(a);ubv.append(b)
    def term(a,s,fun):
        for d in range(L[s],H[s]+1):
            x=fun(d)
            if x:a[cols[s,d]]=a.get(cols[s,d],0)+x
    for s in types:
        EQ({cols[s,d]:1 for d in range(L[s],H[s]+1)},1)
        m=M[s];a={cols[s,d]:d*m for d in range(L[s],H[s]+1)}
        for t,col in atoms.items():a[col]=miss(s,t)-m
        EQ(a)
    for t in types:
        if bans(t):EQ({atoms[t]:1})
    UB({i:1 for i in atoms.values()},nmax)
    UB({i:-1 for i in atoms.values()},-nmin)
    UB({i:sum(s) for s,i in atoms.items()},113-basetot)
    for s in types:
        for r in types:
            if s>r or any(a+b<m for a,b,m in zip(s,r,groups)):continue
            inter=tuple(a+b-m for a,b,m in zip(s,r,groups))
            lower=L.get(inter,0)
            for k in range(L[s],H[s]+1):
                a={};term(a,s,lambda d:int(d<=k));term(a,r,lambda d:-int(d>=nmin+lower-k));UB(a)
    for s in types:
        for i,m in enumerate(groups):
            if s[i]==m:continue
            t=list(s);t[i]+=1;t=tuple(t)
            for q in range(L[s],H[s]+1):
                a={};term(a,s,lambda d:int(d>=q));term(a,t,lambda d:-int(d>=q));UB(a)
            for q in range(L[t],H[t]+1):
                a={};term(a,t,lambda d:int(d>=q));term(a,s,lambda d:-int(d>=q-hi[i]));UB(a)
    if convex:
        for t in types:
            for s in types:
                if s==t or any(a>b for a,b in zip(s,t)):continue
                alpha=min(Fraction(a,b) for a,b in zip(s,t) if b)
                if not alpha:continue
                p,q=alpha.numerator,alpha.denominator
                for k in range(L[s],H[s]+1):
                    a={};term(a,t,lambda d:max(0,p*d-q*k));term(a,s,lambda d:-q*max(0,d-k));UB(a)
        for t in types:
            for s in types:
                if s==t or any(a>b for a,b in zip(s,t)):continue
                r=tuple(b-a for a,b in zip(s,t))
                if r not in L or r<s:continue
                for j in range(L[s],H[s]+1):
                    for k in sorted({max(L[r],min(H[r],j)),max(L[r],min(H[r],j*sum(r)//sum(s))),max(L[r],min(H[r],j*sum(r)//sum(s)+1))}):
                        if j+k>=H[t]:continue
                        a={};term(a,t,lambda d:max(0,d-j-k));term(a,s,lambda d:-max(0,d-j));term(a,r,lambda d:-max(0,d-k));UB(a)
    for i,g in enumerate(groups):
        if not g:continue
        one=tuple(int(j==i) for j in range(len(groups)))
        if not bans(one):continue
        t=tuple(a-b for a,b in zip(groups,one))
        for d in range(nmax+1):
            a={}
            if (groups,d) in cols:a[cols[groups,d]]=1
            if (t,d) in cols:a[cols[t,d]]=-1
            if a:EQ(a)
    if first is not None:
        assert K==cap
        for j,rhs in [(0,0),(1,first)]:
            a={}
            for (s,d),i in cols.items():
                k=sum(s);z=j-(K-d-base(s))
                if 0<=z<=k:a[i]=M[s]*(-1)**(k-z)*comb(k,z)
            EQ(a,rhs)
    for j in range(4):
        for sign in [1,-1]:
            a={}
            for (s,d),i in cols.items():
                a[i]=M[s]*(times(sign,basis[j,sum(s),d+base(s)])[0]*10**6//S)
            a[slack]=-1
            UB(a,-sign*10**6 if j%2==0 else 0)
    def matrix(rows):
        data=[];ii=[];jj=[]
        for i,row in enumerate(rows):
            for j,z in row.items():
                if z:ii.append(i);jj.append(j);data.append(z)
        return coo_matrix((data,(ii,jj)),shape=(len(rows),nv),dtype=np.int64).tocsr()
    return matrix(ub),np.array(ubv),matrix(eq),np.array(eb),cols,atoms,nmax

def certify(data):
    A,b,E,f,cols,atoms,cap=data
    c=np.zeros(A.shape[1],dtype=np.int64);c[-1]=1
    res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=(0,None),method='highs')
    assert res.success,res.message
    Q=10**12
    y=[min(0,round(float(z)*Q)) for z in res.ineqlin.marginals]
    w=[round(float(z)*Q) for z in res.eqlin.marginals]
    value=v.certificate(A,b,E,f,c,cols,atoms,y,w,cap)
    assert value>0,value
    return value

def plus():
    return (3,5),{(0,1):1,(2,1):1},lambda t:t[1]==0 or t in [(0,1),(1,1)]
def minus(j):
    groups=(3,j,5-j)
    b={(0,1,0):1,(1,1,0):1,(0,0,1):1,(3,0,1):1}
    b={t:n for t,n in b.items() if all(a<=g for a,g in zip(t,groups))}
    return groups,b,lambda t:t[1]+t[2]==0 or sum(t)==1 or (t[1]==0 and t[2]==1 and t[0]<3)
def general5():
    return (3,5),{(0,1):1},lambda t:t[1]==0

if __name__=='__main__':
    print('plus',certify(model(*plus(),20,37)),flush=True)
    for j in range(6):
        K=max(14,10+2*j)
        print('minus',j,K,certify(model(*minus(j),K,37)),flush=True)
    for N in range(15,18):
        print('five',N,certify(model(*general5(),N,N,first=5)),flush=True)
    print('PASS: all-order extreme categories and b1=5 through order 25 excluded')
