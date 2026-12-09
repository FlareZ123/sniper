"""Exact rational certificate for the 635/464 smallest-last bound.
No external dependencies. See clique-run-635-464-agent14.md for reductions.
"""
from fractions import Fraction as Q
from functools import lru_cache as cache
from math import floor
from collections import Counter

c,beta=Q(464,635),Q(83,127)
Fbreak=[Q(1),Q(7,6),Q(151,84),Q(2)]
Fs=[Q(1636,635),Q(95602,33655),Q(2442,635)]
Rs=list(map(Q,('98/635 99/254 49/254 2383/12700 2383/12700 1827/6350 343/1270 87973/266700 196/635 79/1905 0 293/2286 293/2286 2/5 2/5 2/5 0 0 0 2/5 0 2/45 0 2/5 2/5 2/5 2/5 2/5 2/5 2/5 2/5 2/5').split()))
Rbreak=[Q(i,4) for i in range(8,41)]

def integral(x,breaks,slopes):
    return sum(s*max(Q(0),min(x,r)-l) for l,r,s in zip(breaks,breaks[1:],slopes))
@cache(None)
def f(x):
    if x<=1:return x
    if x<2:return 1+integral(x,Fbreak,Fs)
    j=floor(2*x+Q(1,2));return j*x-Q(j*j,4)
@cache(None)
def R(x):return integral(x,Rbreak,Rs)
@cache(None)
def slope(x):
    if x<2:return next(s for s,r in zip(Fs,Fbreak[1:]) if x<r)
    return floor(2*x+Q(1,2))-(Rs[floor(4*x)-8] if x<10 else 0)
@cache(None)
def sec(x,y):
    assert y<=x,(x,y)
    return ((f(x)-R(x))-(f(y)-R(y)))/(x-y) if y<x else slope(x)
counts=Counter()
minslack={}
def ge(t,tag):
    assert t>=0,(tag,t)
    kind=tag.split()[0];counts[kind]+=1
    minslack[kind]=min(minslack.get(kind,t),t)

def terminal(d,n,D):
    x=Q(d,2);debit=c*D-n*f(x)
    def J(p):return R(Q(p,2)-Q(1,4))-R(x) if p>d else Q(0)
    if d==3:ge(1-debit,'terminal low')
    for p in range(max(d,5 if d==3 else d),2*d):
        M=min(1,J(p)) if p%2==0 else min(1,J(p)+Q(1,4),J(p+1))
        ge((d-Q(p,2))**2+J(p)+d*M-debit,f'terminal {d} {n} {D} {p}')
    ge((d+1)*min(1,J(2*d))-debit,f'terminal {d} {n} {D} high')
