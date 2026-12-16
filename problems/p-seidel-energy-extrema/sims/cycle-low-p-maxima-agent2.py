"""Exact all-exponent low-p cycle maximum certificate (Python standard library)."""
from fractions import Fraction as F
from math import factorial,isqrt
D=120; C=2*D+5
poly=[1]; data={l:[] for l in range(3,C+1)}
for k in range(1,D+1):
    p=[0]*(len(poly)+4)
    for i,c in enumerate(poly):
        for j,d in enumerate([-4,-4,16,-4,-4]):p[i+j]+=c*d
    poly=p
    for l in data:data[l].append(l*sum(poly[2*k%l::l]))
# data[l][k-1] = 25^k * sum of Z^k on C_l.
refs={0:[],1:[6],2:[6,6],3:[8],4:[4]}
def reference(n):
    if n==6:return [6]
    r=refs[n%5]; assert n>=sum(r)
    return r+[5]*((n-sum(r))//5)
def diff(src,ref):
    assert sum(src)==sum(ref)
    return [F(sum(data[i][k-1] for i in src)-sum(data[i][k-1] for i in ref),25**k) for k in range(2,D+1)]
def bound(ds,n,a=F(0),b=F(1)):
    lo=hi=F(1,2);v=F(0)
    for k,d in enumerate(ds,2):
        v+=d*(lo if d>=0 else hi)
        lo*=(k-b)/(k+1);hi*=(k-a)/(k+1)
    return v-n*F(24,25)**(D+1)*hi/F(1,25)
mins=[]
for l in range(10,C+1):
    val=bound(diff([l],reference(l)),l)
    assert val>0,(l,val)
    mins.append((val,l))
print('single comparisons',len(mins),'minimum',float(min(mins)[0]),'at',min(mins)[1])
# Beyond 2D the moments are multiples of the constant Laurent coefficient.
# Increasing l by 5 adds one reference C5; all moment differences increase.
slopes=[F(5*(data[C][k-1]//C)-data[5][k-1],25**k) for k in range(2,D+1)]
assert all(x>=0 for x in slopes)
inc=bound(slopes,5);assert inc>0
print('tail increment',float(inc))
ls=[3,4,6,7,8,9];pairs=[(a,b) for i,a in enumerate(ls) for b in ls[i:] if (a,b) not in [(3,4),(6,6)]]+[(3,5),(5,7)]
vals=[]
for a,b in pairs:
    n=a+b; ds=diff([a,b],reference(n))
    if (a,b)==(5,7):
        val=min(bound(ds,n,F(j,20),F(j+1,20)) for j in range(20))
    else:val=bound(ds,n)
    assert val>0,(a,b,val)
    vals.append((val,a,b))
print('pair comparisons',len(vals),'minimum',float(min(vals)[0]),'at',min(vals)[1:])
v=bound(diff([6]*3,[5,5,8]),18);assert v>0
print('triple comparison',float(v))
# Endpoint signs for the C9 vs C4+C5 crossing.
P=10**15;PL=F(3141592653589793,P);PH=PL+F(1,P)
def atan_bounds(q,n):
    s=sum((F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),F(0));t=s+F((-1)**n,(2*n+1)*q**(2*n+1))
    return min(s,t),max(s,t)
a,b=atan_bounds(5,20); c,e=atan_bounds(239,10)
assert PL<16*a-4*e and 16*b-4*c<PH
ERR=F(1,P)+F(4**34,factorial(34))
abslo=[];abshi=[]
for j in range(1,5):
    x=2*j*PL/9;term=F(1);s=term
    for k in range(1,17):term=-term*x*x/((2*k-1)*2*k);s+=term
    lo,hi=1+4*(s-ERR),1+4*(s+ERR)
    l=max(F(0),lo,-hi);u=max(abs(lo),abs(hi))
    abslo.append(l);abshi.append(u)
assert 9<abslo[0]**2 and abshi[0]**2<17
assert 1<abslo[1]**2 and abshi[1]**2<5
# j=3 gives exact -1, use exact value.
assert 5<abslo[3]**2 and abshi[3]**2<9
# F9(1)>F4(1)+F5(1)=15+4 sqrt(5).
upper_sqrt5=F(isqrt(5*10**24)+1,10**12)
assert 7+2*(abslo[0]+abslo[1]+abslo[3])>15+4*upper_sqrt5
s,t=2,-1
for n in range(2,10):s,t=t,-t-4*s
assert 2**10-t==1805<1875
print('C9 crossing signs and ordered squared spectrum verified')
