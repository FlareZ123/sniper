from math import comb

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def power(a,k):
    out=[1]
    for _ in range(k): out=mul(out,a)
    return out

def poly(u):
    l,k=3*u,2*u
    r=[-1,4]+[0]*(l-2)+[1]
    a=mul(r,r)
    b=mul(power([-1,4],2*k),power([1,-1],k))
    return mul([0]+[(-1)**i*comb(17,i) for i in range(18)], [x+y for x,y in zip(a,b)])

def nearest_root_index(n,l):
    lo,hi=0,n-1
    b=2*n; scale=b**(l-1)
    while lo<hi:
        j=(lo+hi)//2; a=2*j+1
        if (4*a-b)*scale+a**l>=0: hi=j
        else: lo=j+1
    return lo

def bernstein_numerator(a,n,j):
    d=len(a)-1
    falling=[1]
    for h in range(d): falling.append(falling[-1]*(j-h))
    tail=[1]*(d+1)
    for h in range(d-1,-1,-1): tail[h]=tail[h+1]*(n-h)
    return sum(c*f*t for c,f,t in zip(a,falling,tail))

if __name__=='__main__':
    for u in range(1,13):
        n=1<<(24*u*u-12); a=poly(u)
        j=nearest_root_index(n,3*u)
        assert len(a)-1==6*u+18
        b=bernstein_numerator(a,n,j)
        assert b<0, u
        print(f'u={u}: degree {len(a)-1}, log2(n)={n.bit_length()-1}, negative exact Bernstein numerator')
