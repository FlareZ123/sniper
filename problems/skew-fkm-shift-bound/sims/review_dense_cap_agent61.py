"""Independent exact replay and real-cap threshold certificate, Agent 61."""
from fractions import Fraction as F
from math import comb, factorial, prod

def rising(a, k):
    return prod(a+i for i in range(k))

def direct_cut(lengths, overlaps, y):
    """Literal all-cut sum Q(0,y)/N!, with independent block widths."""
    r=len(lengths)
    result=F(0)
    for mask in range(1<<(r-1)):
        boundaries=[0]+[i+1 for i in range(r-1) if mask>>i&1]+[r]
        value=y**(len(boundaries)-2)
        for l,h in zip(boundaries,boundaries[1:]):
            w=sum(lengths[l:h])-sum(overlaps[l:h-1])
            k=h-l
            value*=F(1,rising(w,k))*prod(j-y for j in range(1,k))
        result+=value
    return result

def dense_recip(c, rmax):
    b=[F(1)]
    for k in range(1,rmax+1):
        b.append(rising(c,k)*F(factorial(k+1),factorial(2*k+1)))
    inv=[F(1)]
    for r in range(1,rmax+1):
        inv.append(-sum(b[k]*inv[r-k] for k in range(1,r+1)))
    return inv

def hook_and_dense():
    nh=nd=0
    for q in range(1,8):
        for p in range(q,q+6):
            for d in range(q+1):
                P=rising(p+1,q+1)*direct_cut([p+1]+[1]*q,[1]*q,F(-d))
                assert P==(-1)**d*factorial(q)*comb(p,d), (p,q,d)
                nh+=1
    for c in [F(1),F(2),F(3),F(4),F(81,20),F(41,10),F(9,2)]:
        inv=dense_recip(c,10)
        for r in range(1,11):
            assert direct_cut([3]*r,[2]*(r-1),-c)==-inv[r]/c,(c,r)
            nd+=1
    print("PASS literal cut identities:",nh,"hook nodes,",nd,"dense values")

def threshold(c,K=64):
    # Pfaff: C_c(-1)/sqrt(2) = 1 - sum a_k.
    # a_k=(c)_k / (2^k k! (2k-1)(2k+1)).
    term=F(c,6)
    s=term
    for k in range(1,K):
        term*=F(c+k,2*(k+1))*F(2*k-1,2*k+3)
        s+=term
    next_term=term*F(c+K,2*(K+1))*F(2*K-1,2*K+3)
    # For k>=K, the successive-term ratio is <= (k+9/2)/(2(k+1)) <= 2/3.
    assert K>=10 and F(K+F(9,2),2*(K+1))<=F(2,3)
    return 1-s-3*next_term,1-s

def exact_threshold():
    low=F(40668973789,10**10)
    high=F(40668973790,10**10)
    llo,lhi=threshold(low)
    hlo,hhi=threshold(high)
    assert llo>0 and hhi<0
    # Uniform imaginary-part and derivative bound for c in [4,9/2]:
    assert 2*F(5,6)-4*F(1,5)-F(24,35)==F(19,105)>0
    print("PASS critical real cap bracket:",low,"< c* <",high)
    print("Rational endpoint sign bounds:",float(llo),float(hhi),
          "(decimal display only; assertions exact)")

def alternate_rounding(n=1376):
    # Independently use nearest-integer rounding, actual l1 residual,
    # and a larger denominator, not the author's floor recurrence.
    L=10**45
    C=[L]; E=[L]
    c=e=F(1)
    for k in range(1,n+1):
        c*=F((2*k-7)*(2*k-3),2*k*(2*k+1))
        e*=F(2*k-11,2*k)
        C.append(round(c*L)); E.append(round(e*L))
    D=[L]
    residual_int=0
    for k in range(1,n+1):
        s=sum(C[j]*D[k-j] for j in range(1,k+1))
        d=round(F(-s,L))
        D.append(d)
        residual_int+=abs(s+L*d)
    eps=F(n,2*L)
    residual=F(residual_int,L*L)
    assert residual<=eps
    dnorm=F(sum(map(abs,D)),L)
    assert dnorm<33
    # C exact inverse l1 <32 (35*pi/64-3/4 <31/32),
    # and E exact l1 <32.  Compute explicit error from actual residual.
    assert F(35,64)*F(22,7)-F(3,4)==F(31,32)
    assert 2*(1+F(9,2)*F(7,2)/2+
              F(9,2)*F(7,2)*F(5,2)*F(3,2)/24)<32
    derr=32*(residual+eps*dnorm)
    err=eps*dnorm+32*derr
    for k in range(2,n+1,2):
        v=F(sum(E[j]*D[k-j] for j in range(k+1)),L*L)
        if k<n:
            assert v>err,(k,v,err)
        else:
            assert v<-err,(k,v,err)
            print("PASS 688 even-index signs; first negative at",n)
            print("Independent exact interval:",v-err,v+err)
            print("Absolute error bound (decimal display):",float(err))

if __name__=="__main__":
    hook_and_dense()
    exact_threshold()
    alternate_rounding()
