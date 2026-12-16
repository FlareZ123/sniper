from math import gcd
from sixth_band_mass60 import prime_factors

def count_interval(lo,hi,rem,D,p):
    if lo>hi:return 0
    v=(hi-rem)//D-(lo-1-rem)//D
    v-=sum((d*p-rem)%D==0 for d in range((lo+p-1)//p,hi//p+1))
    return v

def endpoint(p,D,J,l):
    k=7*p-1;T=(p-1)//2
    return sum(count_interval(1,k-T-a*p,((J-T-a*p)*pow(l,-1,D))%D,D,p) for a in range(7))

def diagonal(p,D,J,l):
    k=7*p-1;T=(p-1)//2
    out=0
    if l==2:
        for a in range(14):
            u=T+a*p
            if (u-J)%D:continue
            lo=max(1,u-k);hi=u//2
            out+=count_interval(lo,hi,0,1,p)
    else:
        assert l==-1
        for a in range(-7,7):
            u=T+a*p
            if (u-J)%D:continue
            lo=max(1,-u);hi=(k-u)//2
            out+=count_interval(lo,hi,0,1,p)
    return out

def diff(p,D,J,l):
    return diagonal(p,D,J,l)-endpoint(p,D,J,l)

def raw(p,D,J,l,X):
    k=7*p-1;T=(p-1)//2
    out=0
    for i in range(1,k+1):
        if i%p==0:continue
        j0=(T-i*X)%p
        j=j0+p*((J-l*i-j0)*pow(p,-1,D)%D)
        out+=max(0,(k-i-j)//(p*D)+1)
    return out

def progression(D,P,J):
    # All floors, branches and singular indices stabilize exactly on p=4D n+P
    # for p>=17,p>D, by the interval derivation in the manuscript.
    step=4*D
    p=P+step*max(0,(max(17,D+1)-P+step-1)//step)
    pairs=[]
    for l in (2,-1):
        a=diff(p,D,J,l);b=diff(p+step,D,J,l)-a
        assert diff(p+2*step,D,J,l)==a+2*b
        assert endpoint(p,D,J,l)==raw(p,D,J,l,0)
        assert diagonal(p,D,J,l)==raw(p,D,J,l,l)
        pairs.append((a,b))
    n=None
    for a,b in pairs:
        if b==0:
            if a!=0:return None
        else:
            if (-a)%b:return None
            z=(-a)//b
            if z<0 or (n is not None and n!=z):return None
            n=z
    if n is None:return ('all',p,step,D,J,pairs)
    return ('one',p+n*step,D,J,pairs)

if __name__=='__main__':
    cnt=0;rem=[]
    for p in (11,13):
        for D in range(9,7*p,2):
            if gcd(D,15)!=1 or max(prime_factors(D))>=p:continue
            for J in range(D):
                cnt+=1
                if diff(p,D,J,2)==diff(p,D,J,-1)==0:
                    if all(raw(p,D,J,l,x)==raw(p,D,J,l,0) for l in range(2,D) for x in range(p)):
                        rem.append((p,D,J))
    print('finite',cnt,'survivors',rem)
    assert cnt==186 and not rem
    pro=0;sol=[]
    for D in [11,13,17,19]:
        for P in range(1,4*D,2):
            if gcd(P,D)!=1:continue
            for J in range(D):
                pro+=1
                v=progression(D,P,J)
                if v:sol.append(v)
    print('progressions',pro,'survivors',len(sol))
    assert pro==1760 and not sol
