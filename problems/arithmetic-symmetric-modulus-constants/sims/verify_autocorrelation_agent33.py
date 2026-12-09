from fractions import Fraction as F
from math import comb

def add(a,b):
    c=[F(0)]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return c

def scale(a,s): return [v*s for v in a]

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

T=[[F(1)],[F(0),F(1)]]
for k in range(2,5): T.append(add(mul([F(0),F(2)],T[-1]),scale(T[-2],-1)))
L=F(109461,100000);x=F(2053,2500);y=1/(4*x);a=F(1057,50000);q=F(53,1250)
P={0:F(1),1:x-L,-1:y,2:a}
assert L>q>0 and x*y==F(1,4) and a>0
Q=add([L],scale(T[2],-q));poly=mul(Q,Q)
for i,c in P.items():
    for j,d in P.items(): poly=add(poly,scale(T[abs(i-j)],-c*d))

def bernstein(poly,lo,hi):
    n=len(poly)-1
    a=[sum(poly[k]*comb(k,j)*lo**(k-j)*(hi-lo)**j for k in range(j,n+1)) for j in range(n+1)]
    return [sum(a[j]*F(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1)]

leaves=[]
def check(lo,hi,depth):
    b=bernstein(poly,lo,hi)
    if min(b)>0:
        leaves.append((lo,hi,depth,min(b)));return
    assert depth<20
    mid=(lo+hi)/2
    check(lo,mid,depth+1);check(mid,hi,depth+1)

check(F(-1),F(1),0)
print("coefficients",poly)
print("leaves",len(leaves),"max depth",max(x[2] for x in leaves),"min coefficient",min(x[3] for x in leaves))
w=[F(1,9000),F(117,10000),F(2553,10000),F(1),F(2553,10000),F(117,10000),F(1,9000)]
s=[F(71,10),F(331,100),F(1649,1000),F(1),F(1000,1649),F(100,331),F(10,71)]
def obj(w,s):
    return (sum(x*x for x in w)+sum(x*y for x,y in zip(w,w[1:])))/(sum(x*x*(h*h+1/h**2)/2 for x,h in zip(w,s))+sum(w[i]*w[i+1]*s[i+1]/s[i] for i in range(len(w)-1)))
r=obj(w,s)
assert r==F(20037664010792535578241098000000,18433487018482002274274990994029)
assert r>F(581460877800,534910607401)
print("lower squared",r,"ratio",float(r)**.5,"PASS")
