"""Exact principal-minor kernel checker, q=4 rational and finite witnesses.
Use verify4.py for field arithmetic; no 4^12 table or randomized decisions.
"""
from itertools import product, permutations
from verify4 import F4, R, mul, smul, span, power, M
F=range(4)
P=((1,4),(1,16),(92,195),(2196,2613))
PAIRS=((0,1),(0,2),(1,2),(0,3),(1,3),(2,3))
TRIS=((0,1,2),(0,1,3),(0,2,3),(1,2,3))
ALLPERM=list(permutations(range(4)))
def pmul(a,b):
    z=0; shift=0
    while b:
        z^=smul(a,b&3)<<shift; b>>=2; shift+=2
    return z

def kernel(cols):
    piv={}; out=[]
    for i,x in enumerate(cols):
        c=1<<(2*i)
        while x:
            j=(x.bit_length()-1)//2
            d=x>>(2*j)&3
            if j not in piv:
                s=next(s for s in range(1,4) if F4[d][s]==1)
                piv[j]=(smul(x,s),smul(c,s)); break
            y,v=piv[j]; x^=smul(y,d); c^=smul(v,d)
        else: out.append(c)
    return out

def coefficient(c,i):return c>>(2*i)&3

def normalized(c):
    k=next(i for i in range(16) if coefficient(c,i))
    v=coefficient(c,k); s=next(s for s in range(1,4) if F4[v][s]==1)
    d=[F4[s][coefficient(c,i^(15^k))] for i in range(16)]
    assert d[15]==1
    for i in range(4):
        b=1<<i; t=d[15^b]
        for j in range(16):
            if not j&b:d[j]^=F4[t][d[j|b]]
    assert all(d[15^(1<<i)]==0 for i in range(4))
    return [d[15^i] for i in range(16)]

def prod(xs):
    t=1
    for x in xs:t=F4[t][x]
    return t

def realizable(c):
    v=normalized(c); a=[[0]*4 for _ in range(4)]
    opts=[[(x,y) for x in F for y in F if F4[x][y]==v[(1<<i)|(1<<j)]] for i,j in PAIRS]
    def tri(i,j,k):
        return prod((a[i][j],a[j][k],a[k][i]))^prod((a[i][k],a[k][j],a[j][i]))
    def go(n):
        if n==6:
            s=0
            for p in ALLPERM:s^=prod(a[i][p[i]] for i in F)
            return s==v[15]
        i,j=PAIRS[n]
        for x,y in opts[n]:
            a[i][j]=x;a[j][i]=y
            if n==2 and tri(0,1,2)!=v[7]:continue
            if n==4 and tri(0,1,3)!=v[11]:continue
            if n==5 and (tri(0,2,3)!=v[13] or tri(1,2,3)!=v[14]):continue
            if go(n+1):return True
        return False
    return go(0)

def check(cols,expected,label):
    b=kernel(cols);assert len(b)==expected
    # Each projective nonzero vector has a unique largest nonzero basis coefficient 1.
    old=[0];count=0
    for x in b:
        for y in old:
            c=x^y
            assert not realizable(c), (label,c)
            count+=1
        old=[y^smul(x,s) for s in F for y in old]
    assert count==(4**expected-1)//3
    print(label,'nullity',len(b),'projective tensors',count,'PASS',flush=True)

def main():
    cols=[]
    for i in range(16):
        x=1
        for j in F:x=pmul(x,P[j][(i>>j)&1])
        cols.append(x)
    check(cols,4,'rational')
    cols=[]
    for i in range(16):
        x=1
        for j in F:
            if i>>j&1:x=mul(x,R[j])
        cols.append(x)
    check(cols,5,'degree 11')
if __name__=='__main__':main()
