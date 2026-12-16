#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the packing/connectivity lift theorem.
No solver or finite enumeration is a premise of the proof.
"""
def slack(k, M, r):
    l = -((M-r)//k)
    u = (r+M)//k
    return min(r-k*l,k*u-r)

def m_of(k,M):
    return 1 if M==k-1 else M-k+1

def threshold(k,L,p):
    if p==0: return k-1
    h = k-2*((k-1)//p)-1
    m = max(1,(h+L-1)//L)
    return k-1 if m==1 else k+m-1

def sufficient(k,L,p,M):
    m=m_of(k,M)
    q=L*m+(k-L*m)%2
    return p*max(k-q,0)<2*k

def leaf_data(k,L,p,M):
    m=m_of(k,M)
    q=L*m+(k-L*m)%2
    assert p*(k-q)>=2*k and q<=k-2
    t=(2*k+k-q-1)//(k-q)
    assert 3<=t<=min(p,k)
    rem=(t-2)*k-t*q
    assert rem>=0 and rem%2==0 and rem<=t*(k-2-q)
    D=[]
    for _ in range(t):
        d=min(k-2-q,rem)
        D.append(q+d);rem-=d
    assert rem==0 and sum(D)==(t-2)*k
    R=[[m]*(L-1)+[d-(L-1)*m] for d in D]
    for d,rs in zip(D,R):
        assert len(rs)==L and sum(rs)==d and d%2==k%2
        assert all(m<=r<=k-1 and r+k>M for r in rs)
        s=(k+d)//2
        assert 1<=s<k and 2*s-d==k
    route=[]
    for j in range(L):
        delta=sum(rs[j] for rs in R)%k
        a=1 if delta!=1 else 2
        b=(delta-a)%k
        assert 0<a<k and 0<b<k and (a+b-delta)%k==0
        route.append((a,b))
    assert sum(a+b for a,b in route)%k==0
    assert (t+sum(D)//k)%2==0 and sum(D)//k<t
    return t,R,route

if __name__=='__main__':
    nslack=ntest=nwitness=nthreshold=0
    for k in range(2,81):
        for M in range(k-1,2*k-1):
            assert min(slack(k,M,r) for r in range(1,k))==m_of(k,M)
            nslack+=1
        for L in range(1,k+3):
            for p in range(k+3):
                M=threshold(k,L,p)
                assert k-1<=M<=2*k-2 and sufficient(k,L,p,M)
                if M>k-1:
                    assert not sufficient(k,L,p,M-1)
                    leaf_data(k,L,p,M-1);nwitness+=1
                ntest+=1
        for p in range(k+3):
            if k==2: expected=True
            elif k==4: expected=p<=3
            else: expected=p<=2
            assert sufficient(k,1,p,k-1)==expected
            nthreshold+=1
    print(f'PASS {nslack} exact minimum-slack values; {ntest} sharp thresholds; {nwitness} lower-witness residue constructions; {nthreshold} unit-connectivity packing checks')
