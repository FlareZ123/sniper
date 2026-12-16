from math import gcd
from functools import reduce

def fwht(a):
    a=list(a); s=1
    while s<len(a):
        for i in range(0,len(a),2*s):
            for j in range(i,i+s):
                x,y=a[j],a[j+s]; a[j]=x+y; a[j+s]=x-y
        s*=2
    return a

def data(r,P):
    L=1<<r; k=L//2
    a=[int(u in P) for u in range(L)]
    h=[-x for x in fwht(a)[1:]]; mn=min(h)
    D=tuple(v for v in range(1,L) if h[v-1]==mn)
    g=reduce(gcd,(x-mn for x in h),k)
    ge=gcd(g,k//2)
    T=sum(x-mn for x in h)
    assert T==len(P)-(L-1)*mn
    return D,T//g,T//ge,g

def census(r):
    L=1<<r; k=L//2; n=L-1
    want={1:[0,0],2:[0,0],3:[0,0]}; counts={i:0 for i in want}
    for mask in range(1,(1<<n)-1):
        P={u for u in range(1,L) if mask>>(u-1)&1}
        D,w,we,g=data(r,P)
        if len(D) not in want: continue
        if len(D)>=k//2: continue # strict small deletion hypothesis
        if len(D)==3 and D[0]^D[1]!=D[2]: continue
        counts[len(D)]+=1
        want[len(D)][0]=max(want[len(D)][0],w)
        want[len(D)][1]=max(want[len(D)][1],we)
    assert want[1]==[(k-1)**2,max((k-1)**2,4*(k-1))]
    if r>=4:
        assert want[2]==[k*(k-1)//2-1]*2
        assert want[3]==[16,16] # r=4,d=2,s=2
    print('census',r,counts,want)

def mul(a,b,s,poly):
    out=0
    while b:
        if b&1: out^=a
        b>>=1; a<<=1
        if a>>s: a^=poly
    return out

def walsh_construction(s,d):
    t=s-1; L=1<<d; Q=1<<s; mask=(1<<t)-1
    polynomials={2:0b111,3:0b1011,4:0b10011,5:0b100101,6:0b1000011}
    w=[mul(l&mask,l>>t,t,polynomials[t]) | ((1<<t) if l else 0) for l in range(L)]
    assert reduce(int.__xor__,w)&(1<<t)
    maxW=max(max(fwht([(-1)**((z&x).bit_count()%2) for x in w])) for z in range(1,Q))
    assert maxW<Q
    r=d+s
    P={(a<<d) for a in range(1,Q)}|{l|(w[l]<<d) for l in range(1,L)}
    D,tot,te,g=data(r,P)
    assert D==tuple(range(1,L)) and g==2 and tot==te==L*(Q-1)**2//2
    print('top',d,s,maxW,g,tot)

def lower_construction(d,s):
    L=1<<d; Q=1<<s
    P={a<<d for a in range(1,Q-1)}
    D,tot,te,g=data(d+s,P)
    assert D==tuple(range(1,L)) and g==2 and tot==te==L*Q*(Q-2)//2
    print('lower',d,s,tot)

if __name__=='__main__':
    census(3); census(4)
    for s in range(3,6):
        for d in range(2,2*s-1): walsh_construction(s,d)
    for d,s in [(2,2),(3,2),(5,3),(7,4),(8,5)]: lower_construction(d,s)
