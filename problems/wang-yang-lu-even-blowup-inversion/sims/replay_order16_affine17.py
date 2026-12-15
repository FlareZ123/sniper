"""A17 literal GF(2) certificates, rank-sum diagnostics, affine counts."""
from collections import Counter
from itertools import combinations
from random import Random

DATA = ("""869dac014 000000000
db986c014 000000000
9bc7d60124 1101010010
102763a945 1101101100
869dac014 000000000
adb86c014 000000000
9bc7d60124 1101010010
102763a945 1101101100
86cadb014 000000000
102763a945 1101101100
dc86b9014 000000000
102763a945 1101101100
86cadb014 000000000
102763a945 1101101100
dc86b9014 000000000
102763a945 1101101100
869dac014 000000000
adb86c014 000000000
9bc7d60124 1101010010
102763a945 1101101100
869dac014 000000000
db986c014 000000000
9bc7d60124 1101010010
102763a945 1101101100
86ceadb04 000000000
102763a945 1101101100
dc86b9014 000000000
102763a945 1101101100
86cadb014 000000000
d1e02683a4 0101011010
dce286b94 000000000
c1e0276a94 0101011110
869dac014 000000000
adb86c014 000000000
9bc7d60124 1101010010
102763a945 1101101100
869dac014 000000000
db986c014 000000000
9bc7d60124 1101010010
102763a945 1101101100
86cadb014 000000000
102763a945 1101101100
dc86b9014 000000000
102763a945 1101101100
86cadb014 000000000
102763a945 1101101100
dc86b9014 000000000
102763a945 1101101100
869dac014 000000000
db986c014 000000000
9bc7d60124 1101010010
102763a945 1101101100
e869dac04 000000000
eadb86c04 000000000
e9bc7d6024 0110101010
102763a945 1101101100
86cadb014 000000000
102763a945 1101101100
dc86b9014 000000000
102763a945 1101101100
e86cadb04 000000000
102763a945 1101101100
edc286b94 000000000
102763a945 1101101100""", """17902346ab 1001000011
17902346ab 1001000011
17902346ab 1001000011
17902346ab 1001000011
17902346ab 1001000011
17902346ab 1001000011
17902346ab 1001000011
17902346ab 1001000011
d5ba126e379 13330120233
caf79d05643 11300203131
63f2ac0597 1101001011
caf79d06352 11300201123
ca97df01563 11220302311
563f2ac097 1110100111
6e3ba0d578 1010011011
63f2ac0975 1101001110
18702346ab 1001000011
18702346ab 1001000011
18702346ab 1001000011
18702346ab 1001000011
18702346ab 1001000011
18702346ab 1001000011
18702346ab 1001000011
18702346ab 1001000011
ab5d1796e3 1110000101
07825e4dab 1110010111
7812d365ab 1110100111
ecad79f0352 12210030213
8f9125e4ac6 13110320332
0782d365ab 1110100011
7812e354ab 1110001011
6e3bfa08d5 1010001110
57963f2ac0 1001101001
79f254dac 000000000
17902346ab 1001000011
17902346ab 1001000011
17902346ab 1001000011
792e354ac 000000000
17902346ab 1001000011
792d36ac5 000000000
ca97fd01452 11222102131
afb79d0452 1010010111
e201d973bfa 13213220323
ca98765fde4 11202102101
8f9dac06315 12103302231
ca98753fde2 11202112111
8f9dac05631 12103303223
ca9876e3fd5 11202101210
5d86e3bfa0 1001010001
18702346ab 1001000011
18702346ab 1001000011
5db16e3f97 1010101011
18702346ab 1001000011
18702346ab 1001000011
18702346ab 1001000011
18702346ab 1001000011
ca517963f2 1110001101
5d6e3ac078 1010100111
5dab1796e3 1011000101
0f972e4cad 1111010111
d97136afb5 0111001011
e4d53ac078 0101100111
d63ac5971f 0110001110
fac26e379d5 13321013310""")

def xor(xs):
    ans = 0
    for x in xs:
        ans ^= x
    return ans

def basis(xs):
    b = {}
    for x in xs:
        while x:
            h = x.bit_length()-1
            if h in b:
                x ^= b[h]
            else:
                b[h] = x
                break
    return b

def rank(xs):
    return len(basis(xs))

def parity(x):
    return x.bit_count() & 1

def image(B):
    out = {0:0}
    for i, v in enumerate(B):
        out.update({u^v:a^(1<<i) for u,a in list(out.items())})
    return out

def sym(n, bits):
    B = [0]*n
    t = 0
    for i in range(n):
        for j in range(i,n):
            v = bits>>t&1
            B[i] |= v<<j
            B[j] |= v<<i
            t += 1
    return B

def check_rank_sum(B, K):
    ib, ik = image(B), image(K)
    D = list(basis(ib.keys() & ik.keys()).values())
    h = [sum((parity(ib[v]&w)^parity(ik[v]&w))<<j
             for j,w in enumerate(D)) for v in D]
    assert rank([b^k for b,k in zip(B,K)]) == rank(B)+rank(K)-2*len(D)+rank(h)

