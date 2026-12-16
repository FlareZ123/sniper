"""Exact verification of 19 torus-invariant double-quadric complement spreads.
Each data row is q,v: b,d pairs ordered by a=1,...,q-1.
No numerical solver, external dependency or randomized step is used.
"""
DATA = """3,2:1,2 2,1
4,2:2,1 1,3 3,2
5,2:4,2 1,3 2,4 3,1
7,2:1,4 6,1 5,6 4,5 3,2 2,3
8,2:5,3 4,6 3,1 1,5 2,7 7,2 6,4
9,2:8,2 5,7 6,8 1,3 4,6 7,5 2,4 3,1
11,2:8,4 10,3 5,6 2,1 7,9 1,2 4,8 6,5 3,10 9,7
13,2:8,10 5,12 3,11 12,5 9,4 1,2 10,8 11,3 2,1 4,9 6,7 7,6
16,2:9,15 11,3 5,2 10,8 13,4 6,14 4,13 12,7 7,12 3,11 2,5 15,9 1,6 14,1 8,10
17,2:2,12 6,1 7,5 13,14 16,8 10,9 3,4 5,10 14,13 4,3 8,7 11,15 9,16 15,11 1,6 12,2
19,2:3,5 16,6 17,11 6,16 13,7 11,17 2,10 15,4 14,12 5,3 18,1 8,9 1,18 10,2 7,13 9,8 4,15 12,14
23,2:13,8 7,2 21,4 6,13 11,1 19,3 10,6 15,17 9,22 18,12 8,21 2,7 17,15 14,20 1,11 22,9 12,18 3,19 5,16 4,10 16,5 20,14
25,2:21,11 14,9 23,3 8,16 17,2 3,21 16,8 22,15 19,24 2,17 15,22 24,19 9,23 12,6 11,10 6,12 4,1 1,4 5,7 20,13 10,18 18,14 7,5 13,20
27,2:18,6 11,8 24,10 5,22 16,17 2,4 20,21 10,24 9,25 13,26 1,19 14,3 8,11 22,5 7,23 15,12 3,14 23,7 25,9 26,13 19,1 21,20 6,18 17,16 4,2 12,15
29,4:26,24 10,11 18,28 11,25 8,7 20,10 27,14 4,26 14,27 3,6 6,3 28,18 24,13 19,23 15,19 23,5 25,20 12,9 9,12 1,17 16,2 17,1 5,15 7,8 21,22 13,4 2,16 22,21
31,2:26,8 24,6 17,1 12,10 13,14 7,21 4,5 11,12 8,26 20,27 3,22 23,19 1,17 25,20 10,25 18,3 16,28 5,4 14,13 6,24 19,23 2,30 15,29 29,15 27,18 30,2 9,11 22,9 28,16 21,7
37,2:11,9 3,28 24,31 8,10 4,5 22,33 29,6 27,34 28,3 36,15 14,13 18,17 6,29 10,8 1,35 23,19 13,14 25,30 9,11 32,2 33,22 7,21 12,16 19,23 30,25 21,7 34,27 20,26 26,20 5,4 17,18 15,36 2,32 35,1 31,24 16,12
41,2:26,19 25,28 40,2 35,9 17,33 38,34 24,4 30,18 16,5 39,8 13,23 29,27 21,16 4,14 1,10 5,24 32,3 14,29 10,1 37,20 18,30 31,7 33,17 6,22 34,12 15,38 22,6 7,31 23,13 36,11 19,26 28,25 12,15 3,32 2,40 8,39 27,21 11,36 20,37 9,35
47,2:12,42 30,32 23,24 21,31 28,20 37,28 42,12 22,7 31,37 11,38 4,45 32,30 2,34 16,33 15,3 29,43 44,26 18,21 6,18 36,41 19,1 41,36 25,17 33,16 46,10 35,13 7,22 20,8 5,2 14,40 39,27 24,23 45,4 1,19 34,6 43,29 9,5 38,11 13,35 10,9 8,46 26,44 40,14 17,25 27,39 3,15"""
W = {}
for row in DATA.splitlines():
    key,pairs=row.split(':')
    q,v=map(int,key.split(','))
    W[q]=(v,[(a,*map(int,pair.split(','))) for a,pair in enumerate(pairs.split(),1)])
