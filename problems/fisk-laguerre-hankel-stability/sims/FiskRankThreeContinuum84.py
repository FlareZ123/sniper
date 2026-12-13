"""Exact rational continuum lower bound relative to total variation.
No floating decisions. Integer interval endpoints and square-root bounds.
"""
from math import isqrt
from fractions import Fraction
import sys
S=10**12
Q=32
B=256

def ceil(n,d):return -(-n//d)
def sqrt_up(n,d):return isqrt(S*S*n//d)+1

def bounds(ul,uh,vl,vh,wl,wh,wd):
    al=Q*Q+ul*Q+ul*vl;ah=Q*Q+uh*Q+uh*vh
    an=wh*Q*Q;ad=an+ul*ul*wd
    cn=Q*Q*wd;cd=cn+vl*vl*wl
    d=ad*cd*Q*Q*(wd+wl)
    t=S*an*cn
    neg_hi=min(S,ceil(t*max(0,ah*wd-vl*wl*Q),d))
    pos_hi=min(S,ceil(t*max(0,vh*wh*Q-al*wd),d))
    if wl==0:neg_lo=0
    else:
        an=wl*Q*Q;ad=an+uh*uh*wd
        cd=cn+vh*vh*wh
        neg_lo=S*an*cn*max(0,al*wd-vh*wh*Q)//(ad*cd*Q*Q*(wd+wh))
    return neg_lo,neg_hi,pos_hi

def main():
    global Q,B
    # Machin identity pi/4=4 atan(1/5)-atan(1/239), alternating series.
    def atan_bounds(a,n=20):
        x=sum((F((-1)**k,(2*k+1)*a**(2*k+1)) for k in range(n)),F(0))
        y=x+F(1,(2*n+1)*a**(2*n+1))
        return x,y
    from fractions import Fraction as F
    a,b=atan_bounds(5);c,d=atan_bounds(239)
    pl,ph=16*a-4*d,16*b-4*c
    assert F(314159265358979,10**14)<pl<ph<F(314159265358980,10**14)
    assert F(157,50)<pl<ph<F(22,7)
    if len(sys.argv)>1:Q=int(sys.argv[1])
    if len(sys.argv)>2:B=int(sys.argv[2])
    W=256
    cuts=[]
    for lo,hi,step in [(0,1,1),(1,4,4),(4,16,16),(16,64,64),(64,256,256)]:
        cuts.extend((i,i+step) for i in range(lo*W,hi*W,step))
    sqw=[isqrt(S*S*(B*B-j*j)//(B*B)) for j in range(1,B+1)]
    min_margin=None;min_ratio=None;bad=[]
    for ul in range(Q):
        uh=ul+1
        for vl in range(Q):
            vh=vl+1
            isum=iw=0
            for j in range(B):
                lo,hi,_=bounds(ul,uh,vl,vh,j**4,(j+1)**4,B**4)
                isum+=hi;iw+=lo*sqw[j]
            I=ceil(isum,B);Iw=iw//(B*S)
            # Re J_0 magnitude >= pi/(2 sqrt(2)(1+sqrt(u))(1+sqrt(v))(1+sqrt(uv)))
            M0=157*S**5//(100*sqrt_up(2,1)*(S+sqrt_up(uh,Q))*(S+sqrt_up(vh,Q))*(S+sqrt_up(uh*vh,Q*Q)))
            L=min(Iw,Iw*M0//I)
            mn=ceil(3*S,257);mp=ceil(S,32)
            for wl,wh in cuts:
                _,a,b=bounds(ul,uh,vl,vh,wl,wh,W);mn=max(mn,a);mp=max(mp,b)
            total=mn+mp; margin=7*L-total
            if margin<=0:bad.append((ul,vl,L,total,margin))
            if min_margin is None or margin<min_margin[0]:min_margin=(margin,ul,vl)
            rat=Fraction(L,total)
            if min_ratio is None or rat<min_ratio[0]:min_ratio=(rat,ul,vl)
        if ul%8==7:print('rows',ul+1,'of',Q,'bad',len(bad),flush=True)
    print('margin',min_margin,'ratio',min_ratio,'bad',bad[:10],flush=True)
    assert not bad
    print('PASS',Q*Q,'shape boxes')
if __name__=='__main__':main()
