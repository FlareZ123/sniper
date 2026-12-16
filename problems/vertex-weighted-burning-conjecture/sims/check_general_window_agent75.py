"""General-window construction for long double-arm trees; exact replay."""
from collections import Counter, deque
from check_long_arms_agent75 import ball, neighbors


def construct_general(k,m,W):
    assert k>=2 and W>=1 and (k-1)*W <= 2*m and m <= k*W//2+W
    D=4*m-(2*k-1)*W
    balls=[]
    def add(i,d,r): balls.append(((i,d),r))
    def pair(i,a,b):
        add(i,k-a,a); add(i,-(k-b),b)
    i=0
    if D<=0:
        B=2*m+(W+1)//2
        z=B-(k-1)*W
        x=W//2
        rem=Counter({r:W for r in range(1,k)})
        rem[k-1]=z-x
        assert (W+1)//2<=z<=W
        singleton=W-2*x
    else:
        s=max((D+7)//8,m-k*W//2)
        B=k*W+s
        assert 1<=s<=W and s<=m
        if 4*s>=W:
            # Pair every slot of radius <k, allowing one discarded singleton if k,W odd.
            deficit=[(0,0)]*(W//2)
            rem=Counter({r:W for r in range(1,k)})
            if W%2 and k%2==0:
                deficit.append((0,k//2)); rem[k//2]-=1
            deficit=deficit[:m-s]
            assert len(deficit)<=2*s
            # Each radius-k core center has two neighbor positions for deficient pairs.
            j=0
            for _ in range(s):
                if j<len(deficit): pair(i,*deficit[j]); i+=1; j+=1
                add(i,0,k); i+=1
                if j<len(deficit): pair(i,*deficit[j]); i+=1; j+=1
            assert j==len(deficit)
            for r in range(1,k//2+1):
                z=k-r
                copies=min(rem[r],rem[z]) if r!=z else rem[r]//2
                for _ in range(min(copies,m-i)):
                    pair(i,r,z); i+=1
            assert i==m,(k,m,W,'large',i,m)
            return B,balls
        # Small s: radius-k triples + radius-(k-1) special modules.
        for _ in range(s):
            add(i+1,0,k)
            for j in (i,i+2): add(j,k,0); add(j,-k,0)
            i+=3
        M=m-i
        x=max(0,2*M-(k-1)*W)
        rem=Counter({r:W for r in range(1,k)})
        rem[k-1]-=x
        singleton=W-4*s-2*x
        assert singleton>=0
    # Common small-radius allocation: x special modules, deficient radius-one pairs adjacent.
    assert singleton>=0
    deficit=[]
    if k>=3:
        L=rem[1]-rem[k-1]
        assert 0<=L<=2*x
        for _ in range(L//2): deficit.append((1,1)); rem[1]-=2
        if L%2:
            assert k%2==0 and rem[k//2]%2
            deficit.append((1,k//2)); rem[1]-=1; rem[k//2]-=1
    assert len(deficit)<=x
    for h in range(x):
        add(i,0,k-1); add(i,k,0); add(i,-k,0); i+=1
        if h<len(deficit): pair(i,*deficit[h]); i+=1
    for r in range(1,k//2+1):
        z=k-r
        copies=min(rem[r],rem[z]) if r!=z else rem[r]//2
        for _ in range(min(copies,m-i)):
            pair(i,r,z);i+=1
    assert i==m,(k,m,W,'small',i,m)
    return B,balls


def verify(k,m,W,simulate=True):
    B,balls=construct_general(k,m,W)
    counts=Counter(r for _,r in balls)
    slots=Counter((B-i)//W for i in range(1,B+1))
    assert all(c<=slots[r] for r,c in counts.items()),(k,m,W,B,counts,slots)
    bad=Counter((B-1-i)//W for i in range(1,B))
    mark_cap=sum(c*(1 if r==0 else 8 if r==k else 2) for r,c in bad.items())
    leaf_cap=sum(c*(2 if r==k else 1) for r,c in bad.items())
    assert mark_cap<4*m or leaf_cap<2*m,(k,m,W,B,mark_cap,leaf_cap)
    if not simulate: return
    union=set()
    for v,r in balls: union.update(ball(v,r,m,k))
    assert len(union)==m*(2*k+1),(k,m,W,B,len(union))
    by_r={r:deque() for r in slots}
    for v,r in balls: by_r[r].append(v)
    activated=set(); due={}
    for i in range(1,B+1):
        for v in due.pop(i,[]):
            if v not in activated:
                activated.add(v); due.setdefault(i+W,[]).extend(neighbors(v,m,k))
        r=(B-i)//W
        if by_r[r]:
            v=by_r[r].popleft()
            if v not in activated:
                activated.add(v); due.setdefault(i+W,[]).extend(neighbors(v,m,k))
    assert len(activated)==m*(2*k+1)

if __name__=='__main__':
    total=0
    for k in range(2,13):
        for W in range(1,21):
            for m in range(((k-1)*W+1)//2,k*W//2+W+1):
                verify(k,m,W)
                total+=1
    print('PASS:',total,'exact general-window capacity and timed activation instances')
