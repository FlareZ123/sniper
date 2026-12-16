#!/usr/bin/env python3
"""Literal products for the minimal-degree socles of star-supported ideals."""
from itertools import product, combinations_with_replacement
from math import gcd


def parameters(d, E):
    g = [gcd(d, e) for e in E]
    g0 = gcd(d, *E)
    a = [d // x for x in g]
    c = [pow(e // x, -1, A) for e, x, A in zip(E, g, a)]
    u = [(e*C-x)//d for e,C,x in zip(E,c,g)]
    v = [C-U for C,U in zip(c,u)]
    U = min(M + sum(min(A-C, T) if V <= M else A-C
                    for A,C,T,V in zip(a,c,u,v))
            for M in [0,*v])
    return g0,g,a,c,u,v,U


def envelope(d, E):
    g0,g,a,c,u,v,U = parameters(d,E)
    t=len(E)
    H=list(product(*(range(A) for A in a)))
    def mixed(h):
        return (sum((d-e)*x for e,x in zip(E,h)),)+tuple(e*x for e,x in zip(E,h))
    M=[mixed(h) for h in H]
    best=U
    for h,m in zip(H,M):
        z=sum(h)
        if z>=best: continue
        base=[m[0]-g0,*m[1:]]
        caps=[(max(0,(-base[0]+d-1)//d),)+(0,)*t]
        for i in range(t):
            X=base.copy(); X[i+1]+=g[i]
            new=set()
            for hp,mp in zip(H,M):
                if hp[i]!=(h[i]+c[i])%a[i]:continue
                f=[(x-y)//d for x,y in zip(X,mp)]
                if sum(hp)+sum(f)!=z:continue
                r=tuple(max(0,-x) for x in f)
                for ca in caps:
                    r2=tuple(max(x,y) for x,y in zip(ca,r))
                    if z+sum(r2)<best:new.add(r2)
            if not new:break
            caps=[p for p in new if not any(q!=p and all(x<=y for x,y in zip(q,p)) for q in new)]
        else:
            best=z+min(map(sum,caps))
    return best


def slack_vectors(total, gs):
    if len(gs)==1:
        if total%gs[0]==0: yield (total,)
        return
    for x in range(0,total+1,gs[0]):
        for tail in slack_vectors(total-x,gs[1:]):yield (x,*tail)


def literal(d,E,limit):
    t=len(E);g0,g,*_=parameters(d,E);gs=[g0,*g]
    G=[tuple(d*(i==j) for j in range(t+1)) for i in range(t+1)]
    G += [(d-e,)+tuple(e*(i==j) for j in range(t)) for i,e in enumerate(E)]
    slack=[list(slack_vectors(x-g0,gs)) for x in g]
    P={(0,)*(t+1)}
    for k in range(1,limit+1):
        P={tuple(x+y for x,y in zip(p,h)) for p in P for h in G}
        for p in P:
            if p[0]<g0:continue
            A=(p[0]-g0,*p[1:])
            for i in range(t):
                aug=list(A);aug[i+1]+=g[i]
                if not any(tuple(x-y for x,y in zip(aug,s)) in P for s in slack[i]):break
            else:return k,A
    return None


def main():
    count=equal=unequal=improved=0
    for t,D in [(1,18),(2,12),(3,7)]:
        for d in range(2,D+1):
            for E in combinations_with_replacement(range(1,d),t):
                g0,g,a,c,u,v,U=parameters(d,E)
                R=sum(A-1 for A in a)
                assert 1<=U<=(R+1)//2,(d,E,U,R)
                K=envelope(d,E)
                literal_result=literal(d,E,U)
                assert literal_result and K==literal_result[0],(d,E,K,literal_result)
                if len(set(g))==1:
                    assert K==U,(d,E,K,U);equal+=1
                    if len(set(E))==1:
                        assert K==min(t*(a[0]-c[0]),c[0]+(t-1)*u[0])
                else:
                    unequal+=1;improved+=K<U
                count+=1
    assert envelope(8,(4,5))==3 and parameters(8,(4,5))[-1]==4
    print(f'PASS {count} literal product censuses; {equal} common-gcd, {unequal} mixed-gcd, {improved} strict envelope improvements.')
    print('Example d=8, E=(4,5): exact onset 3, independent-wrap upper 4, witness',literal(8,(4,5),4)[1])

if __name__=='__main__':main()
