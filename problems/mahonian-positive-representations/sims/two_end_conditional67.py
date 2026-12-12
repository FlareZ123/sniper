#!/usr/bin/env python3
"""Exact double-endpoint conditional kernel, necessary gate, seed closure.
Usage: python two_end_conditional67.py /tmp/seed67.txt
Seed packet from conditional_twin_seeds67.js; requires numpy and sympy.
"""
from conditional_twin_search67 import *
import numpy as np
import sympy as sp

@lru_cache(None)
def basis2():
    R=[normalize(hraw([int(i==j) for i in range(5)])) for j in range(5)]
    L=[rev(x) for x in R];e=[0]*50;e[48]=1;e[49]=-1
    K=tuple(R+[L[i] for i in (0,1,3,4)]+[normalize(e)])
    assert modrank(K)==10
    return K

def insert(v,a,d):
    rs=[i for i in range(1,len(v)+3) if i not in (a,d)]
    return (a,)+tuple(rs[i-1] for i in v)+(d,)

@lru_cache(None)
def arr2(m):
    E=list(permutations(range(1,m+3),2));out=[]
    for v in permutations(range(1,m+1)):
        W=[insert(v,a,d) for a,d in E]
        X=np.array([[f[i] for i in PIV] for f in map(raw,W)],dtype=np.int64)
        M=np.array([mak(w) for w in W],dtype=np.int64)
        out.append((v,X,M))
    return out

def h2row(m,x,y,A,D,e):
    R=hrow(m+1,A+1,y+int(y>A),D+e)
    L=hrow(m+1,D+1,x+int(x>D),A+1-e)
    return R+tuple(-L[i] for i in (0,1,3,4))+(2*e-1,)

def cuts(m):
    return [(A,D,e) for A in range(m+1) for D in range(m+1) for e in (0,1)
            if (A<D and e==1) or (A>D and e==0) or A==D]

@lru_cache(None)
def marginal(m,x,y):
    HL=np.zeros((m+1,10),dtype=np.int64);HR=HL.copy()
    for A,D,e in cuts(m):
        H=h2row(m,x,y,A,D,e);HL[A]+=H;HR[D]+=H
    assert np.all(HL.sum(axis=0)==0) and np.all(HR.sum(axis=0)==0)
    return tuple(np.vstack([np.zeros((1,10),dtype=np.int64),np.cumsum(H,axis=0)]) for H in (HL,HR))

def ascs2(v):
    L,R=marginal(len(v),v[0],v[-1]);out=np.zeros(40,dtype=np.int64)
    for u,z in zip(v,v[1:]):
        if u<z:out+=np.concatenate([L[u],L[z],R[u],R[z]])
    return out

@lru_cache(None)
def gate():
    pairs=[('123456','124356'),('123465','124365'),('123546','125346'),('123564','125364'),('124563','125463'),('123645','126345'),('123654','126354'),('124653','126453'),('132456','134256'),('213456','214356'),('312456','314256'),('321456','324156'),('1234567','1235467'),('1234657','1236457')]
    Q=sp.Matrix([list(map(int,ascs2(tuple(map(int,v)))-ascs2(tuple(map(int,u))))) for u,v in pairs])
    assert Q.rank()==14
    return Q

def defectL(f):
    C=list(f[30:36]);C[1]+=1
    return C[0]-C[2]-C[3]+C[5],C[2]-C[4]-C[1]+C[3]

def defect4(x):
    f=asraw(x);return defectL(f)+defect(f)

def choose_rows(B):
    G=sp.zeros(0,B.shape[1]);chosen=[]
    for m in (2,3):
        for i,(v,X,M) in enumerate(arr2(m)):
            for j,row in enumerate(X@B):
                g=G.col_join(sp.Matrix([list(map(int,row))]))
                if g.rank()>G.rows:chosen.append((m,i,j));G=g
                if G.rows==B.shape[1]:return chosen,G
    raise ValueError('rank')

