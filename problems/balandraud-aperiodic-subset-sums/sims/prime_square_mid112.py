from math import isqrt
from collections import Counter
F=lambda m:1+(m+1)**2//4
w=lambda n:n*n//4

def parts(n,k,m):
    if n==0:
        yield ()
    elif k and m and n<=k*m:
        for a in range(min(n,m),max(1,(n+k-1)//k)-1,-1):
            for z in parts(n-a,k-1,a):yield (a,)+z

def allocate(xs,p):
    d=p-1; used=0; ys=[]
    for x in xs:
        if d==0: ys.append(x); continue
        if w(x)<d:take=x
        else:take=next(i for i in range(1,x+1) if w(i)>=d)
        used+=take; d=max(0,d-w(take)); ys.append(x-take)
    if d: return None
    return used,tuple(ys)

def check_extraction(p):
    n=p*p//3+1; hist=Counter(); worst=None
    for xs in parts(n,p,p):
        a,ys=allocate(xs,p)
        s=tuple(sum(y>=j for y in ys) for j in range(1,p+1))
        res=allocate(s,p)
        assert res is not None,(p,xs,a,ys,s)
        b,_=res
        hist[a+b]+=1
        if worst is None or a+b>worst[0]:worst=(a+b,xs,a,b)
    assert sum(hist.values())=={11:8380,13:81097}[p]
    assert worst[0]<={11:18,13:17}[p]
    print('EXTRACTION PASS',p,sum(hist.values()),sorted(hist.items()),worst)

PS=(11,13,17,19,23,29,31)
BCAP={11:18,13:17,17:28,19:24,23:28,29:32,31:32}
def mmin(p):return 2*(p-max(i for i in range(p) if i*(i+1)<=p-1))+1
def maxa(N):return max(i for i in range(2*isqrt(N)+1) if F(i)<N)
def hneed(d):return next(i for i in range(1,2*isqrt(d)+4) if w(i)>=d)
def Q(c,L):
    q,s=divmod(c,L)
    return 1+(L-s)*(F(q)-1)+s*(F(q+1)-1)
def delta(N,m,l):
    c=m-l
    return 4*N+c*c+2*N*c-(m*m+2*m+4)
def dense_min(M):
    m=isqrt(2*M)-3
    while 2*F(m)<=M+1:m+=1
    return m

def structural():
    from fractions import Fraction as R
    # all strict rational gates used in structural estimates
    assert 121*23*R(1,64*33)>1+R(2,19)+R(4,19**2)
    assert (R(33,32)*6)**2<1+R(23*64,33)
    assert 3*R(197,330)**2>1 and 3*R(13,22)**2>1
    assert R(11,3)*R(206,627)>1+R(2,19)+R(4,19**2)
    assert 3*R(7,11)**2>1 # c/m >= 3/4-5/(4p) >= 7/11
    assert R(517,400)>1+R(2,51)+R(4,51**2)
    assert 2*R(16,165)*11>1+R(2,19)+R(4,19**2)
    assert 11*R(82,165)>1+R(2,19)+R(4,19**2)
    assert 910*R(1733,2500)<64*R(493,50)
    assert R(223,71)**2>R(493,50)
    # exp(7/2)>31 and exp(1733/2500)>2 via positive Taylor sums.
    from math import factorial
    assert sum(R(7,2)**j/factorial(j) for j in range(16))>31
    assert sum(R(1733,2500)**j/factorial(j) for j in range(16))>2
    for p in PS:
        N=p*p; b=BCAP[p]; ml=mmin(p); A=maxa(p); h=hneed(p-1); md=dense_min(p**3)
        assert 5*b<=N and 5*2*(p**2+p-1)<=p**3
        assert ml>=19 and min(p,ml//2+2)>=11
        assert A<=h-1 and 19*h<=7*ml and 11*h<=7*p
        if p>=17:
            sizes={17:(5,5,4),19:(6,6),23:(7,7),29:(8,8),31:(8,8)}[p]
            cost=max(h,sum(sizes)); q=max(sizes); k=len(sizes)
            assert sum(map(w,sizes))>=p-1
            assert N//3+1-cost>(k-1)*(h-1)+(p-k+1)*(q-1)
            assert 2*cost<=b
        aa=maxa(N)
        stop=4*N
        for m in range(max(ml,N//3+1),stop+1):
            a=max(a for a in range(aa+1) if min(p,m//2+2)*F(a)<F(m))
            c=m-a-b
            assert c>0 and N*Q(c,N)>=F(m),(p,m,a,c)
        assert delta(N,stop,aa+b)>=0 and N-aa-b-1>0
        l=max(a+hneed(p-F(a)) for a in range(A+1))
        assert delta(p,ml,l)>=0 and p-l-1>0
        for a in range(A+1):
            for B in range(max(F(a),(p+1)//2),p):
                L=hneed(p-B)-1
                c=ml-a
                # B*Q(c,L) >= F(m), using the quadratic lower bound
                assert 4*B*L+B*c*c+2*B*L*c>=L*(ml*ml+2*ml+4)
                assert B>L and 2*B*c+2*B*L>=L*(2*ml+2)
            # dense extraction of a full L-coset
            bs=[(2*(p-F(a)),hneed(p-F(a))-1)]
            if p==11 and a==0:bs=[(20,3),(16,6)]
            for b0,L in bs:
                c=md-a-b0
                assert c>=0
                assert 4*p*L+p*c*c+2*p*L*c>=L*(md*md+2*md+4),(p,a,b0,L,c)
                assert p>L and 2*p*c+2*p*L>=L*(2*md+2)
        assert md>3*(p-1) and (md-3*(p-1))**2*p>md*md
        assert 100*((2*p-3)*md-4*p*(p-1))>=47*2*p*md
        print('STRUCTURE PASS',p,'m_min',ml,'dense_min',md,'large_b',b,'line_h',h)

# Fourier collision upper bound and exact energy test.
def clog2pow(A,B=1,e=64):
    A=A**e; B=B**e
    k=max(0,A.bit_length()-B.bit_length())
    return k+(A>B<<k)
def energy_bound(M,r,d=None):
    a=2*r*r*clog2pow(M-1)
    if d is not None:
        assert d<M
        a=min(a,r*r*clog2pow((M-1)*d,M-d))
    return a # /910

def weightedp(p,M,r,h,n,A):
    u=(5*A+910*n-1)//(910*n)
    V=910*n*u-A
    if V<=0:return False
    W=sum(max(0,u-j*j)**2 for j in range(-(r-1)//2,(r+1)//2))
    bound=4*(p-2)*(h-1)//(p-1)
    return r*h*V*V>M*910**2*W*(n+bound)

if __name__=='__main__':
    for p in (11,13):check_extraction(p)
    structural()
