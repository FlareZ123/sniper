from math import gcd
from functools import reduce
from itertools import combinations
from collections import Counter

def prime_factors(n):
    n=abs(n); out=[]; d=2
    while d*d<=n:
        if n%d==0:
            out.append(d)
            while n%d==0:n//=d
        d+=1 if d==2 else 2
    if n>1:out.append(n)
    return out

def moments(D,P,R,J,l,top=False):
    z=[(J-l*s*P)%D for s in range(1,7)]
    C=[D-zz-((6-s)*P+R-zz)%D for s,zz in enumerate(z,1)]
    A=sum((60//s)*cs for s,cs in enumerate(C,1))
    B=sum((60//s)*(2*cs-D+2*zz) for s,(cs,zz) in enumerate(zip(C,z),1))
    C0=sum((60//s)*cs*(cs-D+2*zz) for s,(cs,zz) in enumerate(zip(C,z),1))
    I=int(top and J==7*l*P%D)
    return A,B,C0,z,C,I

def second(D,dat,T,r,den,top=False):
    _,_,_,z,C,I=dat
    ans=0
    for s,(zz,cs) in enumerate(zip(z,C),1):
        w=r+cs*den;x=T-zz*den
        ans+=(3600//(s*s))*w*(6*x*x-6*(w-D*den)*x+(w-D*den)*(2*w-D*den))
    return 49*ans+21600*D*I*T*T*den if top else ans

def first(dat,T,r,den):
    A,B,C,*_=dat
    return 2*(147*r+A*den)*T-(147*r*r+B*r*den+C*den*den)

def find_gcd(D,P,R,J,top=False):
    dat=[moments(D,P,R,J,l,top) for l in range(D)]
    if top:
        lin=[(14*d[0]+120*D*d[5],7*d[2]) for d in dat]
        if not any(a for a,b in lin):
            return reduce(gcd,[b for a,b in lin],0),('top_no_coef',)
        g=0
        for den,T in lin:
            if not den:continue
            v=[a*T-b*den for a,b in lin]+[second(D,d,T,0,den,True) for d in dat]
            g=gcd(g,reduce(gcd,v,0))
        return g,('top',)
    A0,B0,C0,*_=dat[0]
    lin=[(2*(A-A0),-(B-B0),C-C0) for A,B,C,*_ in dat[1:]]
    pairs=[];g=0
    for (a,b,c),(d,e,f) in combinations(lin,2):
        den=a*e-b*d
        if not den:continue
        T=c*e-b*f;r=a*f-c*d
        v=[a0*T+b0*r-c0*den for a0,b0,c0 in lin]+[first(dat[0],T,r,den)]+[second(D,z,T,r,den) for z in dat]
        g=gcd(g,reduce(gcd,v,0))
        pairs.append((T,r,den))
        if g and all(p<73 or p%D!=P for p in prime_factors(g)):break
    if not pairs:
        for (a,b,c),(d,e,f) in combinations(lin,2):
            g=gcd(g,a*f-d*c);g=gcd(g,b*f-e*c)
        g=gcd(g,reduce(gcd,[c for a,b,c in lin if a==b==0],0))
        return g,('rank1',lin)
    return g,('rank2',len(pairs))

if __name__=='__main__':
    for D in range(3,24,2):
        cnt=Counter()
        for P in range(1,D):
            if gcd(P,D)!=1:continue
            for top in (False,True):
                for R in ([P] if top else range(D)):
                    if D%3==0 and R%3!=2:continue
                    for J in range(D):
                        if D%3==0 and J%3!=1:continue
                        g,detail=find_gcd(D,P,R,J,top)
                        cnt['top' if top else 'interior']+=1
                        assert g and all(p<73 or p%D!=P for p in prime_factors(g)),(D,P,R,J,top,g,detail)
        print(D,cnt,flush=True)
