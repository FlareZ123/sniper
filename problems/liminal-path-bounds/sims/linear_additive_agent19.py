#!/usr/bin/env python3
"""Exact finite diagnostics for the two-round median-run strategy (Agent 19)."""
from fractions import Fraction
from itertools import product, combinations
from functools import lru_cache
import random
from math import isqrt, ceil

def components(s):
    i=0
    while i<len(s):
        if s[i]=="B":
            i+=1
            continue
        j=i+1
        while j<len(s) and s[j]!="B":
            j+=1
        yield i,j
        i=j

def marks(s,a,b):
    return [i for i in range(a,b) if s[i]=="R"]

def ignite(s,i):
    assert s[i]=="R"
    return s[:i]+"B"+s[i+1:]

def exposure(s):
    assert "F" in s and "R" in s
    def adjacent(i,c):
        return (i>0 and s[i-1]==c) or (i+1<len(s) and s[i+1]==c)
    if any(c=="B" and adjacent(i,"F") for i,c in enumerate(s)):
        return s.index("R")
    return next(i for i,c in enumerate(s) if c=="R" and adjacent(i,"F"))

def first(s):
    C=max((C for C in components(s) if "F" in s[C[0]:C[1]]),
          key=lambda C:s[C[0]:C[1]].count("R"))
    l,u=C
    old=marks(s,l,u)
    r=len(old)
    if not old:
        return exposure(s),None,C,[],None
    a=b=old[(r-1)//2]
    while a>l and s[a-1]=="R":
        a-=1
    while b+1<u and s[b+1]=="R":
        b+=1
    assert a>l or b+1<u
    if a==l:
        return b,None,C,old,(a,b)
    if b+1==u:
        return a,None,C,old,(a,b)
    return a,(a+1,b),C,old,(a,b)

def second(s,plan):
    if plan:
        a,b=plan
        v=next((i for i in range(a,b+1) if s[i]=="R"),None)
        if v is not None:
            l,u=next(C for C in components(s) if C[0]<=v<C[1])
            if "F" in s[l:u]:
                assert s[l:v+1]=="R"*(v+1-l)
                w=l
                while w+1<u and s[w+1]=="R":
                    w+=1
                assert w+1<u and s[w+1]=="F"
                return w
    return exposure(s)

def spread(s):
    t="".join("B" if c=="B" or (i>0 and s[i-1]=="B") or (i+1<len(s) and s[i+1]=="B") else c
              for i,c in enumerate(s))
    return t,sum(c=="F" and d=="B" for c,d in zip(s,t))

def reveal(s,inds):
    t=list(s)
    for i in inds:
        assert t[i]=="F"
        t[i]="R"
    return "".join(t)

def menus(s,k):
    fresh=[i for i,c in enumerate(s) if c=="F"]
    for inds in combinations(fresh,min(k,len(fresh))):
        yield reveal(s,inds)

@lru_cache(maxsize=None)
def power(k,r,den=12):
    return Fraction(den*k+1,den*k)**r

def potential(s,k,den=12,w=Fraction(1,3)):
    return sum((power(k,s[l:u].count("R"),den)-1) *
               (1 if "F" in s[l:u] else w)
               for l,u in components(s))

def check_desc(s2,old,run,C):
    if not old:
        return
    a,b=run
    left=right=0
    for l,u in components(s2):
        if "F" not in s2[l:u]:
            continue
        vals=[i for i in old if l<=i<u and s2[i]=="R"]
        assert not any(a<=i<=b for i in vals)
        assert not (any(i<a for i in vals) and any(i>b for i in vals))
        left+=sum(i<a for i in vals)
        right+=sum(i>b for i in vals)
    assert max(left,right)<=len(old)//2

def exact():
    counts=[0,0,0]
    for n in range(2,8):
        for tup in product("BRF",repeat=n):
            s="".join(tup)
            if not ("F" in s and "R" in s):
                continue
            for k in range(1,4):
                x,plan,C,old,run=first(s)
                t,f=spread(ignite(s,x))
                assert f>=1
                p=potential(s,k)
                counts[0]+=1
                for s1 in menus(t,k):
                    p1=potential(s1,k)
                    assert p1+1<=power(k,k)*(p+1)
                    counts[1]+=1
                    if "F" not in s1:
                        continue
                    assert "R" in s1
                    y=second(s1,plan)
                    t2,f2=spread(ignite(s1,y))
                    assert f2>=1
                    for s2 in menus(t2,k):
                        check_desc(s2,old,run,C)
                        p2=potential(s2,k)
                        assert p2<=p+1
                        if f+1<=2*k:
                            assert p2<=Fraction(12*k,12*k+1)*p+2
                        counts[2]+=1
    print("exact initial / one-step / two-step counts:",counts)

def select_menu(s,k,rng,policy):
    f=[i for i,c in enumerate(s) if c=="F"]
    if policy==0:
        rng.shuffle(f)
    elif policy==1:
        pass
    elif policy==2:
        f.reverse()
    elif policy==3:
        comps=list(components(s))
        comps.sort(key=lambda C:(-s[C[0]:C[1]].count("R"),-(C[1]-C[0]),C[0]))
        f=[i for l,u in comps for i in range(l,u) if s[i]=="F"]
    elif policy==4:
        f.sort(key=lambda i:(not ((i and s[i-1]=="B") or (i+1<len(s) and s[i+1]=="B")),i))
    else:
        f.sort(key=lambda i:(not ((i and s[i-1]=="R") or (i+1<len(s) and s[i+1]=="R")),i))
    return reveal(s,f[:k]),min(k,len(f))

def terminal(s):
    R=s.count("R")
    if not R:
        return 0
    h=isqrt(R-1)
    rounds=1+h+(h*h<R-1)
    if "B" in s:
        cores=[(l+(rounds-1 if l>0 else 0),
                u-(rounds-1 if u<len(s) else 0))
               for l,u in components(s)]
    else:
        cores=[(0,len(s))]
    schedule=[]
    for l,u in cores:
        while l<u:
            assert len(schedule)<rounds
            rad=rounds-1-len(schedule)
            end=min(u,l+2*rad+1)
            schedule.append(min(l+rad,end-1))
            l=end
    for t in range(rounds):
        if t:
            s,_=spread(s)
        if "R" not in s:
            return t+1
        j=schedule[t] if t<len(schedule) else None
        if j is None or s[j]!="R":
            j=s.index("R")
        s=ignite(s,j)
        if "R" not in s:
            return t+1
    raise AssertionError("terminal schedule failed")

def refined():
    rng=random.Random(191217)
    counts=[0,0,0]
    for k in (5,6,9,20,49,50,51,100):
        w=Fraction(19,25) if k>=50 else Fraction(2,3)
        B=Fraction(817,2996) if k>=50 else Fraction(161,516)
        for rep in range(500):
            n=rng.randrange(2*k+3,4*k+20)
            # Vary number of burned boundaries and concentration of old marks.
            weights=(rng.randrange(0,20),rng.randrange(1,25),rng.randrange(20,100))
            s="".join(rng.choices("BRF",weights=weights,k=n))
            if not ("F" in s and "R" in s):
                continue
            x,plan,C,old,run=first(s)
            p=potential(s,k,11,w)
            t,f=spread(ignite(s,x))
            assert f>=1
            s1,_=select_menu(t,k,rng,rep%6)
            p1=potential(s1,k,11,w)
            assert p1+1<=power(k,k,11)*(p+1)
            counts[0]+=1
            if "F" not in s1:
                continue
            y=second(s1,plan)
            t2,f2=spread(ignite(s1,y))
            assert f2>=1
            s2,_=select_menu(t2,k,rng,(rep+1)%6)
            check_desc(s2,old,run,C)
            p2=potential(s2,k,11,w)
            assert p2<=p+Fraction(1,4)
            counts[1]+=1
            if (3 if k>=50 else 2)*(f-1)<=k:
                assert p2<=Fraction(11*k,11*k+1)*p+B
                counts[2]+=1
    print("refined exact-rational blocks / full / good:",counts)

def terminal_exhaustive():
    c=0
    for n in range(1,14):
        for tup in product("BR",repeat=n):
            s="".join(tup)
            r=s.count("R")
            t=terminal(s)
            if r:
                h=isqrt(r-1)
                assert t<=1+h+(h*h<r-1)
            else:
                assert t==0
            c+=1
    print("terminal interval schedules:",c)

def game(n,k,rng,policy):
    s,c=select_menu("F"*n,k,rng,policy)
    m=1
    E=0
    plan=None
    while "F" in s:
        if m%2:
            x,plan,_,_,_=first(s)
        else:
            x=second(s,plan)
        t,u=spread(ignite(s,x))
        assert u>=1
        E+=u-1
        m+=1
        s,c=select_menu(t,k,rng,policy)
    assert n==(k+1)*(m-1)+c+E
    R=s.count("R")
    if k>=50:
        assert R<=48*k*k+12*E
        coeff=7
    elif k>=5:
        assert R<=66*k*k+10*E
        coeff=9
    else:
        assert R<=1044*k*k+40*E
        coeff=57
    extra=terminal(s)
    total=m+max(0,extra-1)
    assert total<=(n+k)//(k+1)+coeff*k
    return total,m,R,E

def replay():
    rng=random.Random(191215)
    count=0
    maxima=[0,0,0,0,0,0]
    for policy in range(6):
        for n in list(range(1,90))+[100,200,500,1000,2500]:
            for k in sorted({1,2,3,4,5,7,10,min(n,20),min(n,50),n}):
                T,m,R,E=game(n,k,rng,policy)
                count+=1
                maxima[policy]=max(maxima[policy],T-(n+k)//(k+1))
    print("legal full games:",count,"max observed additive excess per policy:",maxima)

if __name__=="__main__":
    exact()
    refined()
    terminal_exhaustive()
    replay()
