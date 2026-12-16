"""Exact checks for low-x affine Hankel bands; no third-party packages."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import comb, prod

def b(i,j):return comb(i,j) if 0<=j<=i else 0

def check_formula():
    N=12; cnt=0
    for c in (Q(0),Q(1,3),Q(1,2),Q(1)):
        h=lambda i: (i+c)/(1+c) if i>=1 else Q(0)
        for i in range(N):
            for j in range(N):
                d=b(i+1,j+1)*h(j+1)-(b(i,j)*h(i) if i else 0)
                e=((1-c)*b(i,j)+c*b(i+1,j+1)+c*int(i==j==0))/(1+c)
                assert d==e,(c,i,j,d,e)
                cnt+=1
    return cnt

def check_hankel():
    cnt=0; N=15; maxr=4
    for c in (Q(0),Q(1,2),Q(1)):
        F=[{(0,0):Q(1)}]
        for n in range(N):
            g={}
            for (i,u),w in F[-1].items():
                for p in range(i+1):
                    for h in range(i-p+1):
                        j=i+1-p-h
                        q=(j,u+h)
                        g[q]=g.get(q,0)+w*comb(i,p)*prod(k+c for k in range(i-p-h+1,i-p+1))
            F.append(g)
        # f_n=F_(n+1)/x. By homogeneity set z=1 and retain constant and linear x.
        def add(p,q,sign=1):
            for k,v in q.items():p[k]=p.get(k,0)+sign*v
            return p
        def mul(p,q):
            r={}
            for (a,x),v in p.items():
                for (b,y),w in q.items():
                    if x+y<=1:r[(a+b,x+y)]=r.get((a+b,x+y),0)+v*w
            return r
        f=[{(u,j-1):v for (j,u),v in g.items() if j in (1,2)} for g in F[1:]]
        for r in range(1,maxr+1):
            lists=list(combinations(range(6),r))
            cases=[(I,J) for l,I in enumerate(lists) for J in lists[l:] if (sum(I)*7+sum(J)*11+I[-1]+J[0])%7==0 or I==J]
            for I,J in cases:
                d={}
                for perm in permutations(range(r)):
                    p={(0,0):Q(1)}
                    for i,j in enumerate(perm):p=mul(p,f[I[i]+J[j]])
                    parity=sum(perm[i]>perm[j] for i in range(r) for j in range(i+1,r))
                    add(d,p,(-1)**parity)
                assert all(v>=0 for v in d.values()),(c,I,J,d)
                cnt+=1
    return cnt

if __name__=='__main__':
    print('commutator identities',check_formula())
    print('independent arbitrary Hankel minor checks',check_hankel())
