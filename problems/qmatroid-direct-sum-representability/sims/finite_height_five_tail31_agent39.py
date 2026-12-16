"""Independent exact binary-field certificates, Python 3 standard library."""
from itertools import combinations
B=[2181,2400,2673,657,1888]
DATA={67:0xa0e776d6ecd5096d9,69:0x20143d07dc4e81a8bd,71:0x82e53e46f656fbbbfd,73:0x281b858d3f4a143cf49}

def rem(a,p):
    while a.bit_length()>=p.bit_length():
        a ^= p<<(a.bit_length()-p.bit_length())
    return a
def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a
def square(a,p):
    v=0
    for i in range(a.bit_length()):v|=((a>>i)&1)<<(2*i)
    return rem(v,p)
def irreducible(p,m):
    if p.bit_length()!=m+1 or not p&1:return False
    x=2
    for _ in range(m//2):
        x=square(x,p)
        if gcd(p,x^2)!=1:return False
    return True
def span(B):
    S=[0]
    for b in B:S += [b^v for v in S]
    return S
def rank(vectors):
    piv={}
    for v in vectors:
        while v:
            j=v.bit_length()-1
            if j in piv:v^=piv[j]
            else:piv[j]=v;break
    return len(piv)
def check():
    S=sorted(span(B));assert len(S)==len(set(S))==32
    total=0
    for m,p in DATA.items():
        assert irreducible(p,m),m
        n=(m-1)//2
        for b,c in combinations(S[1:],2):
            if c>=b^c:continue
            v=[rem(a<<(2*i),p) for a in (b,c) for i in range(n)]
            assert rank(v)==2*n,(m,b,c)
            total+=1
        print(m,hex(p),'PASS')
    assert total==620
    assert all(m in DATA or m%5==0 or m%7==0 for m in range(63,75,2))
    print('4 irreducibility certificates, 620 full ranks, interval 63..73 PASS')
if __name__=='__main__':check()
