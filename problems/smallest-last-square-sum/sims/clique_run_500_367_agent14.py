"""Exact rational certificate for the 500/367 smallest-last bound.
No external dependencies. See clique-run-500-367-agent14.md for reductions.
"""
from fractions import Fraction as Q
from functools import lru_cache as cache
from math import floor
from collections import Counter

c=Q(367,500)
Fbreak=[Q(1),Q(9,8),Q(7,6),Q(5,4),Q(4,3),Q(3,2),Q(5,3),Q(7,4),Q(151,84),Q(15,8),Q(2)]
Rbreak=Fbreak[:-1]+[Q(i,4) for i in range(8,145)]
# Integer slope targets, scaled by 100000. Exact convex construction below.
Fint=[232788, 256199, 271806, 283770, 295780, 296441, 296441, 296441, 377532, 377532]
Aint=[26558, 48848, 0, 36387, 0, 6569, 0, 75787, 0, 68474, 0, 0, 3590, 0, 0, 75756]
Rint=[39018, 62429, 78037, 90000, 5534, 0, 0, 0, 0, 0, 25740, 20982, 40000, 0, 14090, 21806, 40000, 10325, 2442, 40000, 31321, 27868, 31152, 0, 0, 20570, 0, 5763, 40000, 15216, 40000, 15969, 15969, 0, 1795, 40000, 19138, 0, 0, 32469, 3895, 28139, 40000, 14369, 0, 0, 0, 0, 0, 0, 0, 0, 0, 23185, 23185, 0, 0, 0, 0, 25549, 0, 0, 0, 0, 0, 0, 0, 22222, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18182, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000, 0, 40000]

def integral(x,breaks,slopes):
    return sum(s*max(Q(0),min(x,r)-l) for l,r,s in zip(breaks,breaks[1:],slopes))
Fs=[Q(t,100000) for t in Fint]
shift=3-integral(Q(2),Fbreak,Fs)
Fs=[s+shift for s in Fs]
Al=[Q(t,100000) for t in Aint]
def alpha(j):return Al[j-4] if 4<=j<4+len(Al) else Q(0)
@cache(None)
def fp(x):
    x=Q(x)
    if x<2:return next(s for s,r in zip(Fs,Fbreak[1:]) if x<r)
    j=floor(2*x);t=x-Q(j,2)
    return j+alpha(j)/2 if t<Q(1,4) else j+1-alpha(j)/2
Rs=[];last=Q(1)
for i,t in enumerate(Rbreak[:-1]):
    p=fp(t);r=Q(Rint[i],100000) if i<len(Rint) else Q(0)
    assert 0<=r<=(Q(9,10) if t<2 else Q(2,5))
    g=max(last,p-r);assert g<=p
    Rs.append(p-g);last=g
@cache(None)
def f(x):
    x=Q(x)
    if x<=1:return x
    if x<2:return 1+integral(x,Fbreak,Fs)
    j=floor(2*x);t=x-Q(j,2);a=alpha(j)
    if t<=Q(1,4):return Q(j*j,4)+t*(j+a/2)
    return Q(j*j,4)+Q(j,4)+(j+1)*(t-Q(1,4))+(Q(1,2)-t)*a/2
@cache(None)
def R(x):return integral(x,Rbreak,Rs)
@cache(None)
def slope(x):
    x=Q(x)
    if x>=Rbreak[-1]:return fp(x)
    return fp(x)-Rs[next(i for i,r in enumerate(Rbreak[1:]) if x<r)]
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

