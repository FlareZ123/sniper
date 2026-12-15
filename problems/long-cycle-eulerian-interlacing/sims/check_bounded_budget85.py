"""Exact scalar margins, two finite triple-multiplicity obstructions, and
core increments for the uniform eventual real-rootedness theorem.
Uses only the Python standard library. No approximate roots are used.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb, factorial, gcd


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def exp_lower(x):
    return sum(x**k / factorial(k) for k in range(32))


def scalar_checks():
    require(Q(61)*Q(31,10)**2/(4*61+6)>Q(24,11), 'pole width')
    require(Q(31,10)**2>Q(24,11)*4, 'pole width monotonic')
    for B,bound in [(11,Q(9,8)),(6,Q(51,50))]:
        mass=sum(Q(l)*(1+Q(l*l-1,B))**(-6) for l in (1,3,5))
        mass+=B**6*(Q(1,7**11)+Q(1,20*7**10))
        require(mass<bound, ('pole tail',B))
    require(1-Q(1,150)**2>Q(99,100)**2, 'nearest imaginary part')
    require(Q(99,100)-Q(1,50)==Q(97,100), 'leading gap')
    n=576; R=Q(21,10); v=Q(1,2)
    require(4*n+6 < R*R*n and 4<R*R,'rho bound')
    require(2*R/(v*24)<=Q(1,2), 'short multiplier ratio')
    require(Q(11,4)*R/(v*24)<=Q(1,2), 'long multiplier ratio')
    require(R**6/(8*Q(31,10))**2<n, 'long pole bound')
    require(Q(n+1,n)**4<Q(2), 'long tail monotonic after squaring')
    require(exp_lower(Q(324,121))>Q(100,7), 'large mode outward')
    require(exp_lower(Q(81,25))>25, 'large mode adjacent product')
    r=Q(7,100)
    require(Q(2,25)/(1-r*r)<Q(1,10),'smaller neighbor')
    margin=Q(9,10)-Q(22,100)-Q(22,10)*r*(3-2*r)/(1-r)**2-Q(1,10)
    require(margin>Q(7,100),'large-mode margin')
    print('PASS exact central and exterior constants, large-mode margin',margin)


def mobius(n):
    mu=[0]*(n+1); mu[1]=1
    for j in range(2,n+1):
        mu[j]=-sum(mu[d] for d in range(1,j) if j%d==0)
        require(mu[j] in (-1,0,1), ('mu',j))
    return mu


def U(part,s):
    mu=mobius(max(part)); u=Q(1)
    for j,m in Counter(part).items():
        g=sum(mu[d]*s**(j-j//d) for d in range(1,j+1) if j%d==0)
        for r in range(m): u*=g+j*r*s**j
    return u


def exact_descent(part):
    """Independent primitive-necklace inversion and triangular descent inversion."""
    n=sum(part); counts=Counter(part); f=[]
    for q in range(1,n+2):
        words=[0]*(n+1)
        for j in range(1,n+1):
            words[j]=q**j-sum(words[d] for d in range(1,j) if j%d==0)
            require(words[j]%j==0, ('primitive divisor',q,j))
        val=1
        for j,m in counts.items():
            val*=comb(words[j]//j+m-1,m)
        f.append(val)
    d=[]
    for k in range(n+1):
        d.append(f[k]-sum(d[i]*comb(n+k-i,n) for i in range(k)))
    require(min(d)>=0 and d[0]==d[n-1]==d[n]==0 and d[1]>0 and d[n-2]>0,
            ('coefficient degree',part))
    # Independent class cardinality n! / prod j^m_j m_j!.
    den=1
    for j,m in counts.items():den*=j**m*factorial(m)
    require(sum(d)*den==factorial(n), ('class cardinality',part))
    return d[1:n-1]


def primitive(p):
    while p and p[-1]==0:p.pop()
    if not p:return p
    g=0
    for x in p:g=gcd(g,x)
    return [x//g for x in p]


def signed_remainder(a,b):
    """Positive scaling of Euclidean remainder. Divide out positive content only."""
    r=a[:]
    while r and len(r)>=len(b):
        d=len(r)-len(b); c=r[-1]; lc=b[-1]
        r=[abs(lc)*x for x in r]
        mult=c if lc>0 else -c
        for i,x in enumerate(b):r[i+d]-=mult*x
        r=primitive(r)
    return r


def sign(x):return (x>0)-(x<0)


def variations(s):
    s=[x for x in s if x]
    return sum(a!=b for a,b in zip(s,s[1:]))


def sturm_negative(p):
    a=primitive(p[:]); b=primitive([i*a[i] for i in range(1,len(a))]); seq=[a,b]
    while len(b)>1:
        r=signed_remainder(a,b)
        if not r:break
        a,b=b,[-x for x in r];seq.append(b)
    left=[sign(f[-1])*(-1)**(len(f)-1) for f in seq]
    right=[sign(f[0]) for f in seq]
    return variations(left)-variations(right),len(b)-1


# Exact Eulerian root isolation in the projective coordinate X=-t/(1-t).
BITS=240; G=1<<BITS
sign_evals=0


def project(p):
    d=len(p)-1
    return [(-1)**j*sum(p[i]*comb(d-i,j-i) for i in range(j+1)) for j in range(d+1)]


def evalsign(p,x):
    global sign_evals
    sign_evals+=1
    if x==0:return sign(p[0])
    if x==G:return sign(sum(p))
    shift=min(BITS,(x&-x).bit_length()-1)
    y=x>>shift; e=BITS-shift; v=p[-1]
    for j,c in enumerate(reversed(p[:-1]),1):v=v*y+(c<<(e*j))
    return sign(v)


def bisect(p,l,r,tight=False):
    sl=evalsign(p,l);sr=evalsign(p,r)
    require(l<r and sl*sr==-1,'Eulerian bracket')
    while True:
        if tight:
            if r-l<=1<<(BITS-210):return l,r
        elif min(l,G-r)>0 and (r-l)*32768*len(p)<=min(l,G-r):return l,r
        mid=(l+r)//2
        require(l<mid<r,'grid resolution')
        sm=evalsign(p,mid)
        if sm==0:
            h=min(mid-l,r-mid)//2
            if tight:h=min(h,1<<(BITS-211))
            else:
                while h>1 and h*131072*len(p)>min(mid,G-mid):h//=2
            h=max(1,h)
            ll,rr=mid-h,mid+h
            require(evalsign(p,ll)*evalsign(p,rr)==-1,'exact center')
            return ll,rr
        if sm==sl:l=mid
        else:
            require(sm==sr,'bisection sign')
            r=mid


def eulerian_brackets(N):
    A=[1]; prev=[]; out={}
    for n in range(3,N+1):
        m=n-1; b=[0]*m
        for i in range(m-1):b[i]+=(i+1)*A[i];b[i+1]+=(m-i-1)*A[i]
        A=b; p=project(A); l=0; roots=[]
        for a,b in prev:roots.append(bisect(p,l,a));l=b
        roots.append(bisect(p,l,G))
        require(len(roots)==len(p)-1 and all(a<b for a,b in roots),'reference degree')
        require(all(roots[i-1][1]<roots[i][0] for i in range(1,len(roots))), 'reference disjoint')
        prev=roots
        if n in (40,48):out[n]=(p,roots)
    return out


def interval_sign(p,l,r):
    """Interval Horner with common positive denominator G^k; no rounding."""
    lo=hi=p[-1]
    for k,a in enumerate(reversed(p[:-1]),1):
        products=[lo*l,lo*r,hi*l,hi*r]; add=a<<(BITS*k)
        lo,hi=min(products)+add,max(products)+add
    if lo>0:return 1
    if hi<0:return -1
    return 0


def main():
    scalar_checks()
    cores=[((4,4,4,6,6,6,10),-1,36),((4,4,4,5,5,5,7,7,7),1,1)]
    refs=eulerian_brackets(48)
    for part,sigma,k in cores:
        n=sum(part); diff=2*U(part,Q(sigma,2))-3*U(part,Q(sigma,3))
        require(diff>0,('negative multiplier increment',part))
        p=exact_descent(part)
        count,gcddeg=sturm_negative(p)
        require(count==len(p)-1 and gcddeg==0,('Sturm root exhaustion',part,count,gcddeg))
        ap,br=refs[n]; l,r=bisect(ap,*br[k],tight=True)
        actual=interval_sign(project(p),l,r);expected=(-1)**k
        require(actual==-expected,('wrong sign over whole reference bracket',part,k,actual,expected))
        print('PASS core',part,'n=',n,'reciprocal sign',sigma,'h(2)-h(3)=',diff)
        print('  degree=',len(p)-1,'Sturm distinct negative roots=',count,
              'zero-based Eulerian root index=',k,'expected=',expected,'certified actual=',actual)
    print('PASS both exact triple-multiplicity obstructions;',sign_evals,'exact reference signs')


if __name__=='__main__':main()
