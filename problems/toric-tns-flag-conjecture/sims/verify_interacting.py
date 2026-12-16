#!/usr/bin/env python3
"""Exact replay of Agent23's ordered-original-edge transfer and 72-pair cutoffs.
Only Python standard library. The manuscript proves analytic monotonicity and the general transfer.
"""
from itertools import combinations, permutations
from pathlib import Path
import json, random

F = [tuple(map(int,s)) for s in '023 024 037 045 057 123 126 137 156 157 246 456'.split()]
E = sorted({e for f in F for e in combinations(f,2)})
J = [2,4,5,6,7]
EASY = {'03','07','13','15','16','17','23','26','37','46','57'}
CURE = {'02','05','12'}
FIRST = {**{e:9 for e in EASY},'04':10,'24':15,'45':15,'56':15}

def trans(a): return list(map(list,zip(*a)))
def mul(a,b):
    bt=trans(b)
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]
def sub(a,b): return [[x-y for x,y in zip(row,col)] for row,col in zip(a,b)]
def det(a):
    a=[row[:] for row in a]; n=len(a); d=1; sign=1
    if n==0: return 1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*p-a[i][k]*a[k][j]
                assert x%d==0
                a[i][j]=x//d
        for i in range(k+1,n):a[i][k]=0
        d=p
    return sign*a[-1][-1]
def principal(a,I):return [[a[i][j] for j in I] for i in I]
def psd(a):return all(det(principal(a,I))>=0 for j in range(1,len(a)+1) for I in combinations(range(len(a)),j))
def pd(a):return all(det(principal(a,range(j)))>0 for j in range(1,len(a)+1))
def trprod(a,b):return sum(x*y for r,s in zip(a,trans(b)) for x,y in zip(r,s))
def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def zeros(n):return [[0]*n for _ in range(n)]

def rays(k):return [(1,0,0),(0,1,0),(-1,-1,k),(0,0,1),(0,0,-1),(0,1,-1),(-1,0,k-1),(1,1,0)]
def cz(k,p):
    t,h,r,i,l=p[:5]
    C=[[t+h-i-l,t+h+r,0,-t,0], [t+h+r,(k-1)*r,t+h+r,-t-h,0], [0,t+h+r,(k-2)*h-t-r,h,i], [-t,-t-h,h,t,0], [0,0,i,0,l]]
    Z=[[1,0,0,1,-1],[1,0,-1,0,-1],[1,0,0,0,0],[-k,1,1,1-k,0],[0,1,0,0,0],[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1]]
    return C,Z,mul(mul(Z,C),trans(Z))
def wall(U,T,e):
    a,b=e
    c,d=[next(j for j in f if j not in e) for f in T if set(e)<=set(f)]
    M=[list(U[j]) for j in (a,b,c)];den=det(M);assert abs(den)==1
    v=[0]*len(U);v[c]=v[d]=1
    for j in range(2):
        Q=[row[:] for row in M];Q[j]=[-x for x in U[d]];v[e[j]]=det(Q)//den
    assert all(sum(x*y for x,y in zip(row,v))==0 for row in trans(U))
    return v,v[a]+v[b]

def ordermat(k,order,p,full=False):
    C,Z,B=cz(k,p); old=B if full else C; m=len(old); D=zeros(m+len(order));U=rays(k)
    for i in range(m):D[i][:m]=old[i][:]
    for j,e in enumerate(order):
        a,b=e; v,s=wall(U,F,e); v=v if full else [v[i] for i in J]; lam=p[5+j]
        for i,w in enumerate(v):D[i][m+j]=D[m+j][i]=lam*w
        parents=[]
        for tri in F:
            if set(e)<=set(tri):
                parent=next((q for q,f in enumerate(order[:j]) if set(f)<=set(tri)),None)
                if parent is not None:parents.append(parent)
        D[m+j][m+j]=(s-len(parents))*lam-B[a][b]+sum(p[5+q] for q in parents)
        for q in parents:D[m+j][m+q]=D[m+q][m+j]=lam
    return D

