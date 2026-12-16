# Exact uniform ordinary order-four Fisk boundary certificate.
# Python 3 standard library only.  No numerical roots are used as evidence.
from fractions import Fraction as F
from math import comb, isqrt
from bisect import bisect_left
import sys
BESSEL_PROPOSALS = [6380161, 9761023, 13015200, 16223466, 19409415, 22582729, 25748166, 28908350, 32064852, 35218670, 38370472, 41520719, 44669743, 47817785, 50965029, 54111615, 57257651, 60403224, 63548402, 66693241, 69837788, 72982080, 76126149, 79270021, 82413719, 85557262, 88700667, 91843948, 94987117, 98130185, 101273162, 104416055, 107558872, 110701619, 113844303, 116986928, 120129499, 123272020, 126414495, 129556927, 132699319, 135841675, 138983996, 142126284, 145268543, 148410773, 151552977, 154695156, 157837312, 160979445, 164121558, 167263652, 170405727, 173547784, 176689825, 179831850, 182973861, 186115857, 189257840, 192399810, 195541768, 198683715, 201825650, 204967575, 208109490, 211251395, 214393292, 217535179, 220677058, 223818929, 226960792, 230102648, 233244497, 236386339, 239528174, 242670003, 245811826, 248953644, 252095455, 255237262, 258379063, 261520859, 264662650, 267804437, 270946219, 274087996, 277229770, 280371539, 283513305, 286655067, 289796825, 292938580, 296080331, 299222078, 302363823, 305505565, 308647303, 311789038, 314930771, 318072501, 321214228, 324355953, 327497675, 330639394, 333781112, 336922826, 340064539, 343206249, 346347958, 349489664, 352631368, 355773070, 358914771, 362056469, 365198166, 368339860, 371481554, 374623245, 377764935, 380906623, 384048310, 387189995, 390331678, 393473360, 396615041, 399756720, 402898398, 406040075, 409181751, 412323425, 415465098, 418606769, 421748440, 424890109, 428031777, 431173444, 434315111, 437456776, 440598439, 443740102, 446881764, 450023425, 453165085, 456306745, 459448403, 462590060, 465731717, 468873372, 472015027, 475156681, 478298334, 481439986, 484581638, 487723289, 490864939, 494006588, 497148237, 500289885, 503431532, 506573178, 509714824, 512856470, 515998114, 519139758, 522281401, 525423044, 528564686, 531706328, 534847969, 537989609, 541131249, 544272888, 547414527, 550556166, 553697803, 556839441, 559981077, 563122713, 566264349, 569405985, 572547619, 575689254, 578830888, 581972521, 585114154, 588255787, 591397419, 594539051, 597680682, 600822313, 603963943, 607105573, 610247203, 613388833, 616530462, 619672090, 622813718, 625955346, 629096974, 632238601, 635380228, 638521855, 641663481, 644805107, 647946732, 651088357, 654229982, 657371607, 660513231, 663654855, 666796479, 669938102, 673079726, 676221348, 679362971, 682504593, 685646215, 688787837, 691929459, 695071080, 698212701, 701354321, 704495942, 707637562, 710779182, 713920802, 717062421, 720204041, 723345660, 726487279, 729628897, 732770515, 735912134, 739053752, 742195369, 745336987, 748478604, 751620221, 754761838, 757903455, 761045071, 764186687, 767328304, 770469919, 773611535, 776753151, 779894766, 783036381, 786177996, 789319611]
CRITICAL_PROPOSALS = {(2, 0): [414213, 2414213], (2, 1): [1000000], (3, 0): [628051, 2757816], (3, 1): [273951, 1216760], (4, 0): [206209, 847837, 3302319], (4, 1): [468213, 1510223], (5, 0): [375951, 1078930, 3898021], (5, 1): [165726, 660735, 1826461]}

D = 10**6
S = 10**15
C0 = 1608
PI_LO, PI_HI = F(157,50), F(22,7)

def floor(x):
    return x.numerator // x.denominator
