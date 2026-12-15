"""Exact finite replays of the forbidden-pattern pressure argument.
The infinite-time betting argument and UD bridge are analytic, not inferred
from these samples. No third-party dependencies.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb
from random import Random

p,q=F(2,3),F(1,3)


def mass(w):
    return p**w.count('a')*q**w.count('b')


def core_words(e,d):
    if e==1:
        yield 'a'
        return
    for b in range(2*d):
        for gaps in combinations_with_replacement(range(e-1),b):
            c=Counter(gaps)
            yield ''.join('a'+'b'*c[j] for j in range(e-1))+'a'


def wealth(v,patterns):
    return sum(mass(w[j:]) for j in range(1,len(v)+1)
               for w in patterns if w.startswith(v[-j:]))


def wait_exact(patterns):
    patterns=sorted(set(patterns))
    pref=sorted({w[:j] for w in patterns for j in range(len(w))},key=lambda w:(len(w),w))
    ix={w:i for i,w in enumerate(pref)}
    n=len(pref)
    a=[[F(0)]*(n+1) for _ in range(n)]
    for i,w in enumerate(pref):
        a[i][i]=F(1);a[i][-1]=F(1)
        for c,prob in [('a',p),('b',q)]:
            s=w+c
            if any(s.endswith(v) for v in patterns):continue
            j=ix[next(v for v in reversed(pref) if s.endswith(v))]
            a[i][j]-=prob
    for j in range(n):
        i=next(i for i in range(j,n) if a[i][j])
        a[i],a[j]=a[j],a[i]
        piv=a[j][j];a[j]=[x/piv for x in a[j]]
        for i in range(n):
            if i==j or not a[i][j]:continue
            t=a[i][j];a[i]=[x-t*y for x,y in zip(a[i],a[j])]
    return a[ix['']][-1]


def check_family(patterns,bound,automaton=False):
    assert all(v not in w for v in patterns for w in patterns if v!=w)
    pi=sum(map(mass,patterns))
    ws=[wealth(v,patterns) for v in patterns]
    assert max(ws)<=bound
    if automaton:
        t=wait_exact(patterns)
        assert min(ws)<=pi*t<=max(ws)
    return len(patterns)


def ud(C):
    C=set(C)
    r={v[len(w):] for w in C for v in C if w!=v and v.startswith(w)}
    seen=set()
    while r-seen:
        x=(r-seen).pop();seen.add(x)
        if x in C:return False
        for w in C:
            if x.startswith(w) and x!=w:r.add(x[len(w):])
            if w.startswith(x) and w!=x:r.add(w[len(x):])
    return True


def core_realized(u,C,d):
    for i in range(d+1):
        for j in range(d+1):
            v='b'*i+u+'b'*j
            reachable={0}
            for k in range(len(v)):
                if k not in reachable:continue
                for w in C:
                    if v.startswith(w,k):reachable.add(k+len(w))
            if len(v) in reachable:return True
    return False


def check_code(C,d):
    assert 'b' in C and ud(C)
    co=Counter({0:1})
    for w in C:
        A,B=w.count('a'),w.count('b')
        for j in range(B+1):co[A+j]-=(-1)**j*comb(B,j)
    e=min((j for j,x in co.items() if x),default=None)
    if e is None:return False
    h=co[e];assert h>0
    cores=[u for u in core_words(e,d) if not core_realized(u,C,d)]
    assert len(cores)==h,(C,e,h,cores)
    r=d+1
    pats=['b'*r+u+'b'*r for u in cores]
    bound=1+q**r*(d-1+1/p)
    check_family(pats,bound)
    delta=1-sum(map(mass,C))
    assert delta>=sum(map(mass,pats))/bound>=h*p**e*q**(4*d+1)/bound
    return True


def main():
    rng=Random(311)
    families=0;patterns=0;automata=0
    for d in (1,2,3):
        r=d+1
        for e in range(1,6):
            pool=list(core_words(e,d))
            for _ in range(8):
                us=rng.sample(pool,rng.randint(1,min(8,len(pool))))
                pats=['b'*r+u+'b'*r for u in us]
                bound=1+q**r*(d-1+1/p)
                patterns+=check_family(pats,bound,automaton=True)
                families+=1;automata+=1
    for _ in range(40):
        full={i for i in range(1,6) if rng.randrange(2)}
        pool=[u for e in range(1,6) for u in core_words(e,2)
              if 'bbb' not in u and (u.count('b') or e not in full)]
        pool+=['a'*i+'bbb'+'a'*j for i in full for j in full]
        us=rng.sample(pool,min(8,len(pool)))
        pats=['bbb'+u+'bbb' for u in us]
        patterns+=check_family(pats,1+1/p+2*q**3,automaton=True)
        families+=1;automata+=1
    assert wait_exact(['bbbbb'])==363
    pool=[''.join('b' if i in B else 'a' for i in range(k))
          for k in range(2,8) for r in (1,2)
          for B in combinations_with_replacement(range(k),r)
          if len(set(B))==r and k>r]
    fixtures=0
    for _ in range(180):
        C=['b'];rng.shuffle(pool)
        for w in pool[:25]:
            if ud(C+[w]):C.append(w)
        fixtures+=check_code(C,2)
    for K in range(2,11):
        C=['b']+['a'*i+'b'+'a'*(s-i)+'b' for s in range(1,K-1) for i in range(1,s+1)]
        C+=['a'*i+'b'+'a'*(K-1-i) for i in range(1,K)]
        fixtures+=check_code(C,2)
    assert 1+q**3*(1+1/p)==F(59,54)<=F(10,9)
    assert F(3,2)*p**26<=F(1,21870)
    assert F(3,2)*p**16<=F(1,363)
    assert (1+4*q**3)*(1+1/p+2*q**3)/q**6==F(4309,2)
    assert (1+p)**4*45*F(4309,2)==F(13465625,18)
    print(f'PASS: {families} forbidden families, {patterns} patterns, {automata} exact waiting automata, {fixtures} genuine singleton-b UD defect checks; constants')

if __name__=='__main__':main()
