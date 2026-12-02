"""Construct and verify optimal clustered three-arm spider schedules."""
from itertools import combinations_with_replacement

def formula(L):
    a,b,d=sorted(L)
    return (a+2*b+2*d+5)//4,(a+2*b+2*d+7)//4

def clustered_schedule(L):
    L=tuple(sorted(L)); R=[i+1 for i in L]; M,C=formula(L)
    for j,k in ((1,2),(2,1)):
        x=R[0]//2; l=(R[k]+x)//2; r=R[j]//2
        if l+r==C:
            return construct([(0,0,x),(k,x,l)],[(j,0,r)],False)
    for j,k in ((1,2),(2,1)):
        x=R[0]//2; l=(R[k]+x)//2; r=(R[j]+1)//2
        if l+r==C and r>=2:
            return construct([(0,0,x),(k,x,l)],[(j,0,r)],True)
        l=R[j]//2; r=(R[k]+x+1)//2
        if l+r==C and r>=2 and r>x:
            return construct([(j,0,l)],[(0,0,x),(k,x,r)],True)
    raise AssertionError(L)

def construct(left,right,terminal):
    l=left[-1][2]; r=right[-1][2]; events=[]; witness=None
    for side,arms in enumerate((left,right)):
        for i,u,v in arms:
            for j in range(u+1,v+1):
                special=terminal and side==1 and j==r
                t=l-j if side==0 else l+j-1-int(special)
                depth=2*j-u-1-int(special)
                events.append((t,i,depth))
    events.sort()
    if terminal:
        assert events[-1][0]==events[-2][0]
        witness=events.pop(-2)
    return events,witness

def direct_check(L,events,witness):
    L=tuple(sorted(L)); vertices=[(-1,0)]+[(i,d) for i,a in enumerate(L) for d in range(1,a+1)]
    def dist(a,b): return abs(a[1]-b[1]) if a[0]==b[0] else a[1]+b[1]
    assert [t for t,*_ in events]==list(range(len(events)))
    for i,(t,a,d) in enumerate(events):
        assert (a,d) in vertices
        assert all(dist((a,d),(b,e))>=t-s+1 for s,b,e in events[:i])
    assert len({a for _,a,_ in events})==len([a for i,(_,a,_) in enumerate(events) if i==0 or events[i-1][1]!=a])
    if witness:
        t,a,d=witness
        assert t==len(events)-1
        assert all(dist((a,d),(b,e))>=t-s+1 for s,b,e in events)
    C=formula(L)[1]
    assert len(events)+bool(witness)==C
    assert all(any(dist(v,(a,d))<=C-1-t for t,a,d in events) for v in vertices)

def capacity_oracle(L):
    # Independent unrestricted mask DP; never uses window/length/cluster normal forms.
    m=len(L); best=[0,0]
    for c in (0,1):
        dp=[set() for _ in range(1<<m)]; tp=[set() for _ in range(1<<m)]
        dp[0].add((0,0))
        for mask in range(1<<m):
            for x,y in dp[mask]:
                best[0]=max(best[0],x+y+1-c)
                for i,a in enumerate(L):
                    if mask>>i&1: continue
                    out=dp[mask|1<<i]; term=tp[mask|1<<i]
                    for X in range(x+1,(a+x+c)//2+1): out.add((X,y))
                    for Y in range(y+1,(a+y+c)//2+1): out.add((x,Y))
                    for Y in range(max(y+1,1+c),(a+y+c+1)//2+1): term.add((x,Y))
                    for X in range(x+1,(a+x+c)//2+1):
                        for Y in range(y+1,(a+y+c+1)//2+1):
                            k=2*X+2*Y+min(X,Y)-x-y-2*c
                            if k<=a: out.add((X,Y))
                            if Y>=1+c and k-1-(Y<=X)<=a: term.add((X,Y))
            for x,y in tp[mask]:
                best[1]=max(best[1],x+y+1-c)
                for i,a in enumerate(L):
                    if mask>>i&1: continue
                    for X in range(x+1,(a+x+c)//2+1): tp[mask|1<<i].add((X,y))
    return best[0],max(best)

if __name__=='__main__':
    count=0
    for L in combinations_with_replacement(range(1,13),3):
        assert capacity_oracle(L)==formula(L),L
        count+=1
    print('PASS formula vs unrestricted capacity oracle',count)
    count=0
    for L in combinations_with_replacement(range(1,31),3):
        events,w=clustered_schedule(L)
        direct_check(L,events,w)
        count+=1
    print('PASS literal distance, clustering and terminal coverage',count)
