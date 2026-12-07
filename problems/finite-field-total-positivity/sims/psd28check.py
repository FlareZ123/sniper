from itertools import product

def check(p):
    sq={x*x%p for x in range(p)}
    chi=lambda x: 0 if x%p==0 else (1 if x%p in sq else -1)
    D=[x for x in range(p) if (1-x*x)%p in sq]
    N3=sum((1-x*x-y*y-z*z+2*x*y*z)%p in sq for x,y,z in product(D,repeat=3))
    a=lambda r: -sum(chi(x*(x-1)*(x-r)) for x in range(p))
    Tplus=2*sum(a(r)**2-p for r in sq if r not in [0,1])
    u=-4-Tplus
    if p%4==1:
        num=p**3+16*p*p-24*p+25-u
    else:
        num=p**3+4*p*p+24*p+37-u
    assert num==16*N3,(p,N3,num,u)
    s=(p-1)//2
    if p%4==1:
        N0=p**3-(p-1)**3//2
        N1=p*p+(p-1)*((p*p-1)//2+p)
        N2=2*p*p+(p-3)//2*(2*p-1+(p-1)**2//2)
    else:
        N0=N1=1
        N2=len(D)
    for i,expected in enumerate([N0,N1,N2,N3]):
        d=[1]*i+[0]*(3-i)
        a0,b0,c0=d
        obs=sum((a0*b0-x*x)%p in sq and (a0*c0-y*y)%p in sq and (b0*c0-z*z)%p in sq and (a0*b0*c0-a0*z*z-b0*y*y-c0*x*x+2*x*y*z)%p in sq for x,y,z in product(range(p),repeat=3))
        assert expected==obs,(p,i,expected,obs)
    total=N0+3*s*N1+3*s*s*N2+s**3*N3
    print(p, N3, u, total)
if __name__=='__main__':
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97): check(p)
