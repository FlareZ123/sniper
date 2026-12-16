"""Exact reversal-margin witnesses on P2, using the existing interval helpers."""
from check_pentagon77 import I,Q,sub,dot,cross,norm
from check_fan_order77 import P,s,E,C,margins

def reverse_margins(x,y):
    O=(I(Q(x,1000)),I(Q(y,1000)))
    a=[norm(sub(O,P[i]))-s[i] for i in range(5)]
    b=[norm(sub(O,P[i]))+s[i] for i in range(5)]
    d=[dot(sub(O,C[i]),E[i]) for i in range(5)]
    h2=[cross(E[i],sub(O,C[i])).sq() for i in range(5)]
    def step(j,z,tag):
        k=(j+1)%5
        if tag==('b',k):return a[k],('a',k)
        if tag==('a',j):return b[j],('b',j)
        diff=z-a[j]
        if diff.hi<0:return b[j],('b',j)
        assert diff.lo>0 and (z-d[j]).lo>0
        return -d[j]+h2[j]/(z-d[j]),None
    out=[]
    for i in range(5):
        z,tag=a[i],('a',i)
        for k in (3,2,1):z,tag=step((i+k)%5,z,tag)
        out.append(a[i]-z)
    return out

def sign(v):
    assert v.lo>0 or v.hi<0
    return v.lo>0
if __name__=='__main__':
    for x,y in [(810,5),(990,10),(920,44)]:
        A=margins(x,y);B=reverse_margins(x,y)
        F={i for i in range(5) if sign(A[i])};R={i for i in range(5) if sign(B[i])}
        assert bool(F)==bool(R)
        assert not F or len(F&R)==1
        print((x,y),'forward',sorted(F),'reverse',sorted(R),'margins reverse',B)
    print('PASS: reversal sign and strict-label intersection on the three certified anchors.')
