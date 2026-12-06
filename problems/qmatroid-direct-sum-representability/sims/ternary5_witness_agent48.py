from itertools import product
q=3
A=(1,3,9,27,81)
B=(10,271,818,2410,6758)
def digits(n):
    ds=[]
    while n:
        ds.append(n%3);n//=3
    return tuple(ds)
def enc(ds): return sum((c%3)*3**i for i,c in enumerate(ds))
def add(a,b):
    a,b=digits(a),digits(b)
    return enc((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def scale(a,c): return enc(c*x for x in digits(a))
def mul(a,b):
    a,b=digits(a),digits(b)
    if not a or not b:return 0
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return enc(c)
def deg(n):return len(digits(n))-1
def rem(a,b):
    while a and deg(a)>=deg(b):
        a=add(a,scale(b,(-digits(a)[-1]*digits(b)[-1])%3)*3**(deg(a)-deg(b)))
    return a
def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a
def points(B):
    out=[]
    for cs in product(range(3), repeat=len(B)):
        if not any(cs) or next(c for c in reversed(cs) if c)!=1:continue
        a=0
        for x,c in zip(B,cs):a=add(a,scale(x,c))
        assert a and digits(a)[-1]==1
        out.append(a)
    assert len(set(out))==len(out)==121
    return out
pa,pb=points(A),points(B)
products=[mul(a,b) for a in pa for b in pb]
assert len(set(products))==len(products)==14641
assert all(products) and max(map(deg,products))==12
assert min(max(deg(a),deg(b))-deg(gcd(a,b)) for i,a in enumerate(pb) for b in pb[:i])==5
print('PASS: 121 + 121 projective points, 14641 distinct nonzero monic products, maximum degree 12; 7260 pair gcd checks, minimum reduced height 5')
for b in B:print(b,digits(b))
