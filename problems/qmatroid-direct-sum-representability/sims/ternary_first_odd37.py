"""Independent exact ternary field certificate. Run with Python 3; no dependencies."""
from itertools import product
from pathlib import Path
Z=(0,0); ONE=(1,0); X=(2,0)
def poly(s):
    return tuple(sum(1<<j for j,c in enumerate(s[::-1]) if c==str(i)) for i in (1,2))
def add(a,b):
    x,y=a; u,v=b
    return ((x & ~(u|v)) | (u & ~(x|y)) | (y&v),
            (y & ~(u|v)) | (v & ~(x|y)) | (x&u))
def scale(a,k):return Z if k==0 else a if k==1 else a[::-1]
def sub(a,b):return add(a,b[::-1])
def deg(a):return (a[0]|a[1]).bit_length()-1
def lc(a):return 1 if a[0]>>deg(a)&1 else 2
def sh(a,j):return (a[0]<<j,a[1]<<j)
def mul(a,b):
    c=Z
    for k,bits in enumerate(b,1):
        while bits:
            t=bits&-bits; bits-=t
            c=add(c,sh(scale(a,k),t.bit_length()-1))
    return c
def rem(a,b):
    d=deg(b)
    while deg(a)>=d:a=sub(a,sh(scale(b,lc(a)*lc(b)%3),deg(a)-d))
    return a
def gcd(a,b):
    while b!=Z:a,b=b,rem(a,b)
    return scale(a,lc(a)) if a!=Z else Z
def cube(a,p):return rem(mul(mul(a,a),a),p)
def irreducible(p):
    m=deg(p); t=X
    for j in range(1,m//2+1):
        t=cube(t,p)
        if gcd(p,sub(t,X))!=ONE:return False
    return True
def rref_pairs():
    for i in range(4):
        for j in range(i+1,4):
            I=[k for k in range(i+1,4) if k!=j];J=list(range(j+1,4))
            for a in product(range(3),repeat=len(I)):
                for b in product(range(3),repeat=len(J)):
                    u=[0]*4;v=[0]*4;u[i]=v[j]=1
                    for k,c in zip(I,a):u[k]=c
                    for k,c in zip(J,b):v[k]=c
                    yield u,v
def lin(B,c):
    a=Z
    for b,k in zip(B,c):a=add(a,scale(b,k))
    return a
def rank(cols):
    piv={}
    for a in cols:
        while a!=Z:
            d=deg(a)
            if d not in piv:piv[d]=scale(a,lc(a));break
            a=sub(a,scale(piv[d],lc(a)))
    return len(piv)
def verify(n,p,B,step=1):
    assert deg(p)==2*n+1 and lc(p)==1 and irreducible(p)
    assert len(B)==rank(B)==4 and max(map(deg,B))<deg(p)
    count=0
    for u,v in rref_pairs():
        b,c=lin(B,u),lin(B,v)
        cols=[rem(sh(d,step*j),p) for d in (b,c) for j in range(n)]
        assert rank(cols)==2*n, (n,u,v)
        count+=1
    assert count==130
    return count
if __name__=='__main__':
    count=0; ns=[]
    for line in Path(__file__).with_name('ternary-first-odd37-data.txt').read_text().splitlines():
        n,*r=line.split();n=int(n);ns.append(n)
        count+=verify(n,poly(r[0]),list(map(poly,r[1:])))
        assert max(map(deg,map(poly,r[1:])))<=n+2
        print('PASS',n,flush=True)
    assert ns==list(range(5,max(ns)+1))
    print('PASS',len(ns),'degrees,',count,'independent field-rank checks')
    print('even-power seed:',verify(4,poly('1122222011'),list(map(poly,['10001','120010','200100','1000'])),2))
