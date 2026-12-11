#!/usr/bin/env python3
"""Exact anchored Farey insertion formula and sufficient two-variable rank tests.
Finite diagnostics, not an exhaustive proof of the rank condition."""
from common_exposure68 import *
from functools import cmp_to_key
from fractions import Fraction

def rank(forms):
    piv={}
    for r in forms:
        a=list(map(Fraction,r))
        for k,b in sorted(piv.items()):
            c=a[k]
            if c:a=[x-c*y for x,y in zip(a,b)]
        k=next((k for k,x in enumerate(a) if x),None)
        if k is not None:piv[k]=[x/a[k] for x in a]
    return len(piv)

def insertion_order(P):
    rays=sorted(P,key=cmp_to_key(lambda a,b:-det(a,b)))
    assert len(rays)>=2 and det(rays[0],rays[-1])==1
    p,q=rays[0],rays[-1]
    assert all(det(a,b)==1 for a,b in zip(rays,rays[1:]))
    deleted=[]
    while len(rays)>2:
        j=max(range(1,len(rays)-1),key=lambda j:det(rays[j],q)+det(p,rays[j]))
        a,v,b=rays[j-1:j+2]
        assert v==(a[0]+b[0],a[1]+b[1])
        deleted.append((a,b,v));rays.pop(j)
    return p,q,deleted[::-1]

def B(h,w,n):return math.comb(h-w+n,n) if 0<=w<=h else 0

def examine(u,v,h,ds,i,return_deficit=False):
    P={}
    for a,b,d in ds:
        if weight(d)>h:continue
        sg=-1 if d[i]>0 else 1
        P[a*sg,b*sg]=tuple(sg*x for x in d)
    p,q,ins=insertion_order(P);n=len(u)-1
    ids=[j for j in range(len(u)) if j!=i]
    def J(*rr):
        return sum(max([0]+[P[r][j] for r in rr]) for j in ids)
    def form(*rr):
        out=[]
        for j in ids:
            r=max(rr,key=lambda r:P[r][j]);out.extend(r if P[r][j]>0 else (0,0))
        return tuple(out)
    D=B(h,J(p),n)+B(h,J(q),n);assert J(p,q)>h
    forms=[form(p),form(q)]
    singleton=[0,1];last=None
    expr=Counter({form(p):1});expr[form(q)]+=1
    fadd=lambda f,g:tuple(a+b for a,b in zip(f,g))
    for a,b,r in ins:
        w,wa,wb,x,y=J(r),J(a),J(b),J(a,r),J(b,r)
        assert x+y==w+wa+wb and J(a,b,r)==wa+wb
        D+=B(h,w,n)-B(h,x,n)-B(h,y,n)+B(h,wa+wb,n)
        expr[form(r)]+=1
        if x<=h:expr[form(a,r)]-=1
        if y<=h:expr[form(b,r)]-=1
        if wa+wb<=h:expr[fadd(form(a),form(b))]+=1
        forms.append(form(r));idx=len(forms)-1
        if min(x,y)==w:continue
        if min(x,y)>h:singleton.append(idx);continue
        z=a if x<=h else b
        forms.append(form(z,r));last=(idx,len(forms)-1)
    D0=sum(B(h,J(r),n) for r in P)
    for a,b in itertools.combinations(P,2):
        if abs(det(a,b))!=1:continue
        D0-=B(h,J(a,b),n)
        r=(a[0]+b[0],a[1]+b[1])
        if r in P:D0+=B(h,J(a,b,r),n)
    assert D==D0
    R=rank(forms)
    pairs=[last] if last is not None else list(itertools.combinations(singleton,2))
    ok=any(rank([f for k,f in enumerate(forms) if k not in pair])==R-2 for pair in pairs)
    forms2=[f for f,c in expr.items() if c];R2=rank(forms2)
    t=[z for j in ids for z in (u[j],v[j])]
    def val(f):return sum(a*b for a,b in zip(f,t))
    term_ok=False
    for a,b in itertools.combinations(range(len(forms2)),2):
        c,d=expr[forms2[a]],expr[forms2[b]]
        if abs(c)!=abs(d):continue
        if c==-d and val(forms2[a])==val(forms2[b]):continue
        if rank([f for k,f in enumerate(forms2) if k not in (a,b)])==R2-2:
            term_ok=True;break
    return D if return_deficit else (ok or term_ok,R,len(forms),last is not None)

def run(h,trials,seed=222):
    rng=random.Random(seed);stats=Counter();audit=Counter()
    for _ in range(trials):
        u=tuple(rng.randint(-h,h) for _ in range(3));u+=(-sum(u),)
        v=tuple(rng.randint(-h,h) for _ in range(3));v+=(-sum(v),)
        if max(weight(u),weight(v))>h:continue
        normal=cross(u[:3],v[:3])
        if math.gcd(*normal)!=1 or len(set(normal+(0,)))!=4:continue
        ds=directions(u,v,h)
        if not generic(ds):continue
        m=sum(weight(d)<=h for a,b,d in ds)
        if m<4:continue
        res=[examine(u,v,h,ds,i) for i in range(4)]
        stats[m,any(r[0] for r in res)]+=1
        for r in res:audit[m,r]+=1
    print('h,trials,seed',h,trials,seed,'stats',sorted(stats.items()),'total',sum(stats.values()),'PASS')
    print('orientations passing',sum(v for (m,r),v in audit.items() if r[0]),'of',sum(audit.values()))
def literal_check():
    for h in (12,20,40):
        rng=random.Random(222);count=0
        for _ in range(100000):
            u=tuple(rng.randint(-h,h) for _ in range(3));u+=(-sum(u),)
            v=tuple(rng.randint(-h,h) for _ in range(3));v+=(-sum(v),)
            if max(weight(u),weight(v))>h:continue
            normal=cross(u[:3],v[:3]);A=normal+(0,)
            if math.gcd(*normal)!=1 or len(set(A))!=4:continue
            ds=directions(u,v,h)
            if not generic(ds) or sum(weight(d)<=h for a,b,d in ds)<4:continue
            sums={a*A[0]+b*A[1]+c*A[2] for a in range(h+1)
                  for b in range(h+1-a) for c in range(h+1-a-b)}
            D=math.comb(h+3,3)-len(sums)
            assert all(examine(u,v,h,ds,i,True)==D for i in range(4))
            count+=1
            if count>=30:break
        assert count==30
        print(h,count,'literal hA comparisons PASS')
if __name__=='__main__':
    for h in (20,40,80):run(h,15000)
    literal_check()
