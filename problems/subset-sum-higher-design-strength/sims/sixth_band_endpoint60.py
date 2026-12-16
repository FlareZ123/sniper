from math import gcd
from functools import reduce
from collections import Counter
from sixth_band_mass60 import prime_factors, data

def endpoint_constants(D,P,s,J,t0,n):
    z0=z1=0
    for v in range(n):
        u=(t0+v*P)%D
        a=((J-u)*pow(2,-1,D)-1)%D+1
        b=(J-u-1)%D+1
        M=(s-u)%D
        z0+=D-a-(M+D-a)%D
        z1+=D-b-(u+D-b)%D
    C=sum((2*d*P+t0+v*P-J)%D==0 for d in range(1,n) for v in range(n-d))
    return z0-D*C,z1-D*C

def raw(p,k,D,J,T,X,l):
    out=0
    for i in range(1,k+1):
        if i%p==0:continue
        j0=(T-i*X)%p
        j=j0+p*((J-l*i-j0)*pow(p,-1,D)%D)
        out+=max(0,(k-i-j)//(p*D)+1)
    return out

def profiles(D):
    for P in range(1,D):
        if gcd(P,D)!=1:continue
        for L in (6,7):
            for s in (range(D) if L==6 else [(7*P)%D]):
                if D%3==0 and s%3!=2:continue
                for J in range(D):
                    if D%3==0 and J%3!=1:continue
                    d=[data(D,P,s,J,L,l) for l in range(2,D)]
                    a,b=d[0];vals=[];ds={}
                    for x,y in d:
                        if x in ds:vals.append(y-ds[x])
                        ds[x]=y
                    if not any(vals) and len(ds)>1:
                        a1,b1=next((x,y) for x,y in d if x!=a)
                        den=a1-a;num=b-b1
                        vals += [(x-a)*num+(y-b)*den for x,y in d]
                        vals += [D*D*num*(num+den)+2*D*(a-L)*num*den+2*D*b*den*den-P*L*(L+1)*den*den]
                    g=reduce(gcd,vals,0)
                    if g==0:yield P,s,J,L,d
                    else:
                        assert all(p<7 or p<=max(prime_factors(D)) or p%D!=P for p in prime_factors(g))

def feasible(p,D,s,L,t0,n,A,B,z0,z1):
    su=n*(n-1)//2
    nk=D*(A+B)*p-z0-z1
    nt=(D*B-su)*p-z1
    if nk%n or nt%n:return None
    k=nk//n;T=nt//n
    if not(6*p<k<=7*p and 0<=T<p and k//p==L and k%D==s and T%D==t0 and (k-T)//p+1==n):return None
    return k,T

def solve(D):
    counts=Counter();finite=set()
    M=max(Counter((2*a+c)%D for a in range(7) for c in range(7-a)).values())
    for P,s,J,L,d in profiles(D):
        counts['mass_profiles']+=1
        a,b=d[0]
        for t0 in range(D):
            for n in range(6,9):
                if L==7 and n==6:continue
                z0,z1=endpoint_constants(D,P,s,J,t0,n)
                den=n*D;num=-z0-z1-n*s
                vals=[(x-a)*num+(y-b)*den for x,y in d]
                vals += [D*D*num*(num+den)+2*D*(a-L)*num*den+2*D*b*den*den-P*L*(L+1)*den*den]
                g=reduce(gcd,vals,0)
                for A in range(M):
                    for B in range(M):
                        if (D*(A+B)*P-z0-z1-n*s)%D:continue
                        if ((D*B-n*(n-1)//2)*P-z1-n*t0)%D:continue
                        counts['endpoint_profiles']+=1
                        assert g!=0, (D,P,s,J,L,t0,n,A,B)
                        for p in prime_factors(g):
                            if p<7 or p<=max(prime_factors(D)) or p%D!=P:continue
                            counts['prime_candidates']+=1
                            kt=feasible(p,D,s,L,t0,n,A,B,z0,z1)
                            if kt is None:continue
                            k,T=kt
                            counts['feasible']+=1
                            finite.add((p,k,J,T))
                            assert raw(p,k,D,J,T,0,2)==A*p and raw(p,k,D,J,T,1,2)==B*p
                            v=raw(p,k,D,J,T,2,2)
                            assert v%p!=0
                            print('terminal witness',D,p,k,J,T,v)
    return counts,finite

if __name__=='__main__':
    expected=[(5,45,22320,4),(7,192,59808,0),(9,5,2016,0),
              (11,38,18128,0),(13,43,24128,0),(17,55,40256,0),
              (19,61,49856,0),(23,73,72128,0),(29,91,113216,0),
              (31,97,128960,0)]
    for D,a,b,c in expected:
        counts,finite=solve(D)
        print(D,dict(counts))
        assert (counts['mass_profiles'],counts['endpoint_profiles'],counts['feasible'])==(a,b,c)
        if D==5:
            assert finite=={(11,76,2,9),(11,76,3,9),(11,76,4,1),(7,46,0,2)}
        else: assert not finite
    print('PASS: complete sixth-band rank obstruction')