@lru_cache(None)
def prepare(d):
    K=sp.Matrix(basis2()).T;Q=gate()
    R=sp.Matrix([[sum(a*row[i*10+j] for i,a in enumerate(d)) for j in range(10)] for row in Q.tolist()]).nullspace()
    B=K*sp.Matrix.hstack(*R)
    B=np.array([[int(t*sp.ilcm(*[z.q for z in col])) for t in col] for col in B.T.tolist()],dtype=np.int64).T
    ch,G=choose_rows(B);D=abs(int(G.det()));C=np.array((G.inv()*D).tolist(),dtype=np.int64)
    assert np.array_equal(np.array(G.tolist(),dtype=np.int64)@C,np.eye(B.shape[1],dtype=np.int64)*D)
    C=B@C
    assert B.shape[1]<=5 and np.abs(B).max()<=6 and np.abs(C).max()<=64 and D<=24
    return B,ch,C,D

def search2(x):
    B,ch,C,D=prepare(defect4(x));x=np.array(x,dtype=np.int64);al=[]
    assert np.abs(x).max()<=5
    for m,i,j in ch:
        _,X,M=arr2(m)[i];Y=M+X@x;assert np.min(Y)>=0 and np.max(Y)<=(m+2)*(m+1)//2
        al.append(sorted(set(Y-Y[j])))
    # All products fit signed 64-bit: <=5*21*64 before dividing D;
    # raw feature entries <=7, <=34 terms in evaluations.
    ds=np.array(list(product(*al)),dtype=np.int64)
    H=ds@C.T;H=H[np.all(H%D==0,axis=1)]//D;Y=H+x
    for m in range(2,6):
        for _,X,M in arr2(m):
            if len(Y)<=1:break
            z=np.sort(M+X@x);Z=np.sort(M[:,None]+X@Y.T,axis=0)
            Y=Y[np.all(Z==z[:,None],axis=0)]
        if len(Y)<=1:break
    return {tuple(map(int,y)) for y in Y}

def main(path):
    K=basis2();rows=[];checks=0
    for m in range(2,6):
        E=list(permutations(range(1,m+3),2))
        for v,X,M in arr2(m):
            rows.append(list(map(int,X.sum(axis=0))))
            assert all(dot(rows[-1],k)==0 for k in K)
            for (a,d),row in zip(E,X):
                e=int(a<d);A=a-1-(1-e);D=d-1-e
                assert h2row(m,v[0],v[-1],A,D,e)==tuple(dot(row,k) for k in K);checks+=1
        assert modrank(rows)=={2:2,3:8,4:21,5:24}[m]
    print('double-end mean ranks 2,8,21,24, basis rank10; literal checks',checks)
    assert gate().rank()==14
    S=load_packet(path);assert len(S)==186
    for i,v in enumerate(['cdbcddabdac9dddcdccbcdbbbbcdcccdab','dcccccaceac9cdecccdbccbabbccdcccbc']):S[tuple(int(t,36)-12 for t in v)]=f'twin:{i}'
    assert len(S)==188 and all(rev(x) in S for x in S)
    dim=Counter();classes=Counter();pairs=set()
    for x in S:
        d=defect4(x);assert any(d)
        dim[prepare(d)[0].shape[1]]+=1;Y=search2(x)
        assert x in Y and Y<=S.keys()
        classes[len(Y)]+=1;pairs.update((x,y) for y in Y if y!=x)
    assert dim=={1:74,3:12,4:6,5:96}
    assert classes=={1:100,2:20,3:12,14:56} and len(pairs)==772
    # Prior exact one-end closure supplies 386 right and 386 left directed edges;
    # disjoint because no seed has both defects zero. All are double-end twins.
    # The upper bound here is equal, so there are no other pairs or new laws.
    print('gate rank14; dimensions',dict(sorted(dim.items())),'class sizes by members',dict(sorted(classes.items())),'directed nontrivial',len(pairs),'PASS')
if __name__=='__main__':main(*sys.argv[1:])
