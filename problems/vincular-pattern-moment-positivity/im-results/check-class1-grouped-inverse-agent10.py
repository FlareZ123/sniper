"""Exact certificate of the Class 1 grouped inverse contraction, 0<q<=4/5.
No floating point is used in acceptance conditions. Fixed-point intervals
contain all real values in each closed parameter rectangle, outward-rounded.
"""
from fractions import Fraction as F
S=15*(1<<60)
ONE=(S,S); ZERO=(0,0)
def I(n):return (n*S,n*S)
def add(a,b):return(a[0]+b[0],a[1]+b[1])
def sub(a,b):return(a[0]-b[1],a[1]-b[0])
def mul(a,b):
    p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]]
    return (min(p)//S,-((-max(p))//S))
def inv(a):
    assert a[0]>0
    return (S*S//a[1],-((-S*S)//a[0]))
def div(a,b):return mul(a,inv(b))
def absmax(a):return max(abs(a[0]),abs(a[1]))
def upper(a):return(a[1],a[1])
def lower(a):return(a[0],a[0])
def positive_sum(xs):
    out=ZERO
    for a in xs:out=add(out,a)
    return out

def box(q,x,N,K,D,a,mode):
    Q=[ONE]
    for i in range(K):Q.append(mul(Q[-1],q))
    t=[mul(x,Q[i]) for i in range(N+1)]
    z=[(v[0]*S//(S+v[0]),-((-v[1]*S)//(S+v[1]))) for v in t]
    H=[ONE];Ds=[ONE];P=[ONE]
    for j in range(1,N+1):
        Ds.append(div(Ds[-1],sub(ONE,Q[j])))
        P.append(mul(P[-1],add(ONE,t[j])))
    C=[]
    for i in range(N):
        row=[z[i]]
        for k in range(1,N-i):row.append(div(row[-1],sub(ONE,mul(z[i],Q[k]))))
        C.append(row)
    for j in range(1,N):
        H.append(sub(Ds[j],positive_sum(mul(C[i][j-i],H[i]) for i in range(j))))
    A=[(absmax(v),absmax(v)) for v in H]
    head=positive_sum(div(mul(Q[j],A[j]),P[j]) for j in range(N))
    def major(ti):
        v=ti
        for _ in range(a):v=mul(v,add(ONE,ti))
        return v
    CN=add(I(D),positive_sum(mul(major(t[i]),A[i]) for i in range(N)))
    assert t[N][1]<=S
    correction=sub(ONE,div(mul(I((1<<a)-1),mul(t[N],t[N])),sub(ONE,Q[2])))
    tail=div(mul(mul(CN,add(ONE,t[N])),Q[N]),mul(mul(sub(ONE,q),P[N]),correction))
    U=add(head,tail)
    if mode=='U':return U[1]
    qh=upper(q);xh=upper(x);qhpow=ONE;term=ONE;g=ONE
    for j in range(1,K+1):
        factor=sub(ONE,div(sub(ONE,qhpow),xh))
        term=mul(mul(term,qh),factor)
        g=add(g,term)
        qhpow=mul(qhpow,qh)
    g=add(g,div(mul(term,qh),sub(ONE,qh)))
    h=add(ONE,lower(x))
    for j in range(1,K+1):h=mul(h,add(ONE,div(lower(Q[j]),xh)))
    return div(mul(U,g),h)[1]

def check_rect(lo,hi,M,N,K,D,a,mode,target):
    assert (lo*S).denominator==(hi*S).denominator==1
    stack=[((int(lo*S),int(hi*S)),((0 if mode=='U' else S),M*S),0)]
    count=0;worst=0;depth=0;visits=0
    while stack:
        q,x,d=stack.pop();visits+=1
        v=box(q,x,N,K,D,a,mode)
        if v<target*S:
            count+=1;worst=max(worst,v);depth=max(depth,d);continue
        assert d<50,(q,x,d,v)
        if 8*(q[1]-q[0])*S>(x[1]-x[0])*max(S,x[0]):
            m=(q[0]+q[1])//2;assert q[0]<m<q[1]
            stack.append(((q[0],m),x,d+1));stack.append(((m,q[1]),x,d+1))
        else:
            m=(x[0]+x[1])//2;assert x[0]<m<x[1]
            stack.append((q,(x[0],m),d+1));stack.append((q,(m,x[1]),d+1))
    print('PASS',lo,hi,mode,count,'leaves',visits,'visits',depth,'depth','upper<',F(worst+1,S),flush=True)

def check_constants(lo,Q,D,Umax,M,a,csum,r_bound,Tmax):
    p=F(1);c=F(1);c_sum=F(0);r_sum=F(0);prod=F(1)
    for j in range(1,21):
        p*=1-Q**j;c*=Q**j/(1-Q**j);c_sum+=c
        prod*=1+Q**j*(1 if Q==F(1,2) else 4)
        r_sum+=c/((1+(1-Q**j)*(1 if Q==F(1,2) else 4))*prod)
    tail_ratio=Q**21/(1-Q**21);tail=c*tail_ratio/(1-tail_ratio)
    assert p*(1-Q**21/(1-Q))>1/F(D)
    assert c_sum+tail<csum and r_sum+tail<r_bound
    assert 1+r_bound*Umax<Umax
    assert (2*Q-1)/(1-Q)<=a
    assert (1+Umax*csum/((1+(1-Q)*M)*(1+lo*M)))/((1-Q)*(1+M))<Tmax

def main():
    q=F(1,3)
    assert (1-q)*(1-q*q)*(1-q**3/(1-q))>=F(136,243)
    assert F(1,2)+F(1,16)+F(243,136*720)<F(113,200)
    assert F(9,40)+F(1,16)+F(243,136*720)<F(29,100)
    assert F(9,16)*(1+F(29,100)/(1-F(113,200)))==F(15,16)
    bands=[(F(1,3),F(1,2),8,16,4,0,16,8,2,F(3,5),F(19,20)),
           (F(1,2),F(2,3),20,30,16,1,32,16,5,F(1,2),F(19,20)),
           (F(2,3),F(3,4),36,45,66,2,128,40,12,F(3,5),F(49,50)),
           (F(3,4),F(4,5),52,60,320,3,640,100,30,F(9,10),F(99,100))]
    for lo,hi,N,K,D,a,Umax,M,csum,r,Tmax in bands:
        check_constants(lo,hi,D,Umax,M,a,csum,r,Tmax)
        if hi!=F(1,2):check_rect(lo,hi,4,N,K,D,a,'U',F(Umax))
        check_rect(lo,hi,M,N,K,D,a,'T',Tmax)
    q=F(79,100);m=20;x=m+1-q
    assert 0<q<=F(4,5) and q.numerator>m+3
    assert 1+(1-q*q)*x-q*q*(1-q)**2*x*x==-F(2644590359921,10**12)
    print('PASS all constants and explicit rational q=79/100')
if __name__=='__main__':main()
