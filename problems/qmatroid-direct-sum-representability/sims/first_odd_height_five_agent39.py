"""Exact finite certificate for an eventual first-odd binary height-five construction.

Integers encode binary polynomials, lowest bit is constant. No solver/library
is required. The search is not part of the proof.
"""
from itertools import combinations

B = [41408, 32176, 52506, 39850, 52507]
ELL = 17
R = 0xd2e40a1fc72d25973f7c1ba445f73319b85436a7d63ffd6bd54a7057e65ba80a3dcfde86d9d4a83640fd4f800bd3e01154367e7972c85640dfa36085b21cc46dfefa8949be6a9e03211cee6fb602d5c08ca54fcd3777f97e7757a716a801a5d5b8de34f57355ee0f2d1343b8431716838586824abbb1b17443f1bcf56c18d4d69829e1c450d9ba5e92bf6c84b0ee53709d88640713ff1ef9e5d662386619d596845f7d8e4fc273e2e24657464f6f1f60e493997c9d66d143341649f68e21db3f1807025f401559
FACTORS = [(2, 11), (3, 7), (7, 3), (11, 2), (13, 2), (19, 2), (25, 2), (31, 2), (37, 1), (41, 1), (47, 1), (55, 1), (59, 1), (61, 1), (67, 1), (73, 1), (87, 1), (91, 1), (97, 1), (103, 1), (109, 1), (115, 1), (117, 1), (131, 1), (145, 1), (167, 1), (171, 1), (185, 1), (191, 1), (193, 1), (203, 1), (211, 1), (213, 1), (229, 1), (239, 1), (247, 1), (283, 1), (319, 1), (351, 1), (355, 1), (357, 1), (361, 1), (391, 1), (445, 1), (463, 1), (487, 1), (499, 1), (501, 1), (539, 1), (719, 1), (769, 1), (817, 1), (877, 1), (895, 1), (901, 1), (1039, 1), (1291, 1), (1347, 1), (1531, 1), (1591, 1), (1663, 1), (1809, 1), (1815, 1), (1939, 1), (2217, 1), (2317, 1), (2377, 1), (2489, 1), (2543, 1), (2669, 1), (2739, 1), (2965, 1), (3319, 1), (3439, 1), (3529, 1), (3985, 1), (4159, 1), (4711, 1), (6253, 1), (6265, 1), (8125, 1), (8469, 1), (9443, 1), (12037, 1), (15379, 1), (15559, 1), (15649, 1), (17407, 1), (18771, 1), (25379, 1)]

def deg(a):
    return a.bit_length()-1

def mul(a,b):
    z=0
    while b:
        if b&1:
            z ^= a
        a <<= 1
        b >>= 1
    return z

def rem(a,b):
    assert b
    while a and deg(a)>=deg(b):
        a ^= b << (deg(a)-deg(b))
    return a

def gcd(a,b):
    while b:
        a,b=b,rem(a,b)
    return a

def powp(a,e):
    r=1
    for _ in range(e):
        r=mul(r,a)
    return r

def irr(p):
    if deg(p)<1: return False
    x=2
    for _ in range(deg(p)//2):
        x=rem(mul(x,x),p)
        if gcd(x^2,p)!=1: return False
    return True

def split(a):
    return tuple(sum(((a>>(2*i+j))&1)<<i for i in range((deg(a)+2)//2)) for j in (0,1))

def span(B):
    S=[0]
    for b in B:
        S += [x^b for x in S]
    return S

def rank(cols):
    piv={}
    for x in cols:
        while x:
            d=deg(x)
            if d in piv:
                x ^= piv[d]
            else:
                piv[d]=x
                break
    return len(piv)

def check():
    S=sorted(span(B))
    assert len(S)==len(set(S))==32
    assert len(FACTORS)==len(set(p for p,e in FACTORS))==90
    Dall=1
    for p,e in FACTORS:
        assert e>0 and irr(p)
        Dall=mul(Dall,powp(p,e))
    M=mul(Dall,Dall)
    assert deg(M)==1592 and deg(R)<deg(M) and gcd(R,M)==1
    assert rem(R,powp(2,22))==5465
    assert rem(R,powp(31,4))==26
    assert rem(R,powp(501,2))==24391
    for p,e in FACTORS:
        if p not in (2,31,501):
            assert rem(R,powp(p,2*e))==2
    count=0
    for b,c in combinations(S[1:],2):
        if c>=b^c: continue
        count+=1
        u,v=split(b);w,z=split(c)
        D=mul(u,z)^mul(v,w)
        assert D and rem(Dall,D)==0
        delta=deg(D);H=max(deg(b),deg(c))-3
        if H<0: continue
        assert ELL>=H+2*max(deg(v),deg(z))-2*delta+1
        assert ELL>=H+2*max(deg(u),deg(w))-2*delta
        rr=rem(R,mul(D,D))
        cols=[]
        for i in range(H+1):
            E,O=split(1<<(i+1))
            a=(mul(z,E)^mul(w,O))>>delta
            b0=(mul(v,E)^mul(u,O))>>delta
            E,O=split(rr<<i)
            a1=rem(mul(z,E)^mul(w,O),D)
            b1=rem(mul(v,E)^mul(u,O),D)
            assert max(a,b0,a1,b1)<1<<32
            cols.append(a|(b0<<32)|(a1<<64)|(b1<<96))
        assert rank(cols)==H+1, (b,c,D)
    assert count==155
    G=1<<ELL
    for p,e in FACTORS:
        d=deg(p)
        G*=((1<<d)-1)*(1<<((2*e-1)*d))
    C=deg(M)+ELL
    assert C==1609
    bound=2+(G-1)*(C+1)
    assert bound*bound<1<<3233
    print("PASS 155 projective 2-spaces, all CRT/leading ranks, unit residue, 90-factor conductor, first odd m>=3233 (n>=1616).")

if __name__=="__main__":
    check()
