#!/usr/bin/env python3
"""Exact arithmetic diagnostics for regular cyclic quotient incidence.
No external packages; indexed DP and CRT tensor construction.
"""
from itertools import product, combinations
from collections import defaultdict, Counter
from math import comb, prod, isqrt

def prime_powers(d):
    n=d; out=[]
    p=2
    while p*p<=n:
        if n%p==0:
            q=1
            while n%p==0: n//=p; q*=p
            out.append((p,q))
        p+=1
    if n>1: out.append((n,n))
    return out

def coordinates(d):
    P=prime_powers(d)
    Q=[q for p,q in P]
    h=[q//p for p,q in P]
    # Base of each small fibre, equivariant under negation.
    bases=[{a:(a if 2*a<=s else a-s)%q for a in range(s)} for q,s in zip(Q,h)]
    b=lambda x,j:bases[j][x%h[j]]
    X=list(product(*(range(q) for q in Q)))
    I={tuple(x%q for q in Q):x for x in range(d)}
    nonbase=[v for v in X if all(v[j]!=b(v[j],j) for j in range(len(Q)))]
    return P,Q,h,b,I,nonbase

def basis_vector(d,coord,data):
    P,Q,h,b,I,nb=data; k=len(Q)
    out=[0]*d
    for mask in product([0,1],repeat=k):
        v=tuple(b(coord[j],j) if mask[j] else coord[j] for j in range(k))
        out[I[v]]+=(-1)**sum(mask)
    return out

def primitive(w,d):
    return all(all(sum(w[j] for j in range(a,d,d//p))==0 for a in range(d//p)) for p,q in prime_powers(d))

def primitive_lift(w,d):
    assert len(w)==d and primitive(w,d)
    assert all(w[x]==-w[-x%d] for x in range(d))
    data=coordinates(d); P,Q,h,b,I,nb=data
    u=[0]*d
    for v in nb:
        x=I[v]
        if x<-x%d:
            for i,z in enumerate(basis_vector(d,v,data)): u[i]+=w[x]*z
    assert primitive(u,d)
    assert all(u[x]-u[-x%d]==w[x] for x in range(d))
    return u

def incidence(c,d):
    m=c*d+1; r=m//2
    n=[c+1]+[c]*(d-1)
    P=[[0]*d for _ in range(r+1)];P[0][0]=1
    for i,ni in enumerate(n):
        for _ in range(ni):
            for k in range(r,0,-1):
                P[k]=[P[k][y]+P[k-1][(y-i)%d] for y in range(d)]
    assert all(P[r][y]*d==comb(m,r) for y in range(d)),(c,d)
    cols=[]
    for i in range(d):
        E=P[0][:]
        for k in range(1,r): E=[P[k][y]-E[(y-i)%d] for y in range(d)]
        cols.append([E[(y-i)%d] for y in range(d)])
    D=list(map(list,zip(*cols)))
    return D

def row(c,d,u,D):
    assert primitive(u,d)
    v=[u[2*y%d] for y in range(d)]
    gamma=(-1)**((d-1)//2)*comb(c-1,(c-1)//2)
    w=[u[x]-u[-x%d] for x in range(d)]
    assert [sum(v[y]*D[y][x] for y in range(d)) for x in range(d)]==[gamma*t for t in w],(c,d,u)
    return v,w

def selection_signature(s,d):
    sig=tuple(tuple(sum(x%t==j for x in s) for j in range(t)) for p,q in prime_powers(d) for t in [d//p])
    return sig+(sum(s)%d,)

def selection_class(d):
    classes=defaultdict(list)
    for s in product(*[(i,d-i) for i in range(1,(d+1)//2)]):
        classes[selection_signature(s,d)].append(s)
    return max(classes.values(),key=len)

def orientation_pair(d):
    P=prime_powers(d)
    if len(P)==1:
        p,q=P[0]
        h=d//p
        if h==1: a,b=1,2
        else: a,b=h,1
        S=[a,b,(-a-b)%d]
        T=[-x%d for x in S]
        assert len(set(S+T))==6
    else:
        steps=[d//p for p,q in P]
        t=steps[-1]
        u=[0]*d
        for bits in product([0,1],repeat=len(P)):
            u[(t+sum(a*b for a,b in zip(steps,bits)))%d]+=(-1)**sum(bits)
        assert primitive(u,d)
        assert not any(u[i] and u[-i%d] for i in range(d))
        w=[u[i]-u[-i%d] for i in range(d)]
        S=[i for i in range(d) if w[i]==1]
        T=[i for i in range(d) if w[i]==-1]
    for i in range(1,(d+1)//2):
        if i not in S+T and d-i not in S+T:
            S.append(i);T.append(i)
    assert len(S)==len(T)==(d-1)//2
    assert len(set(S))==len(S) and len(set(T))==len(T)
    assert selection_signature(S,d)==selection_signature(T,d)
    return S,T

def show(c,d,selections):
    D=incidence(c,d)
    print('certificate',c,d, 'selections',len(selections))
    print('S0',list(selections[0]))
    for s in selections[1:]:
        w=[int(x in s)-int(x in selections[0]) for x in range(d)]
        u=primitive_lift(w,d)
        v,w1=row(c,d,u,D)
        assert w1==w and sum(v)==0 and sum(i*v[i] for i in range(d))%d==0
        print('S',list(s),'row',v)

if __name__=='__main__':
    tests=0; lifts=0
    for d in range(3,62,2):
        data=coordinates(d)
        for c in [1,3,5]:
            D=incidence(c,d)
            for v in data[-1]:
                u=basis_vector(d,v,data)
                row(c,d,u,D); tests+=1
        if d>=7:
            S,T=orientation_pair(d)
            w=[int(i in S)-int(i in T) for i in range(d)]
            u=primitive_lift(w,d);lifts+=1
            assert sum(i*u[i] for i in range(d))%d==0
    print('primitive basis rows:',tests,'constructive single-extra collisions:',lifts)
    cls=selection_class(21)
    print('maximum C21 margin class',len(cls))
    show(3,21,cls[:3])
    for d in [7,9,15,17,21,45,63]: show(1,d,orientation_pair(d))
