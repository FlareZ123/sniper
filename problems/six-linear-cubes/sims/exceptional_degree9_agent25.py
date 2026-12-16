#!/usr/bin/env python3
"""Exact degree-nine, ramification-three test. Python standard library only.
Necessary congruences from A96 exceptional-degree{,8} manuscripts.
"""
from itertools import product
from collections import Counter

def add(*ps):
    z=[0]*max(map(len,ps),default=1)
    for p in ps:
        for i,v in enumerate(p):z[i]+=v
    return z

def mul(*ps):
    z=[1]
    for p in ps:
        c=[0]*(len(z)+len(p)-1)
        for i,x in enumerate(z):
            for j,y in enumerate(p):c[i+j]+=x*y
        z=c
    return z

def sc(p,x):return [v*x for v in p]
def shift(p,k):return [0]*k+list(p)
def at(p,i):return p[i] if i<len(p) else 0
def mod(p):return tuple(x%3 for x in p)
def zero(p):return all(x%3==0 for x in p)

def linear(cols,rhs,all_solutions=True):
    n=len(cols); m=len(rhs)
    mat=[]
    for i in range(m):
        r=[v[i]%3 for v in cols]+[rhs[i]%3]
        if any(r):mat.append(r)
    m=len(mat); piv=[];k=0
    for j in range(n):
        i=next((i for i in range(k,m) if mat[i][j]),None)
        if i is None:continue
        mat[k],mat[i]=mat[i],mat[k]
        r=[x*mat[k][j]%3 for x in mat[k]];mat[k]=r
        for i in range(m):
            if i!=k and mat[i][j]:
                v=mat[i][j];mat[i]=[(a-v*b)%3 for a,b in zip(mat[i],r)]
        piv.append(j);k+=1
    if any(not any(r[:-1]) and r[-1] for r in mat):return
    free=[j for j in range(n) if j not in piv]
    vs_iter=product(range(3),repeat=len(free)) if all_solutions else [tuple(0 for _ in free)]
    for vs in vs_iter:
        x=[0]*n
        for j,v in zip(free,vs):x[j]=v
        for j,r in zip(piv,mat):x[j]=(r[-1]-sum(r[l]*x[l] for l in free))%3
        yield x

def shapes(degree):
    db=degree//3
    polys=[(0,)+p for p in product(range(3),repeat=db)]
    for X,Y,Z in product(polys,repeat=3):
        M=mod(add(mul(X,X),mul(Y,Y),mul(Z,Z),sc(mul(X,Y,Z),-1)))
        nz=[i for i,c in enumerate(M) if c]
        if not nz:continue
        k=nz[0]%3
        if k not in (1,2) or any(i%3!=k for i in nz):continue
        dd=(degree-k)//3
        if max(nz)>k+3*dd:continue
        H=[(-at(M,k+3*i))%3 for i in range(dd+1)]
        if H[0]:continue
        B=[mod(add([1],sc(add(X,Y,sc(Z,-1)),-1))),mod(add([1],sc(add(X,Z,sc(Y,-1)),-1))),mod(add([1],sc(add(Y,Z,sc(X,-1)),-1))),mod(add([1],X,Y,Z))]
        for wi,w in enumerate(((1,2,0,0),(1,1,1,0),(1,1,2,2))):
            if zero(add(*(sc(mul(b,b),wt) for b,wt in zip(B,w)))):
                yield B,w,k,H,wi

def corrections(B,w,k,H,degree):
    dd=(degree-k)//3;de=(degree-(3-k))//3
    n=3*degree+3
    def vec(*ps):return [at(p,j)%3 for p in ps for j in range(n)]
    cols=[vec(shift([1],j),sc(shift(b,j),wt),shift(mul(b,b),j)) for b,wt in zip(B,w) for j in range(dd+1)]
    for ds in linear(cols,vec(H,[0],[0])):
        D=[ds[i*(dd+1):(i+1)*(dd+1)] for i in range(4)]
        cols=[vec(sc(shift(b,j),2*wt),shift(mul(b,b),j)) for b,wt in zip(B,w) for j in range(de+1)]
        R=sc(shift(add(*(sc(mul(d,d),wt) for d,wt in zip(D,w))),k-1),-1)
        S=sc(shift(add(*(mul(b,d,d) for b,d in zip(B,D))),k-1),-1)
        if k==2:cols.append(vec([0],[-1]))
        for es in linear(cols,vec(R,S)):
            E=[es[i*(de+1):(i+1)*(de+1)] for i in range(4)]
            yield D,E

