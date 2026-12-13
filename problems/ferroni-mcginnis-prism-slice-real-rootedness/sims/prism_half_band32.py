"""Exact diagnostics for half-mesh of one arbitrary real lattice difference.
No sampling is used for the analytic theorem; this tests integer/rational cases.
"""
from random import Random
from math import comb
from sympy import Poly, Rational, symbols, oo
x=symbols('x')

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b): out[i+j]+=c*d
    return out

def diff(a,H):
    out=[0]*(len(a)-1)
    for i,c in enumerate(a):
        for j in range(1,i+1,2): out[i-j]+=c*comb(i,j)*H**((j-1)//2)
    return out

def run():
    rng=Random(320132)
    cases=real_pairs=positive_roots=0
    for trial in range(96):
        L=rng.randrange(1,13); s=rng.randrange(5); b=rng.randrange(2,10)
        ys=[rng.randrange(1,100) for _ in range(rng.randrange(4))]
        if L+s+2*len(ys)<2: continue
        a=rng.randrange(1,b*(L+3))
        if a%b==0:a+=1
        p=[0]*s+[1]
        for j in range(L): p=mul(p,[b*(2*j-L+1),1])
        for y in ys:p=mul(p,[y*y,0,1])
        d=len(p)-1
        q=diff(p,a*a)[(d-1)%2::2]
        f=Poly.from_list(q[::-1],x)
        ints=f.intervals(eps=Rational(1,10000))
        assert sum(m for _,m in ints)==f.degree(),(L,s,b,ys,a,f)
        pos=[]
        for (u,v),m in ints:
            if u>0:
                assert m==1,(L,s,b,ys,a,f)
                pos.append((u,v))
            else: assert v<=0,(L,s,b,ys,a,f,ints)
        for (_,U),(V,_) in zip(pos,pos[1:]):
            # In Z=2bz coordinates, half-unit mesh in z means gap >= b.
            D=V-U-b*b
            assert D>0 and D*D>4*b*b*U,(L,s,b,ys,a,f,ints)
            real_pairs+=1
        cases+=1;positive_roots+=len(pos)
    print(f'PASS cases={cases} positive_roots={positive_roots} positive_gaps={real_pairs}')
if __name__=='__main__':run()