def strictify(D,edges,old):
    P=eye(len(D))
    for j,e in enumerate(edges):
        for a in e:P[a][old+j]=-1
    return mul(mul(P,D),trans(P))

def sequential(k,order,p):
    U=rays(k);T=F[:];B=cz(k,p)[2]
    for j,e in enumerate(order):
        a,b=e;v,s=wall(U,T,e);lam=p[5+j];w=[lam*x for x in v]
        D=[row+[w[i]] for i,row in enumerate(B)]+[w+[lam*s-B[a][b]]]
        old=len(U);B=strictify(D,[e],old)
        U.append(tuple(x+y for x,y in zip(U[a],U[b])))
        T=[g for f in T for g in ([tuple(sorted((a,old,next(c for c in f if c not in e)))),tuple(sorted((b,old,next(c for c in f if c not in e))))] if set(e)<=set(f) else [f])]
    return U,T,B

def verify_geometry(order,k,p):
    U,T,B=sequential(k,order,p)
    direct=strictify(ordermat(k,order,p,full=True),order,8)
    assert direct==B,(order,k,p)
    assert not any(any(row) for row in mul(trans(U),B))
    edges={e for f in T for e in combinations(f,2)}
    assert all(B[i][j]==0 for i,j in combinations(range(len(U)),2) if (i,j) not in edges)
    assert all(abs(det([list(U[j]) for j in f]))==1 for f in T)

def main():
    data=json.loads(Path(__file__).with_name('interacting_pair_certificates23.json').read_text())
    pairs=[(e,f) for e in E for f in E if e!=f and any(set(e+f)<=set(T) for T in F)]
    assert len(pairs)==72
    names={','.join(''.join(map(str,e)) for e in order):order for order in pairs}
    needed={s for s in names if s[:2] not in CURE and not (s[:2] in EASY and s[3:] in EASY)}
    assert set(data)==needed and len(data)==30
    duals=0
    for s,order in names.items():
        if s[:2] in CURE:continue
        row=data.get(s,{'threshold':9,'primal':[1,1,2,0,0,0,0]})
        k=row['threshold'];p=row['primal']; assert p[0]>0
        A=ordermat(k,order,p);slope=sub(ordermat(1,order,p),ordermat(0,order,p))
        assert psd(A) and psd(slope),(s,k,'primal/slope')
        assert sub(ordermat(k+1,order,p),A)==slope
        if k>FIRST[s[:2]]:
            upper=row['dual'];assert len(upper)==28
            S=zeros(7)
            for (i,j),x in zip(((i,j) for i in range(7) for j in range(i,7)),upper):S[i][j]=S[j][i]=x
            assert pd(S)
            for p0 in eye(7):assert trprod(S,ordermat(k-1,order,p0))==0,(s,'dual')
            duals+=1
        else: assert k==FIRST[s[:2]]
        for k0 in (0,1,2,9):
            for p0 in eye(7):verify_geometry(order,k0,p0)
    # Independent recursive-coordinate replay of every full three-edge ordering of one triangle,
    # and deterministic random long orders (not a proof of the general induction).
    checks=0
    for tri in F:
        for order in permutations(tuple(combinations(tri,2))):
            for k in (0,9,16):
                for p in eye(8):verify_geometry(order,k,p);checks+=1
    rng=random.Random(23)
    for j in range(100):
        order=list(E);rng.shuffle(order);order=order[:rng.randint(4,len(E))]
        p=[rng.randint(-5,5) for _ in range(5+len(order))]
        verify_geometry(order,rng.randint(-10,30),p);checks+=1
    print(f'PASS: 72 ordered pairs, {len(data)} nontrivial primal rows, {duals} exact dual rows; {checks} triple/long-order replays')

if __name__=='__main__':main()
