from math import comb
from fractions import Fraction

def gadget(s,w):
    L=0
    while L*(L+1)//2 < w: L+=1
    assert 2*L+1<=s
    r=w-L*(L-1)//2
    weights=[0]*L+list(range(L))+[r]+[0]*(s-2*L-1)
    edges=[(i,L+j) for j in range(L) for i in range(L-1-j+int(r>j))]
    assert sum(weights)==w
    # Count normalized polynomial directly from independent sets of C.
    f=[0]*(max(weights+[0])*2+3)
    f[0]=1
    for v in weights:
        for j in range(v+1): f[j+1]+=(-1)**j*comb(v,j)
    for i,j in edges:
        v=weights[i]+weights[j]
        for k in range(v+1): f[k+2]+=(-1)**k*comb(v,k)
    assert f[:2]==[1,s] and not any(f[2:])
    # B is bipartite, with isolated hub; this gives connected complement C.
    assert all(i<L<=j<2*L for i,j in edges)
    return s+w

def main():
    count=0
    for s in range(1,41):
        L=(s-1)//2
        for w in range(L*(L+1)//2+1):
            assert gadget(s,w)==s+w
            count+=1
    assert 18**64 < 190571*17**61
    assert (185657+4335*64)//51==9080
    assert 64*65//2+9080==11160
    assert 11160-64-2==11094
    assert sum(Fraction(4**j, __import__('math').factorial(j)) for j in range(13))+Fraction(4**13,__import__('math').factorial(13))/(1-Fraction(4,14)) <55
    # Cores with t copies of A22 and one h=1 gadget; exact b=-1.
    for t in range(4,101):
        u=3*t-2
        L=(u-1)//2
        a=64*t+u+3
        b=2*(64*t+u)+3-134*t
        c=1+(64*t+u)-134*t+348*t
        assert (a,b,c)==(67*t+1,-1,281*t-1)
        assert 1-a+b-c==-348*t
        assert 9*t-2+L*(L+1)//2>=9*(t+1)-3
    print(f'{count} exact gadget polynomial checks; 97 interval and cubic checks; cutoff and exponential bound PASS')
if __name__=='__main__': main()
