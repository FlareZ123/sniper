"""Fold a flower automaton deterministically and test a-orbit separation."""
from itertools import product
import random
from fractions import Fraction as Q
from phase_gap100 import ud, reserve


def fold(C):
    edges=[]
    n=1
    for w in C:
        x=0
        for i,a in enumerate(w):
            y=0 if i==len(w)-1 else n
            if y: n+=1
            edges.append((x,a,y))
            x=y
    par=list(range(n))
    def root(x):
        while par[x]!=x:
            par[x]=par[par[x]]
            x=par[x]
        return x
    def union(x,y):
        x,y=root(x),root(y)
        if x==y:return False
        par[y]=x
        return True
    while True:
        changed=False
        e={}
        for x,a,y in edges:
            key=(root(x),a)
            if key in e: changed|=union(e[key],y)
            else:e[key]=y
        if not changed:break
    E=sorted(set((root(x),a,root(y)) for x,a,y in edges))
    R=root(0)
    H={R}
    while True:
        old=len(H)
        for x,a,y in E:
            if a=='a' and (x in H or y in H): H.update((x,y))
        if len(H)==old:break
    bad=[(x,a,y) for x,a,y in E if a=='b' and x in H and y in H]
    return not bad, E,H,R


def complete(E,H,R):
    V={x for u,_,v in E for x in (u,v)}|{R}
    inside=max(V)+1
    outside=inside+1
    V.update((inside,outside))
    H=set(H)|{inside}
    T={(u,a):v for u,a,v in E}
    for x in V:
        T.setdefault((x,'a'),inside if x in H else outside)
        T.setdefault((x,'b'),outside)
    return T,H,R,V


def geom_exit(T,H,x,p):
    seen={};z=Q(0);w=Q(1)
    while x not in seen:
        seen[x]=(z,w)
        if T[x,'b'] not in H:z+=(1-p)*w
        x=T[x,'a'];w*=p
    old,oldw=seen[x]
    return old+(z-old)/(1-w/oldw)


def theorem_check(C):
    assert ud(C)
    ok,E,H,R=fold(C)
    T,H,R,V=complete(E,H,R)
    for w in C:
        x=R
        for a in w:x=T[x,a]
        assert x==R
    assert all((T[x,'a'] in H)==(x in H) for x in V)
    if ok: assert all(T[x,'b'] not in H for x in H)
    K=max(map(len,C));b0=min(w.count('b') for w in C)
    for p in (Q(1,2),Q(2,3),Q(3,4)):
        q=1-p;F=sum(p**w.count('a')*q**w.count('b') for w in C)
        sigma=min(geom_exit(T,H,x,p) for x in H)
        u=p**(K-b0+1)
        assert 1-F >= sigma*u/(1+sigma)
        # Pressure lambda^2-(1-sigma)*lambda-sigma*(1-u)=0.
        # Since F^(1/b0) <= lambda, the weak F<=lambda also holds:
        if F>1-sigma:
            assert F**2-(1-sigma)*F-sigma*(1-u)<=0
        if ok:
            assert b0>=2 and 1-F >= u
            if b0==2:
                assert 1-F >= (1-q**2)*p**(K-2)
            else:
                assert 1-F >= p**(K-b0+1)
    if ok:
        W=[0]*K
        for w in C: W[len(w)-1]+=1<<w.count('a')
        assert reserve(W,'a'*K)
    return ok,sigma>0


def pressure_main():
    import math
    rng=random.Random(3100)
    U=[''.join(w) for k in range(3,11) for w in product('ab',repeat=k)
       if w.count('b')>=2 and 'a' in w]
    n=nstrong=nweak=ngcd1=0
    for _ in range(600):
        C=[]
        for w in rng.sample(U,30):
            if ud(C+[w]):C.append(w)
            if len(C)>=rng.randrange(3,11):break
        for k in sorted(set(map(len,C))):
            D=[w for w in C if len(w)<=k]
            for E in (D,[w[::-1] for w in D]):
                ok,weak=theorem_check(E)
                n+=1;nstrong+=ok;nweak+=weak
                ngcd1+=ok and math.gcd(*(w.count('b') for w in E))==1
    example=['bab','babbbab']
    assert theorem_check(example)[0]
    assert not fold(['abb','abbb'])[0]
    print(f'PASS: {n} UD truncation/orientation checks, {nstrong} strong, {ngcd1} strong gcd-one, {nweak} positive exit')

if __name__ == "__main__":
    pressure_main()
