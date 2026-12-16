import itertools
from math import comb
import sympy as s
r=s.Symbol('r')
fall=lambda x,n:s.prod(x-j for j in range(n))
counts=[]
for t in range(3,8):
    w=[comb(t,i) for i in range(t//2+1)]
    caps=[1 if 2*i==t else 2 for i in range(t//2+1)]
    count=0
    for h in range(comb(t,t//2),t*(t-1)+2):
        masks=[a for a in itertools.product(*(range(c+1) for c in caps)) if sum(x*y for x,y in zip(a,w))==h]
        if not masks:continue
        count+=1
        mat=s.Matrix([[1]+list(a) for a in masks])
        p=[fall(2*r,t)]+[cap*h*fall(r,i)*fall(r,t-i) for i,cap in enumerate(caps)]
        polys=[s.expand(sum(a*b for a,b in zip(v,p))) for v in mat.nullspace()]
        g=s.Poly(s.gcd_list(polys),r,domain=s.QQ)
        assert not g.is_zero,(t,h)
        for a,k in s.factor_list(g)[1]:
            if a.degree()==1:
                root=-a.nth(0)/a.nth(1)
                assert not(root.is_integer and root>=5),(t,h,root)
            elif a.degree()==2:
                disc=s.discriminant(a.as_expr(),r)
                assert not s.sqrt(disc).is_Rational,(t,h,a)
            else:raise AssertionError((t,h,a))
        print(t,h,s.factor(g.as_expr()))
    counts.append(count)
assert counts==[5,7,8,10,5],counts
assert comb(8,4)>8*7+1
print('PASS',sum(counts),'nonempty weighted-mask cases')
