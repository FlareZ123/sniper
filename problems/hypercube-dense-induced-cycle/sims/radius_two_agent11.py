"""All-dimension finite-state radius-two certificate, Agent 11, 2026-12-04."""
from collections import Counter
START=('S',)
PORTS=(3,5,6,9,12,10)
HIGH={13,21,22}

def step(s,i):
    if s[0]=='S':return ('P',0,1) if i else ('Z',1)
    if s[0]=='Z':return ('P',s[1],0) if i else ('Z',1-s[1])
    if s[0]=='P':return ('T',s[2],1^i,3*s[1])
    assert s[0]=='T'
    return ('T',s[1],s[2]^i,(s[3]+i)%6)

def output(s):
    if s[0] in ('S','Z'):return 2
    if s[0]=='P':return 12+6*(1^s[2])+2
    _,f,q,b=s
    return 12*q+6*(q^f)+b

def path(s):
    q,a,b=s//12,(s//6)%2,s%6
    A,B=15*a,PORTS[b]
    D=A^B
    U=A^(1<<(D.bit_length()-1) if s in HIGH else D&-D)
    return (A,U,B) if q==0 else (A,A|16,U|16,B|16,B)

def cover(s,r):
    return sum(1<<t for t in range(32) if any((t^u).bit_count()<=r for u in path(s)))

COVER=[[cover(s,r) for s in range(24)] for r in range(3)]

def next_state(X,i):
    return tuple(frozenset(step(s,i) for s in X[j]) |
                 (frozenset(step(s,1-i) for s in X[j-1]) if j else frozenset())
                 for j in range(3))

def all_dimensions():
    init=(frozenset([START]),frozenset(),frozenset())
    layer={(init,0)};seen=set();sizes=[];n=0
    while layer:
        sizes.append(len(layer))
        for X,depth in layer:
            if depth==2:
                mask=0
                for j,S in enumerate(X):
                    for s in S:mask|=COVER[2-j][output(s)]
                assert mask==(1<<32)-1,(n,X,mask)
        seen.update(layer)
        layer={(next_state(X,i),min(2,depth+1)) for X,depth in layer for i in [0,1]}-seen
        n+=1
    assert len(seen)==503
    assert sizes==[1,2,4,8,16,32,55,74,76,69,60,52,32,12,6,3,1]
    print('all dimensions: 503 reachable triples PASS',sizes)

def direct_type(x,m):
    q=x.bit_count()%2
    a=(x>>1).bit_count()%2
    p=(x&-x).bit_length()-1 if x else m
    b=2 if p>=m-1 else (3*(p%2)+(x>>(p+2)).bit_count())%6
    return 12*q+6*a+b

def cycle(m):
    C=[]
    for i in range(1<<m):
        x=i^(i>>1)
        s=START
        for j in range(m):s=step(s,(x>>j)&1)
        t=output(s)
        assert t==direct_type(x,m)
        P=path(t)
        if i%2==0:P=P[::-1]
        C.extend((x<<5)|v for v in P)
    return C

def verify(C,n):
    S=set(C);L=len(C)
    assert len(S)==L>3 and all(0<=x<1<<n for x in S)
    for i,x in enumerate(C):
        assert {x^(1<<j) for j in range(n)}&S=={C[(i-1)%L],C[(i+1)%L]}
    U=set(S)
    for r in range(n+1):
        if len(U)==1<<n:return r
        U|={x^(1<<j) for x in U for j in range(n)}
    raise AssertionError

if __name__=='__main__':
    all_dimensions()
    c4=[0,1,3,7,6,14,12,8]
    c5=[0,1,3,7,6,14,10,26,27,25,29,21,20,16]
    assert verify(c4,4)==verify(c5,5)==1
    for n in range(2,18):
        C=[0,1,3,2] if n<=4 else c4 if n==5 else c5 if n==6 else cycle(n-5)
        r=verify(C,n)
        assert r<=2
        print(n,len(C),r)