@cache(None)
def charge(d,n,delta):
    # All initial loads are >=x=d/2; delta is internal minimum degree.
    # For every price label, store price, support intercept, retained reserve,
    # and nearest-integer choices (two suffice on the low pieces).
    from math import lcm
    x=Q(d,2);labels=[]
    if x<2:
        for i,p in enumerate(Fs):
            if Fbreak[i+1]>x:
                l=Fbreak[i];labels.append((p,f(l)-p*l,R(max(l,x))-R(x),(1,2)))
    jmax=2*max((d+1)//2,delta,2)
    for j in range(max(4,d),jmax+1):
        for l in (Q(j,2),Q(j,2)+Q(1,4)):
            if j==jmax and l>Q(j,2):continue
            p=fp(l);labels.append((p,f(l)-p*l,R(max(l,x))-R(x),((j+1)//2,)))
    P=[p for p,_,_,_ in labels]
    assert P==sorted(P)
    V=[[min(Q(max(i,b)**2)-inter-p*max(i,b)+reserve for b in bs)
        for p,inter,reserve,bs in labels] for i in range(delta+1)]
    assert min(min(row) for row in V)>=0
    scale=lcm(*(q.denominator for q in P),*(q.denominator for row in V for q in row))
    P=[int(p*scale) for p in P];V=[[int(q*scale) for q in row] for row in V]
    if n==delta+1:
        # Adjacent price exchanges sort nonincreasingly at no greater cost.
        dp=[0]*len(P)
        for row in reversed(V):
            vals=[a+b for a,b in zip(row,dp)]
            dp=[];best=vals[0]
            for v in vals:best=min(best,v);dp.append(best)
        return Q(dp[-1],scale)
    # Every rank i has at least max(0,i-(n-1-delta)) earlier neighbors.
    # Keep delta edges incident to the last vertex and drop all others.
    base=[min(row) for row in V[:-1]]
    baseline=(n-delta)*base[0]+sum(base[1:]);best=None
    for p,last in zip(P,V[-1]):
        gain=[min(v+max(0,p-q) for v,q in zip(row,P))-b for row,b in zip(V[:-1],base)]
        t=baseline+last+sum(sorted([gain[0]]*(n-delta)+gain[1:])[:delta])
        best=t if best is None else min(best,t)
    return Q(best,scale)
def terminal(d,n,D):
    debit=c*D-n*f(Q(d,2))
    ge(charge(d,n,d)-debit,f'terminal {d} {n} {D}')
@cache(None)
def U(n,m,low,d):
    bad=-10**9
    if n==0:return 0 if m==0 else bad
    if not 0<=m<=min(n*(n-1)//2,n*d//2):return bad
    lo=max(low,m-min((n-1)*(n-2)//2,(n-1)*d//2),0)
    hi=min(d,n-1,2*m//n)
    return max((j*j+U(n-1,m-j,max(0,j-1),d) for j in range(lo,hi+1)),default=bad)
@cache(None)
def rooted_U(n,m,l,d,b):
    bad=-10**9
    if n==0:return 0 if m==b==0 else bad
    if not b<=m<=n*(n-1)//2+b or not 0<=2*m-b<=n*d:return bad
    hi=min(d,n-1+b,(2*m-b)//n)
    return max((j*j+rooted_U(n-1,m-j,max(0,j-1),d,b-t)
                for j in range(l,hi+1) for t in range(b+1) if t<=j and j-t<=n-1),default=bad)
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
    assert 2<=Fs[0] and Fs==sorted(Fs) and Fs[-1]<=fp(Q(2))
    assert all(0<=a<=1 for a in Al)
    assert all(0<=s<=(Q(9,10) if t<2 else Q(2,5)) for t,s in zip(Rbreak,Rs))
    assert all(slope(r)>=slope(l) for l,r in zip(Rbreak,Rbreak[1:]))
    ge(1+slope(Q(1))-4*c,'base degree2')
    for n in range(3,6):terminal(2,n,n+2)
    special={(3,2,4),(4,2,6),(4,2,7),(5,2,8),(5,2,10),(5,3,5),(6,3,6)}
    stops=0
    for d in range(3,61):
        for k in range(1,d+1):
            a=d-k+1;x=Q(d,2);q=k*a;m=Q(q,2);S=sum(j*j for j in range(a,d+1));loss=0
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
                        if (d,k,z,r)==(5,2,9,7):continue
                        if (d,k,z) in [(4,2,4),(5,2,5),(5,2,6),(5,2,7),(7,4,5),(9,5,6)] and mu==Q(a,2):continue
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
                if (d,k)==(4,2):
                    T=6*f(x)+sec(x,child_min(d,a,2));debit=c*(S+14)-T
                    ge(charge(4,4,3)-debit,'block d4 K4')
                if (d,k)==(5,2):
                    T=11*f(x)+Q(1,2)*sec(x,child_min(d,a,1))
                    assert U(9,19,4,6)==53 and rooted_U(9,19,4,5,1)==53
                    ge(T-c*(S+53),'block z9 r7')
                    T=7*f(x)+Q(3,2)*sec(x,child_min(d,a,3));debit=c*(S+30)-T
                    ge(charge(5,5,4)-debit,'block d5 K5')
                    T=9*f(x)+Q(1,2)*sec(x,child_min(d,a,1))
                    ge(T-c*(S+U(7,14,4,4)),'block seven')
                    T=8*f(x)+sec(x,child_min(d,a,2));debit=c*(S+34)-T
                    ge(charge(5,8,3)-debit,'block six')
                if (d,k)==(5,3):
                    T=7*f(x)+Q(1,2)*sec(x,child_min(d,a,1));debit=c*(S+14)-T
                    ge(charge(5,7,4)-debit,'block d5 K4')
                if (d,k)==(7,4):
                    T=9*f(x)+Q(1,2)*sec(x,child_min(d,a,1));debit=c*(S+30)-T
                    ge(charge(7,9,6)-debit,'block d7 K5')
                if (d,k)==(9,5):
                    T=11*f(x)+Q(1,2)*sec(x,child_min(d,a,1));debit=c*(S+55)-T
                    ge(charge(9,11,8)-debit,'block d9 K6')
            else:
                yy=[x-Q(1,4)]
                for z in range(1,2*q+1):
                    M=mass(d,a,q,z)
                    if d%2==0 and k==a+1 and z==a+1 and Q(M,z)==Q(a,2):M+=1
                    yy.append(Q(M,z))
                ge(k*f(x)+m*sec(x,min(yy))-loss-c*S,tag)
    for d in range(3,41):terminal(d,d+1,d*(d+1)*(2*d+1)//6)
    for a in range(2,21):terminal(2*a,2*(a+1),sum(j*j for j in range(1,2*a+1))+a*a)
    assert Q(3,4)-c==Q(2,125)
    assert Q(2,125)*13**2-Q(13,5)>0
    assert Q(2,125)*(13+Q(1,6))-Q(1,8)>0
    assert Q(2,125)*49**2/3-Q(49,8)-Q(12,5)-Q(3,2*49)>0
    assert Q(2,125)*62*123/6-Q(58,8)-Q(1,5)-Q(1,2*59)>0
    print('PASS',dict(counts),'total',sum(counts.values()),'regular stops',stops,'min slack',min(minslack.values()))
if __name__=='__main__':main()
