from fractions import Fraction as F

def N(p,d):
    a=p*(p-1)**3; b=p*(p-1)*(p-2)**3
    return [p**3,a,a+b,a+3*b+p*(p-1)*(p-2)*(p-3)**3][d]
def M(p,d):return F(N(p,d),p**d)
def T6(q,d):return F((q-1)**3,q**6)*M(q-1,d)*F(q,q-1)**(3*d)
def H6(q,d):
    if q==4:
        return F(16**6,5**6*3**3)*F(45*10000,64*10052)**(3*d)/M(3,d)
    return F(q**12,(q-1)**3*(q+1)**3)*F(q-1,q)**(6*d)/(M(q-1,d)*M(q+1,d))
def add(a,b):return [sum(c) for c in zip(a+[0]*max(0,len(b)-len(a)),b+[0]*max(0,len(a)-len(b)))]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
def powp(a,n):
    b=[1]
    for _ in range(n):b=mul(a,b)
    return b
def prod(*args):
    b=[1]
    for a in args:b=mul(b,a)
    return b
def polyN(d):
    p=[3,1];a=prod(p,powp([2,1],3));b=prod(p,[2,1],powp([1,1],3))
    return [powp(p,3),a,add(a,b),add(add(a,[3*x for x in b]),prod(p,[2,1],[1,1],powp([0,1],3)))][d]
for d in range(4):
    diff=add(powp([3,1],4*d+3),[-x for x in prod(powp([4,1],3*d),polyN(d))])
    assert all(x>=0 for x in diff);print('moment',d,diff)
for q,t,h,n in [(4,F(718,1000),F(1004,1000),11),(5,F(765,1000),F(1011,1000),14),(6,F(807,1000),F(1016,1000),17)]:
    for d in [2,3]:
        assert T6(q,d)<=t**6 and H6(q,d)>=h**6,(q,d,float(T6(q,d))**(1/6),float(H6(q,d))**(1/6))
    assert 1-q*t**n>0
    z=F(q+1,q)*(1-q*t**n)**2*h**n
    assert z>=1;print('threshold',q,n,float(z))
print('PASS')
