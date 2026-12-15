#!/usr/bin/env python3
"""Exact rational tests of square-correction algebra, not the analytic SVD cutoff."""
from fractions import Fraction as F
import random

R = random.Random(251215)
Z, O = F(0), F(1)
checks = 0

def projection(n, blocks):
    p = [{i: O} for i in range(n)]
    seen = set()
    for ix,u in blocks:
        assert len(ix)==len(u) and not seen.intersection(ix)
        seen.update(ix)
        den=sum(x*x for x in u)
        assert den>0
        for i,x in zip(ix,u):
            for j,y in zip(ix,u):
                v=p[i].get(j,Z)-F(x*y,den)
                if v: p[i][j]=v
                else: p[i].pop(j,None)
    for i,row in enumerate(p):
        for j,v in row.items(): assert p[j].get(i,Z)==v
        pp={}
        for j,v in row.items():
            for k,w in p[j].items(): pp[k]=pp.get(k,Z)+v*w
        assert {k:v for k,v in pp.items() if v}==row
    assert sum(O-p[i].get(i,Z) for i in range(n))==len(blocks)
    return p

def solve(rows,rhs):
    a=[dict(row) for row in rows]
    b=[list(row) for row in rhs]
    n=len(a)
    for k in range(n):
        pivot=next(i for i in range(k,n) if a[i].get(k,Z))
        a[k],a[pivot]=a[pivot],a[k]
        b[k],b[pivot]=b[pivot],b[k]
        v=a[k][k]
        a[k]={j:w/v for j,w in a[k].items()}
        b[k]=[w/v for w in b[k]]
        for i in range(k+1,n):
            v=a[i].get(k,Z)
            if not v: continue
            for j,w in a[k].items():
                t=a[i].get(j,Z)-v*w
                if t: a[i][j]=t
                else: a[i].pop(j,None)
            b[i]=[x-v*y for x,y in zip(b[i],b[k])]
    for k in range(n-1,-1,-1):
        for j,w in a[k].items():
            if j>k: b[k]=[x-w*y for x,y in zip(b[k],b[j])]
    return b

def correct(p,v,official=False):
    global checks
    n=len(p)
    g=[i for i in range(n) if p[i].get(i,Z)>=F(3,4)]
    good=set(g)
    bad=[i for i in range(n) if i not in good]
    assert g
    if official: assert len(bad)<=n//16
    index={i:j for j,i in enumerate(g)}
    sq=[]
    for j in range(n):
        row={index[i]:(x/p[i][i])**2 for i,x in p[j].items() if i in good and x}
        off=sum(x for i,x in row.items() if i!=index.get(j,-1))
        assert off<=(F(1,3) if j in good else F(4,9))
        sq.append(row)
        checks+=1
    c=solve([sq[j] for j in g],[[v[j],O] for j in g])
    vmax=max(abs(x) for x in v)
    l=[sum(w*c[i][0] for i,w in row.items()) for row in sq]
    l1=[sum(w*c[i][1] for i,w in row.items()) for row in sq]
    w=[O-x for x in l1]
    for j in g: assert l[j]==v[j] and w[j]==0
    rem=[]
    for j in bad:
        assert abs(l[j])<=F(2,3)*vmax
        assert abs(l1[j])<=F(2,3)
        assert abs(w[j])>=F(1,3)
        r=(v[j]-l[j])/w[j]
        assert abs(r)<=5*vmax
        rem.append(r)
    return l,w,bad,rem

def blocks_for(n,k):
    ix=list(range(n))
    R.shuffle(ix)
    return [(ix[3*j:3*j+3],[R.choice([-1,1])*R.randint(5,12),R.choice([-1,1]),R.choice([-1,1])]) for j in range(k)]

def recurse(v,official):
    n=len(v)
    if n==1: return v[:],1
    k=n//64 if official else (max(1,n//5) if n>=3 else 0)
    p=projection(n,blocks_for(n,k))
    l,w,b,rem=correct(p,v,official)
    if not b: return l,1
    assert len(b)<n
    f,depth=recurse(rem,official)
    for j,t in zip(b,f): l[j]+=w[j]*t
    assert l==v
    return l,depth+1

def data(n):
    return [F(R.randint(-21,21),R.randint(1,13)) for _ in range(n)]

def main():
    dense=0
    for n in range(2,24):
        for _ in range(20):
            u=[R.randint(-8,8) for _ in range(n)]
            if not any(u): u[0]=1
            p=projection(n,[(list(range(n)),u)])
            # Nonempty G is necessary; the determinant cutoff guarantees it.
            if not any(p[i].get(i,Z)>=F(3,4) for i in range(n)): continue
            correct(p,data(n))
            dense+=1
    official_cases=0
    max_depth=0
    for n in (1,2,63,64,65,127,128,255,512,1024,4096):
        v=data(n)
        f,d=recurse(v,True)
        assert f==v
        max_depth=max(max_depth,d)
        official_cases+=1
    synthetic=0
    for n in range(2,40):
        for _ in range(4):
            v=data(n)
            f,d=recurse(v,False)
            assert f==v
            max_depth=max(max_depth,d)
            synthetic+=1
    # Finite scalar checks of exact normal-coordinate integral:
    # B=b^2; t from L to L+1/b contributes b, remaining tail b.
    for b0 in range(1,25):
        for den in range(1,13):
            b=F(b0,den)
            B=b*b
            L=F(5,7)
            split=L+1/b
            interval=2*L*B+2*(split-L)*B
            tail=2/(split-L)
            assert interval+tail==2*L*B+4*b
    print(f"PASS: {checks} exact projection rows; {dense} dense rank-one cases; "
          f"{official_cases} cutoff-compatible recursions; {synthetic} synthetic mask recursions; "
          f"max depth {max_depth}; 288 exact capped-normal integrals")

if __name__=="__main__":
    main()