def equations(B,D,E,w,k):
    F0=[];Fk=[];Fj=[];G0=[];Gk=[];Gj=[]
    for b,d,e,wt in zip(B,D,E,w):
        F0=add(F0,mul(b,b,b),sc(shift(mul(d,d,d),k),3),sc(shift(mul(e,e,e),3-k),9),sc(shift(mul(b,d,e),1),18))
        Fk=add(Fk,mul(b,b,d),sc(shift(mul(b,e,e),2-k),3),sc(shift(mul(d,d,e),1),3))
        Fj=add(Fj,mul(b,b,e),shift(mul(b,d,d),k-1),sc(shift(mul(d,e,e),1),3))
        G0=add(G0,sc(add(mul(b,b),sc(shift(mul(d,e),1),6)),wt))
        Gk=add(Gk,sc(add(sc(mul(b,d),2),sc(shift(mul(e,e),2-k),3)),wt))
        Gj=add(Gj,sc(add(sc(mul(b,e),2),shift(mul(d,d),k-1)),wt))
    return [F0,Fk,Fj,G0,Gk,Gj]

def pack(B,D,E,w):return [v for group in (B,D,E) for p in group for v in p]+list(w[1:])
def unpack(x,db,dd,de):
    out=[];p=0
    for n in (db+1,dd+1,de+1):
        out.append([x[p+i*n:p+(i+1)*n] for i in range(4)]);p+=4*n
    out.append([1]+x[p:]);return out

def lift_test(B,D,E,w,k,degree):
    db=degree//3;dd=(degree-k)//3;de=(degree-(3-k))//3
    req=[(i,j,9 if i==0 else 3) for i in range(6) for j in range(3*degree+3) if not (j==0 and (i==0 or i==1 and k==1 or i==2 and k==2))]
    def vector(v):return [at(v[i],j) for i,j,_ in req]
    x=pack(B,D,E,w);base=vector(equations(B,D,E,w,k))
    if any(v%div for v,(_,_,div) in zip(base,req)):return None
    rhs=[(-v//div)%3 for v,(_,_,div) in zip(base,req)]
    cols=[]
    for i in range(len(x)):
        y=x[:];y[i]+=3
        vals=vector(equations(*unpack(y,db,dd,de),k))
        diff=[v-u for v,u in zip(vals,base)]
        assert all(v%div==0 for v,(_,_,div) in zip(diff,req))
        cols.append([(v//div)%3 for v,(_,_,div) in zip(diff,req)])
    sol=next(linear(cols,rhs,False),None)
    if sol is not None:
        y=[a+3*b for a,b in zip(x,sol)]
        assert all(v%(3*q)==0 for v,(_,_,q) in zip(vector(equations(*unpack(y,db,dd,de),k)),req))
    return sol

if __name__=='__main__':
    import sys,json
    degree=int(sys.argv[1]) if len(sys.argv)>1 else 9
    ns=Counter();nc=Counter();nl=Counter()
    for B,w,k,H,wi in shapes(degree):
        key=(k,wi);ns[key]+=1
        for D,E in corrections(B,w,k,H,degree):
            nc[key]+=1
            ans=lift_test(B,D,E,w,k,degree)
            if ans is not None:
                nl[key]+=1
                if degree==9:
                    assert k==2 and w==(1,2,0,0)
                    # Canonicalize t -> -t (T -> -T) and exchange f3,f4.
                    # D block has exponent 2 and E block exponent 1.
                    sign=1 if B[0][1]==2 else -1
                    def flip(p,j):return tuple((a*sign**(3*i+j))%3 for i,a in enumerate(p))
                    BB=[flip(p,0) for p in B];DD=[flip(p,2) for p in D];EE=[flip(p,1) for p in E]
                    if BB[2] == (1,0,2,0):
                        for g in (BB,DD,EE):g[2],g[3]=g[3],g[2]
                    assert BB==[(1,2,0,0),(1,2,0,0),(1,2,1,0),(1,0,2,0)]
                    assert DD==[(0,0,0),(0,0,0),(2,2,2),(1,2,1)]
                    assert EE[0][2]==EE[1][2]==1
                print(json.dumps({'k':k,'w':w,'B':B,'D':D,'E':E,'lift':ans}),flush=True)
    print('degree',degree,'shapes',dict(ns),'corrections',dict(nc),'lift survivors',dict(nl),file=sys.stderr)
    if degree==9:
        assert ns=={(1,2):4,(1,0):12,(2,0):4}
        assert nc=={(1,0):108,(2,0):108}
        assert nl=={(2,0):36}

