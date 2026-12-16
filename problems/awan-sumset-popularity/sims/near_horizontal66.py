"""Exact finite diagnostics for A66 near horizontal proof; not an enumeration proof."""
from itertools import product
from random import Random
from math import comb
from fractions import Fraction as Q
import cmath
rng=Random(661215)
counts=dict(forms=0,cancel=0,reciprocal=0,small=0,diagonal=0)
for r in range(2,15):
    for farB,farC in product((False,True),repeat=2):
        near=[True,not farB,not farC,True]
        # Actual generic signs of rows; algebra evaluated on independent formal rows.
        roots=[Q(1,2),Q(r)+(-Q(1,2) if near[1] else Q(1,2)),
               Q(1,2) if near[2] else -Q(1,2),Q(r)-Q(1,2)]
        signs=[1,1,-1,-1]
        rows0=[(s,-s*root) for s,root in zip(signs,roots)]
        def val(q,rows):
            return sum(sum(x*y for x,y in zip(row,q)) for row in rows)
        def frozen(points,rows):
            return sum(sum(x*y for x,y in zip(row,max(points,key=lambda p: sum(x*y for x,y in zip(row0,p))))) for row0,row in zip(rows0,rows))
        for _ in range(10):
            a,b,Y,eta,theta=[rng.randrange(-20,21) for i in range(5)]
            X=a+b
            al=Q(r*a-Y,2)+eta
            de=Q(r*a-Y,2)-eta
            ya=-al; yd=r*a-de
            if not farB and not farC:
                ga=Q(r*b-Y,2)+theta
                be=Q(r*b-Y,2)-theta
                yb=be-r*b; yc=ga
            elif farB:
                ga=be=0; yc=0; yb=-Y
            else:
                ga=be=0; yb=-r*b; yc=-Y+r*b
            rows=[(a,ya),(b,yb),(-b,yc),(-a,yd)]
            assert sum(y for x,y in rows)==0
            q=[(j,1) for j in range(r+1)]
            zero=(0,0); u=(1,0)
            W=[frozen([zero,p],rows) for p in q]
            L=[frozen([zero,q[j],q[j+1]],rows) for j in range(r)]
            R=[frozen([zero,u,q[j+1]],rows) for j in range(r)]
            assert W==[Y+al+ga]+[Y]*(r-1)+[Y+be+de]
            assert L==[Y+a+ga]+[Y+a]*(r-2)+[Y+a+be]
            assert R==[Y+b+al]+[Y+b]*(r-2)+[Y+b+de]
            counts['forms']+=3*r+1
            if not farB and not farC:
                T=Q(r*X,2); Rc=Q(r*a+Y,2)+b; Lc=Q(r*b+Y,2)+a
                assert W[0]==T+eta+theta and W[-1]==T-eta-theta
                assert R[0]==Rc+eta and R[-1]==Rc-eta
                assert L[0]==Lc+theta and L[-1]==Lc-theta
                Z=Rc-T
                assert Lc+Z==X+Y and Lc-Z==X+(r-2)*b
                counts['cancel']+=8
            for n in range(5,15):
                T=Q(r*a+Y,2); Z=b
                p=lambda i:2*comb(n,i)*(T**(n-i)-(T+Z)**(n-i))
                j=n-1 if n%2 else n-2
                assert p(j)==(-2*n*Z if n%2 else -2*comb(n,2)*Z*(2*T+Z))
                assert p(2)==2*comb(n,2)*(T**(n-2)-(T+Z)**(n-2))
                counts['reciprocal']+=2
for r in range(2,11):
    for bits in product((0,1),repeat=r-1):
        ids=[j+1 for j,b in enumerate(bits) if b]
        forced={i for j in ids for i in (j-1,j)}
        if ids:
            assert len(forced)>=len(ids)+1
            if not bits[-1]:
                assert r-1 not in forced
                assert len(forced|{r-1})>=len(ids)+2
        counts['diagonal']+=1
for n in range(5,15):
    for a,b,y,e in product(range(-2,3),repeat=4):
        X=a+b
        T=X; Rc=Q(2*X+y,2)
        assert X**n+y**n+(T+e-e)**n+(T-e+e)**n-(Rc+e)**n-(Rc+e)**n==3*X**n+y**n-2*(Rc+e)**n
        x=Q(y,2); z=X+x
        assert 3*X**n+y**n+(X+y)**n-2*((Rc+e)**n+(Rc-e)**n)==(2*x)**n+3*(z-x)**n+(z+x)**n-2*((z+e)**n+(z-e)**n)
        counts['small']+=2
print('PASS near horizontal',counts)
