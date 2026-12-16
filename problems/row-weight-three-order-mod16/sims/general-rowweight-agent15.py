from runpy import run_path
from pathlib import Path
_lib=run_path(str(Path(__file__).with_name('construct-agent15.py')))
power,eye,primes,primitive=(_lib[k] for k in ('power','eye','primes','primitive'))

def poly(c,m,I,b,j):
    p=[0,1]
    for i in range(1,m):
        x=(p[i]<<1)^c[i-1]
        if i+1 in I: x^=p[2]^p[b if i+1==m else 3]
        p.append(x)
    return (p[m]<<1)^p[j]^c[m-1]

def gen(f,r,j,b):
    m=f.bit_length()-1
    outs={2,3,4,m-2}
    I={1,m}|set([x for x in range(5,m) if x not in outs][:r-3])
    assert len(I)==r-1 and not (I & outs)
    c=[0]*m
    for i in range(m): c[i]=((f^poly(c,m,I,b,j))>>(m-i-1))&1
    assert poly(c,m,I,b,j)==f
    B=sum(1<<k for k in I)
    masks=[1|B]
    for i in range(1,m+1):
        t=1<<(i+1) if i<m else 1<<j
        if i<m and i+1 in I: t^=(1<<2)|(1<<(b if i+1==m else 3))
        x=B^t^(c[i-1]<<1)
        assert x.bit_count() in (r-1,r)
        masks.append(x|int(x.bit_count()==r-1))
    return [[(x>>j)&1 for j in range(m+1)] for x in masks],c

def gencomp(f):
    m=f.bit_length()-1
    def poly(c):
        p=1
        for i in range(m-1): p=(p<<1)^c[i]
        return (p<<1)^2^c[0]^c[m-1]
    c=[0]*m
    for i in range(m): c[i]=((f^poly(c))>>(m-i-1))&1
    assert c[0]==1 and c[-1]==0 and poly(c)==f
    masks=[3]
    for i in range(1,m+1):
        t=1<<(i+1) if i<m else 4
        x=2^t^(c[i-1]<<1)
        masks.append(x|int(x.bit_count()==1))
    return [[1-((x>>j)&1) for j in range(m+1)] for x in masks]

def check(A,r,D):
    n=len(A);I=eye(n)
    assert all(len(x)==n and sum(x)==r for x in A)
    assert power(A,D,2)==I
    assert all(power(A,D//p,2)!=I for p in primes(D))
    return power(A,2*D,8)!=I

if __name__=='__main__':
    for m in range(4,13):
        n=m+1;D=(1<<m)-1
        fs=[f for f in range((1<<m)+1,1<<(m+1),2) if primitive(f)]
        if n%2==1:
            for f in fs:
                if f>>(m-1)&1:
                    assert check(gencomp(f),n-2,D),(m,f)
        if m>=6:
            for r in range(3,n-3,2):
                for f in fs:
                    if m%2 and not f>>(m-1)&1:continue
                    A,c=gen(f,r,3,3)
                    if c[1]:A,c=gen(f,r,3,m-2)
                    assert c[1]==0
                    ok=check(A,r,D)
                    if m%2:
                        C,e=gen(f,r,2,3)
                        assert e[0]==1 and c[0]==1
                        ok=check(C,r,D) or ok
                    assert ok,(m,r,f)
        print(n,len(fs),'checked',flush=True)
