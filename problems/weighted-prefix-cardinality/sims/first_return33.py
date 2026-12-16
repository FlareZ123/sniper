"""Exact diagnostics for conserved-height first-return reserve (Agent 33)."""
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import product
from math import gcd
from random import Random

def ud(code):
    code = set(code)
    front = {v[len(u):] for u in code for v in code if len(u) < len(v) and v.startswith(u)}
    seen = set(front)
    while front:
        nxt = set()
        for u in front:
            for v in code:
                if u == v: return False
                if u.startswith(v): nxt.add(u[len(v):])
                if v.startswith(u): nxt.add(v[len(u):])
        front = nxt - seen
        seen |= front
    return True

def survive(j,r,s):
    d={0:1}
    for _ in range(j):
        e=defaultdict(int)
        for x,m in d.items():
            if x+s: e[x+s]+=2*m
            if x-r: e[x-r]+=m
        d=e
    return sum(d.values())

def check_cycle():
    checks=0
    for n in range(1,10):
        for r in range(1,7):
            for s in range(1,7):
                if gcd(r,s)!=1: continue
                for word in product((s,-r),repeat=n):
                    T=sum(word)
                    if T==0: continue
                    good=0
                    for i in range(n):
                        h=0
                        for x in word[i:]+word[:i]:
                            h+=x
                            if h*T<=0:break
                        else: good+=1
                    assert good*(s if T>0 else r)>=abs(T)
                    checks+=1
    return checks

def test_survive():
    checks=0
    for j in range(1,51):
        for r in range(1,j+1):
            for s in range(1,j+1-r):
                if gcd(r,s)!=1: continue
                S=survive(j,r,s)
                if j>=3: assert S>=2**(j+1)-1
                assert 27*j*S*S>=3**(2*j)
                checks+=1
    return checks

def tokens(w,r,s):
    h=0;t=0
    for a in w:
        h+=s if a=='a' else -r
        if h==0:t+=1
    assert h==0
    return t

def check_profile(code,r,s):
    assert ud(code)
    K=max(map(len,code),default=0)
    W=Counter()
    for w in code:
        assert s*w.count('a')==r*w.count('b')
        W[len(w)]+=2**w.count('a')
    R=1;c=[1];F=Fraction(0);count=0
    for j in range(1,K+1):
        c=[(c[i] if i<len(c) else 0)+(c[i-1] if i else 0) for i in range(j+1)]
        w=W[j];R=3*R-w;F+=Fraction(w,3**j)
        S=survive(j,r,s);T=Fraction(3**j-S,3**j)
        assert F<=T and R>=S
        if T:
            pressure=sum((Fraction(2**u.count('a'),3**len(u))/T**tokens(u,r,s) for u in code if len(u)<=j),Fraction(0))
            assert pressure<=1
        if j==1:assert w==0
        elif j==2:
            assert w%2==0 and w//2<=c[1]
            c[1]-=w//2
        else:
            assert min(c)>=1
            for i in range(j-1,0,-1):
                x=min(c[i]-1,w//(2**i));c[i]-=x;w-=x*(2**i)
            assert w==0 and min(c)>=1
        assert c[-1]==1 and c[0]==1
        assert sum(v*2**i for i,v in enumerate(c))==R
        count+=1
    return count

def run():
    print('cycle checks:',check_cycle(),flush=True)
    print('survival checks:',test_survive(),flush=True)
    rng=Random(3307);checks=0
    for _ in range(1000):
        r,s=rng.choice([(1,1),(2,1),(1,2),(3,1),(1,3),(3,2),(2,3),(5,2)])
        code=[]
        for _ in range(rng.randrange(5,30)):
            k=rng.randrange(1,8);letters=list('a'*(r*k)+'b'*(s*k));rng.shuffle(letters);w=''.join(letters)
            if w not in code and ud(code+[w]):code.append(w)
        checks+=check_profile(code,r,s)
    for r,s in [(1,1),(2,1),(1,2),(3,1),(1,3),(3,2),(2,3)]:
        for m in range(1,4):
            k=(r+s)*m
            if k>10: continue
            code=[''.join(w) for w in product('ab',repeat=k) if w.count('a')==r*m]
            checks+=check_profile(code,r,s)
    print('profile depth checks:',checks,flush=True)
    print('PASS')
if __name__=='__main__':run()