@cache(None)
def U(n,m,low,d):
    bad=-10**9
    if n==0:return 0 if m==0 else bad
    if not 0<=m<=min(n*(n-1)//2,n*d//2):return bad
    lo=max(low,m-min((n-1)*(n-2)//2,(n-1)*d//2),0)
    hi=min(d,n-1,2*m//n)
    return max((j*j+U(n-1,m-j,max(0,j-1),d) for j in range(lo,hi+1)),default=bad)
def mass(d,a,q,z):
    sd=max(a*z,d*z-q)
    return max((sd+1)//2,sd-z*(z-1)//2)
@cache(None)
def child_min(d,a,q):
    assert q>=0
    x=Q(d,2)
    if q==0:return x
    return min([x-Q(1,16)]+[Q(mass(d,a,q,z),z) for z in range(1,8*q+1)])
@cache(None)
def next_mu(d,z,r,rem):
    x=Q(d,2);v=x
    for rr in range(1,rem+1):
        zz=rr*z//r+1
        if d%2==0 and rr%2:continue
        if d%2 and (zz-rr)%2:zz+=1
        v=min(v,x-Q(rr,2*zz))
    return v

def main():
    assert 1+integral(Q(2),Fbreak,Fs)==4
    assert Q(5,2)<=Fs[0]<=Fs[1]<=Fs[2]<=4
    assert len(Rs)==32 and all(0<=s<=Q(2,5) for s in Rs)
    assert Fs[-1]<=4-Rs[0]
    for i in range(1,len(Rs)):assert Rs[i]-Rs[i-1]<=int(i%2==1)
    ge(3+beta-5*c,'base cycle')
    ge(1+Fs[0]-beta-4*c,'base degree2')
    special={(3,2,4),(4,2,6),(4,2,7),(5,2,8),(5,2,10),(5,3,5),(6,3,6)}
    stops=0
    for d in range(3,41):
        for k in range(1,d+1):
            a=d-k+1;x=Q(d,2);q=k*a;m=Q(q,2);S=sum(j*j for j in range(a,d+1));loss=beta if d==3 and a<=2 else 0
            tag=f'run {d} {k}'
            if k==1:
                ge(f(x)+m*slope(x)-loss-c*S,tag);continue
            if a==1 and d>=4:
                y=child_min(d,2,d);w=x-1;y2=child_min(d,d-2,2)
                ge(k*f(x)+w*sec(x,Q(1))+(m-w)*sec(x,y2)-c*S,tag+' leaf')
                ge(k*f(x)+m*sec(x,y)-c*S,tag);continue
            if d<=12:
                ge(k*f(x)+m*sec(x,x-Q(1,4))-loss-c*S,tag+' near')
                for z in range(1,2*q+1):
                    for r in range(1,q+1):
                        M=(d*z-r)//2
                        if (d*z-r)%2 or M<max(mass(d,a,q,z),z if a==1 else 0) or 2*r<=z:continue
                        mu=x-Q(r,2*z)
                        if d%2==0 and k==a+1 and mu==Q(a,2):continue
                        if (d,k,z) in [(5,2,6),(5,2,7),(7,4,5)] and mu==Q(a,2):continue
                        if (d,k)==(5,3) and mu==Q(3,2):
                            assert z==4;continue
                        rem=q-r
                        if rem==0:
                            n=k+z;D=S+U(z,M,a,d)
                            if D>0 and (n*(x*x if d>=4 else Q(234,100))>=Q(147,200)*D or (d,k,z) in special):
                                terminal(d,n,D);stops+=1;continue
                        y2=max(next_mu(d,z,r,rem),child_min(d,0,rem))
                        if mu==Q(a,2):y2=max(y2,child_min(d,a,q-(d-a)*z))
                        T=k*f(x)+Q(r,2)*sec(x,mu)+Q(rem,2)*sec(x,y2)
                        ge(T-loss-c*S,f'profile {d} {k} {z} {r}')
                if (d,k)==(5,2):
                    T=9*f(x)+Q(1,2)*sec(x,child_min(d,a,1))
                    ge(T-c*(S+U(7,14,4,4)),'block seven')
                    T=8*f(x)+sec(x,child_min(d,a,2));debit=c*(S+34)-T
                    ge(Q(1,4)-debit,'block six low');ge(4*(R(Q(11,4))-R(x))-debit,'block six high')
                if (d,k)==(5,3):
                    T=7*f(x)+Q(1,2)*sec(x,child_min(d,a,1));debit=c*(S+14)-T
                    ge(1-debit,'block K4 low');ge(5*(R(Q(13,4))-R(x))-debit,'block K4 high')
                if (d,k)==(7,4):
                    T=9*f(x)+Q(1,2)*sec(x,child_min(d,a,1));debit=c*(S+30)-T
                    ge(1-debit,'block K5 low');ge(7*(R(Q(21,4))-R(x))-debit,'block K5 high')
            else:
                yy=[x-Q(1,4)]
                for z in range(1,2*q+1):
                    M=mass(d,a,q,z)
                    if d%2==0 and k==a+1 and z==a+1 and Q(M,z)==Q(a,2):M+=1
                    yy.append(Q(M,z))
                ge(k*f(x)+m*sec(x,min(yy))-loss-c*S,tag)
    for d in range(3,20):terminal(d,d+1,d*(d+1)*(2*d+1)//6)
    for a in range(2,10):terminal(2*a,2*(a+1),sum(j*j for j in range(1,2*a+1))+a*a)
    assert Q(3,4)-c>Q(19,1000)
    assert Q(19,1000)*11**2-Q(11,5)>0
    assert Q(19,1000)*(11+Q(1,6))-Q(1,8)>0
    assert Q(19,1000)*31**2/3-Q(31,8)-2-Q(3,4*31)>0
    assert Q(19,1000)*42*83/6-Q(38,8)-Q(1,5)>0
    print('PASS',dict(counts),'total',sum(counts.values()),'regular stops',stops,'min slack',min(minslack.values()))
if __name__=='__main__':main()
