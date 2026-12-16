"""Literal exact binary field certificates; Python 3 standard library only."""
from itertools import combinations
DATA={
    53:(0x265b2d4d2dd3b1,[1,88408858,176817664,353635454,707270888]),
    57:(0x2710c46afa6dc41,[1,472561946,945123840,1890247806,3780495592]),
    59:(0x891e76897d87ead,[1,1012199186,2024398352,4048796766,8097593512]),
    61:(0x2f14c45a1afcee2d,[1,1772033378,3544066800,7088133534,14176267048]),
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
    assert all(m in DATA or m%5==0 or m%7==0 for m in range(53,63,2))
    print(len(DATA),'irreducibilities;',total,'full ranks; interval 53..61 PASS')
if __name__=='__main__':check()
