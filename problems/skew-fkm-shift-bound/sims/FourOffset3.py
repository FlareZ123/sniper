"""Exact polynomial-part recurrence and integer constructor, c=4 four-run ribbons.
No external dependency for verification. Full degree N=r+s+4, normalization N!.
"""
from math import comb,prod,factorial
from fractions import Fraction as F

def rising(a,k):return prod(a+i for i in range(k))

def polyword(shifts):
    p=[1]
    for x in shifts:
        q=[0]*(len(p)+1)
        for i,v in enumerate(p):q[i]+=x*v;q[i+1]+=v
        p=q
    return p

def part(r,s):
    # Polynomial part of Q/C, C=(n+1)...(n+4)*binom(n,s).
    # A-B0-C0+D-q/(s+1)_3 from exact literal double sum.
    n,p=r+s,r*s; dr=rising(r+1,4); ds=rising(s+1,4); dn=rising(n,5)
    den=24*dr*ds*dn
    A=[0,6,11,6,1]
    B=polyword([-1,r,r+1,r+2])
    CC=[-144,-2*(s**3+12*s*s+65*s-18),-(s-6)*(s+11)*(s+1),2*(s+9)*(s+1)*(s+2),(s+1)*(s+2)*(s+3)]
    D0=r*r*s*s+7*r*r*s+18*r*r+r*s*s+11*r*s+54*r+36
    D1=-r*r*s-8*r*r+2*r*s*s+9*r*s-16*r+s*s+11*s-6
    D2=r*r-r*s+2*r+s*s+2*s+3
    D=[D0,D1-2*D0,D2-2*D1+D0,D1-2*D2,D2]
    # Numerators for q_j from (t+r)(t+s)J(t+1)-t^2 J(t)=t^2(t-1)(t-2)(t-3).
    q=[24*n**4+24*n**3*p+144*n**3+18*n*n*p*p+108*n*n*p+264*n*n+7*n*p**3+63*n*p*p+132*n*p+144*n+p**4+14*p**3+49*p*p+36*p,
       -(50*n**3+26*n*n*p+300*n*n+8*n*p*p+99*n*p+550*n+p**3+16*p*p+85*p+300),
       35*n*n+9*n*p+175*n+p*p+21*p+210,-(10*n+p+30),1]
    C=rising(n+1,4)*comb(n,s)
    scale=[den//24,den//dr,den//(6*ds),den//((dr//(r+4))*(ds//(s+4)))]
    Q=[]
    for i in range(5):
        num=scale[0]*A[i]-scale[1]*B[i]-scale[2]*CC[i]+scale[3]*D[i]-q[i]*(den//(rising(n+i,5-i)*rising(s+1,3)))
        v,rem=divmod(C*num,den);assert rem==0,(r,s,i)
        Q.append(v)
    return Q

def digits(H,bases):
    # Offset product mixed radix, including arbitrary unit bases.
    main=prod(bases); q,rem=divmod(H,main)
    if q:yield tuple(bases),q
    for i in range(len(bases)-1,-1,-1):
        main//=bases[i]; a,rem=divmod(rem,main)
        assert 0<=a<bases[i]
        if a:yield tuple(bases[:i])+(a,)+(1,)*(len(bases)-i-1),1
    assert rem==0

def quotword(shifts,k):
    p=polyword(shifts); q=[0]*5;q[4]=p[5]
    for i in range(4,0,-1):q[i-1]=p[i]-k*q[i]
    return q,p[0]-k*q[0]

def subtract(p,a,v,k):
    q,rem=quotword(a,k)
    for i,x in enumerate(q):p[i]-=v*x
    return v*rem

def construct(r,s,K,style=0,keep=False):
    p=part(r,s); orig=p.copy(); words=[]; H=rising(r+1,3)*r*s; S=min(r,s)
    if (r,s)==(1,1) and K>=4:
        a=(1,1,2,3,4);b=(1,2,3,4)
        assert subtract(p,a,1,0)==H
        q=polyword(b);assert p==[4*x for x in q]
        return True,None,(orig,[(0,a,1)],[(b,4)]) if keep else None
    for k in range(S):
        if k==0: bases=[K]*5; sign=[1]*5
        else:
            if k>=K:return False,('illegal',k),None
            d=K-k
            if style==0: bases=[k]*4+[d];sign=[-1]*4+[1]
            elif style==2: bases=[k,k,d,d,d];sign=[-1,-1,1,1,1]
            else:raise ValueError(style)
        total=0
        for offsets,v in digits(H,bases):
            a=tuple(k+sg*x for sg,x in zip(sign,offsets));assert v>0 and all(0<=x<=K for x in a)
            total+=subtract(p,a,v,k)
            if keep:words.append((k,a,v))
        assert total==H,(r,s,k,total,H)
        if k+1<S:
            H,rem=divmod(H*(r-1-k)*(s-1-k),(k+1)**2);assert rem==0
    before=p.copy();complete=[]
    for j in range(5):
        if p[j]<0:return False,(j,before,p),None
        for a,v in digits(p[j],[K]*(4-j)):
            a=(0,)*j+a;assert all(0<=x<=K for x in a)
            q=polyword(a)
            for i,x in enumerate(q):p[i]-=v*x
            if keep:complete.append((a,v))
    assert p==[0]*5
    return True,None,(orig,words,complete) if keep else None

def count(r,s,t):
    f=lambda a,j:comb(j+a-1,a) if j else 0
    return sum(comb(l-j+2,2)*(f(r,t)-f(r,j))*(f(s,t)-f(s,l)) for j in range(t) for l in range(j,t))

def val(r,s,t):
    H=rising(r+1,3)*r*s;p=part(r,s);q=F(sum(x*t**j for j,x in enumerate(p)))
    for k in range(min(r,s)):
        q+=F(H,t+k)
        H=H*(r-1-k)*(s-1-k)//(k+1)**2
    return q*rising(t,r)*rising(t,s)

def cap(r,s):
    h=max(r,s,5)
    return h-1+int((r==s and r>=5) or (r==5 and s<5))

def exception_derivative(s):
    t=-4;r=5;H=rising(6,3)*5*s;p=part(r,s)
    q=F(sum(x*t**j for j,x in enumerate(p)))
    for k in range(s):
        q+=F(H,t+k);H=H*(r-1-k)*(s-1-k)//(k+1)**2
    return q*prod(t+i for i in range(4))*prod(t+i for i in range(s))

if __name__=='__main__':
 import sys,time
 first,last=map(int,sys.argv[1:]) if len(sys.argv)==3 else (1,255)
 if first==1:
    assert [exception_derivative(s) for s in range(1,5)]==[2880,-109440,1572480,-8916480]
    literal_checks=0
    for r in range(1,11):
        for s in range(1,11):
            for t in range(1,r+s+6):
                assert val(r,s,t)==factorial(r+s+4)*count(r,s,t),(r,s,t)
                literal_checks+=1
    print('PASS literal count',literal_checks,'evaluations; four derivative obstructions',flush=True)
 start=time.time();tot=0;styles=[0]*8
 for r in range(first,last+1):
    for s in range(1,256):
        K=cap(r,s);tot+=1
        # All finite pairs pass one of styles 0 or 2 (both exact transport).
        for style in (0,2):
            ret=construct(r,s,K,style)
            if ret[0]:styles[style]+=1;break
        else:raise AssertionError((r,s,K,ret[1]))
    if r%16==0:print('row',r,'tests',tot,'seconds',round(time.time()-start,1),flush=True)
 print('PASS finite rows',first,last,tot,'style counts',styles,flush=True)
 if last==255:
    tails=[(256,1),(1,256),(256,2),(2,256),(256,3),(3,256),(256,256),(256,128),(128,256),(512,1),(1,512),(512,2),(2,512),(1000,3),(3,1000),(1000,1000)]
    for r,s in tails:assert construct(r,s,cap(r,s),0)[0],(r,s)
    print('PASS',len(tails),'tail diagnostics',flush=True)
