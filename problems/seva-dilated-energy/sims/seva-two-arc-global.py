"""Exact certificate for the global two-arc supremum, normalized circumference 3.
No external libraries or floating-point arithmetic are used.
"""
from collections import Counter
from itertools import product
from fractions import Fraction

def forms():
    counter=Counter()
    for eps in product((0,1), repeat=4):
        k=sum(x*y for x,y in zip((1,-1,-2,2),eps))
        w=[(z*(1-x),z*(2*x-1)) for z,x in zip((1,1,2,2),eps)]
        for m in range(-2,3):
            for sub in product((0,1), repeat=4):
                B=sum((1-2*x)*v for x,(_,v) in zip(sub,w))
                E=2*k
                C=6*m-3*k+sum((1-2*x)*u for x,(u,_) in zip(sub,w))
                counter[B,E,C]+=(-1)**sum(sub)
    return [(B,E,C,k) for (B,E,C),k in sorted(counter.items()) if k]

F=forms()
EXP=[(i,j,3-i-j) for i in range(4) for j in range(4-i)]

def value(B,E,C,pt,D):
    return B*pt[0]+E*pt[1]+C*D

def inside(pt,D):
    x,y=pt
    return 90*D<=1000*x<=95*D and 98*D<=1000*y<=105*D

def upper(triangle,D):
    coeff=[0]*10
    for B,E,C,w in F:
        v=[value(B,E,C,pt,D) for pt in triangle]
        if max(v)<=0: continue
        if w>0: v=[max(x,0) for x in v]
        p=[[1,x,x*x,x*x*x] for x in v]
        for a,(i,j,k) in enumerate(EXP):
            coeff[a]+=w*p[0][i]*p[1][j]*p[2][k]
    return all(c*100000<=192*D**3*42707 for c in coeff)

counts=Counter()
depths=Counter()

def add(a,b): return (a[0]+b[0],a[1]+b[1])

def certify(t,D,depth=0):
    counts['visited']+=1
    depths[depth]+=1
    if all(inside(pt,D) for pt in t):
        counts['inbox']+=1
        return
    if upper(t,D):
        counts['pruned']+=1
        return
    assert depth<20, (t,D)
    a,b,c=t
    ab,ac,bc=add(a,b),add(a,c),add(b,c)
    for sub in [(add(a,a),ab,ac),(ab,add(b,b),bc),(ac,bc,add(c,c)),(ab,bc,ac)]:
        certify(sub,2*D,depth+1)

def local_poly():
    from math import factorial
    p=Counter()
    for B,E,C,w in F:
        vals=[value(B,E,C,x,1000) for x in product((90,95),(98,105))]
        if max(vals)<=0: continue
        assert min(vals)>=0, (B,E,C,w,vals)
        for i,j,k in EXP:
            p[i,j]+=w*6//(factorial(i)*factorial(j)*factorial(k))*B**i*E**j*C**k
    return {x:v for x,v in p.items() if v}

def exact_energy(b,e):
    return sum(w*max(B*b+E*e+C,0)**3 for B,E,C,w in F)/192

if __name__=='__main__':
    assert len(F)==521
    certify(((0,0),(1,0),(1,2)),2)
    certify(((0,0),(1,2),(0,2)),2)
    assert counts=={'visited':258,'pruned':172,'inbox':22},counts
    assert local_poly()=={(3,0):272,(2,1):480,(2,0):-336,(1,2):-192,(1,0):48,(0,3):-16,(0,0):80},local_poly()
    witness=exact_energy(Fraction(11,120),Fraction(1,10))
    assert witness>Fraction(42707,100000)
    print(dict(counts), 'max depth',max(depths), 'witness',witness, 'local polynomial',local_poly())