def ceil(x):
    return -floor(-x)
def fix(lo, hi=None):
    if hi is None: hi=lo
    return (floor(lo*S),ceil(hi*S))
def plus(a,b): return (a[0]+b[0],a[1]+b[1])
def minus(a,b): return (a[0]-b[1],a[1]-b[0])
def times(a,b):
    v=[x*y for x in a for y in b]
    return (min(v)//S,-((-max(v))//S))
def scale(a,k): return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def sqbr(a):
    assert a>=0
    n=isqrt(floor(a*S*S))
    return F(n,S),F(n+1,S)
def polyval(p,x): # ascending
    a=F(0)
    for c in p[::-1]: a=a*x+c
    return a
def polyrange(p,l,h): # l,h >=0
    lo=F(0); hi=F(0)
    for k,c in enumerate(p):
        a,b=c*l**k,c*h**k
        lo+=min(a,b);hi+=max(a,b)
    return lo,hi
def variations(p):
    z=[v>0 for v in p if v]
    return sum(a!=b for a,b in zip(z,z[1:]))

def phi_num(j,c):
    p=[0]*(j+2)
    for k in range(j+1):
        m=[1,0,-1,0][k%4] if c==0 else [0,-1,0,1][k%4]
        p[j-k+1]=comb(j,k)*m
    return p
def derivative_num(j,c):
    p=phi_num(j,c)
    z=[0]*(len(p)+1)
    for k,v in enumerate(p):
        if k:z[k-1]+=k*v
        z[k+1]+=(k-2*j)*v
    return z

def crit_ranges():
    out={}
    for j in range(2,6):
        for c in (0,1):
            p=phi_num(j,c);der=derivative_num(j,c)
            proposals=CRITICAL_PROPOSALS[j,c]
            assert variations(der)==len(proposals)
            a=[]
            for n in proposals:
                l,h=F(n-1,D),F(n+2,D)
                assert l>0 and polyval(der,l)*polyval(der,h)<0
                assert not a or a[-1][1]<l
                v=polyrange(p,l,h)
                lo=(1+l*l)**j;hi=(1+h*h)**j
                vals=[x/y for x in v for y in (lo,hi)]
                a.append((l,h,fix(min(vals),max(vals))))
            out[j,c]=a
            if j in (3,4):
                assert 2*sum(max(abs(v[0]),abs(v[1])) for l,h,v in a)<S
    # j=2: Re extrema +/-1/4; Im extremum -1/2 (identity or direct).
    assert derivative_num(2,0)==[-1,0,6,0,-1]
    assert derivative_num(2,1)==[0,-4,0,4,0]
    return out

# Semicircle estimate for T>=256, with the full q range 0<=q<=5/2
# covered by q=2*r^2/(1-r^4), 0<=r<=5/6.
def continuum():
    A=[1,2,-3,8,-3,2,1]
    B=[1,-2,2,6,-6,6,2,-2,1]
    e=F(5,256)
    n=1000
    min_margin=None
    for i in range(n):
        l,h=F(5*i,6*n),F(5*(i+1),6*n)
        al=polyrange(A,l,h)[0]
        bl=polyrange(B,l,h)[0]
        assert al>0 and bl>0
        # lower bound on Im K0
        klo=PI_LO**2/F(256)*(1-h**4)*(1+l)**4*(1-h*h)*al*bl/(1+h**4)**6
        # upper bounds on moduli |I2|,|I3|,|I4| and pi*sqrt(q)
        i2=PI_HI/F(4)*(1-l)**2*(1+h*h)/sqbr(1-h**8)[0]
        v=(1-l**4)/(1+l**4)
        i3=PI_HI/F(16)*v*sqbr(v)[1]
        i4=(PI_HI/F(32)*sqbr(1+14*h**4+h**8)[1]*
            (1-l**4)*sqbr(1-l**4)[1]/((1+l**4)**2*sqbr(1+l**4)[0]))
        y=PI_HI*sqbr(2*h*h/(1-h**4))[1]
        b=y+sqbr(F(2))[1]*(i2+2*i3+i4)
        margin=klo-e*b-4*e*e
        assert margin>0, ('continuum',i,margin)
        min_margin=margin if min_margin is None else min(min_margin,margin)
    print('continuum:',n,'intervals; margin >',floor(min_margin*10**9),'/10^9',flush=True)

# Normalized Bessel J_3(z) = (z/2)^3 / 6 times the alternating series.
# Each absolute term is bracketed at fixed decimal scale by exact integer division.
# The alternating remainder is bounded by the first omitted term once terms decrease.
def bessel_sign(a,b):
    # Sufficient precision is empirically chosen; interval signs, not this choice, certify.
    scale=10**(a//(2*b)+100)
    low=high=scale
    sl=sh=scale
    k=0
    while True:
        den=4*b*b*(k+1)*(k+4)
        num=a*a
        low=low*num//den
        high=(high*num+den-1)//den
        k+=1
        if num<=den and high<=scale//10**30:
            if k%2: sl-=high
            else: sh+=high
            assert sl>0 or sh<0, ('Bessel indecisive',a,b,k)
            return 1 if sl>0 else -1
        if k%2:
            sl-=high;sh-=low
        else:
            sl+=low;sh+=high
        assert k<10000

def bessel_brackets():
    brackets=[(n-1,n+2) for n in BESSEL_PROPOSALS]
    assert F(brackets[0][0],D)>F(63,10) and F(brackets[0][1],D)<F(64,10)
    # No earlier root: for z<=3.3 alternating series is positive;
    # next zero at least pi away.  Consecutive brackets cannot skip a root.
    assert F(64,10)-PI_LO<F(33,10)
    for i,(l,h) in enumerate(brackets):
        assert F(h-l,D)<PI_LO
        if i:assert brackets[i-1][1]<l and F(h-brackets[i-1][0],D)<2*PI_LO
        s,t=bessel_sign(l,D),bessel_sign(h,D)
        assert s==(-1)**i and t==-s, ('Bessel',i,l,h,s,t)
    print('Bessel:',len(brackets),'exact alternating-series brackets',flush=True)
    return brackets

def z_upper(b):
    # For C>=C0 compare to Bessel equation with frequency
    # sqrt(1-U^2/C0^2) on [0,U].
    # On increasing branch choose smallest integer u (in units 1/D)
    # with u^2*(1-u^2/(C0 D)^2)>=b^2.
    cd=C0*D
    lo=b;hi=isqrt(cd*cd//2)
    def good(u):return u*u*(cd*cd-u*u)>=b*b*cd*cd
    assert good(hi)
    while hi-lo>1:
        m=(lo+hi)//2
        if good(m):hi=m
        else:lo=m
    assert good(hi) and hi*hi*2<=cd*cd
    return hi

def endpoint(A,B,jmax):
    # u=A/B; u/(u+i)^j=A B^(j-1)(A-iB)^j/(A^2+B^2)^j.
    d=A*A+B*B
    x,y=A,-B
    bp=1;dp=d
    out={}
    for j in range(2,jmax+1):
        x,y=x*A+y*B,y*A-x*B
        bp*=B;dp*=d
        coef=A*bp*S
        out[j]=((coef*x//dp,-((-coef*x)//dp)),
                (coef*y//dp,-((-coef*y)//dp)))
    return out

def range_sum(a,b,lo,hi,cr,jmax):
    # a,b are integer z bounds in units 1/D.
    A=a*a*hi.denominator**2; B=D*D*hi.numerator**2
    C=b*b*lo.denominator**2; E=D*D*lo.numerator**2
    assert A*E<=C*B
    x=endpoint(A,B,jmax);y=endpoint(C,E,jmax)
    out={}
    for j in range(2,jmax+1):
        row=[]
        for c in (0,1):
            v=(min(x[j][c][0],y[j][c][0]),max(x[j][c][1],y[j][c][1]))
            for l,h,k in cr[j,c]:
                if A*h.denominator<=h.numerator*B and C*l.denominator>=l.numerator*E:
                    v=(min(v[0],k[0]),max(v[1],k[1]))
            row.append(v)
        out[j]=row
    return out

def compact(brackets,cr):
    zl=[l for l,h in brackets]
    zu=[z_upper(h) for l,h in brackets]
    inv_l_hi=[0];inv_b_lo=[0]
    for l,h in brackets:
        inv_l_hi.append(inv_l_hi[-1]+ceil(F(D*D*S,l*l)))
        inv_b_lo.append(inv_b_lo[-1]+floor(F(D*D*S,h*h)))
    def check(lo,hi,kind,M):
        k=bisect_left(zl,ceil(M*hi*D))
        assert k<len(zl) and k<400
        jmax=5 if kind=='der' else 4
        sums={j:[(0,0),(0,0)] for j in range(2,jmax+1)}
        for a,b in zip(zl[:k],zu[:k]):
            v=range_sum(a,b,lo,hi,cr,jmax)
            for j in range(2,jmax+1):
                for c in (0,1): sums[j][c]=plus(sums[j][c],v[j][c])
        z=F(zl[k],D)
        def ta(p):
            return (hi/z)**(2*p)*(1+z/((2*p-1)*PI_LO))
        tails={p:ta(p) for p in range(2,6)}
        tzlo=max(F(0),F(1,16)-F(1,2*C0)-F(inv_l_hi[k],S))
        tzhi=max(F(0),F(1,16)-F(inv_b_lo[k],S))
        sums[2][0]=plus(sums[2][0],fix(max(F(0),lo*lo*tzlo-3*tails[3]),hi*hi*tzhi))
        sums[2][1]=plus(sums[2][1],fix(-2*tails[2],F(0)))
        for j in range(3,jmax+1):
            sums[j][0]=plus(sums[j][0],fix(F(0),tails[j-1]))
            sums[j][1]=plus(sums[j][1],fix(-j*tails[j],F(0)))
        r2,i2=sums[2];r3,i3=sums[3];r4,i4=sums[4]
        Y=fix(F(0),hi*hi/C0)
        if kind=='der':
            r5,i5=sums[5]
            v=minus(minus(times(r3,r4),times(i3,i4)),
                    minus(times(plus(Y,r2),r5),times(i2,i5)))
            return v[0]
        v=minus(plus(times(plus(Y,r2),i4),times(i2,r4)),scale(times(r3,i3),2))
        return v[0] if kind=='pos' else -v[1]

    regions=[(F(4),F(59,10),'neg',4),(F(59,10),F(25,4),'der',4),
             (F(25,4),F(8),'pos',4),(F(8),F(150),'pos',4),
             (F(150),F(256),'pos',3)]
    result=[]
    for a,b,kind,M in regions:
        stack=[(a,b)]
        count=0;worst=None
        while stack:
            l,h=stack.pop()
            margin=check(l,h,kind,M)
            if margin>0:
                result.append((l,h,kind,M,margin))
                count+=1
                worst=margin if worst is None else min(worst,margin)
            else:
                assert h-l>F(1,10**7), ('compact',l,h,kind,margin)
                mid=(l+h)/2
                stack.extend([(mid,h),(l,mid)])
        print('compact:',str(a),str(b),kind,'boxes',count,'margin >',worst,'/10^15',flush=True)
    print('compact total:',len(result),'boxes',flush=True)
    return result

if __name__=='__main__':
    assert 4**2*F(1,1)/F(63,10)**2 < F(41,100) and (1+F(41,100))**2<2
    assert (F(5,2)-1)**2>2
    assert PI_HI**2*F(35,4)<100
    assert 2*F(5,6)**2/(1-F(5,6)**4)>F(5,2)
    cr=crit_ranges()
    print('critical brackets and TV bounds PASS',flush=True)
    continuum()
    br=bessel_brackets()
    compact(br,cr)
    print('ALL UNIFORM CHECKS PASS',flush=True)
