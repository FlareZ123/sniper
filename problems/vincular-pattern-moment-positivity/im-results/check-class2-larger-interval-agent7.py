#!/usr/bin/env python3
from fractions import Fraction as Q

def moments(q,N):
    v=[Q(1)];out=[Q(1),Q(1)]
    for n in range(2,N+1):
        tail=sum(v);pre=Q(0);w=[]
        for j in range(n):
            w.append(pre+q**j*tail)
            if j<n-1:
                pre+=v[j];tail-=v[j]
        v=w;out.append(sum(v))
    return out

def main():
    q=Q(1,8);L=Q(199,100);U=Q(8)
    p=moments(q,30)
    m=(1-q)**2-1/L-1/L**2
    D=(1+q)*(1+U)**2*(1+q*U)
    assert Q(2,3)*m/D>Q(3,10**5)
    assert p[13]/7**12<Q(3,1000)
    assert p[30]<3*10**24
    assert Q(7,1000)**2/2>Q(2,10**5)
    assert L/q-1==Q(373,25)
    assert 24*q/(1-2*q)==4
    assert 4*Q(3*10**24)/Q(373,25)**30<Q(8,10**11)
    assert Q(8,10**11)<Q(6,10**10)
    print("PASS: exact q=1/8 endpoint moment and signed-kernel bounds")
if __name__=="__main__":main()
