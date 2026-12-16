"""Exact factorial-ratio coefficient search, with carry-free Kronecker multiplication."""
from random import Random
import sys

def poly(m,a,b):
    n=m+a+b; d=m*m+2*a*b
    h=d//2; c=[1]+[0]*h
    for i in range(1,max(2*m,n)+1):
        e=(i<=2*m)+(i<=a+b)+(i<=n)-(i<=m)-(i<=a)-(i<=b)-(i<=m+a)-(i<=m+b)
        for _ in range(max(e,0)):
            for j in range(h,i-1,-1): c[j]-=c[j-i]
        for _ in range(max(-e,0)):
            for j in range(i,h+1): c[j]+=c[j-i]
    return c+c[(d-1)//2::-1] if d else [1]

def encode(p,width):
    return int.from_bytes(b''.join(c.to_bytes(width,'little') for c in p),'little')
def check(m,a,b):
    f,g,h=poly(m,a,b),poly(m,a-1,b+1),poly(m,a+1,b-1)
    assert min(f)>=0 and min(g)>=0 and min(h)>=0
    length=2*len(f)-1
    # Each coefficient is a sum of <=length products of two coefficients.
    width=(2*max(max(f).bit_length(),max(g).bit_length(),max(h).bit_length())+length.bit_length()+7)//8
    x=encode(f,width)**2; y=encode(g,width)*encode(h,width)
    x=x.to_bytes(length*width,'little');y=y.to_bytes(length*width,'little')
    for i in range(length):
        d=int.from_bytes(x[i*width:(i+1)*width],'little')-int.from_bytes(y[i*width:(i+1)*width],'little')
        if d<0: return (i,d)
    return None

if __name__=='__main__':
    rng=Random(68); nmax=int(sys.argv[1]) if len(sys.argv)>1 else 35; rand=int(sys.argv[2]) if len(sys.argv)>2 else 100
    count=0
    for n in range(2,nmax+1):
        for m in range(n-1):
            for a in range(1,(n-m)//2+1):
                b=n-m-a
                res=check(m,a,b)
                if res: print('COUNTEREXAMPLE',m,a,b,res,flush=True);exit()
                count+=1
        if n%5==0:print('PASS through',n,count,flush=True)
    for j in range(rand):
        n=rng.randrange(nmax+1,3*nmax+1);m=rng.randrange(n-1);a=rng.randrange(1,(n-m)//2+1);b=n-m-a
        res=check(m,a,b)
        if res: print('COUNTEREXAMPLE',m,a,b,res,flush=True);exit()
        count+=1
        if j%10==0:print('random',j,m,a,b,count,flush=True)
    print('PASS',count)
