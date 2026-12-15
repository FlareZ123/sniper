"""Independent exact exterior-power certificate, no graph-power recursion."""
from itertools import combinations, permutations
from functools import lru_cache
from math import factorial, prod, gcd

@lru_cache(None)
def L(a,b):
    n=sum(b)-sum(a)
    if n<0:return 0
    s=0
    for p in permutations(range(len(a))):
        ds=[b[i]-a[p[i]] for i in range(len(a))]
        if min(ds)<0:continue
        sign=(-1)**sum(p[i]>p[j] for i,j in combinations(range(len(a)),2))
        s+=sign*(factorial(n)//prod(factorial(z) for z in ds))
    return s

def calc(m,h,j):
    d=h*(m-h);deg=d+1-j
    W=list(combinations(range(m),h)); wrap=[]
    for z in W:
        if z[-1]!=m-1 or m-j in z[:-1]:continue
        b=tuple(sorted(z[:-1]+(m-j,)))
        wrap.append((z,b,(-1)**sum(i>m-j for i in z[:-1])))
    entries=[]
    for a in W:
        for b in W:
            if sum(b)-sum(a)!=deg:continue
            pp=sum(sign*L(a,z)*L(w,b) for z,w,sign in wrap)
            q=L(a,b)
            if pp or q:entries.append((pp,q))
    g=0
    for a,b in combinations(entries,2):g=gcd(g,a[0]*b[1]-b[0]*a[1])
    return g

def split(p,coef):
    roots=[];g=coef[:]
    for x in range(p):
        while len(g)>1:
            q=[g[0]]
            for a in g[1:-1]:q.append((a+x*q[-1])%p)
            if (g[-1]+x*q[-1])%p:break
            roots.append(x);g=q
    return tuple(roots) if len(g)==1 else None

def mod6():
    p=11; roots=[]
    for u in range(p):
        for v in range(p):
            a=split(p,[1,0,-2*u%p,0,6*u*u%p,v,-5*u**3%p])
            if a is not None:roots.append(a)
    AP={tuple(sorted((2*i-5)*t%p for i in range(6))) for t in range(p)}
    QR={tuple(sorted({0}|{t*i*i%p for i in range(1,6)})) for t in range(1,p)}
    assert len(roots)==8 and set(roots)==AP|QR
    print('F11 split polynomials:',len(roots),'AP incl constant',len(AP),'QR',len(QR))

def mod8():
    p=17;roots=[]
    for u in range(p):
        for v in range(p):
            a=split(p,[1,0,u,0,2*u*u%p,0,4*u**3%p,0,v])
            if a is not None:roots.append(a)
    AP={tuple(sorted((2*i-7)*t%p for i in range(8))) for t in range(p)}
    QR={tuple(sorted({t*i*i%p for i in range(1,9)})) for t in range(1,p)}
    assert len(roots)==11 and set(roots)==AP|QR
    print('F17 split polynomials:',len(roots),'AP incl constant',len(AP),'QR',len(QR))

def main():
    cases=[(6,3,3,1134),(6,3,4,400),(6,3,5,110),(6,3,6,168),
           (7,3,6,26754),(8,3,8,3264),(9,3,8,191862),(8,4,6,565488),(8,4,8,14688)]
    for m,h,j,expected in cases:
        g=calc(m,h,j);assert g==expected
        d=h*(m-h);g0=g
        for q in range(2,d+2):
            while g0%q==0:g0//=q
        assert g0==({(6,3,5):11,(8,3,8):17}.get((m,h,j),1))
        print(m,h,j,'gcd',g,'large-prime residual',g0)
    mod6();mod8()
    print('PASS')
if __name__=='__main__':main()
