#!/usr/bin/env python3
"""Literal seed identities and complete-switch/recovery diagnostics (A73)."""
from itertools import product

P = (4,5,3,7,8,6,1,2,0)
Q = (4,7,8,6,1,2,0,5,3)
SY = (2,3,4,5,6,7,0,1)
SZ = (7,2,6,1,5,0,3,4)
SPECIAL = (1,1,0,2,2,2,0,0)
SIGN = (-1,-1,-1,-1,-1,-1,1,-1)
E = ((0,0,1,0,0,1,0,0), (0,1,0,1,1,0,1,0),
     (1,0,0,0,1,0,1,1), (1,1,1,1,0,1,0,1))
CORR = ((-2,0,1,0,0,1,2,0), (0,-1,0,1,1,0,-1,0),
        (-1,0,0,0,-1,0,1,1), (-1,-1,1,1,2,1,0,-1))

def A(w):
    a,b,c,d,e,f,g,h = w
    return (a+c+h,b+c+d,-2*c+e+g,b+d+f,e-2*f+g,
            a+f+h,-2*a-2*d-2*g,-2*b-2*e-2*h)

def D(w):
    a,b,c,d,e,f,g,h = w
    return (-a-c+h,-b+c+d,e-g,b-d+f,-e+g,a-f-h,0,0)

def F(a,b,c):
    return (-a-c,-2*a+b-c,a,a-b+c,2*a-b,a,b,c)

def seeds(m):
    for u in range(1,m):
        t=2*u-m
        w=(-u,m-u,t,m-u,t,t,t,-u)
        yield 0,u,w
        yield 1,u,tuple(-v for v in w)
    for u in range(1,m-1):
        t=2*u+1-m
        w=(-u,m-u,t,m-1-u,t,t,t,-u-1)
        yield 3,u,w
        yield 2,u,tuple(-v for v in w)

def check_seeds(m):
    S=list(seeds(m))
    assert len(S)==4*m-6
    for g,u,w in S:
        e,c=E[g],CORR[g]
        assert all(abs(x)<=m-1 for x in w)
        assert all(abs(x)<=2 for x in c)
        assert tuple(x%2 for x in c)==e
        assert A(c)==D(e)
        assert all(x+m*y==0 for x,y in zip(A(w),D(tuple(1-2*v for v in e))))
    for j in range(8):
        assert len({(E[g][j],w[j]) for g,u,w in S})==len(S)
    return len(S)

def fine(h,W,sp,sign):
    e=W%2
    assert -2*h+e<=W<=2*h-e
    d=2*h if e==0 else -2*h-1
    v=[None]*3
    v[sp]=-W
    k,l=[i for i in range(3) if i!=sp]
    assert (W+sign*d)%2==0
    v[k]=(W+sign*d)//2
    v[l]=(W-sign*d)//2
    assert sum(v)==0
    return tuple(v)

def coarse(i,p):
    return (i-4,p[i]-4,8-i-p[i])

def check_perfect(rows,r):
    assert len(rows)==2*r+1
    S=set(range(-r,r+1))
    for j in range(3):
        assert {x[j] for x in rows}==S
    assert all(sum(x)==0 for x in rows)

def check_full(m,q):
    assert q%2 and q>=7
    r=(q-1)//2
    L=q+3; h=m*L; B=4*h+1
    check_perfect([coarse(i,P) for i in range(9)],4)
    check_perfect([coarse(i,Q) for i in range(9)],4)
    base={}
    for i in range(9):
        sp,sg=(0,1) if i==0 else (SPECIAL[i-1],SIGN[i-1])
        C=coarse(i,P)
        for W in range(-2*h,2*h+1):
            v=fine(h,W,sp,sg)
            base[i,W]=tuple(B*a+b for a,b in zip(C,v))
    check_perfect(list(base.values()),(9*B-1)//2)
    result=base.copy()
    selected=set()
    used=set()
    lookup={}
    S=list(seeds(m))
    for g,u,w in S:
        for j in range(8):
            for v in range(-r,r+1):
                W=2*L*w[j]+CORR[g][j]+2*v
                key=(j+1,W)
                assert key in base and W%2==E[g][j]
                assert key not in lookup
                lookup[key]=(g,u,v)
        for a in range(-r,r+1):
            b=a
            c=a+r if a<=0 else a-r-1
            v=F(a,b,c)
            assert all(abs(x)<=r for x in v) and A(v)==(0,)*8
            keys=tuple((j+1,2*L*w[j]+CORR[g][j]+2*v[j]) for j in range(8))
            assert all(k not in used for k in keys)
            used.update(keys)
            old=[base[k] for k in keys]
            for j,k in enumerate(keys):
                result[k]=(old[j][0],old[SY[j]][1],old[SZ[j]][2])
                assert sum(result[k])==0
            selected.add((g,u,a,b,c))
    # vary the untouched fine block independently by interchanging its fine y,z
    C=coarse(0,P)
    for W in range(-2*h,2*h+1):
        x,y,z=fine(h,W,0,1)
        result[0,W]=(B*C[0]+x,B*C[1]+z,B*C[2]+y)
    check_perfect(list(result.values()),(9*B-1)//2)
    oldY={row[1]:k for k,row in base.items()}
    oldZ={row[2]:k for k,row in base.items()}
    byX={row[0]:row for row in result.values()}
    recovered=set()
    for k,row in base.items():
        if k[0]!=1: continue
        out=byX[row[0]]
        if out[1]==row[1]: continue
        g,u,_=lookup[k]
        ka=oldY[out[1]]
        kc=oldZ[out[2]]
        assert ka[0]==3 and kc[0]==8
        ga,ua,a=lookup[ka]
        gc,uc,c=lookup[kc]
        kb=oldZ[byX[base[ka][0]][2]]
        assert kb[0]==7
        gb,ub,b=lookup[kb]
        assert (g,u)==(ga,ua)==(gb,ub)==(gc,uc)
        recovered.add((g,u,a,b,c))
    assert recovered==selected
    for W in range(-2*h,2*h+1):
        x,y,z=fine(h,W,0,1)
        assert byX[B*C[0]+x]==(B*C[0]+x,B*C[1]+z,B*C[2]+y)
    return len(selected)

def main():
    cells=sum(check_seeds(m) for m in range(3,101))
    trials=list(product(range(3,21),(7,9,13,19)))
    trades=sum(check_full(m,q) for m,q in trials)
    print(f"PASS {cells} seed cells, {len(trials)} complete literal matchings, {trades} recovered trades")
if __name__=="__main__":
    main()
