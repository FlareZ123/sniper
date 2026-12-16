from itertools import combinations

def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1; a<<=1
        if a&32:a^=37
    return z

def tr(a):
    s=0
    for _ in range(5):s^=a;a=mul(a,a)
    assert s in (0,1)
    return s

X=[(a<<1)^tr(a<<1) for a in range(16)]
def apply(A,v):
    y=0
    for i,c in enumerate(A):
        if v>>i&1:y^=c
    return y

def core(a):
    return tuple([mul(a,X[1<<i]) for i in range(4)]+[mul(mul(a,a),1<<j)|(mul(a,1<<j)>>1)<<5 for j in range(5)])
def scale(N,s):
    return tuple([mul(s,c&31)|(c&480) for c in N[:4]]+[mul(s,apply(N,mul(s,1<<j)<<4)&31)|(apply(N,mul(s,1<<j)<<4)&480) for j in range(5)])
def check(A):
    assert len({apply(A,v) for v in range(512)})==512

def main():
    for a in range(1,32): assert any(mul(a,b)==1 for b in range(1,32))
    N=(353,269,391,293,291,260,480,113,21)
    R=[core(a) for a in range(32)]
    S=R+[scale(N,s) for s in range(1,32)]
    assert len(set(S))==63
    for A,B in combinations(S,2):check(tuple(a^b for a,b in zip(A,B)))
    print('63 maps, 1953 literal difference permutations PASS')
    for N in [(224,366,69,53,434,464,179,284,225),(256,139,66,44,125,412,49,299,171),(448,374,81,35,373,312,417,343,52)]:
        for A in R:check(tuple(a^b for a,b in zip(A,N)))
        assert sum(apply(N,x)>>5==x for x in range(16))==4
    print('3 witnesses with high-block fixed subspace dimension two PASS')
if __name__=='__main__':main()
