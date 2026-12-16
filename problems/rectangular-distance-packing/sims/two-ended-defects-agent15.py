#!/usr/bin/env python3
"""Exact local and global regression for two-ended bad-pair bound."""
from itertools import product

def states(a):
    w=2*a; L=w+1; g=[0]+[v for j in range(a) for v in (w-2*j,2*j+1)]
    m=[m for m in range(1<<a) if not m&(m<<1)]
    E=[sum(1<<(2*j) for j in range(a) if v>>j&1) for v in m]
    O=[x<<1 for x in E]
    rev=lambda x: int(f'{x:0{w}b}'[::-1],2)
    adj=lambda x,y:not (x&(y<<1|y>>1))
    S=[(x,y) for x in E for y in O if adj(x,y)]
    def word(s):
        p=s[0]|s[1]; p|=p<<1
        return [(p>>i&1)^(i%2) for i in g]
    Y={s:word(s) for s in S}
    B={s:{k for k in range(L) if y[k] and y[(k+2)%L]} for s,y in Y.items()}
    N=[s for s in S if B[s]]; NS=set(N)
    V=[a-j if i%2==0 else j+1 for j in range(a) for i in (2*j,2*j+1)]
    U=lambda x:sum(t for i,t in enumerate(V) if x>>i&1)
    D=a*(a+1)//2
    for s,b in B.items():
        assert all(2<=k<=L-3 for k in b)
        if s[0]==0 or s[1]==0:assert all(k%2==0 for k in b)
    T={s:[] for s in N}; local=0; alltrans=0
    for x,y in S:
        for z in E:
            if x&z or not adj(y,z):continue
            s=(x,y); d=(rev(y),rev(z));assert d in B
            cov=x|z|(y<<1)|(y>>1)
            ts=[a-j for j in range(a) if not cov>>2*j&1]
            cost=sum(ts)
            assert cost==D-L*y.bit_count()+U(y)-U(x)-U(d[1])+U(d[0])
            yy=Y[s][1:]+Y[s][:1]
            for t in ts:
                assert yy[2*t]==0 and yy[L-2*t]==1
                yy[2*t]=1;yy[L-2*t]=0
            assert yy==Y[d]
            birth={k for k in B[d] if k+1 not in B[s]}
            death={k for k in B[s] if k-1 not in B[d]}
            for b in birth:
                assert any(b in (2*t,2*t-2) for t in ts)
                for k in death:
                    assert any(k in (L-2*t+1,L-2*t-1) for t in ts)
                    assert (a-1)*(b-k+1)<=(2*a-5)*cost,(a,s,d,ts,b,k)
                    local+=1
            alltrans+=1
            if s in NS and d in NS:T[s].append((d,cost))
    M=(a+1)**2//4; H=(a-1)//2; M0=M-H
    rho_num=2*a-5;rho_den=a-1
    left=max(rho_den*max(B[s])+rho_num*U(s[1]) for s in N if s[0]==0)
    right=max(-rho_den*min(B[s])+rho_num*U(s[0]) for s in N if s[1]==0)
    assert left==rho_den*(2*a-4)+rho_num*M0,(a,left)
    assert right==left-rho_den*2*a
    return N,T,B,U,alltrans,local

def baseline(a,n):
    L=2*a+1;D=a*(a+1)//2
    c=[0]*L
    for k in range(a):c[2*k]=k//2+1;c[2*k+1]=max(0,(a-1-k)//2)
    c[2*a]=a//2
    q,r=divmod(n,L)
    return q*D+max(sum(c[(i+j)%L] for j in range(r)) for i in range(L))

def check(a):
    N,T,B,U,trans,local=states(a);L=2*a+1;D=a*(a+1)//2
    rn=2*a-5;rd=a-1;M0=(a+1)**2//4-(a-1)//2
    for tb,td in product(range(1,a+1),repeat=2):
        assert 2*min(tb,a-1)-2*max(1,a-td)+1<=tb+td
    # Maximize count and separately minimize rd*max(initial bad starts)+rn*W.
    dp={s:(0,rd*max(B[s])) for s in N if not s[0]}
    tests=0;improvements=0
    for n in range(0,2*a*a+1):
        for s,(p,f) in dp.items():
            if s[1]:continue
            assert rd*(n+1)<=f-rd*min(B[s])+rd, (a,n,s,f)
            tests+=1
            if p>baseline(a,n):
                R=L*baseline(a,n)-n*D
                assert rd*(n+1)<=rd*(2*a-7)+rn*(2*M0-L-R),(a,n,p,R)
                improvements+=1
        nd={}
        for s,(p,f) in dp.items():
            for d,c in T[s]:
                pp=p+s[1].bit_count();ff=f+rn*c
                if d not in nd:nd[d]=(pp,ff)
                else:nd[d]=(max(nd[d][0],pp),min(nd[d][1],ff))
        dp=nd
    return trans,local,tests,improvements

if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 10
    for a in range(4,lim+1):
        print(a,check(a),flush=True)
