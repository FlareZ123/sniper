"""Exact scalar checks and literal phase propagation diagnostics (A53)."""
from fractions import Fraction as F
from itertools import product, combinations
from random import Random
from phase_gap53 import ud,first,cores,phases,p,q
c=F(100,201)

def den(t,g):
    Q=q*t
    return (1-Q)*(1-p*sum(Q**j for j in range(g)))
assert den(F(77,75),3)>=q/F(75,4)
assert (F(75,77)+q*q)/(72*F(75,4))==F(376,467775)
assert den(F(1001,1000),3)>=q/14
assert den(F(10001,10000),3)>=F(5,204)
assert F(5,68)*F(29,27)*p**2/648<F(1,10000)
assert F(5,68)*(F(10000,10001)+F(5,27))/648>=F(1,7450)
assert F(5,68)*(F(10000,10001)+q*q)*F(29,27)/648>=F(1,7450)
assert p**22<=F(1,7450)
co=(F(1000,1001)+q*q)/(14*648)
for i,j in [(21,2),(20,3),(19,4),(18,6),(17,9)]:assert p**i<=j*co
assert F(14,1000)>=9*p/648
L=F(23,5); T=F(1001,1000)
assert den(T,2)>=q/L
assert p**17<=(1/T+q*q)/(216*L)
assert 2*c+c*c*F(289,81)*p**2/216<1

def anchors(a,b):
    R=1+(p if b=='ba' else p*q)+(p*q if a=='ab' else p/3 if a=='bba' else 0)
    S=1+p*q+(p if a in ('ab','abb') else 0)
    F2=q*q+p*q*q*((a!='ab')+(b!='ba'))
    return R*S,F2
for a,b in product(('ab','abb','bba'),('ba','bab')):
    G,F2=anchors(a,b)
    assert (1/T+F2)*c*G/(216*L)>=p**17
    if a=='ab' or (a,b)==('abb','ba'):
        assert (1/T+F2)*c*G/(216*L)>=p**16
assert (1/T+q*q)/1000>=p**17

def test(C):
    e,h,d=first(C);assert h>0
    rows={u:phases(C,u) for j in range(1,e+1) for u in cores(j)}
    if not all(len({l%2 for l,r in R})==len(R) for R in rows.values()):
        C=tuple(w[::-1] for w in C)
        rows={u:phases(C,u) for j in range(1,e+1) for u in cores(j)}
    assert all(len({l%2 for l,r in R})==len(R) for R in rows.values())
    missing=[]
    for u,R in rows.items():
        for i in {0,1}-{l%2 for l,r in R}:
            assert u.count('a')==e;missing.append((u,i))
    assert len(missing)==h
    H=sum(3**(2-u.count('b')) for u,i in missing)
    mass2=sum(p**w.count('a')*q*q for w in C if w.count('b')==2)
    D=min(p**e*H/648,F(14,1000))
    assert d>=D/14*(F(1000,1001)+mass2)
    assert d>=p**e/7450
    prop=0
    if H==1 and 'ab' in C and 'ba' in C:
        assert h==1
        u,i=missing[0];g=2 if i==0 else 1
        v='a'+'b'*g+u
        assert 1 not in {l%2 for l,r in phases(C,v)}
        prop=1
    long=0
    if all('bb' not in w.strip('b') for w in C if 'a' in w):
        hl=sum('bb' in u for u,i in missing);assert hl<=1
        Hs=sum(3**(2-u.count('b')) for u,i in missing if 'bb' not in u)
        G=F(0)
        if hl:
            a=next(w for w in ('ab','abb','bba') if w in C)
            b=next(w for w in ('ba','bab') if w in C)
            G,_=anchors(a,b);long=1
        D=min(p**e*(Hs+c*G*hl)/216,L/1000)
        assert d>=D/L*(1/T+mass2)
        assert d>=p**(e+17)
        if h>=2:assert d>=p**(e+16)
        if h>=3:assert d>=p**(e+15)
    return prop,long,H==1

def main():
    rng=Random(153);U=[]
    for k in range(2,11):
        for v in product('ab',repeat=k):
            w=''.join(v)
            if 'a' in w and 1<=w.count('b')<=2:U.append(w)
    cases={('bb',)}
    small=[w for w in U if len(w)<=4]
    for n in range(1,len(small)+1):
        for S in combinations(small,n):
            C=('bb',)+S
            if ud(C):cases.add(tuple(sorted(C)))
    for internal in (True,False):
        V=[w for w in U if internal or 'bb' not in w.strip('b')]
        for _ in range(330):
            rng.shuffle(V); C=['bb']
            for w in V:
                if ud(C+[w]):C.append(w)
            cases.add(tuple(sorted(C)))
            for k in range(3,11):cases.add(tuple(sorted(w for w in C if len(w)<=k)))
    for e in range(2,18):
        C=tuple('a'*i+'b'+'a'*j+'b' for i in range(e) for j in range(e-i))
        assert ud(C)
        cases.add(tuple(sorted(C)))
        layer=['a'*i+'b'+'a'*(e-i)+'b' for i in range(e+1)]
        for j in (0,e//2,e):cases.add(tuple(sorted(C+tuple(w for k,w in enumerate(layer) if k!=j))))
    fixtures=[
        ('aabaa','aabab','aabb','ab','abaaa','ba','baaaa','bb','bbaaa'),
        ('aaabaa','aaabab','aaabb','aaba','aabb','ab','abaaaa','ba','baaaaa','bb','bbaaaa'),
        ('aaaaba','aaaabb','aaabaaa','aaabaab','aaabab','aaabb','aabaaa','aabaab','aabab','aabb','ab','abaaaaa','ba','baaaaaa','bb','bbaaaaa'),
    ]
    for C in fixtures:
        assert ud(C);cases.add(tuple(sorted(C)))
        cases.add(tuple(sorted(w[::-1] for w in C)))
    P=G=H=0
    for C in sorted(cases):
        a,b,c0=test(C);P+=a;G+=b;H+=c0
    print(f'PASS {len(cases)} literal UD cases; {H} sole B=2 first phases, {P} propagated rank-one-anchor cases, {G} gap-two long-defect cases')
if __name__=='__main__':main()
