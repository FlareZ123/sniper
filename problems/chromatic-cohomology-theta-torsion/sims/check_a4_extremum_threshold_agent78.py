from fractions import Fraction as F
from math import comb
from heapq import heappush, heappop

def parameters(n):
    s,r=divmod(n,3)
    a,b,c=[s+(i<r) for i in range(3)]
    E=a*b+b*c+a*c
    B=n*(a-1)*(b-1)*(c-1)//2
    f=F((2*n-3)*s-3*s*s,6)
    R=sum(comb(x,2)*(n-x-1) for x in (a,b,c))
    q=(n-3)*a*b*c-sum(comb(x,2)*y*z for x,y,z in
                       [(a,b,c),(b,a,c),(c,a,b)])
    assert q-R==B
    assert E*f-q==[F(0),F(2*s*s,3),F(2*s*(s+1),3)][r]
    assert F(n*(n-3),18)<=f<=F((2*n-3)**2,72)
    lo=(B*f.denominator+f.numerator-1)//f.numerator
    assert lo>n*n//4
    return s,E,B,f,lo

def weight(a,b,c):
    return (F((b+c-1)*(a-1),b)+F((a+c-1)*(b-1),a)
            +F((a+b-1)*comb(c,2),a*b))

def envelope(a,b,c,max_missing):
    groups=[(a,b,c),(a,c,b),(b,c,a)]
    def marginal(i,m):
        x,y,z=groups[i]
        return (F((y+z-1)*(x-1-m//y),y)
                +F((x+z-1)*(y-1-m//x),x)
                +F((x+y-1)*comb(z,2),x*y))
    heap=[]
    for i in range(3):
        heappush(heap,(-marginal(i,0),i,0))
    L=[F(0)]
    for _ in range(max_missing):
        if not heap or heap[0][0]>=0:
            L.append(L[-1])
            continue
        w,i,m=heappop(heap)
        L.append(L[-1]-w)
        x,y,z=groups[i]
        if m+1<x*y:
            heappush(heap,(-marginal(i,m+1),i,m+1))
    return L

def certify(n,refined=False):
    s,E,B,f,lo=parameters(n)
    hi0=E-s+1
    best=None
    checked=0
    for a in range(1,n//3+1):
        if a*(n-a)+(n-a)**2//4<lo:
            continue
        for b in range(a,(n-a)//2+1):
            c=n-a-b
            Ep=a*b+b*c+a*c
            hi=min(hi0,Ep-1)
            if hi<lo:
                continue
            R=sum(comb(x,2)*(n-x-1) for x in (a,b,c))
            if refined:
                L=envelope(a,b,c,2*(Ep-lo))
                for e in range(lo,hi+1):
                    val=e*f-R+L[2*(Ep-e)]
                    checked+=1
                    assert val<B,(n,a,b,c,e,val,B)
                    best=val if best is None else max(best,val)
            else:
                W=max(weight(a,b,c),weight(a,c,b),weight(b,c,a))
                e=hi if f>=2*W else lo
                val=e*f-R+2*(Ep-e)*W
                checked+=1
                assert val<B,(n,a,b,c,e,val,B)
                best=val if best is None else max(best,val)
    print(n,checked,"gap",None if best is None else B-best)
    return checked

if __name__=="__main__":
    total=sum(certify(n,n<65) for n in range(63,192))
    print("PASS",total,"exact scalar cases")
