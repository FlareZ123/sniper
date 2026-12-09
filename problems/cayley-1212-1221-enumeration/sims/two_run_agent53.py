"""Independent exact checks of the two-run threshold and integral formulas."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import factorial, comb

@lru_cache(None)
def skeleton(r,s,k):
    if k==0: return (1,)
    @lru_cache(None)
    def go(t,c):
        ans=[1]
        for b in range(k):
            if b==t: continue
            d=list(c); q=t
            if b<t:
                d[b]+=1
                if d[b]==r:
                    q=b
                    for a in range(b+1,t+1): d[a]=s-1
                    d[b]=0
            else:
                if d[b]==0: continue
                d[b]-=1
            sub=go(q,tuple(d))
            if len(ans)<len(sub)+1: ans += [0]*(len(sub)+1-len(ans))
            for i,v in enumerate(sub,1): ans[i]+=v
        return tuple(ans)
    return go(k-1,(0,)*k)

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def add(a,b):
    c=list(a)+[F(0)]*max(0,len(b)-len(a))
    for i,y in enumerate(b): c[i]+=y
    return c

def integral_polys(r,s,K):
    A=[F(1,factorial(i)) for i in range(r)]
    B=[F(1,factorial(i)) for i in range(s)]
    ap=[[F(1)]]; bp=[[F(1)]]
    for h in range(1,K): ap.append(mul(ap[-1],A)); bp.append(mul(bp[-1],B))
    I=[[]]
    for h in range(1,K):
        c=[F(0)]*(r+len(ap[h-1])+len(bp[h])-1)
        for i,a in enumerate(ap[h-1]):
            p=i+r-1
            for q,b in enumerate(bp[h]):
                c[p+q+1]+=a*b*F(factorial(p)*factorial(q),factorial(p+q+1)*factorial(r-1))
        while len(c)>1 and c[-1]==0: c.pop()
        I.append(c)
    G=[[F(1)]]
    for j in range(1,K):
        c=[F(0)]
        for h in range(1,j+1): c=add(c,[x*F(h,j) for x in mul(I[h],G[j-h])])
        G.append(c)
    out=[]
    for k in range(1,K+1):
        c=[F(0)]
        for j in range(k): c=add(c,mul(ap[k-1-j],G[j]))
        out.append(tuple(x*factorial(l) for l,x in enumerate(c)))
    return out

def literal(w,r,s,k):
    for a in range(k):
        p=[i for i,b in enumerate(w) if a==b]
        if len(p)<r: continue
        for b in range(a+1,k):
            if sum(x==b for x in w[p[r-1]+1:])>=s: return False
    return True

def count(b,n): return sum(x*comb(n,l) for l,x in enumerate(b) if l<=n)

def main():
    comparisons=0
    for r,s in product(range(1,5),repeat=2):
        polys=integral_polys(r,s,6)
        for k,b in enumerate(polys,1):
            a=skeleton(r,s,k)
            assert a==b,(r,s,k,a,b)
            L=(r+s-1)*(k-1)
            assert len(a)==L+1
            assert a[-1]==factorial(L)//(factorial(r+s-1)**(k-1)*factorial(k-1))
            assert a==skeleton(s,r,k)
            comparisons+=1
    words=0; cases=0
    for k in range(1,5):
        for n in range(8):
            c=Counter()
            for w in product(range(k),repeat=n):
                words+=1
                for r,s in product(range(1,4),repeat=2):
                    c[r,s]+=literal(w,r,s,k)
            for r,s in product(range(1,4),repeat=2):
                assert c[r,s]==count(skeleton(r,s,k),n),(r,s,k,n)
                cases+=1
    packed=[]
    for n in range(9):
        packed.append(sum(sum((-1)**(k-j)*comb(k,j)*(count(skeleton(2,2,j),n) if j else int(n==0)) for j in range(k+1)) for k in range(n+1)))
    assert packed==[1,1,3,13,74,520,4340,41896,458824],packed
    print('PASS',comparisons,'exact skeleton/integral/degree cases;',cases,'literal count cases over',words,'words; 1122:',packed)
if __name__=='__main__': main()
