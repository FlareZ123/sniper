#!/usr/bin/env python3
"""Independent exact enumeration of q=3 mod 4 prime powers through 43.
Uses multiplication-matrix principal minors and actual Frobenius determinants,
not the projective/CRT coverage or trace/subtrace shortcut."""
from collections import defaultdict
from math import gcd
MODELS={3:(1,2,1),7:(1,1,2),11:(1,1,3),19:(1,1,4),23:(1,1,3),27:(1,2,9),31:(1,1,10),43:(1,1,10)}
EXPECTED={
3:{(2,2):(1,)},
7:{(0,2):(0,),(2,2):(1,),(3,2):(0,),(4,2):(0,),(6,2):(0,),(7,1):(0,)},
11:{(1,10):(7,),(2,10):(1,3,5,7,9),(5,10):(6,),(6,10):(2,),(7,10):(3,),(8,10):(2,5),(9,10):(2,),(10,10):(8,9)},
19:{(6,2):(1,)},
23:{(2,22):(20,),(3,22):(14,),(10,22):(1,),(11,22):(21,),(14,22):(18,),(18,22):(0,)},
27:{},
31:{(5,10):(8,),(9,10):(0,),(22,10):(3,),(26,10):(3,)},
43:{(18,14):(7,),(23,14):(12,),(31,14):(4,)}}

def factors(n):
    p=2;out=[]
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:out.append(n)
    return out

def base(q):
    # The only nonprime model is F_27=F_3[t]/(t^3+2t+1).
    if q!=27:
        return q,[[ (a+b)%q for b in range(q)] for a in range(q)],[[a*b%q for b in range(q)] for a in range(q)], [(-a)%q for a in range(q)]
    p=3;d=[[a%3,a//3%3,a//9] for a in range(q)]
    def enc(v):return sum((x%3)*3**i for i,x in enumerate(v))
    def product(a,b):
        c=[0]*5
        for i in range(3):
            for j in range(3):c[i+j]+=d[a][i]*d[b][j]
        for k in (4,3):
            c[k-2]-=2*c[k];c[k-3]-=c[k]
        return enc(c[:3])
    return 3,[[enc([x+y for x,y in zip(d[a],d[b])]) for b in range(q)] for a in range(q)],[[product(a,b) for b in range(q)] for a in range(q)],[enc([-x for x in d[a]]) for a in range(q)]

def run(q,model):
    p,add,mul,neg=base(q);A,B,C=model; M=q**3-1; Q=q*q+q+1
    def fsum(xs):
        s=0
        for x in xs:s=add[s][x]
        return s
    def fprod(xs):
        s=1
        for x in xs:s=mul[s][x]
        return s
    def mul_g(v):
        x,y,z=v
        return mul[neg[C]][z],add[x][mul[neg[B]][z]],add[y][mul[neg[A]][z]]
    def mult(u,v):
        ans=[0,0,0]; t=v
        for k in u:
            for i in range(3):ans[i]=add[ans[i]][mul[k][t[i]]]
            t=mul_g(t)
        return tuple(ans)
    def power(k):
        res=(1,0,0);b=(0,1,0)
        while k:
            if k&1:res=mult(res,b)
            k//=2;b=mult(b,b)
        return res
    assert power(M)==(1,0,0) and all(power(M//l)!=(1,0,0) for l in factors(M))
    hh=power(Q);assert hh[1:]==(0,0);h=hh[0]
    log={};hh=1
    for i in range(q-1):log[hh]=i;hh=mul[hh][h]
    assert len(log)==q-1 and hh==1
    inv={a:next(b for b in range(1,q) if mul[a][b]==1) for a in range(1,q)}
    F1=[power(q*i) for i in range(3)];F2=[power(q*q*i) for i in range(3)]
    def apply(v,cols):return tuple(fsum(mul[v[j]][cols[j][i]] for j in range(3)) for i in range(3))
    def det(cols):
        u,v,w=cols
        return fsum([fprod([u[0],v[1],w[2]]),fprod([u[1],v[2],w[0]]),fprod([u[2],v[0],w[1]]),neg[fprod([u[0],v[2],w[1]])],neg[fprod([u[1],v[0],w[2]])],neg[fprod([u[2],v[1],w[0]])]])
    seen=set();normal=set();primitive=0;v=(1,0,0)
    for i in range(1,M+1):
        v=mul_g(v)
        if gcd(i,M)!=1:continue
        primitive+=1
        cols=(v,mul_g(v),mul_g(mul_g(v)))
        a=neg[fsum(cols[j][j] for j in range(3))]
        b=fsum(add[mul[cols[j][j]][cols[k][k]]][neg[mul[cols[k][j]][cols[j][k]]]] for j,k in ((0,1),(0,2),(1,2)))
        seen.add((a,b))
        normal_actual=det((v,apply(v,F1),apply(v,F2)))!=0
        normal_pred=(a!=0 and (p==3 or add[mul[a][a]][neg[mul[3%p][b]]]!=0))
        assert normal_actual==normal_pred,(q,a,b)
        if normal_actual:normal.add((a,b))
    phi=M
    for l in factors(M):phi=phi//l*(l-1)
    assert v==(1,0,0) and primitive==phi
    squares={mul[x][x] for x in range(1,q)};allowed=set();allowed_normal=set()
    for a in range(q):
        for b in range(q):
            D=add[mul[a][a]][neg[mul[3%p][b]]]
            if p==3:ok=neg[b] in squares if a==0 else (a not in squares if b in (0,mul[a][a]) else True)
            else:ok=D!=0 or (a!=0 and q%3==1)
            if ok:
                allowed.add((a,b))
                if a!=0 and (p==3 or D!=0):allowed_normal.add((a,b))
    assert seen<=allowed and normal<=allowed_normal and len(allowed_normal)==(q-1)**2
    missed=sorted(allowed-seen);R=1
    for l in factors(q-1):
        if Q%l:R*=l
    groups=defaultdict(set)
    for a,b in missed:
        if a:
            k=mul[b][mul[inv[a]][inv[a]]];m=R//2 if p==3 and k in (0,1) else R
            s=log[a]%m
        else:
            j=log[b]%2;k=q+j;m=R//2;s=((log[b]-j)//2)%m
        groups[(k,m)].add(s)
    assert {k:tuple(sorted(v)) for k,v in groups.items()}==EXPECTED[q]
    missing_normal=len(allowed_normal-normal)
    print(q,'primitive',primitive,'allowed',len(allowed),'seen',len(seen),'exceptions',len(missed),'normal_exceptions',missing_normal,'h',h,'R',R)
    return len(missed),primitive,missing_normal
if __name__=='__main__':
    result=[run(q,m) for q,m in MODELS.items()]
    totals=tuple(map(sum,zip(*result)))
    assert totals[0]==69 and totals[2]==66
    print('TOTAL',totals[0],'exceptions;',totals[1],'primitive powers;',totals[2],'normal exceptions')