def check_local():
    z,u = [7,14], [33,66]
    B = [xor((v if w>>i&1 else 0)^(w if v>>i&1 else 0)
             for v,w in zip(z,u)) for i in range(7)]
    assert rank(B)==4
    im = image(B)
    assert all(1<<i not in im for i in range(7))
    ints = [((1<<(j-i))-1)<<i for i in range(7) for j in range(i+1,8)]
    ints = [v for v in ints if v in im]
    assert all(parity(im[v]&w)==0 for v in ints for w in ints)
    for S in range(128):
        D = list(basis(v for v in im if not v&~S).values())
        h = [sum(parity(im[v]&w)<<j for j,w in enumerate(D)) for v in D]
        assert S.bit_count() >= 2*len(D)-rank(h)
        R = 127^S
        assert S.bit_count()+rank([B[i]&R for i in range(7) if R>>i&1])>=4
    K = [1<<i if i in (0,3,5) else 0 for i in range(7)]
    check_rank_sum(B,K)
    assert rank([b^k for b,k in zip(B,K)])==3

def canonical(rows):
    n=len(rows)
    z=[sum((x>>k&1)<<i for i,x in enumerate(rows)) for k in range(4)]
    b=basis(z)
    assert len(b)==4
    free=[i for i in range(n) if i not in b]
    a=[next(x for x in range(1,1<<n) if
        sum(parity(x&t)<<j for j,t in enumerate(z))==1<<k) for k in range(4)]
    def lift(x):
        u=sum((x>>j&1)<<i for j,i in enumerate(free))
        return u ^ xor(t for t,v in zip(z,a) if parity(v&u))
    f=[sum((lift(1<<j)>>i&1)<<j for j in range(len(free))) for i in range(n)]
    return z,f,lift

def replay():
    shapes=['000000111222478c','000001022244489e']
    models=[([2235,3123,2519,2525],7),([114,381,2051,1003],9)]
    totals=[]; transported=[]; counts=[]
    for ty,(shape,(us,d),data) in enumerate(zip(shapes,models,DATA)):
        rows=[int(x,16) for x in shape]
        z,f,lift=canonical(rows)
        U=[lift(x) for x in us]
        assert rank(z+U)==8
        assert len(data.splitlines())==64
        total=iso=0
        count=Counter()
        for off,line in enumerate(data.splitlines()):
            o,l=line.split()
            order=[int(x,16) for x in o]
            labs=[int(x) for x in l]
            r=len(order)-9
            assert 0<=r<=2 and len(set(order))==len(order)==len(labs)
            assert all(0<=x<1<<r for x in labs)
            C=[(d>>i&1)<<i for i in range(4)]
            for t,(i,j) in enumerate(combinations(range(4),2)):
                if off>>t&1:
                    C[i]^=1<<j
                    C[j]^=1<<i
            def back(i,j):
                return parity(xor(C[k] for k in range(4) if rows[i]>>k&1)&rows[j]) ^ xor(
                    ((rows[i]>>k&1)&(U[k]>>j&1))^((rows[j]>>k&1)&(U[k]>>i&1)) for k in range(4))
            for i,j in combinations(range(len(order)),2):
                assert back(order[i],order[j])^(order[i]>order[j])==parity(labs[i]&labs[j])
            A=[xor(((f[j] if rows[i]>>k&1 else 0)^(f[i] if rows[j]>>k&1 else 0))<<(12*k)
                   for k in range(4)) for i,j in combinations(order,2)]
            H=[((parity(labs[j])<<i)^(parity(labs[i])<<j)) if r==2 else 0
               for i,j in combinations(range(len(order)),2)]
            dim=48-rank(A)
            dim_iso=48-(rank([a|(h<<48) for a,h in zip(A,H)])-rank(H))
            assert 0<=dim<=dim_iso<=48
            count[r]+=1
            total+=1<<dim
            iso+=1<<dim_iso
        totals.append(total);transported.append(iso);counts.append(count)
    assert counts==[Counter({0:32,1:32}),Counter({0:3,1:47,2:14})]
    assert totals==[117038383104,112456007680]
    assert transported==[117038383104,112469737472]
    print('PASS 128 literal witnesses; counts:',counts)
    print('affine lower bounds:',totals,'transported:',transported)

if __name__=='__main__':
    tests=0
    for n in range(1,4):
        mats=[sym(n,x) for x in range(1<<(n*(n+1)//2))]
        for B in mats:
            for K in mats:
                check_rank_sum(B,K)
                tests+=1
    rng=Random(1705408)
    for n in range(4,9):
        for _ in range(200):
            check_rank_sum(sym(n,rng.getrandbits(n*(n+1)//2)),sym(n,rng.getrandbits(n*(n+1)//2)))
            tests+=1
    check_local()
    print('PASS',tests,'rank-sum pairs and all 128 local deletion tests')
    replay()
