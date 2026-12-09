"""Exact rational regressions for eventual cap linearization. Python 3 only."""
from fractions import Fraction as Q
from itertools import product
import random


def step(knots, f):
    z=sorted(set(knots)|{Q(0),Q(1)})
    out=[]
    for a,b in zip(z,z[1:]):
        if a==b: continue
        v=f((a+b)/2)
        if out and out[-1][2]==v: out[-1]=(out[-1][0],b,v)
        else: out.append((a,b,v))
    return out


def value(f,x):
    for a,b,v in f:
        if a<x<b: return v
    raise ValueError(f'not an interior sample: {x}')


def interior_value(f,x):
    for a,b,v in f:
        if a<=x<b: return v
    return f[-1][2]


def cuts(f): return {x for a,b,_ in f for x in (a,b)}
def mass(f): return sum((b-a)*v for a,b,v in f)
def maxval(f): return max(v for _,_,v in f)


def combine(f,g,op):
    return step(cuts(f)|cuts(g),lambda x:op(value(f,x),value(g,x)))


def map_data(ys):
    m=len(ys)-1
    return [(Q(i,m),Q(i+1,m),Q(ys[i],m),Q(ys[i+1],m)) for i in range(m)]


def push(f,branches):
    pieces=[]
    for a,b,y,z in branches:
        if y==z: continue  # atomic push is discarded by atomless cap
        s=(z-y)/(b-a)
        for c,d,v in f:
            lo,hi=max(a,c),min(b,d)
            if lo>=hi or not v: continue
            u,w=sorted((y+s*(lo-a),y+s*(hi-a)))
            pieces.append((u,w,v/abs(s)))
    return step(cuts(pieces),lambda x:sum(v for a,b,v in pieces if a<x<b))


def pull(f,branches):
    # only used within deterministic recurrent cycles (no constants)
    zs={a for a,b,y,z in branches}|{b for a,b,y,z in branches}
    for a,b,y,z in branches:
        if y==z: continue
        s=(z-y)/(b-a)
        zs.update(a+(u-y)/s for u in cuts(f) if min(y,z)<u<max(y,z))
    def val(x):
        a,b,y,z=next(r for r in branches if r[0]<x<r[1])
        return interior_value(f,y+(z-y)*(x-a)/(b-a))
    return step(zs,val)


def transition(ys):
    m=len(ys)-1
    return [[Q(1,abs(ys[i+1]-ys[i])) if min(ys[i],ys[i+1])<=j<max(ys[i],ys[i+1]) else Q(0)
             for j in range(m)] for i in range(m)]


def components(P):
    m=len(P); reach=[]
    for i in range(m):
        r={i}; todo=[i]
        while todo:
            j=todo.pop()
            for k,v in enumerate(P[j]):
                if v and k not in r:r.add(k);todo.append(k)
        reach.append(r)
    todo=set(range(m)); out=[]
    while todo:
        i=min(todo); C=sorted(j for j in reach[i] if i in reach[j]);todo.difference_update(C)
        if all(sum(P[j][k] for k in C)==1 for j in C):out.append(C)
    return out


def stationary(P,C):
    n=len(C)
    a=[[P[C[j]][C[i]]-(i==j) for j in range(n)]+[Q(0)] for i in range(n-1)]
    a.append([Q(1)]*n+[Q(1)])
    for i in range(n):
        k=next(k for k in range(i,n) if a[k][i]);a[i],a[k]=a[k],a[i]
        z=a[i][i];a[i]=[x/z for x in a[i]]
        for k in range(n):
            if k!=i:
                z=a[k][i];a[k]=[x-z*y for x,y in zip(a[k],a[i])]
    return [r[-1] for r in a]


