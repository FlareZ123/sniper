"""Finite diagnostics for oriented-sandwich-and-marker-agent5.md."""
from collections import Counter
from itertools import combinations, product
from random import Random


def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return out


def sub(p, *qs):
    out = Counter(p)
    for q in qs:
        out.subtract(q)
    return out


def mul(p, q):
    out = Counter()
    for i, a in p.items():
        for j, b in q.items():
            out[i+j] += a*b
    return out


def equal(p,q):
    assert all(v==0 for v in sub(p,q).values()), (p,q)


def ge(p,q):
    assert all(v>=0 for v in sub(p,q).values()), (p,q)


def check(code,m):
    words=[w for w in code if 'a' in w]
    def poly(pred):return Counter(w.count('a') for w in words if pred(w))
    U=poly(lambda w:w.startswith('b') and w.endswith('a') and 'b' not in w.lstrip('b'))
    V=poly(lambda w:w.startswith('a') and w.endswith('b') and 'b' not in w.rstrip('b'))
    sandwich=lambda w:w.startswith('b') and w.endswith('b') and 'b' not in w.strip('b')
    Z=poly(sandwich)
    ZL=poly(lambda w:sandwich(w) and w.startswith('ba'))
    ZR=poly(lambda w:sandwich(w) and w.endswith('ab'))
    U1=poly(lambda w:w.count('b')==1 and w.startswith('b'))
    V1=poly(lambda w:w.count('b')==1 and w.endswith('b'))
    W1=poly(lambda w:w.count('b')==1 and w.startswith('a') and w.endswith('a'))
    D=add(U1,V1,W1)
    Uh,Vh=sub(U,U1),sub(V,V1)
    ell=sub(poly(lambda w:w.lstrip('b').count('b')==1),V1,W1)
    rr=sub(poly(lambda w:w.rstrip('b').count('b')==1),U1,W1)
    tt=sub(poly(lambda w:w.strip('b').count('b')==1),W1)
    one=Counter({0:1}); H=add(U,V,Z,mul(U,V))
    G1=add(W1,tt,mul(add(V1,W1,ell),V),mul(U,add(U1,W1,rr)),mul(mul(U,V),add(D,one if m==1 else Counter())))
    J=add(Z,Uh,Vh,tt,mul(ell,V),mul(U,rr))
    J=add(J,mul(Uh,V),mul(Vh,U)) if m==1 else add(J,mul(Uh,Vh))
    cancel=add(mul(ZR,V1),mul(U1,ZL)); ge(J,cancel)
    B=add(mul(W1,Z),mul(U1,sub(Z,ZL)),mul(V1,sub(Z,ZR)))
    expected=add(mul(D,add(one,H)),sub(J,cancel))
    expected=sub(expected,B)
    if m>1: expected=sub(expected,mul(U1,V1))
    equal(add(H,G1),expected)
    # Count the oriented pairs directly, avoiding polynomial operations.
    danger=Counter()
    for w in words:
        if not sandwich(w):continue
        for v in words:
            if v.count('b')!=1:continue
            if v.startswith('b') and w.startswith('bba') or v.startswith('b') and w.startswith('bbb') or v.endswith('b') and w.endswith('abb') or v.endswith('b') and w.endswith('bbb') or v.startswith('a') and v.endswith('a'):
                danger[w.count('a')+v.count('a')]+=1
    equal(B,danger)


def edges(P):return {(abs(i-u),abs(j-v)) for (i,j),(u,v) in combinations(P,2)}
def diffs(S):return {abs(x-y) for x in S for y in S}


def rectangles(P,X,Y):
    if edges(P)&set(product(diffs(Y),diffs(X))):return False
    points=[(i+y,j+x) for i,j in P for y in Y for x in X]
    assert len(set(points))==len(points)
    actual=Counter(i+j for i,j in points)
    predicted=mul(Counter(i+j for i,j in P),mul(Counter(X),Counter(Y)))
    equal(actual,predicted)
    assert all(v<=n+1 for n,v in actual.items())
    return True


def ud(P):
    E=edges(P);seen={0};Q=[0]
    for d in Q:
        for x,y in E:
            if x!=d:continue
            if y==0:return False
            if y not in seen:seen.add(y);Q.append(y)
    return True


def main():
    rng=Random(5929052)
    pool=[''.join(w) for k in range(1,8) for w in product('ab',repeat=k) if 'a' in w and 1<=w.count('b')<=4]
    c=0
    for m in (1,2,3):
        for _ in range(2000):
            check(['b'*m]+rng.sample(pool,rng.randrange(1,40)),m); c+=1
    for d in range(1,21):
        check(['b']+['a'*s+'b' for s in range(1,d+1)]+['bbb'+'a'*s+'b' for s in range(d+1,2*d+1)],1);c+=1
    rc=0; tc=0
    for _ in range(10000):
        P=rng.sample(list(product(range(6),repeat=2)),rng.randrange(1,12))
        X={0,*rng.sample(range(1,8),rng.randrange(0,5))};Y={0,*rng.sample(range(1,8),rng.randrange(0,5))}
        rc+=rectangles(P,X,Y)
    # Exhaust all translated full heads through L=5 and top subsets.
    H=[[(0,0)]]
    for L0 in range(6):
        L=L0+1
        for P in H:
            for t in (2,3):
                N=L+t
                P1=[(i+1,j) for i,j in P]
                opts=[(i,N-i) for i in range(N+1) if ud(P1+[(i,N-i)])]
                for mask in range(1<<len(opts)):
                    Q=[p for k,p in enumerate(opts) if mask>>k&1]
                    if ud(P1+Q):
                        assert len(Q)<=t+1;tc+=1
        H=[P+[(i,L0+1-i)] for P in H for i in range(L0+2) if ud(P+[(i,L0+1-i)])]
    print('PASS:',c,'exact oriented cancellations;',rc,'compatible rectangle packings;',tc,'translated head/top sets')

if __name__=='__main__':main()
