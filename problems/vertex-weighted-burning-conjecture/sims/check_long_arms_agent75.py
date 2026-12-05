"""Exact cover construction and direct BFS replay for the long double-arm family."""
from collections import Counter, deque
from math import isqrt


def construct(k, t):
    assert k >= 2 and t >= 1
    m, W, s = k*k*t, (2*k+1)*t, (t+7)//8
    B = k*W+s
    # vertex = (module, signed depth); zero is the core.
    balls = []
    def add(i,d,r): balls.append(((i,d),r))
    def pair(i,a,b):
        add(i,k-a,a)
        add(i,-(k-b),b)
    i = 0
    for _ in range(s):
        add(i+1,0,k)
        for j in (i,i+2):
            add(j,k,0); add(j,-k,0)
        i += 3
    M = m-i
    x = max(0,2*M-(k-1)*W)
    remaining = Counter({r:W for r in range(1,k)})
    remaining[k-1] -= x
    assert 2*x+4*s <= W
    # Lay a special module next to every deficient pair.
    deficient = []
    if k>=3:
        for _ in range(x//2):
            deficient.append((1,1)); remaining[1]-=2
        if x%2:
            assert k%2==0 and W%2==1
            deficient.append((1,k//2)); remaining[1]-=1; remaining[k//2]-=1
    for h in range(x):
        add(i,0,k-1); add(i,k,0); add(i,-k,0); i+=1
        if h < len(deficient):
            pair(i,*deficient[h]); i+=1
    # Every remaining complementary pair covers a full module alone.
    for r in range(1,k//2+1):
        z=k-r
        copies=min(remaining[r],remaining[z]) if r!=z else remaining[r]//2
        for _ in range(min(copies,m-i)):
            pair(i,r,z); i+=1
    assert i==m,(k,t,i,m)
    used=Counter(r for _,r in balls)
    assert used[k]<=s and all(used[r]<=W for r in range(k))
    assert B*B > m*(2*k+1)*W and isqrt(m*(2*k+1)*W)==k*W
    assert (2*k-1)*W+8*(s-1)<4*m
    return m,W,B,balls


def neighbors(v,m,k):
    i,d=v
    if d==0:
        if i: yield (i-1,0)
        if i+1<m: yield (i+1,0)
        yield (i,1); yield (i,-1)
    else:
        sign=1 if d>0 else -1
        yield (i,d-sign)
        if abs(d)<k: yield (i,d+sign)


def ball(v,r,m,k):
    seen={v}; q=deque([(v,0)])
    while q:
        u,d=q.popleft()
        if d==r: continue
        for z in neighbors(u,m,k):
            if z not in seen:
                seen.add(z);q.append((z,d+1))
    return seen


def verify(k,t):
    m,W,B,balls=construct(k,t)
    union=set()
    for v,r in balls: union.update(ball(v,r,m,k))
    assert len(union)==m*(2*k+1),(k,t,len(union),m*(2*k+1))
    # Simulate earliest activation with one ignition slot per round.
    by_r={r:deque() for r in range(k+1)}
    for v,r in balls: by_r[r].append(v)
    activated=set(); due={}
    for time in range(1,B+1):
        for v in due.pop(time,[]):
            if v not in activated:
                activated.add(v)
                due.setdefault(time+W,[]).extend(neighbors(v,m,k))
        r=(B-time)//W
        if by_r[r]:
            v=by_r[r].popleft()
            if v not in activated:
                activated.add(v)
                due.setdefault(time+W,[]).extend(neighbors(v,m,k))
    assert len(activated)==m*(2*k+1),(k,t,len(activated))


def cap_check(k):
    # Interior and boundary modules, all possible centers and radii.
    m=7; marked={(i,d) for i in range(m) for d in (-k,-k+1,k-1,k)}
    for i in range(m):
        for d in range(-k,k+1):
            for r in range(k+1):
                assert len(ball((i,d),r,m,k)&marked)<=(1 if r==0 else 8 if r==k else 2)


if __name__=='__main__':
    for k in range(2,21): cap_check(k)
    for k in range(2,13):
        for t in range(1,21): verify(k,t)
    print('PASS: 19 complete radius-capacity instances; 220 exact cover and timed activation instances')
