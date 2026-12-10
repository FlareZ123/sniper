"""Exact signed-digit reachability in Z[t]/(t^4-4*t^3+9*t^2-10*t+5)."""
from collections import deque
ZERO=(0,0,0,0)
def divide(s,z):
    a,b,c,d=s
    a+=z
    if a%5:
        return None
    e=-a//5
    return (b-10*e,c+9*e,d-4*e,e)
def multiply(t):
    a,b,c,d=t
    return (-5*d,a+10*d,b-9*d,c+4*d)
def closure(P=14,N=13):
    start=(ZERO,0,0)
    todo=deque([start])
    seen={start}
    while todo:
        s,p,n=todo.popleft()
        assert not (s==ZERO and p-n==1)
        for z in range(n-N,P-p+1):
            t=divide(s,z)
            if t is None:
                continue
            assert multiply(t)==(s[0]+z,*s[1:])
            v=(t,p+max(z,0),n+max(-z,0))
            if v not in seen:
                seen.add(v)
                todo.append(v)
    for s,p,n in seen:
        for z in range(n-N,P-p+1):
            t=divide(s,z)
            if t is not None:
                assert (t,p+max(z,0),n+max(-z,0)) in seen
    return seen
if __name__=="__main__":
    S=closure()
    assert len(S)==3385
    print("PASS:",len(S),"reachable states; no accepting carry")
