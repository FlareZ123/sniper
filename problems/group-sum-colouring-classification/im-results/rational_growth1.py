"""Literal edge-subset checks for cancellation and cyclic cap construction."""
from itertools import product
from math import gcd,isqrt

def normalized(left,neighbors,j):
    n=left+len(neighbors)
    edges=[(u,left+i) for i,N in enumerate(neighbors) for u in N]
    out=[0]*n
    for mask in range(1<<len(edges)):
        par=list(range(n))
        def root(i):
            while par[i]!=i:i=par[i]
            return i
        for i,(u,v) in enumerate(edges):
            if mask>>i&1:par[root(u)]=root(v)
        bal={}
        for i in range(n):
            r=root(i);bal[r]=bal.get(r,0)+(1 if i>=left else -1)
        if all(x%j==0 for x in bal.values()):
            out[len(bal)-1]+=(-1)**mask.bit_count()
    while out and not out[-1]:out.pop()
    return out

def two(a,b,c):
    j=a+b+c-2
    f=lambda a:c if a==0 else int(a==1)
    s=(-1)**(j+3)
    out=[s*((1<<c)-1),-s*(f(a)+f(b))]
    if not out[-1]:out.pop()
    return out

def main():
    for p,c in ((1093,364),(3511,1755)):
        assert all(p%d for d in range(2,isqrt(p)+1))
        assert pow(2,c,p*p)==1 and 1<=c<=p-1
    count=0
    for j in (2,3,4,5):
        for a,b in product(range(j+2),repeat=2):
            c=j+2-a-b
            if c<=0:continue
            N=[(0,)]*a+[(1,)]*b+[(0,1)]*c
            assert normalized(2,N,j)==two(a,b,c),(j,a,b,c)
            count+=1
    N=[(0,)]*2+[(1,)]*2+[(2,)]+[(0,2)]*2+[(1,2)]*2+[(0,1,2)]
    assert len(N)==10 and sum(map(len,N))==16
    assert normalized(3,N,7)==[49,-1]
    caps=0
    for x in range(2,15):
        for s in range(2,x+1):
            for j in range(2,301):
                q,r=divmod(j,x)
                e=[(i+1)*r//x-i*r//x for i in range(x)]
                m=[1+q+v for v in e]
                assert sum(m)==x+j and min(m)>=1
                degrees=[sum(m[(i-v)%x] for v in range(s)) for i in range(x)]
                assert min(degrees)>=s and max(degrees)==(s*(x+j)+x-1)//x
                caps+=1
    print('PASS:',count,'two-left literal polynomials; 65536 subsets for 49-z; two Wieferich examples;',caps,'cyclic capacity cases')

if __name__=='__main__':main()
