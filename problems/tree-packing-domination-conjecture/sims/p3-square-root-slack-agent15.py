from collections import deque
from functools import lru_cache

def potential(m):
    d=len(m)-1; C=M=0
    for j in range(1,d):
        C+=m[d-j+1];M=max(M,C-j)
    return m[0]-1+M,M

def states(d):
    return [tuple([0]+[sum(abs(i-j)+1==r for j in range(d)) for r in range(1,d+1)]) for i in range(d)]

@lru_cache(None)
def transition(m):
    d=len(m)-1;phi,M=potential(m)
    assert sum(m)==d and min(m)>=0 and m[0]<=2 and m[1]<=2 and m[2]<=3<=d-2
    assert M<=1 and (M==0 or (m[0]==m[1]==0))
    C=t=0
    for j in range(1,d):
        C+=m[d-j+1];t=max(t,C-j+1)
    assert m[d]<=t<=min(2,sum(m[3:]))
    q=list(m);s=t
    for r in range(d,2,-1):
        z=min(s,q[r]);q[r]-=z;s-=z
    assert s==0 and q[d]==0
    def child(x):return (x,m[0],m[1]+t-x,m[2],*q[3:d])
    a,b=child(t),child(0)
    mid=child(1) if t==2 and m[0]==0 else None
    for x in range(t+1):
        assert potential(child(x))[0]==max(x-1,-m[0],-1)
    return a,b,mid,t

def strong(m):return m[0]>0 or m[1]==0

def children(m,k):
    a,b,mid,t=transition(m)
    if mid is not None and k>=2:return [mid,mid]+[b]*(k-2)
    return [a]+[b]*(k-1)

def check(d):
    H=d+3; K=2*H+3
    init=states(d);seen=set(init);q=deque(init)
    while q:
        m=q.popleft();a,b,mid,t=transition(m)
        for n in [a,b]+([mid] if mid is not None else []):
            if n not in seen:seen.add(n);q.append(n)
    @lru_cache(None)
    def h(m):
        assert strong(m)
        seen=set();cur=m;length=1
        while True:
            assert cur not in seen and length<=H
            seen.add(cur);a=children(cur,1)[0]
            s=potential(cur)[0]-(cur[0]-1)-potential(a)[0]
            if s:break
            assert strong(a);length+=1;cur=a
        return length
    for D in (1,2,3,7,20):
        def off(m):return h(m) if strong(m) else 1+D*H
        for m in seen:
            for k in range(1,D+1):
                c=children(m,k);s=potential(m)[0]-(m[0]-1)-sum(potential(x)[0] for x in c)
                assert s>=0 and 1+sum(off(x) for x in c)<=K*D*s+off(m)
    assert all(potential(m)[0]==-1 and not strong(m) for m in init)
    return len(seen),max(h(m) for m in seen if strong(m))
if __name__=='__main__':
    for d in range(5,15):
        print(d,check(d),flush=True);transition.cache_clear()
