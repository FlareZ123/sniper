"""Independent checks of the logarithmic mixed-arm exchange theorem."""
from itertools import combinations_with_replacement
from random import Random


def mixed(u,v,a,b,c):
    return u+v+min(u,v)+a+b-2*c


def pure(u,a,c):
    return u+a-c


def exchange(u,v,a,b,X,Y,p,q,c):
    assert 0<a<=u and 0<b<=v and u<X and v<Y
    assert 0<p<=X-u and 0<q<=Y-v and X>=Y
    assert Y<=2*min(u,v)
    A=mixed(u,v,a,b,c); B=mixed(X,Y,p,q,c)
    r=min(a,2*(Y-v)+q)
    C=mixed(u,Y,a-r,b+q,c) if r<a else pure(Y,b+q,c)
    D=pure(X,p+r,c)
    assert C<=A and D<=B,(u,v,a,b,X,Y,p,q,c,r,A,B,C,D)
    return r


def exhaustive_exchange():
    n=0
    for c in (0,1):
        for u in range(1,7):
            for v in range(1,7):
                for Y in range(v+1,2*min(u,v)+1):
                    for X in range(max(Y,u+1),14):
                        for a in range(1,u+1):
                            for b in range(1,v+1):
                                for p in range(1,X-u+1):
                                    for q in range(1,Y-v+1):
                                        exchange(u,v,a,b,X,Y,p,q,c); n+=1
    return n


def event_cost(events,c):
    # Coordinates are side label indices i>=1; times are -i and i-1
    # for half-pivot, and -i,+i for head-pivot.
    if c:
        t=[-i if s==0 else i-1 for s,i in events]
        depth=lambda j: abs(2*j+1)//2+1
    else:
        t=[-i if s==0 else i for s,i in events]
        depth=lambda j: abs(j)+1
    a,z=min(t),max(t)
    return z-a+len(t)-1+min(depth(a),depth(z))


def literal_exchange():
    rng=Random(20261202); n=0
    for _ in range(30000):
        c=rng.randrange(2);u,v=rng.randint(1,100),rng.randint(1,100)
        if v>=2*min(u,v):continue
        Y=rng.randint(v+1,2*min(u,v));X=rng.randint(max(Y,u+1),300)
        a,b=rng.randint(1,u),rng.randint(1,v)
        p,q=rng.randint(1,X-u),rng.randint(1,Y-v)
        r=exchange(u,v,a,b,X,Y,p,q,c)
        # Arbitrary noncontiguous chunks of those maxima and sizes.
        al=[(0,i) for i in rng.sample(range(1,u),a-1)+[u]]
        ar=[(1,i) for i in rng.sample(range(1,v),b-1)+[v]]
        bl=[(0,i) for i in rng.sample(range(u+1,X),p-1)+[X]]
        br=[(1,i) for i in rng.sample(range(v+1,Y),q-1)+[Y]]
        A=al+ar;B=bl+br;C=al[r:]+ar+br;D=bl+al[:r]
        assert sorted(A+B)==sorted(C+D)
        assert event_cost(C,c)<=event_cost(A,c)
        assert event_cost(D,c)<=event_cost(B,c)
        n+=1
    return n


def improve(d,s,k):
    if k<d.get(s,10**9):d[s]=k


def ordinary_states(legs,c):
    m=len(legs); dp=[{} for _ in range(1<<m)];dp[0][(0,0)]=0
    for mask,d in enumerate(dp):
        for (x,y),k in d.items():
            for i,L in enumerate(legs):
                if mask>>i&1:continue
                e=dp[mask|1<<i];R=L+c
                # Allow skipping the arm so each state includes all subsets.
                improve(e,(x,y),k)
                for X in range(x+1,(R+x)//2+1):improve(e,(X,y),k)
                for Y in range(y+1,(R+y)//2+1):improve(e,(x,Y),k)
                for X in range(x+1,R):
                    for Y in range(y+1,R):
                        if mixed(X,Y,X-x,Y-y,c)>L:break
                        improve(e,(X,Y),k+1)
    return dp


def terminal_states(legs,c,dp):
    m=len(legs); dd=[{} for _ in range(1<<m)]
    for mask,d in enumerate(dp):
        for (x,y),k in d.items():
            for i,L in enumerate(legs):
                if mask>>i&1:continue
                R=L+c;e=dd[mask|1<<i]
                for Y in range(max(y+1,1+c),(R+y+1)//2+1):improve(e,(x,Y),k)
                for X in range(x+1,R):
                    for Y in range(max(y+1,1+c),R+1):
                        cost=mixed(X,Y,X-x,Y-y,c)-1-int(Y<=X)
                        if cost>L:break
                        improve(e,(X,Y),k+1)
    for mask,d in enumerate(dd):
        for (x,y),k in d.items():
            for i,L in enumerate(legs):
                if mask>>i&1:continue
                e=dd[mask|1<<i]
                improve(e,(x,y),k)
                for X in range(x+1,(L+c+x)//2+1):improve(e,(X,y),k)
    return dd


def all_state_check():
    rng=Random(75313); fixtures=[]
    for m in range(2,6):fixtures.extend(combinations_with_replacement(range(1,7),m))
    fixtures += [tuple(rng.randint(1,18) for _ in range(rng.randint(2,6))) for _ in range(100)]
    n=ordinary=terminal=0
    for legs in fixtures:
        H=max(legs)
        for c in (0,1):
            bound=(max(0,(H-2+2*c)//3)+1).bit_length()-1
            dp=ordinary_states(legs,c)
            # Exact reachability of each mask's arm set (allow skipped arms).
            for d in dp:
                assert all(k<=bound for k in d.values()),(legs,c,bound,d)
                ordinary+=len(d)
            dd=terminal_states(legs,c,dp)
            for d in dd:
                assert all(k<=bound+1 for k in d.values()),(legs,c,bound,d)
                terminal+=len(d)
            n+=1
    return n,ordinary,terminal


if __name__=='__main__':
    print('exhaustive exchange',exhaustive_exchange(),flush=True)
    print('literal exchange',literal_exchange(),flush=True)
    print('arm multisets and modes, ordinary states, terminal states',all_state_check(),flush=True)
