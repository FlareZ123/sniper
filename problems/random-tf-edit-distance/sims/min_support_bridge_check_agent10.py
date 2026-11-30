"""Exact checks for the sharp minimum-support bridge bound."""
from fractions import Fraction as F
from bridge_check_agent10 import ideals_and_tight

def realize(a,ell):
    C=(1<<a)-1
    w={C:a}; alloc={(C,i):a for i in range(a)}
    for j in range(a,ell):
        for i in range(a):
            R=(C^(1<<i))|(1<<j)
            w[R]=1;alloc[(R,j)]=1
    expected=[0]+[C|(S<<a) for S in range(1<<(ell-a))]
    assert ideals_and_tight(ell,alloc,a)==expected
    assert all(R.bit_count()==a for R in w)
    M=1+sum(w.values()); n=1<<ell
    # Walsh transform convention: psi_T(B)=(-1)^(|T|+|B intersect T|).
    m=[M+sum(v*(-1)**((R.bit_count()+(R&B).bit_count())%2) for R,v in w.items()) for B in range(n)]
    assert min(m)>0
    W=m[:];step=1
    while step<n:
        for i in range(0,n,2*step):
            for j in range(i,i+step):
                x,y=W[j],W[j+step];W[j]=x+y;W[j+step]=x-y
        step*=2
    assert W[0]==n*M
    assert all(W[R]*(-1)**R.bit_count()==n*w.get(R,0) for R in range(1,n))

def check_ratio(s,t):
    d=s+t-1;h=d+s-1;c=F(1,2)+F(1,h)
    A=t*(t+1)+2*(s-1);B=s*(s+1)+2*(t-1)
    M=F(A+2*B,2*d*(d+1))
    # Stronger than the base comparison required with pi instead of 3.
    assert (3*d*c)**(s-1)>(M/c)**d
    # Uniform derivative bound used for every real a>=2.
    assert d*B<=s*(A+2*B)

if __name__=='__main__':
    z=0
    for a in range(2,7):
        for ell in range(a,13):realize(a,ell);z+=1
    r=0
    for s in range(2,51):
        for t in range(1,101):check_ratio(s,t);r+=1
    print(f'PASS: {z} exact min-support induced realizations (all coefficients by Walsh transform), {r} rational ratio and derivative checks')
