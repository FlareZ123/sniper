"""Literal exact binary field certificates; Python 3 standard library only."""
from itertools import combinations
DATA={
    47:(0x9162dac4af51,[1,10884234,21768452,43536935,87073915]),
    51:(0x9555a69ada921,[1,64195794,128391568,256783198,513566376]),
}
def rem(a,b):
    assert b
    while a.bit_length()>=b.bit_length(): a^=b<<(a.bit_length()-b.bit_length())
    return a
def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a
def square(a,p):
    z=0
    for i in range(a.bit_length()):z|=((a>>i)&1)<<(2*i)
    return rem(z,p)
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
    total=0
    for m,(p,B) in DATA.items():
        assert irreducible(p,m),m
        n=(m-1)//2;S=sorted(span(B));assert len(S)==len(set(S))==32 and max(S)<1<<m
        for b,c in combinations(S[1:],2):
            if c>=b^c:continue
            v=[rem(a<<i,p) for a in (b,c) for i in range(n)]
            assert rank(v)==2*n,(m,b,c)
            total+=1
        print(m,hex(p),'PASS')
    assert total==155*len(DATA)
    assert all(m in DATA or m%5==0 or m%7==0 for m in range(47,52,2))
    print(len(DATA),'irreducibilities;',total,'full ranks; interval 47..51 PASS')
if __name__=='__main__':check()
