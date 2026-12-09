from math import factorial as f, comb, prod
from fractions import Fraction as Q

def fall(n,s):return prod(range(n-s+1,n+1)) if n>=s else 0
def ceilq(x):return (x.numerator+x.denominator-1)//x.denominator

for h in range(2,9):
    n=8+h
    assert Q(4**(8+h)*f(n)*h**h,n**n*f(h)*2**h)>=158
assert Q(3*4**8*f(9),9**9)>158
D={2:2,3:18,4:158,5:1640}
exact={(2,1):6,(2,2):10,(3,0):10,(3,2):24,(4,0):24,(5,1):50,(5,2):60,(6,2):84}
n=0
for r in range(2,6):
    for d in range(r,8*r):
        greedy=prod(max(0,min((a-i+1)*(d-r-a+i+1) for a in range(r,(r+d)//2+1))) for i in range(1,r+1))
        for s in range(r+1):
            avg=ceilq(Q(D[r]*d**(r-s)*(d+1)**s,r**r))
            cert=max(exact.get((d,s),0),{3:10,4:24}.get(d,0)) if r==2 else 0
            assert max(avg,greedy,cert)>=fall(d,r)+s*fall(d,r-1),(r,d,s)
            n+=1
print(f'{n} finite adjacent residual inequalities PASS')

def split(a,j,d,s):
    x=a+j
    if x<d or j>a+d+1:return 0
    if j<=a:return prod((x-2*t)*(x-2*t-1)+d+int(t>=j-s) for t in range(j))
    r=j-a
    return (fall(d,r)+min(s,r)*fall(d,r-1))*prod((x-2*t)*(x-2*t-1)+d+int(t>=a-max(0,s-r)) for t in range(a))

def bound(m,a,d,h,j):
    K=m+a-d
    if K<m-j or j>a+d+1:return 0
    return sum(comb(h,s)*comb(m-h,j-s)*fall(K,m-j)*(K-h+s)*split(a,j,d,s)//K for s in range(max(0,j-m+h),min(h,j)+1))

n=0
for m in range(1,17):
    for a in range(17):
        k=m+a
        P=sum(comb(m,j)*f(k)//f(a-j) for j in range(min(m,a)+1))
        for d in range(k):
            vals=[0]*(m+1)
            for j in range(m+1):
                fs=[split(a,j,d,s) for s in range(j+1)]
                assert all(fs[s+1]>=fs[s] for s in range(j))
                assert all(2*fs[s+1]>=fs[s]+fs[s+2] for s in range(j-1))
                lo=[bound(m,a,d,h,j) for h in range(m+1)]
                assert all(m*lo[h]>=(m-h)*lo[0]+h*lo[-1] for h in range(m+1))
                for h,v in enumerate(lo):vals[h]+=v
            assert min(vals)>=P,(m,a,d,vals,P)
            n+=m+1
print(f'{n} adjacent profile diagnostics PASS')