# Prime-power encodings use coefficients in ascending order, packed in base p.
MOD = {4:(2,[1,1]),8:(2,[1,1,0]),9:(3,[1,0]),16:(2,[1,1,0,0]),25:(5,[2,0]),27:(3,[2,2,0])}
def field(q):
    p,m=MOD.get(q,(q,[]));n=len(m)
    if n==0:
        assert all(q%k for k in range(2,int(q**.5)+1))
        return lambda x,y:(x+y)%q,lambda x,y:x*y%q,lambda x:-x%q
    assert p**n==q
    def dig(x):return [x//p**i%p for i in range(n)]
    def pack(a):return sum(x*p**i for i,x in enumerate(a))
    def add(x,y):return pack([(a+b)%p for a,b in zip(dig(x),dig(y))])
    def neg(x):return pack([-a%p for a in dig(x)])
    def mul(x,y):
        a,b=dig(x),dig(y);c=[0]*(2*n-1)
        for i in range(n):
            for j in range(n):c[i+j]=(c[i+j]+a[i]*b[j])%p
        for i in range(2*n-2,n-1,-1):
            for j,t in enumerate(m):c[i-n+j]=(c[i-n+j]-c[i]*t)%p
        return pack(c[:n])
    # Multiplication by every nonzero field element is a permutation.
    for x in range(1,q):assert len({mul(x,y) for y in range(q)})==q
    return add,mul,neg

def verify(q,v,T):
    add,mul,neg=field(q);F=set(range(1,q));assert v in F-{1}
    assert len(T)==q-1 and all(a in F and b in F and d in F and b!=d for a,b,d in T)
    assert {a for a,b,d in T}=={b for a,b,d in T}=={d for a,b,d in T}=={mul(a,mul(b,d)) for a,b,d in T}==F
    for z in F:
        vals=[mul(a,mul(add(z,neg(b)),add(z,neg(d)))) for a,b,d in T]
        assert sorted(vals)==sorted([0,0]+list(F-{z,mul(v,z)}))
    # Reconstruct each orbit of graph lines explicitly and verify every point,
    # independently of the reduced exact-cover equations.
    inv={x:next(y for y in F if mul(x,y)==1) for x in F}
    YZ=[(1,z) for z in range(q)]+[(0,1)]
    got=set()
    for Y,Z in YZ:
        for a,b,d in T:
            for r in F:
                x=mul(inv[r],add(Z,neg(mul(b,Y))))
                w=mul(mul(r,a),add(Z,neg(mul(d,Y))))
                assert (x,w)!=(0,0) and (Y,Z,x,w) not in got
                got.add((Y,Z,x,w))
    target={(Y,Z,x,w) for Y,Z in YZ for x in range(q) for w in range(q) if (x,w)!=(0,0) and mul(x,w) not in {mul(Y,Z),mul(v,mul(Y,Z))}}
    assert got==target
    assert len(got)==(q-1)**2*(q+1)
    # Root cycles obey the structural theorem.
    perm={b:d for a,b,d in T};seen=set();cycles=[]
    for b in sorted(F):
        if b in seen:continue
        c=b;k=0
        while c not in seen:seen.add(c);k+=1;c=perm[c]
        assert c==b;cycles.append(k)
    if q%2:assert all(k%2==0 for k in cycles)
    else:assert set(cycles)<={2,3}
    print(q,v,len(got),q*q-2*q+3,sorted(cycles),'PASS')
if __name__=='__main__':
    for q,(v,T) in W.items():verify(q,v,T)
