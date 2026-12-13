from math import gcd
from collections import Counter
from functools import reduce

def prime_factors(x):
    x=abs(x); f=[];d=2
    while d*d<=x:
        if x%d==0:
            f.append(d)
            while x%d==0:x//=d
        d+=1
    if x>1:f.append(x)
    return f

def data(D,P,s,J,L,l):
    n0=n2=0
    for a in range(1,D+1):
        c=(J-l*a)%D
        n0+=a+c<=s
        n2+=a+c>s+D
    C=sum((s-d*P-(J-l*d*P)%D)//D+1 for d in range(1,L+1))
    return n0-n2, n0-C

def examine(D):
    counts=Counter()
    maxprime=max(prime_factors(D))
    for P in range(1,D):
        if gcd(P,D)!=1:continue
        for L in (6,7):
            for s in (range(D) if L==6 else [(7*P)%D]):
                if D%3==0 and s%3!=2:continue
                for J in range(D):
                    if D%3==0 and J%3!=1:continue
                    d=[data(D,P,s,J,L,l) for l in range(2,D)]
                    a,b=d[0]; vals=[];ds={}
                    for x,y in d:
                        if x in ds: vals.append(y-ds[x])
                        ds[x]=y
                    if not any(vals) and len(ds)>1:
                        a1,b1=next((x,y) for x,y in d if x!=a)
                        den=a1-a;num=b-b1
                        vals += [(x-a)*num+(y-b)*den for x,y in d]
                        vals += [D*D*num*(num+den)+2*D*(a-L)*num*den+2*D*b*den*den-P*L*(L+1)*den*den]
                    g=reduce(gcd,vals,0)
                    if g==0:
                        counts['unbounded']+=1
                        continue
                    counts['bounded']+=1
                    for p in prime_factors(g):
                        if p>=7 and p>maxprime and p%D==P:
                            counts['prime_candidates']+=1
    return counts

if __name__ == '__main__':
    for D, expected in [(15,220),(21,630),(25,13000),(27,1539),(33,2530),(35,30240)]:
        c=examine(D)
        print(D, dict(c))
        assert c['bounded']==expected and not c['unbounded'] and not c['prime_candidates']
    print('PASS: all six composite orders excluded for unbounded p')
