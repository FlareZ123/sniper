from functools import lru_cache
from math import factorial, comb
from itertools import product

def primitive_polynomial(r,s,k):
    """Independent exact longest/penultimate counts from primitive DFA."""
    @lru_cache(None)
    def go(t, cnt, last):
        best=0; a=1; b=0
        for x in range(k):
            if x==last:continue
            v=list(cnt);u=t
            if x<t:
                v[x]+=1
                if v[x]==r:
                    u=x
                    for y in range(x+1,t+1):v[y]=s-1
                    v[x]=0
            elif x>t:
                if v[x]==0:continue
                v[x]-=1
            d,c,e=go(u,tuple(v),x);d+=1
            if d>best:
                b=(a if d==best+1 else 0)+e;best=d;a=c
            elif d==best:a+=c;b+=e
            elif d==best-1:b+=c
        return best,a,b
    return go(k-1,(0,)*k,-1)

def formula(r,s,k):
    if r==s==1:return k,1,k
    if s==1:r,s=s,r
    m=r+s-1;L=m*(k-1);h=k-1
    lead=factorial(L)//(factorial(m)**h*factorial(h))
    D=2*L+1-h
    if k==1:return (D,1,1)
    sub=lead*((m-1)*(k-2)+2)
    if k>=3:
        sub+=factorial(L-1)*comb(2*r-2,r-1)*comb(2*s-2,s-1)//(factorial(2*m-1)*factorial(m)**(k-3)*factorial(k-3))
    return D,lead,sub

if __name__=='__main__':
    cases=0
    for r,s,k in product(range(1,5),range(1,5),range(1,7)):
        a=primitive_polynomial(r,s,k);b=formula(r,s,k)
        assert a==b,(r,s,k,a,b)
        cases+=1
    print('PASS',cases,'exact leading two coefficients')
