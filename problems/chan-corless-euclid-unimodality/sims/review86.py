#!/usr/bin/env python3
"""Independent exact finite/constant check for A99's Euclid proof (A86).
Uses a single scalar iterate in a fixed radix for each row, and exact
endpoint means (no rounding grid) on independently evaluated tilt cells.
"""
from fractions import Fraction as Q
from math import ceil


def poly_small(t):
    p = [0, 1]
    for _ in range(t):
        q = [0] * (2*len(p)-1)
        for i, x in enumerate(p):
            q[i] += x
            for j, y in enumerate(p):
                q[i+j] += x*y
        p = q
    return p


def packed_row(t):
    d = 2**t
    # E_t(1) <= 2^d, from E_{t+1}(1) <= E_t(1)^2.
    width = (d+8)//8
    B = 256**width
    z = B
    for _ in range(t):
        z *= 1+z
    z += 1
    buf = z.to_bytes((d+1)*width, 'little')
    a = [int.from_bytes(buf[i:i+width], 'little') for i in range(0,len(buf),width)]
    assert sum(a) < B
    return a


def finite():
    count=0
    modes=[]
    for t in range(13):
        d=2**t
        a=packed_row(t)
        assert len(a)==d+1 and a[0]==a[1]==a[-1]==1 and min(a)>0
        m=a.index(max(a)); modes.append(m)
        assert all(a[j]<=a[j+1] for j in range(m))
        assert all(a[j]>=a[j+1] for j in range(m,d))
        assert all(a[j]**2>a[j-1]*a[j+1] for j in range(2,d))
        count += max(d-2,0)
        if t<=7:
            p=poly_small(t); p[0]+=1
            assert a==p
    assert count==8166
    print('finite LC comparisons',count,'modes',modes,flush=True)


C=poly_small(5)
D=1200

def endpoint(k):
    w=[c*k**i*D**(32-i) for i,c in enumerate(C)]
    return w,sum(w),sum(i*x for i,x in enumerate(w))


def moment(e0,e1,r):
    w0,s0,n0=e0; w1,s1,n1=e1
    # Exact common denominator for the two means, not rounded means.
    M=s0*s1; lo=n0*s1; hi=n1*s0
    assert lo<=hi
    lower=upper=0
    for i in range(33):
        u,v=i*M-hi,i*M-lo
        if r%2:
            l,h=u**r,v**r
        else:
            l=0 if u<=0<=v else min(u**r,v**r)
            h=max(u**r,v**r)
        # p_i in [w0[i]/s1,w1[i]/s0]. Multiply interval endpoints
        # according to sign, with a common denominator.
        lower += l*(w0[i]*s0 if l>=0 else w1[i]*s1)
        upper += h*(w1[i]*s1 if h>=0 else w0[i]*s0)
    den=M**(r+1)
    return Q(lower,den),Q(upper,den)


def cells():
    e0=endpoint(800); extended=central=0
    extrema={'vmin':None,'vmax':Q(0),'M3':Q(0),'M4/v^2':Q(0),'M6':Q(0)}
    for k in range(800,2000):
        e1=endpoint(k+1)
        v0,v1=moment(e0,e1,2)
        assert v1<=13,(k,v1)
        extended+=1
        if 900<=k<1800:
            assert v0>=8
            m3lo,m3hi=moment(e0,e1,3)
            _,m4=moment(e0,e1,4)
            _,m6=moment(e0,e1,6)
            assert -7<=m3lo<=m3hi<=7
            assert 4*m4<=13*v0*v0
            assert m6<=30000
            extrema['vmin']=v0 if extrema['vmin'] is None else min(extrema['vmin'],v0)
            extrema['vmax']=max(extrema['vmax'],v1)
            extrema['M3']=max(extrema['M3'],abs(m3lo),abs(m3hi))
            extrema['M4/v^2']=max(extrema['M4/v^2'],m4/v0**2)
            extrema['M6']=max(extrema['M6'],m6)
            central+=1
        e0=e1
    print('exact unrounded-mean cells',extended,central,flush=True)
    print('central extrema (diagnostic decimals)',{k:float(v) for k,v in extrema.items()},flush=True)
    v=lambda k:Q(endpoint(k)[1],D**32)
    m=lambda k:Q(endpoint(k)[2],32*endpoint(k)[1])
    assert v(800)>4500 and v(900)>26000
    assert Q(46,100)<m(900)<Q(49,100)
    assert m(1800)>Q(69,100)


