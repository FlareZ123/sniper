"""Exact arithmetic certificate for odd-order abelian generator-rainbow excess 5/2."""
from fractions import Fraction as F
from functools import lru_cache
from math import gcd,lcm,prod

def V(k,L):
    E=3+k
    f=F(1,2**(E-E//L))
    return f*F(3,2) if (E+1)%L==0 else f
def a(k,L): return V(k-1,L)-2*V(k,L)+V(k+1,L)
def P(k): return 14*k+(16*k*k-4*k)//3
def D(k,h5,h7,h11):
    return P(k)+(10 if h7 else 2 if h5 else 0)*(k==1)+10*h7*(k==2)+2*h11*(k==3)
@lru_cache(None)
def high(L,h5,h7,h11,zero):
    N=lcm(3,L);z=F(1,2**((L-1)*(N//L)))
    s0,s1,s2=1/(1-z),z/(1-z)**2,z*(1+z)/(1-z)**3
    assert all(a(k,L)>=0 and a(k+N,L)==z*a(k,L) for k in range(1,N+1))
    val=sum(a(k,L)*(P(k)*s0+F(38+32*k,3)*N*s1+F(16,3)*N*N*s2) for k in range(1,N+1))/4
    val+=sum(a(k,L)*(D(k,h5,h7,h11)-P(k))/4 for k in (1,2,3))
    if not zero: val-=sum(a(k,L)*D(k,h5,h7,h11)/4 for k in range(1,4 if h7 else 2))
    return val
def rank(n,order,zero,h7):
    R=max(7,(n+5*order+2*order-1)//(2*order));r=max(0,R-7)
    if not zero:r=max(r,7 if h7 else 1)
    if order==3:r=r if r%2 else r+1
    if h7:
        r=(r+6)//7*7
        if order==3 and r%2==0:r+=7
    E=(7+r)//2
    return E-E//order
def partitions(e,m=1):
    if not e:yield ()
    else:
        for i in range(m,e+1):
            for p in partitions(e-i,i):yield (i,)+p
def groups(n):
    x,types,p=n,[()],2
    while p*p<=x:
        if x%p==0:
            e=0
            while x%p==0:x//=p;e+=1
            types=[g+tuple(p**i for i in part) for g in types for part in partitions(e)]
        p+=1
    if x>1:types=[g+(x,) for g in types]
    assert all(prod(g)==n for g in types)
    return types
def counts(g):
    ex=lcm(*g);c={}
    for i in range(1,ex+1,2):
        if ex%i==0:c[i]=prod(gcd(i,j) for j in g)-sum(v for k,v in c.items() if i%k==0)
    assert sum(c.values())==prod(g)
    assert all(v%2==0 for k,v in c.items() if k>1)
    return {i:v//2 for i,v in c.items() if i>1}
def top(c,m):
    total=F(0)
    for k,v in sorted(c,key=lambda x:-x[1]):
        u=min(k,m);total+=u*v;m-=u
        if m<=0:break
    return total
def W(r,L,zero,h7):
    k=r//2;v=(V(k,L)+V(k+1,L))/2 if r%2 else V(k,L)
    if not zero and not h7 and r==1:v-=a(1,L)/2
    return v
def delta(rmin,order,L,b,zero,h7=False,odd=False):
    ans=F(0)
    for r in range(max(rmin,0 if zero else 7 if h7 else 1),b+1):
        if (h7 and r%7) or (odd and r%2==0):continue
        E=(7+r)//2
        ans=max(ans,F(1,2**(E-E//order))-W(r,L,zero,h7))
    return ans
def special(n,g,h7,zero):
    if n==63 and g==(3,3,7) and h7:
        return high(7,False,True,False,zero)+2*delta(6,3,7,28,zero,True,True)
    if n==75 and g==(3,5,5) and not h7:
        values=[]
        for x in range(0,25,2):
            y=(40-x)//2;I=lambda s:max(0,s-10,2*s-25)
            rmin=I(x)+2*I(y)-7;m5=12-x//2;odd=2*max(0,m5-6)
            v=high(15,True,False,False,zero)
            v+=(m5-odd)*delta(rmin,5,15,34,zero)+odd*delta(rmin,5,15,34,zero,odd=True)
            v+=delta(8,3,15,34,zero,odd=True)
            values.append(v)
        return max(values)
    return None
def main():
    low=F(425,524288)
    for h7 in (False,True):
        for zero in (False,True):
            assert high(7,True,h7,True,zero)+low<(F(9,8) if zero else F(1))
    assert high(7,True,False,True,True)==F(5426341,5592384)
    assert high(7,True,True,True,True)==F(24414175,22369536)
    tot=0;ordinary=0;exceptions=[]
    for n in range(7,400,4):
        for g in groups(n):
            c=counts(g);m=(n-7)//4
            for h7 in (False,True):
                if h7 and n%7:continue
                for zero in (True,False):
                    threshold=F(9,8) if zero else F(1)
                    probabilities={l:F(1,2**rank(n,l,zero,h7)) for l in c}
                    best=top([(k,probabilities[l]) for l,k in c.items()],m)
                    for L in range(5,32,2):
                        lo=top([(k,probabilities[l]) for l,k in c.items() if l<L],m)
                        best=min(best,high(L,n%5==0,h7,n%11==0,zero)+lo)
                    tot+=1
                    if best<threshold:ordinary+=1
                    else:
                        v=special(n,g,h7,zero)
                        assert v is not None and v<threshold,(n,g,h7,zero,best,v)
                        exceptions.append((n,g,h7,zero,str(v)))
    assert tot==296 and ordinary==293 and len(exceptions)==3
    print('finite cases:',tot,'ordinary:',ordinary,'special:',len(exceptions))
    for row in exceptions:print(row)
    print('large-order and all finite inequalities verified exactly')
if __name__=='__main__':main()
