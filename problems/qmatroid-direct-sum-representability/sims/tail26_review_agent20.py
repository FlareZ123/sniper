#!/usr/bin/env python3
"""Independent polynomial Euclidean audit, no modular column-rank test.
The only field degrees tested are the four displayed A39 witnesses.
"""
from collections import Counter

RECORDS = [(53,0x265b2d4d2dd3b1,[1,88408858,176817664,353635454,707270888]),
 (57,0x2710c46afa6dc41,[1,472561946,945123840,1890247806,3780495592]),
 (59,0x891e76897d87ead,[1,1012199186,2024398352,4048796766,8097593512]),
 (61,0x2f14c45a1afcee2d,[1,1772033378,3544066800,7088133534,14176267048])]

def deg(a): return a.bit_length()-1

def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        a<<=1;b>>=1
    return z

def divmod2(a,b):
    assert b
    q=0
    while a and deg(a)>=deg(b):
        s=deg(a)-deg(b); q^=1<<s;a^=b<<s
    return q,a

def rem(a,b):return divmod2(a,b)[1]

def exact(a,b):
    q,r=divmod2(a,b);assert r==0;return q

def egcd(a,b):
    x,y,u,v=1,0,0,1
    while b:
        q,r=divmod2(a,b);a,b=b,r
        x,u=u,x^mul(q,u);y,v=v,y^mul(q,v)
    return a,x,y

def gcd(a,b):return egcd(a,b)[0]

def prime_divisors(n):
    return [d for d in range(2,n+1) if n%d==0 and all(d%e for e in range(2,int(d**0.5)+1))]

def irred(m,p):
    assert deg(p)==m and p&1
    # Rabin criterion: a different check than the all-degree gcd loop.
    a=2; tests={m//s for s in prime_divisors(m)}
    for i in range(1,m+1):
        a=rem(mul(a,a),p)
        if i in tests: assert gcd(p,a^2)==1
    assert a==2

def audit(m,p,B):
    n=(m-1)//2;irred(m,p)
    # Use integer bit-mask sums to obtain all 32 words; no dedup needed.
    words=[]
    for mask in range(32):
        z=0
        for i,b in enumerate(B):
            if mask>>i&1:z^=b
        words.append(z)
    assert len(set(words))==32 and max(words)<(1<<m)
    # Canonical two-space representatives by unordered triples (not a rank test).
    nonzero=sorted(words[1:]); triples={tuple(sorted((b,c,b^c))) for i,b in enumerate(nonzero) for c in nonzero[i+1:]}
    assert len(triples)==155
    counts=Counter()
    for b,c,_ in sorted(triples):
        if deg(b)>deg(c):b,c=c,b
        g=gcd(b,c);u,v=exact(b,g),exact(c,g)
        assert deg(v)>=n, (m,b,c,'polynomial relation')
        gg,inv,_=egcd(u,v);assert gg==1 and rem(mul(u,inv),v)==1
        counts['pairs']+=1
        hdeg=n-1+deg(c)-m
        assert hdeg<=1
        for h in range(1,1<<(hdeg+1)) if hdeg>=0 else []:
            counts['multipliers']+=1
            hq,hr=divmod2(h,g)
            if hr:counts['gcd_excluded']+=1;continue
            P=mul(p,hq)
            a=rem(mul(inv,P),v)
            d=exact(P^mul(u,a),v)
            assert mul(u,a)^mul(v,d)==P
            assert deg(a)>=n or deg(d)>=n,(m,b,c,h,a,d,'collision')
            counts['unique_solution_too_large']+=1
    print(m,dict(counts))
    return counts

if __name__=='__main__':
    total=Counter()
    for record in RECORDS:total.update(audit(*record))
    assert total['pairs']==620
    print('TOTAL',dict(total))