def exp_interval(q):
    q=Q(q); n=max(48,2*ceil(q)+16)
    assert 0<=q<n+2
    term=Q(1); s=term
    for k in range(1,n+1):
        term*=q/k; s+=term
    tail=term*q/(n+1)/(1-q/(n+2))
    return s,s+tail


def constants():
    E=lambda x:exp_interval(x)[0]
    U=lambda x:exp_interval(x)[1]
    assert Q(46,100)*(1-Q(1,26000))>Q(45,100)
    assert Q(69,100)*(1-Q(1,26000))>Q(68,100)
    assert 1-Q(1,10000)>Q(99,100)
    assert U(Q(1,10))<Q(10,9)
    assert U(Q(1,4))<Q(13,5)
    assert U(Q(1,2))<Q(7,4)
    assert 4500*Q(19,32)>2500
    assert Q(1,64*2499)*Q(4,3)<Q(1,100000)
    assert Q(13,4)*13**2*30000<4100**2
    assert (Q(7,6)+Q(4100,120)*Q(15,100)**2)/(1-Q(13,2)*Q(15,100)**2)<Q(228,100)
    assert Q(228,100)/32+Q(1,100)<Q(9,100)
    d=8192
    assert Q(5,d)<Q(15,100)**3
    assert 64**2<25*d
    assert (2*Q(9,100)*64)**2<Q(13,100)**2*d
    assert 1-Q(13,100)**2/2>Q(9,10)
    assert 64<d
    assert Q(13,2)/(1-Q(13,2)*Q(16,d))<Q(66,10)
    assert Q(66,10)/32+Q(1,1000)<Q(22,100)
    L=[Q(8,10),Q(41,100),Q(13,100),Q(29,1000)]
    for i,v in enumerate(L,1):assert U(Q(22,100)*i*i)<1/v
    I0=2*sum(L); I2=2*sum(v*Q(i**3-(i-1)**3,3) for i,v in enumerate(L,1))
    assert I0>Q(27,10) and I2>Q(48,10)
    for a,c in [(Q(15,100),Q(1,10)),(Q(1,4),Q(7,100))]:
        b=4*(1-Q(25,48)*13*a*a)
        assert Q(99,100)*b/32>c and b*a*a<Q(1,4)
    for x in [Q(3,4),Q(3,2)]:assert 4*x/(1+x)**2>=Q(96,100)
    assert Q(216,1000)/(Q(22,7)**2)>Q(2,100)
    a0,a1,a2=Q(767,100),Q(1357,100),Q(2262,100)
    assert a0**6<25*d and a1*a1<Q(15,100)**2*d and a2*a2<Q(1,4)**2*d
    tails=[]
    for a,c in [(a0,Q(1,10)),(a1,Q(7,100)),(a2,Q(2,100))]:
        e=1/E(c*a*a)
        tails.append((e/(c*a),e*(a/c+1/(2*c*c*a))))
    bounds=[(Q(37,10000),Q(234,1000)),(Q(3,10**6),Q(52,100000)),(Q(81,10**6),Q(43,1000))]
    for (x,y),(u,v) in zip(tails,bounds):assert x<u and y<v
    assert Q(3,2)/d<Q(1,20)
    assert 16*d<364**2 and 2*364**3/E(40)<Q(1,10**6)
    assert 10*Q(22,7)<Q(57,10)**2
    S0=Q(57,10)+sum(x for x,y in bounds[1:])+Q(1,10**6)
    S2=Q(57,2)+sum(y for x,y in bounds[1:])+Q(1,10**6)
    T0=sum(x for x,y in bounds)+Q(1,10**6)
    T2=sum(y for x,y in bounds)+Q(1,10**6)
    assert S0<6 and S2<29 and T0<Q(4,1000) and T2<Q(28,100)
    assert 2*(T2*S0+T0*S2)<Q(3592,1000)<Q(9,10)/3*2*Q(27,10)*Q(48,10)
    print('all analytic constants PASS; exact conservative integral margin',float(Q(9,10)/3*2*I0*I2-2*(T2*S0+T0*S2)),flush=True)

if __name__=='__main__':
    finite(); cells(); constants()
