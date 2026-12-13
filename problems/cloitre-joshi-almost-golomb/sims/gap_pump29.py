#!/usr/bin/env python3
"""Finite certificates for pumped packets; run with assertions enabled."""
from array import array
T8='0010000000001100010001000000000010001000000000010'
T10='00000000000000000000000000000000000000000000000000000000000100100000000000000000000000110101010000000010010101100000001101010010'
T12='000000000001011000000001000101000000000001010000000000000101001000000000000000000000000000000000000001100000010000000000010001100000000000010010'

def selector(s):
    if s%2: return (2,0,lambda m,p,d: p%2)
    if s==4: return (2,0,lambda m,p,d:m%2)
    if s==6: return (4,0,lambda m,p,d:int(p%4 in (1,2)))
    if s==8: return (7,0,lambda m,p,d:int(T8[7*(m%7)+p%7]))
    if s in (10,12):
        Q,P,F,tab=(2,1,6,T10) if s==10 else (3,3,4,T12)
        assert len(tab)==Q*P*(1<<F)
        def z(m,p,d):
            v=0
            for j in range(F):
                k=m-j//2-1-(s if j%2 else 0)
                v+=(d[k] if k>=0 else 0)<<j
            return int(tab[((m%Q)*P+p%P)*(1<<F)+v])
        return (Q if P in (1,Q) else Q*P,(F+1)//2,z)
    raise ValueError(s)

def build(s,N,z):
    a=array('I',range(s+2)); a.append(s+1)
    d=bytearray([1]*(s+1)+[0])
    m,p=s+1,s+2
    while p<N:
        l=d[m]+d[m-s]
        if l==1:
            a.append(m+1); d.append(1)
        elif l==2:
            k=z(m,p,d); a.extend((m+k,m+1)); d.extend((k,1-k))
        else: raise AssertionError((s,m,p,l))
        p+=l; m+=1
        assert p==a[m]+a[m-s] and a[p]==m
    return a,d

# s, parent, zero-digit period, suffix length, suffix, packet length, sign
CERTS=[(3,112,1,1,1,1,1),(4,368,2,3,2,2,1),(6,160,1,2,3,1,-1),
 (7,8192,6,7,7,1,1),(8,152,3,2,2,1,1),(9,5568,2,4,6,1,-1),
 (10,816,4,6,34,1,-1),(11,1552,10,2,0,1,-1),(12,1696,6,2,0,1,-1),
 (13,14080,1,4,14,1,-1),(15,16128,2,2,2,1,-1),(17,4288,8,2,0,1,-1),
 (19,19648,5,2,0,1,-1),(21,14976,3,4,7,1,1),(23,12528,2,1,1,1,1),
 (25,38336,5,2,3,1,1),(31,349184,1,1,0,1,-1)]

def check(row):
    s,p,k,l,t,L,delta=row;q,H,z=selector(s);R=4*s+4*H+12;T=R+2*s+2*H+10
    n=(p<<l)+t; b=p<<k
    assert p>=T and 0<=t and t+(L-1)*s<(1<<l)
    a,d=build(s,max(b+R+2,2*(n+L*s)+R+4),z)
    S=lambda n:a[n]+a[n-s]
    state=lambda x:(x%q,S(x)%q,bytes(d[x-R:x+R+1]))
    assert state(p)==state(b)
    for j in range(L):
        v=n+j*s;sign=delta*(-1)**j
        assert S(a[v])!=v
        assert d[v]-d[v-1]==sign
    assert a[S(n)+delta]==n
    assert a[S(n+L*s)+delta*(-1)**(L-1)]==n+L*s
    print('PASS',row,flush=True)

if __name__=='__main__':
    for row in CERTS:check(row)
    a,d=build(1,25,selector(1)[2]);m,p,L=18,25,4
    assert a[p]==m and a[m]+a[m-1]==p and p-m>=L and L>3
    assert all(d[i]==1 for i in range(p-L,p))
    assert all(a[a[n]+a[n-1]]==n for n in range(2,m+1))
    assert all(d[i]+d[i-1]>=1 for i in range(1,p))
    print('PASS gap-1 seed',list(a[:26]))
