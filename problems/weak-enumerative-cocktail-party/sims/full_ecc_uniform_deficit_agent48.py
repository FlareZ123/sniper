from math import factorial as f, comb, prod
from fractions import Fraction as Q

def fall(n,s):
    assert n>=0 and s>=0
    return prod(range(n-s+1,n+1)) if n>=s else 0

def ceilq(x):return (x.numerator+x.denominator-1)//x.denominator

def perm(r,h,min_degree):
    n=2*r+h
    return Q(r**(2*r+h)*f(n)*h**h,n**n*f(h)*(r-min_degree)**h)

D={2:2,3:18,4:ceilq(min(perm(4,h,2) for h in range(9)))}
for r in (5,6,7):
    D[r]=ceilq(min(perm(r,h,1) for h in range(2*r*r-2*r+1)))
assert D=={2:2,3:18,4:123,5:1640,6:49184,7:2083831},D
assert D[6]>=6**6 and D[7]>=7**7
exceptions={(2,3):10,(2,4):24}
for r in range(2,6):
    for d in range(r,8*r):
        avg=ceilq(Q(D[r]*d**r,r**r))
        greedy=prod(max(0,min((a-i+1)*(d-r-a+i+1) for a in range(r,(r+d)//2+1))) for i in range(1,r+1))
        assert max(avg,greedy,exceptions.get((r,d),0))>=fall(d,r),(r,d,avg,greedy)
print('98 finite residual matching bound cases PASS',D)

# Exact independent diagnostic for coefficient transfer (not needed for infinite proof).
n=0
for m in range(1,21):
    for a in range(21):
        k=m+a
        for d in range(k+1):
            P=sum(comb(m,j)*f(k)//f(a-j) for j in range(min(m,a)+1))
            lo=0
            for j in range(m+1):
                x=a+j;r=max(0,j-a)
                if x<d or j>a+d:continue
                if j<=a:
                    S=prod((x-2*t)*(x-2*t-1)+d for t in range(j))
                else:
                    S=fall(d,r)*prod((x-2*t)*(x-2*t-1)+d for t in range(a))
                T=Q(f(k-d)*S,f(x-d))
                H=sum(Q(f(k-d)*comb(d,l)*fall(x-l,d-l)*fall(j,l),f(a-j+l)) for l in range(max(0,j-a),min(d,j)+1))
                assert T>=H,(m,a,d,j,T,H)
                lo+=comb(m,j)*T
            assert lo>=P,(m,a,d,lo,P)
            n+=1
print(f'{n} uniform-deficit coefficient certificates PASS')
