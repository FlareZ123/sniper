"""Exact arithmetic and literal UD / first-phase diagnostic for A53 gap-two pressure."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb
from functools import lru_cache
from random import Random
p=F(2,3);q=1-p; c=F(100,201); t=1+F(1,700)
assert (1-q*t)*(1-p*t*(1+q*t))>=F(4,55)
assert F(320,81*216)*F(4,55)<F(1,700)
assert 2*c+c*c*F(320,81*216)<1
assert F(4,9)/t+1/t**2+1/t**3>=F(243,100)
for e,b in [(2,F(27,10)),(3,F(29,10)),(4,F(3)),(5,F(31,10)),(7,F(16,5))]:
    m=e+1
    assert (2+sum(p**j for j in range(2,m+1)))/t**(m+1)>=b
assert p**18<=F(9,11000) and p**20<=F(9,11000)*c
assert p**19<=F(1,1100)*c and p**17<=F(31,29700)
assert p**17<=F(9,11000)*(1+c)
assert p**13<=F(243,100)*F(1,700)/p
assert F(55*216,2800)/p**2>9

def ud(C):
    C=tuple(C); seen=set(); queue=[]
    for u in C:
        for v in C:
            if u!=v and v.startswith(u):
                x=v[len(u):];seen.add(x);queue.append(x)
    while queue:
        r=queue.pop()
        for w in C:
            if r.startswith(w): x=r[len(w):]
            elif w.startswith(r): x=w[len(r):]
            else: continue
            if not x:return False
            if x not in seen:seen.add(x);queue.append(x)
    return True

def first(C):
    a=[0]*(max(map(len,C))+1);a[0]=1
    for w in C:
        A=w.count('a');B=w.count('b')
        for i in range(B+1):a[A+i]-=(-1)**i*comb(B,i)
    e=next(i for i,v in enumerate(a) if v)
    return e,a[e],sum(v*p**i for i,v in enumerate(a))

def cores(e):
    yield 'a'*e
    for i in range(1,e):
        yield 'a'*i+'b'+'a'*(e-i)
        yield 'a'*i+'bb'+'a'*(e-i)
    for i,j in combinations(range(1,e),2):
        yield 'a'*i+'b'+'a'*(j-i)+'b'+'a'*(e-j)

def phases(C,u):
    pos=tuple(w for w in C if 'a' in w)
    @lru_cache(None)
    def tail(s):
        if not s:return 0
        ans=int(s in pos)
        for w in C:
            if s.startswith(w) and len(w)<len(s):ans+=tail(s[len(w):])
        return ans
    R=[]
    for l,r in product(range(3),repeat=2):
        s='b'*l+u+'b'*r
        n=int(s in pos)
        for w in pos:
            if s.startswith(w) and len(w)<len(s):n+=tail(s[len(w):])
        R.extend([(l,r)]*n)
    return R

def check(C):
    e,h,d=first(C); assert h>0
    rows={u:phases(C,u) for n in range(1,e+1) for u in cores(n)}
    row=all(len({l%2 for l,r in R})==len(R) for R in rows.values())
    col=all(len({r%2 for l,r in R})==len(R) for R in rows.values())
    assert row or col
    if not row:
        C=tuple(w[::-1] for w in C)
        rows={u:phases(C,u) for n in range(1,e+1) for u in cores(n)}
    h0=h1=h2=hl=0
    for u,R in rows.items():
        k=2-len(R);assert k>=0
        if u.count('a')<e:assert k==0;continue
        if 'bb' in u:hl+=k
        elif u.count('b')==0:h0+=k
        elif u.count('b')==1:h1+=k
        else:h2+=k
    assert h==h0+h1+h2+hl and hl<=1
    if hl:
        s=min(w.count('a') for w in C if w.startswith('bb') and w!='bb')
        z=min(w.count('a') for w in C if w.endswith('bb') and w!='bb')
        assert e==s+z
    b=F(243,100)
    for j,k in [(2,F(27,10)),(3,F(29,10)),(4,F(3)),(5,F(31,10)),(7,F(16,5))]:
        if e>=j:b=k
    bound=b*F(4,55)*min(p**e*(9*h0+3*h1+h2+c*hl)/216,F(55,2800))
    assert d>=bound,(C,e,h,d,bound)
    return e,hl

def main():
    rng=Random(53); U=[]
    for k in range(2,10):
        for v in product('ab',repeat=k):
            w=''.join(v)
            if 'a' in w and 1<=w.count('b')<=2 and 'bb' not in w.strip('b'):U.append(w)
    cases={('bb',)}
    small=[w for w in U if len(w)<=4]
    for n in range(1,len(small)+1):
        for S in combinations(small,n):
            C=('bb',)+S
            if ud(C):cases.add(tuple(sorted(C)))
    for _ in range(220):
        rng.shuffle(U);C=['bb']
        for w in U:
            if ud(C+[w]):C.append(w)
        cases.add(tuple(sorted(C)))
        for k in range(3,10):cases.add(tuple(sorted(w for w in C if len(w)<=k)))
    maxe=longs=0
    for C in sorted(cases):
        e,hl=check(C);maxe=max(maxe,e);longs+=hl
    print(f'PASS {len(cases)} literal UD cases; max first-deficit e={maxe}; {longs} long-defect cases')
if __name__=='__main__':main()
