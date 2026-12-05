from fractions import Fraction as Q
from math import isqrt, comb

# Strict, rational intervals for log/sqrt. No float arithmetic in checks.
def log_unit(x):
    assert Q(1) <= x <= 2
    z = (x-1)/(x+1)
    s = sum((2*z**(2*j+1)/Q(2*j+1) for j in range(32)),Q(0))
    e = 2*z**65/(65*(1-z*z))
    return s,s+e
L2=log_unit(Q(2))
def log_interval(x):
    n=0
    while x<1:x*=2;n-=1
    while x>2:x/=2;n+=1
    a,b=log_unit(x)
    return (a+n*(L2[0] if n>=0 else L2[1]), b+n*(L2[1] if n>=0 else L2[0]))
def add(*v):return sum(x[0] for x in v),sum(x[1] for x in v)
def mul(a,v):return (a*v[0],a*v[1]) if a>=0 else (a*v[1],a*v[0])
def H(x):return add(mul(-x,log_interval(x)),mul(x-1,log_interval(1-x)))
def sqrt_interval(x):
    b=10**24;a=isqrt(x.numerator*b*b//x.denominator)
    return Q(a,b),Q(a+1,b)
def require(v,msg):
    if not v:raise SystemExit(msg)

# root conditional counts and first moments (independent subset enumeration)
old=[([(0,5),(0,1),(1,2),(2,3),(2,4),(5,6),(6,7),(6,8)],5),
     ([(0,6),(0,1),(1,2),(1,4),(1,5),(2,3),(6,7),(7,8)],0)]
def tab(edges,root,n):
    a=[[0,0],[0,0]]
    for mask in range(1<<n):
        if any((mask>>i)&(mask>>j)&1 for i,j in edges):continue
        r=(mask>>root)&1;a[r][0]+=1;a[r][1]+=mask.bit_count()
    return a
oldtabs=[tab(e,r,9) for e,r in old]
require(oldtabs==[[[70,185],[36,124]],[[70,185],[36,120]]],"old rooted table")
newtabs=[]
for edges,root in old:
    edges=edges+[(root,9),(9,10)]+[(9,j) for j in range(11,16)]
    newtabs.append(tab(edges,10,16))
require(newtabs[0][0][0]==newtabs[1][0][0]==3462 and newtabs[0][1][0]==newtabs[1][1][0]==3392,"new counts")
require(newtabs[0][0][1]-newtabs[1][0][1]==128 and newtabs[0][1][1]-newtabs[1][1][1]==128,"new moment differences")
R=Q(6854,1731);beta=Q(128,3392)-Q(128,3462)
require(beta>0,"phase shift")
print("Root tables:",oldtabs,newtabs,"beta=",beta)

# expansion and polymer estimates
profile=[(7,Q(9,500)),(6,Q(11,200)),(5,Q(19,200)),(4,Q(3,20)),(3,Q(1,4))]
c=Q(10003,10000);alpha=Q(113,100);theta=Q(5,4);delta=Q(1,2000);d=240
eta=lambda t:c**(t+1)*(R-1)/R**t
require((1-delta)**(-d-1)<alpha,"deletion telescope")
require(Q(10000,9998)<c,"complex local ratio")
prev=None
for t,b in profile:
    sq=sqrt_interval(b/t)
    P=add(((1-b)**2+b/t,)*2,mul(2*(t-1)*b,sq))
    lp=(log_interval(P[0])[0],log_interval(P[1])[1])
    ent=add(mul(-b,log_interval(b)),mul(-(t-1)*b,log_interval((t-1)*b)),mul(-(1-t*b),log_interval(1-t*b)))
    F=add(ent,mul(Q(15,2),lp),mul(Q(15,2)*b,log_interval(t*b)))
    slope=add((Q(15,2),)*2,mul(1/b,log_interval(1-t*b)))
    require(F[1] < -b/50 and slope[0]>0,"expansion entropy")
    if prev is not None:
        tail=add(mul(1/prev,H(prev)),log_interval(eta(t)*alpha))
        require(tail[1]<-Q(1,20),"large polymer tail")
    print("profile",t,b,"PASS")
    prev=b
v=eta(7)*alpha
require(4*d*v<1 and theta*v/(1-4*d*v)<delta*Q(3,4),"small polymer deletion")
u=Q(11,10);v=eta(7)*u
require(4*d*v<1 and theta*v/(1-4*d*v)<Q(1,2500),"minority mgf")
require(log_interval(u)[0]/64-Q(1,2000)>Q(1,1200),"minority tail")
require(Q(3392,6854)>Q(49,100) and 1-theta/R>Q(2,3),"free majority occupancies")
print("Degree-33 exact constants PASS")
