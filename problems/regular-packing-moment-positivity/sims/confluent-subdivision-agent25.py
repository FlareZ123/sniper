from math import factorial,prod
from fractions import Fraction as Q
from itertools import combinations,product as cart
from random import Random

def det(M):
    M=[list(r) for r in M];n=len(M);prev=1;sgn=1
    for k in range(n-1):
        if M[k][k]==0:
            i=next((i for i in range(k+1,n) if M[i][k]),None)
            if i is None:return 0
            M[k],M[i]=M[i],M[k];sgn=-sgn
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=M[i][j]*p-M[i][k]*M[k][j];assert z%prev==0
                M[i][j]=z//prev
        prev=p
    return sgn*M[-1][-1]

def coeff(k,p):
    return prod(Q(factorial(i),factorial(k-1-i)) for i in range(p))

def allowed(k,e,d):
    m=len(e)
    return (d[0]==d[-1]==0
            and all(0<=d[i]<e[i]<=k and d[i+1]<e[i] and e[i]>d[i]+d[i+1] for i in range(m))
            and all(e[i]+e[i+1]-d[i+1]>k for i in range(m-1))
            and all(e[i]==k or d[i]==d[i+1]==0 for i in range(m)))

def check(k,e,d,x,y):
    m=len(e);r=[e[i]-d[i] for i in range(m)];s=[e[i]-d[i+1] for i in range(m)]
    assert sum(r)==sum(s)
    scale=factorial(k-1)
    M=[[((-1)**a)*(yj-xi)**(k-1-a-b)*(scale//factorial(k-1-a-b))
        if yj>xi and a+b<k else 0
        for yj,sj in zip(y,s) for b in range(sj)]
        for xi,ri in zip(x,r) for a in range(ri)]
    z=Q(det(M),scale**sum(r))
    good=all(x[i]<y[i] for i in range(m)) and all(y[i]<x[i+1] for i in range(m-1))
    target=0
    if good:
        target=prod(coeff(k,p)*(y[i]-x[i])**(p*(k-p)) for i,p in enumerate(e))
        target*=prod(coeff(k,p)*(x[i]-y[i-1])**(p*(k-p)) for i,p in enumerate(d) if i not in (0,m))
    assert z==target,(k,e,d,x,y,z,target)

def main():
    rng=Random(72);total=patterns=0
    for k in range(2,7):
        for m in (2,3):
            ed=[(e,(0,)+d+(0,)) for e in cart(range(1,k+1),repeat=m)
                for d in cart(range(k),repeat=m-1) if allowed(k,e,(0,)+d+(0,))]
            if len(ed)>50:ed=rng.sample(ed,50)
            for e,d in ed:
                patterns+=1
                z=sorted(rng.sample(range(1,40),2*m))
                for inds in combinations(range(2*m),m):
                    x=[z[i] for i in inds];y=[z[i] for i in range(2*m) if i not in inds]
                    check(k,e,d,x,y);total+=1
    print('patterns',patterns,'exact determinants',total)

if __name__=='__main__':main()
