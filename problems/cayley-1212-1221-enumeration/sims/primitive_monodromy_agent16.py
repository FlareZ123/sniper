from collections import Counter
from fractions import Fraction
from math import comb, factorial

# Literal test independent of endpoint transfers.
def avoids(w,p):
    if p=='1221':
        for a in range(1,max(w,default=0)+1):
            inds=[i for i,x in enumerate(w) if x==a]
            if len(inds)>1:
                c=Counter(w[inds[0]+1:inds[-1]])
                if any(b>a and n>=2 for b,n in c.items()):return False
        return True
    for i,a in enumerate(w):
        for j in range(i+1,len(w)):
            b=w[j]
            if a<b:
                for h in range(j+1,len(w)):
                    if w[h]==a and b in w[h+1:]:return False
    return True

def cores(nmax,p):
    N=Counter({(0,0,0):1})
    for r in range(1,nmax//2+1):
        for l in range(2*r,nmax+1):
            def rec(w,c):
                rem=l-len(w)
                if sum(max(0,2-v) for v in c)>rem:return
                if not rem:
                    if avoids(w,p):N[l,r,sum(a==b for a,b in zip(w,w[1:]))]+=1
                    return
                for b in range(r):
                    c[b]+=1;w.append(b+1);rec(w,c);w.pop();c[b]-=1
            rec([],[0]*r)
    return N

def literal(n,p):
    out=Counter()
    if not n:return Counter({0:1})
    for k in range(1,n+1):
        def rec(w,seen):
            if k-len(seen)>n-len(w):return
            if len(w)==n:
                if avoids(w,p):out[n-k]+=1
                return
            for b in range(1,k+1):
                if w and w[-1]==b:continue
                rec(w+[b],seen|{b})
        rec([],set())
    return out

def core_transform(n,N):
    out=Counter()
    for (l,r,a),count in N.items():
        s=n-l
        if s<a:continue
        out[l-r]+=count*comb(r+s,r)*factorial(s)*comb(l+s-a,l)
    return +out

def monodromy(N,D):
    B={}
    for d in range(1,D+1):
        for m in range(d):
            c=Fraction(0)
            for (l,r,a),count in N.items():
                if l-r==d and a>=m+1:
                    c+=Fraction((-1)**(m+r)*count*comb(r+a,r+m+1),factorial(m)*factorial(d-m-1)*factorial(r))
            if c:B[d,m]=c
    return B

if __name__=='__main__':
    for p in ['1221','1212']:
        N=cores(8,p)
        for n in range(8):
            a=literal(n,p);b=core_transform(n,N)
            assert a==b,(p,n,a,b)
        print('PASS',p,'primitive singleton-gap reconstruction n<=7')
        B=monodromy(N,4)
        print('monodromy coefficients [t^d(y-1)^m]:',B)
        assert B[1,0]==-1
