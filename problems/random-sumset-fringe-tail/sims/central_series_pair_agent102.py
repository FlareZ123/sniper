"""Exact finite diagnostic for the series-pair theorem; no floating point."""
from itertools import combinations, product
from random import Random

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def scale(a,k): return tuple(k*x for x in a)
def ds(B): return {sub(a,b) for a in B for b in B} or {()}
def deficit(B, p, eps): return p*(p+eps)-(len(ds(B))-1)//2

def check(B,p,eps,d,a,b):
    # B already lies at last coordinate 0; a,b positive last coordinates.
    A=B|{a,b,neg(a),neg(b)}
    assert len(A)==len(B)+4
    h,k=a[-1],b[-1]
    if h==k:
        s=sub(b,a)
        e=sum(add(x,s) in B for x in B)
        assert e<=2*(p-d)+2
        expected=e+int(s in ds(B))
    elif k==2*h:
        expected=2*int(sub(b,scale(a,2)) in B)
    elif k==3*h:
        expected=int(b==scale(a,3))
    else:
        expected=0
    before=deficit(B,p,eps)
    after=deficit(A,p+2,eps)
    assert after-before==expected, (B,a,b,before,after,expected)
    t=p-d
    assert expected<=2*t+3
    if before<=t*(t+2): assert after<=(t+1)*(t+3)
    return int(expected==2*t+3)

def main():
    count=equal=0
    # Exhaust every nonempty 1D radius subset of 1..5, all offsets and heights.
    for eps in (0,1):
        for p in range(1,6):
            for radii in combinations(range(1,6),p):
                B={(s*x,0) for x in radii for s in (-1,1)}
                if eps: B.add((0,0))
                for u,v,h,k in product(range(-4,5),range(-4,5),range(1,4),range(1,7)):
                    if k<h or (h==k and u==v): continue
                    equal+=check(B,p,eps,1,(u,h),(v,k))
                    count+=1
    # Reproducible 2D bases spanning both axes, with arbitrary rational ratios
    # realized by integer heights. Test forced offsets as well as random ones.
    rng=Random(10215)
    pts=[x for x in product(range(-3,4),repeat=2) if x!=(0,0) and x>neg(x)]
    for _ in range(5000):
        eps=rng.randrange(2)
        R={(1,0),(0,1)}|set(rng.sample(pts,rng.randrange(0,7)))
        B={(x[0]*s,x[1]*s,0) for x in R for s in (-1,1)}
        if eps: B.add((0,0,0))
        h=rng.randrange(1,5)
        k=rng.choice([h,2*h,3*h,h+1,4*h])
        u=(rng.randrange(-5,6),rng.randrange(-5,6),h)
        z=rng.choice(sorted(B))
        if k==2*h:
            v=add(scale(u,2),z)
        elif k==3*h:
            v=scale(u,3) if rng.randrange(2) else (z[0],z[1],k)
        elif k==h:
            s=rng.choice(sorted(ds(B)-{(0,0,0)}))
            v=add(u,s)
        else:
            v=(z[0],z[1],k)
        equal+=check(B,len(R),eps,2,u,v)
        count+=1
    assert equal>0
    print(f"PASS literal series-pair cases={count} sharp-increment cases={equal}")

if __name__=="__main__": main()
