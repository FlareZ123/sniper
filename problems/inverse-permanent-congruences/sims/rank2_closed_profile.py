"""T11 closed profile; independent exact T9 comparison and witness checks."""
from rank2_exact_bit_algorithm import envelope,s,D,Q,exact_min,permanent,v2
from rank2_unique_even_boundary import formula as unique_even
from math import comb
import random


def profile(n):
    h,eps=divmod(n,2)
    M,X=envelope(h)
    if len(X)==1 and X[0]==h and eps and h%2==0:
        return unique_even(h)
    count=sum(1 for x in X if not eps or x%2)
    return n-M+int(count%2==0)


def borrow_certificate(h,eps):
    J=h.bit_length()-1; P=1<<J; m=P-1; E=h-m
    M,X=envelope(h); v=h-min(X)
    assert v>0
    t=J if E==v else v2(E-v)
    w=1<<(v.bit_length()-1); d=2*w
    a,b,c=m-d,m,2*(E+w)+eps
    assert a>=0 and a+b+c==2*h+eps
    assert all(h-x<w for x in X if h-x!=v)
    assert t>=2*v and s(E)+s(w)-s(E+w)==1
    target=J+2*v-t+eps
    assert 2*h+eps-(s(a)+s(b)+s(c))+target==2*h+eps-M+1
    # Iterate only q whose lower bound could compete; r=E-q <= J/2.
    competing=[]
    for r in range(w,min(E,J//2)+1):
        q=E-r
        low=J+2*r-v2(q)+eps if q else 2*r+eps
        assert low>=target
        if low==target:
            competing.append(r)
            k=2*(r-w)+eps
            assert k&(a+q)==k
    assert competing==[v]
    return a,b,c,target


def exact_transformed(a,b,c):
    return sum((-1)**(i+j)*comb(c,i)*comb(c-i,j)*permanent(a+i,b+j,c-i-j)
               for i in range(c+1) for j in range(c-i+1))


def main():
    count=0; borrowed=0; t9=0; exact=0
    for h in range(1,1024):
        M,X=envelope(h)
        for eps in (0,1):
            n=2*h+eps
            if min(X)<h:
                a,b,c,target=borrow_certificate(h,eps); borrowed+=1
                if h<=60:
                    p=exact_transformed(a,b,c)
                    assert p and v2(abs(p))==n-M+1
                    exact+=1
            actual,_=exact_min(n)
            assert actual==profile(n),(n,M,X,actual,profile(n))
            t9+=1
    rng=random.Random(231211)
    for _ in range(3000):
        J=rng.randint(10,2200)
        low=rng.randrange(1<<min(10,J-1))
        h=(1<<J)+low
        M,X=envelope(h)
        if min(X)==h: continue
        for eps in (0,1):
            borrow_certificate(h,eps);count+=1
    for v0 in [1,3,5,7,9,15,23,31]:
        t=2*v0+v2(v0)+2
        v=v0+(1<<t)
        if t>16: continue
        J=2*v+v2(v)+2
        h=(1<<J)+(1<<t)+v0-1
        assert len(envelope(h)[1])>=2
        for eps in (0,1): borrow_certificate(h,eps);count+=1
    print(f'PASS {t9} T9 exact orders, {borrowed} small borrow certificates, {exact} literal transformed sums, {count} large borrow certificates')
if __name__=='__main__':main()
