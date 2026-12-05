"""Integer-only coefficient certificate for a connected domination valley.
Four disjoint private edges per A core; cyclic A/B incidence groups.
Run without python -O.
"""
from math import comb,isqrt
from functools import reduce
from time import monotonic

BITS=256
S=1<<BITS
L=4096
K=128
m,b,a,c,p=18,12,30,5,4
word=[a+((i+1)*c//m-i*c//m) for i in range(m)]
A=sum(word);B=m*b;E=2*b*A;n=(2*p+1)*A+B+E
ranks=(9417,9431,9497)
H0=A+B+128
ZERO=(0,0,0);ONE=(S,0,0)
def ceildiv(a,b):return -((-a)//b)
def add(a,b):return a[0]+b[0],a[1]+b[1],a[2]+b[2]
def mul(a,b):
    x,y,r=a;u,v,s=b
    return ((x*u-y*v)//S,(x*v+y*u)//S,
            ceildiv((abs(x)+abs(y))*s+(abs(u)+abs(v))*r+r*s,S)+2)
def scale(a,p,q=1):
    assert q>0
    return a[0]*p//q,a[1]*p//q,ceildiv(a[2]*abs(p),q)+2

def power(a,k):
    assert k>=0
    out=ONE
    while k:
        if k&1:out=mul(out,a)
        k//=2
        if k:a=mul(a,a)
    return out

def matmul(a,b):
    bt=list(zip(*b));out=[]
    for row in a:
        orow=[]
        for col in bt:
            x=y=r=0
            for (p,q,e),(u,v,f) in zip(row,col):
                x+=p*u-q*v;y+=p*v+q*u
                r+=(abs(p)+abs(q))*f+(abs(u)+abs(v))*e+e*f
            orow.append((x//S,y//S,ceildiv(r,S)+2))
        out.append(orow)
    return out

def matpow(a,k):
    t=len(a);out=[[ONE if i==j else ZERO for j in range(t)] for i in range(t)]
    while k:
        if k&1:out=matmul(out,a)
        k//=2
        if k:a=matmul(a,a)
    return out

def root():
    assert L>=4 and L&(L-1)==0
    c=0
    for _ in range(L.bit_length()-3):c=isqrt((S*(S+c))//2)
    s=isqrt(S*S-c*c)
    return c,s,L+4

def phi(z):
    h=scale(add(ONE,z),1,2)
    u=scale(add(scale(z,2),mul(z,z)),1,4)
    zpow=[ONE];hpow=[ONE]
    for i in range(2*p+2*b):
        zpow.append(mul(zpow[-1],z));hpow.append(mul(hpow[-1],h))
    base=mul(z,hpow[2*p+2*b]);priv=power(u,p)
    mats={q:[] for q in set(word)}
    for k in range(b+1):
        rows={q:[] for q in mats}
        for j in range(b+1):
            v=k+j
            g=add(base,scale(mul(priv,mul(zpow[v],hpow[2*b-v])),1,1<<v))
            bj=scale(zpow[b-j],comb(b,j),1<<b)
            for q in mats:rows[q].append(mul(power(g,q),bj))
        for q in mats:mats[q].append(rows[q])
    period=next(t for t in range(1,m+1) if m%t==0 and word==word[:t]*(m//t))
    P=mats[word[0]]
    for q in word[1:period]:P=matmul(P,mats[q])
    if m>period:P=matpow(P,m//period)
    return reduce(add,(P[i][i] for i in range(b+1)),ZERO)

def check():
    assert (n,A,B,E)==(18201,545,216,13080)
    assert word.count(a+1)==c and word.count(a)==m-c
    t=phi(ONE);assert t[0]+t[2]<3*S
    print('normalized total bounds ppb',(t[0]-t[2])*10**9//S,ceildiv((t[0]+t[2])*10**9,S),flush=True)
    assert H0-A>=128
    F=E-H0
    assert 9*F*(K+1)**2>=40*2*L*L
    # Conditional mean mu0 - omitted B + (p/3-1)*omitted A + F0/2.
    # Multiply all means by 6 so the check is integer-only.
    mu6=6*A*(1+p)+6*B+3*E
    min6=mu6-6*B+min(0,2*(p-3)*A)
    max6=mu6+max(0,2*(p-3)*A)+3*H0
    for j in ranks:
        dist6=6*L-max(abs(6*j-min6),abs(6*j-max6))
        assert dist6>0 and 2*dist6*dist6>=36*128*n
    err=1<<(BITS-37)
    sums=[t for _ in ranks];w=root();z=ONE;start=monotonic()
    for k in range(1,K+1):
        z=mul(z,w);val=phi(z)
        for i,j in enumerate(ranks):
            v=power(z,j);v=(v[0],-v[1],v[2]);u=mul(val,v)
            sums[i]=add(sums[i],scale(u,2))
        if k%32==0:print('frequencies',k,'elapsed',round(monotonic()-start,1),flush=True)
    intervals=[]
    for x in sums:
        lo=(x[0]-x[2])//L-err;hi=ceildiv(x[0]+x[2],L)+err
        intervals.append((lo,hi))
    for j,(lo,hi) in zip(ranks,intervals):
        print('coefficient',j,'normalized bounds (1e-12)',lo*10**12//S,ceildiv(hi*10**12,S),flush=True)
    assert intervals[0][0]>intervals[1][1] and intervals[2][0]>intervals[1][1]
    deg=[x+y for x,y in zip(word,word[1:]+word[:1])]
    assert min(deg)==60 and max(deg)==61
    assert 3*B*(S>>min(deg))<min(intervals[0][0],intervals[2][0])-intervals[1][1]
    print('PASS: strict valleys with and without core clique, order',n,'maximum degree without clique',max(max(deg),2*b+2*p))
if __name__=='__main__':check()
