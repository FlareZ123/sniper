"""Diagnostics for the cyclic prime-square two-point deletion proof."""
from math import comb,isqrt

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def carries(p,r,x,h):
    z=[0,0,0]; inv=pow(2,-1,p)
    for t in range(1,p):
        i=((r-t+x-t*h)*inv)%p;j=((r-t-x+t*h)*inv)%p
        z[(t+i+j)//p]+=1
    return z

def tri(p,k,x):
    a=[0]*p
    for t in range(1,k+1):
        for i in range(k-t+1):
            a[(x-2*i+k-t)*pow(t,-1,p)%p]+=1
    return a

def V_tau(p,k,t):
    s,r=divmod(k-t,p)
    if s<0:return 0
    numerator=(-1)**s*C(p-2,s)*((r+1)*(p-2)-p*s)
    assert numerator%(p-2)==0
    return numerator//(p-2)

def weighted(p,k,t):
    # Direct coefficient of (1-Z^p)^(p-1)/(1-Z)^2.
    return sum((-1)**l*C(p-1,l)*(k-t-p*l+1) for l in range((k-t)//p+1))

def raw_unit(p,k,x,h):
    n=p*p
    return sum(1 for t in range(1,k+1) if t%p for i in range(k-t+1)
               if (t*h+2*i-(k-t)-x)%n==0)

def main():
    candidates=0;terminal=0;nonunit=0;weighted_tests=0;carry_tests=0
    for p in (q for q in range(3,62,2) if prime(q)):
        R=p-1;B=(p*p-3)//2
        for k in range(p,B+1):
            s,r=divmod(k,p)
            if r in (0,p-2,p-1):
                V=sum(V_tau(p,k,t) for t in range(1,p))
                if r==0:
                    q=(-1)**(s+1)*C(p-2,s-1)*R*(p*p-2*p*s+2*p-4)//(2*(p-2))
                    assert V==q and abs(V)>s
                elif r==p-1:
                    q=(-1)**s*C(p-2,s)*p*R*(p-2*s-2)//(2*(p-2))
                    assert V==q and V!=0
                else:
                    q=(-1)**s*C(p-2,s)*R*(p*p-2*p*s-4*p+4)//(2*(p-2))
                    assert V==q and V!=-(R-s)
                terminal+=1
            for t in range(1,p):
                z=V_tau(p,k,t)
                assert z==weighted(p,k,t) and z!=0
                weighted_tests+=1
        # All constant carry pairs, followed by both exact congruence filters.
        for r in range(p):
            for x in range(p):
                A=carries(p,r,x,0)
                if any(carries(p,r,x,h)!=A for h in range(p) if h not in (1,p-1)):continue
                u,v,w=A;assert u==0 or w==0
                delta=(((r+x)*pow(2,-1,p))%p+((r-x)*pow(2,-1,p))%p-r)//p
                z=r+delta
                for s in range(1,(p-1)//2+1):
                    k=p*s+r
                    if k>B:continue
                    carry_tests+=1
                    U=u*C(s+2,2)+v*C(s+1,2)+w*C(s,2)
                    if U%p==0:
                        assert s==2 and ((r==0 and x!=0) or (r==1 and x in (1,p-1)))
                        candidates+=1
                    if s*z%R==0:
                        assert (r==0 and x==0) or (r==p-2 and delta==1) or r==p-1
                        nonunit+=1
        if p>=5:
            assert raw_unit(p,2*p,2*p-4,0)==2
            assert raw_unit(p,2*p,2*p-4,-p)==(1 if p==5 else 0)
        if p==5:
            for x in range(5):assert (len({tri(5,2,x)[h] for h in (0,2,3)})==1)==(x in (1,4))
            assert raw_unit(5,11,6,0)==2 and raw_unit(5,11,6,15)==1
            assert raw_unit(5,11,-4,0)==3
        print('prime',p,flush=True)
    print('PASS',weighted_tests,'weighted coefficients;',carry_tests,'carry-grid parameters;',candidates,'unit filter survivors;',nonunit,'nonunit filter survivors;',terminal,'terminal formulas')
if __name__=='__main__':main()