def limit_cap(g,ys):
    P=transition(ys);m=len(P);F=map_data(ys)
    base={Q(i,m) for i in range(m+1)}; result=step(base,lambda x:Q(0))
    for C in components(P):
        p=stationary(P,C);beta=dict(zip(C,[m*x for x in p]))
        rel=step(cuts(g)|base,lambda x:value(g,x)/beta[int(x*m)] if int(x*m) in beta else Q(0))
        if any(sum(v>0 for v in P[i])>1 for i in C):
            c=min(v for a,b,v in rel if int((a+b)/2*m) in C)
            h=step(base,lambda x:c*beta.get(int(x*m),0))
        else:
            cur=rel; mn=rel
            for _ in range(1,2*len(C)):
                cur=pull(cur,F);mn=combine(mn,cur,min)
            h=step(cuts(mn)|base,lambda x:value(mn,x)*beta.get(int(x*m),0))
        result=combine(result,h,lambda a,b:a+b)
    return result


def trial(ys,g,steps):
    F=map_data(ys);lo,hi=Q(min(ys),len(ys)-1),Q(max(ys),len(ys)-1)
    eta=step(cuts(g)|{lo,hi},lambda x:value(g,x) if lo<x<hi else Q(0))
    lim=limit_cap(g,ys);gap=combine(g,lim,lambda a,b:a-b)
    assert min(v for _,_,v in gap)>=0 and push(lim,F)==lim
    e=combine(eta,lim,lambda a,b:a-b)
    assert min(v for _,_,v in e)>=0
    linear=False; first=None
    for n in range(steps):
        raw=push(e,F)
        killed=combine(gap,raw,lambda a,b:b if a else Q(0))
        new=combine(gap,raw,min)
        eta2=combine(g,push(eta,F),min)
        assert combine(eta2,lim,lambda a,b:a-b)==new
        assert combine(e,new,lambda a,b:a-b)==combine(e,new,lambda a,b:max(0,a-b))
        # Pointwise support equality, on the actual common refinement.
        z=sorted(cuts(new)|cuts(killed));assert all((value(new,(a+b)/2)>0)==(value(killed,(a+b)/2)>0) for a,b in zip(z,z[1:]))
        if linear: assert new==killed
        pos=[v for _,_,v in gap if v>0]
        if not pos or maxval(raw)<=min(pos):
            assert new==killed
            if not linear:first=n
            linear=True
        eta,e=eta2,new
    return first,mass(e)


def cap_from_knots(knots,weights):
    norm=sum((b-a)*v for a,b,v in zip(knots,knots[1:],weights))
    return step(knots,lambda x:next(v/norm for a,b,v in zip(knots,knots[1:],weights) if a<x<b))


def rare_run(k,nmax):
    F=map_data([0,2,0]);p=Q(1,2**k);a=Q(1,2);b=(1-a*p)/(1-p)
    g=[(Q(0),p,a),(p,Q(1),b)];eta=g
    # Count binary words of length m avoiding k consecutive zeros.
    A=[1]
    for m in range(1,nmax+k+1):
        A.append(2**m if m<k else sum(A[m-j] for j in range(1,k+1)))
    for n in range(nmax+1):
        assert mass(eta)-a==(b-a)*Q(A[n+k],2**(n+k))
        eta=combine(g,push(eta,F),min)
    return nmax+1


def main():
    rng=random.Random(3104255);counts=0;lin=0;zero=0
    for m in (1,2,3):
        for ys in product(range(m+1),repeat=m+1):
            knots=[Q(i,m) for i in range(m+1)]
            g=cap_from_knots(knots,[Q(rng.randrange(1,8)) for _ in range(m)])
            first,error=trial(ys,g,16);counts+=1;lin+=first is not None;zero+=error==0
    for _ in range(150):
        m=rng.randrange(2,7);ys=[rng.randrange(m+1) for _ in range(m+1)]
        knots=sorted({Q(0),Q(1)}|{Q(rng.randrange(1,31),31) for _ in range(4)})
        g=cap_from_knots(knots,[Q(rng.randrange(1,10)) for _ in range(len(knots)-1)])
        first,error=trial(ys,g,24);counts+=1;lin+=first is not None;zero+=error==0
    checks=sum(rare_run(k,24) for k in range(1,11))
    print(f'PASS {counts} exact maps; {lin} certified linearization onsets within tested horizon; {zero} saturated; {checks} exact rare-run heights')

if __name__=='__main__':main()
