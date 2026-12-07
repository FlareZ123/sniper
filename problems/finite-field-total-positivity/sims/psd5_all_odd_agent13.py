from itertools import product

def prime_field_check(p):
    sq={x*x%p for x in range(p)}
    ch=lambda x: 0 if x%p==0 else (1 if x%p in sq else -1)
    t=sum(sum(ch(x*(x-1)*(x-v*v)) for x in range(p))**2-p for v in range(2,p-1))
    u=-4-t
    D=[x for x in range(p) if (1-x*x)%p in sq]
    actual=[]
    for d in range(4):
        a,b,c=([1]*d+[0]*(3-d))
        X=[x for x in range(p) if (a*b-x*x)%p in sq]
        Y=[y for y in range(p) if (a*c-y*y)%p in sq]
        Z=[z for z in range(p) if (b*c-z*z)%p in sq]
        actual.append(sum((a*b*c-a*z*z-b*y*y-c*x*x+2*x*y*z)%p in sq for x,y,z in product(X,Y,Z)))
    if p%4==1:
        predicted=[p**3-(p-1)**3//2,p**2+(p-1)*((p*p-1)//2+p),2*p*p+(p-3)//2*(2*p-1+(p-1)**2//2),(p**3+16*p*p-24*p+25-u)//16]
        assert (p**3+16*p*p-24*p+25-u)%16==0
    else:
        predicted=[1,1,(p+3)//2,(p**3+4*p*p+24*p+37-u)//16]
        assert (p**3+4*p*p+24*p+37-u)%16==0
    assert actual==predicted,(p,actual,predicted,u)
    return u,actual

def primes(n):
    return [p for p in range(3,n+1,2) if all(p%d for d in range(3,int(p**.5)+1,2))]

for p in primes(113):
    print(p,prime_field_check(p))
