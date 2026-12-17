"""Exact all-length multiplicity-three rectangle log-concavity certificate.
See triple-rectangle-agent97.md for the analytic interior and degree bounds.
All polynomial signs and determinant computations are exact integers.
"""
from itertools import product
from math import comb, factorial, lcm
from fractions import Fraction

R=512
H=28  # coefficient depth; determinant depths through H-1
PRIMES=(3,5,7,11,13,17,19,23)

def mu(n):
    s=1;p=2
    while p*p<=n:
        if n%p==0:
            n//=p;s=-s
            if n%p==0:return 0
        p+=1
    return -s if n>1 else s

# Constant positive common denominator for all generalized binomials
# C(r/d - 1, floor(j/d)) with 2 <= d <= j <= H.
D=lcm(*(d**q*factorial(q) for d in range(2,H+1) if mu(d) for q in range(1,H//d+1)))

def base_and_corrections(r):
    base=[D*(comb(r-1,j)-(-1)**j) for j in range(H+1)]
    corr={}
    for d in range(2,H+1):
        m=mu(d)
        if not m:continue
        vals=[0]*(H+1)
        numer=1;qs=[D]
        for q in range(1,H//d+1):
            numer*=r-d*q
            qs.append(numer*(D//(d**q*factorial(q))))
        for j in range(d,H+1):
            q=j//d
            vals[j]=m*((-1)**(j+q)*qs[q]-(-1)**j*D)
        corr[d]=vals
    return base,corr

def conv(a,b,limit=None):
    """Exact nonnegative convolution via carry-free integer packing."""
    if not a or not b:return []
    assert min(a)>=0 and min(b)>=0
    bits=max(a).bit_length()+max(b).bit_length()+min(len(a),len(b)).bit_length()
    width=max(1,(bits+7)//8)
    x=int.from_bytes(b''.join(c.to_bytes(width,'little') for c in a),'little')
    y=int.from_bytes(b''.join(c.to_bytes(width,'little') for c in b),'little')
    n=len(a)+len(b)-1
    z=(x*y).to_bytes(width*n,'little')
    if limit is not None:n=min(n,limit)
    return [int.from_bytes(z[i*width:(i+1)*width],'little') for i in range(n)]

def edge_row(r,base,corr,divisors,eta):
    v=base[:]
    for d in divisors:
        if d==1:continue
        a=eta if d%2==0 else 1
        v=[x+a*y for x,y in zip(v,corr[d])]
    assert v[0]==0 and min(v)>=0
    c=conv(conv(v,v,H+1),v,H+1)
    w=[0]*(H+1)
    for j in range(H//2+1):
        w[2*j]=(-1)**j*v[j]
    # Signed convolution at t^2, explicitly split to keep packing nonnegative.
    cp=conv(v,[max(0,x) for x in w],H+1)
    cm=conv(v,[max(0,-x) for x in w],H+1)
    a=[x-y for x,y in zip(cp,cm)]
    # This is D^3 times Q_3; v = D times the edge polynomial F.
    return [c[k]+(2*c[k-1] if k>=1 else 0)+(c[k-2] if k>=2 else 0)
            +3*r*D*(a[k]-(a[k-2] if k>=2 else 0))
            +2*r*r*D*D*(-1 if k%3==1 else 1)*v[k//3]
            for k in range(H+1)]

def newton(values):
    while values:
        yield values[0]
        values=[b-a for a,b in zip(values,values[1:])]

def edge_certificate():
    total=0;min_const=None
    pre=[base_and_corrections(R+x) for x in range(2*H+1)]
    for bits in product([0,1],repeat=len(PRIMES)):
        ps=(2,)+tuple(p for p,b in zip(PRIMES,bits) if b)
        divs=[1]
        for p in ps:divs += [d*p for d in divs if d*p<=H]
        # eta=+1 covers the lower edge and the upper edge when 4|r.
        for eta in [1,-1]:
            rows=[edge_row(R+x,b,c,divs,eta) for x,(b,c) in enumerate(pre)]
            assert all(all(a[k]==0 for k in range(5)) for a in rows)
            for k in range(5,H+1):
                ds=list(newton([a[k] for a in rows[:k+1]]))
                assert ds[0]>0 and min(ds)>=0,(ps,eta,k,'coef',ds)
                total+=len(ds)
            for k in range(5,H):
                ds=list(newton([a[k]**2-a[k-1]*a[k+1] for a in rows[:2*k+1]]))
                assert ds[0]>0 and min(ds)>=0,(ps,eta,k,'det',ds)
                min_const=ds[0] if min_const is None else min(min_const,ds[0])
                total+=len(ds)
    assert min_const%(D**6)==0
    print('EDGE NEWTON PASS',total,'min determinant constant',min_const//D**6,flush=True)

def single(r):
    a=[0]*(r+1)
    for d in range(1,r+1):
        if r%d:continue
        m=mu(d)
        if not m:continue
        for k in range(0,r+1,d):a[k]+=m*(-1)**(k+k//d)*comb(r//d,k//d)
    assert all(x%r==0 and x>=0 for x in a)
    return [x//r for x in a]

def triple(r):
    A=single(r)
    c=conv(conv(A,A),A)
    v=[0]*(2*r+1);w=v[:]
    for i,a in enumerate(A):
        (v if i%2==0 else w)[2*i]=a
    ap=conv(A,v);am=conv(A,w)
    row=[c[k]+3*(ap[k]-am[k])+(2*A[k//3] if k%3==0 else 0) for k in range(3*r+1)]
    assert all(x>=0 and x%6==0 for x in row)
    b=[row[0]//6]
    for x in row[1:]:b.append(x//6-b[-1])
    assert b[-1]==0 and min(b)>=0
    return b[:-1]

def finite_certificate():
    total=0
    for r in range(2,R,2):
        if r==6:continue
        a=triple(r)
        for k in range(1,len(a)-1):
            assert a[k]**2>=a[k-1]*a[k+1],(r,k,a[k-1:k+2])
            total+=1
        nz=[i for i,x in enumerate(a) if x]
        assert nz==list(range(nz[0],nz[-1]+1)),r
    print('FINITE PASS',total,flush=True)

def constants():
    f=Fraction
    p=f(67,100);q=f(58,100);z=f(1,2)
    h=27
    lead=6*(h+1)*p**h+f(16,R)*(h+1)*(h*p**(h-1)+comb(h,2)*p**(h-2))+f(48,R)
    assert lead+2*(h+1)*h*(h-1)*q**(h-2)+(h+1)*h*(h-1)*(h-2)*z**(h-3)<f(1,5)
    h=R//2+1
    assert lead+2*(h+1)*h*(h-1)*f(87,100)**(h-2)+(h+1)*h*(h-1)*(h-2)*f(7,10)**(h-3)<f(1,5)
    # Bounds for the recursion by block sizes.
    for a,b,q,m in [(f(2,5),f(17,100),f(58,100),2), (f(2,3),f(1,2),f(87,100),2), (f(1,500),f(17,100),f(1,2),3),(f(1,250),f(1,2),f(7,10),3)]:
        assert a/q+(1-a)*b**(m-1)/q**m<1
        assert 1/q>b**(m-1)/q**m
    print('EXACT CONSTANTS PASS',flush=True)

if __name__=='__main__':
    constants()
    edge_certificate()
    finite_certificate()
