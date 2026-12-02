"""Output-only, two-marker window DP for explicit cooling spiders.
A phase records maximum reachable capacities; delayed caps can be clipped
when the next marker is revealed. All arithmetic is integer.
"""
from collections import Counter
from functools import lru_cache


def out(M): return M[1:3]
def cap(M): return (M[1]-1,M[2]-1)
def clip(z,b): return min(z[0],b[0]),min(z[1],b[1])

def mixed_cost(M,z,c):
    L,X,Y=M;x,y=z
    return 2*X+2*Y+min(X,Y)-x-y-2*c

def special_cost(S,z,c):
    L,X,Y=S;x,y=z
    if x==X:return 2*Y-y-c-1
    return mixed_cost(S,z,c)-1-int(Y<=X)


def phase_caps(q,closed,F,S):
    upper=(S[1],S[2]-1) if S else F
    b=tuple(map(cap,q))+(upper,)
    if closed and S:b+=(F,)
    return b


def initial(q,closed,F,S):
    z=((0,0),)+tuple(map(out,q))
    if closed and S:z+=(out(S),)
    b=phase_caps(q,closed,F,S)
    assert all(x<=u and y<=v for (x,y),(u,v) in zip(z,b))
    return q,closed,z


def pop_marker(state,succ,c,F,S):
    q,closed,z=state
    M=q[0]
    if mixed_cost(M,z[0],c)>M[0]:return
    tail=q[1:];z=z[1:]
    if closed:
        yield tail,True,z
        return
    # An open queue always has two future markers. The old trailing
    # phase is already partly filled; reveal its endpoint only now.
    assert len(q)==2
    yield tail,True,z+((out(S),) if S else ())
    for N in succ(q[-1]):
        zz=z[:-1]+(clip(z[-1],cap(N)),out(N))
        yield tail+(N,),False,zz
        yield tail+(N,),True,zz+((out(S),) if S else ())


def pure_step(states,L,c,F,S):
    ans=set(states)
    for q,closed,z in states:
        for j,((x,y),(u,v)) in enumerate(zip(z,phase_caps(q,closed,F,S))):
            X=min(u,max(x,(L+x+c)//2))
            Y=min(v,max(y,(L+y+c)//2))
            if X>x:ans.add((q,closed,z[:j]+((X,y),)+z[j+1:]))
            if Y>y:ans.add((q,closed,z[:j]+((x,Y),)+z[j+1:]))
    return ans


def complete(state,c,F,S):
    q,closed,z=state
    if q or not closed or z[-1]!=F:return False
    return not S or special_cost(S,z[0],c)<=S[0]


def run_window(counts,c,F,S,initial_states,successors):
    states=set(initial_states)
    if any(complete(s,c,F,S) for s in states):return True
    for L,k in sorted(counts.items()):
        if not k:continue
        groups=[set(),set()]
        for s in states:
            q,closed,z=s
            if q and q[0][0]<L:continue
            if q and q[0][0]==L:
                groups[1].update(pop_marker(s,successors,c,F,S))
            else:groups[0].add(s)
        states=set()
        for used,g in enumerate(groups):
            for _ in range(k-used):
                if not g:break
                g=pure_step(g,L,c,F,S)
                if any(complete(s,c,F,S) for s in g):return True
            states.update(g)
        if not states:return False
        if any(complete(s,c,F,S) for s in states):return True
    return any(complete(s,c,F,S) for s in states)


def ordinary_window(counts,c,F,S=None):
    lengths=tuple(sorted(L for L,n in counts.items() if n))
    upper=(S[1],S[2]-1) if S else F
    @lru_cache(None)
    def successors(prev):
        if prev is None:oldL=u=v=w=0
        else:oldL,u,v=prev;w=min(u,v)
        lo=max(2*w+1,(oldL+c)//2+1 if prev else 1)
        res=[]
        for L in lengths:
            if L<=oldL:continue
            R=L+c
            for X in range(max(u+1,lo),min(upper[0],R-1)+1):
                for Y in range(max(v+1,lo),min(upper[1],R-1)+1):
                    # Even at maximum allowed input, both increments
                    # must be positive, so this is a necessary cost.
                    if X+Y+min(X,Y)+2-2*c<=L:
                        res.append((L,X,Y))
        return tuple(res)
    def states():
        yield initial((),True,F,S)
        for A in successors(None):
            yield initial((A,),True,F,S)
            for B in successors(A):
                yield initial((A,B),True,F,S)
                if successors(B):yield initial((A,B),False,F,S)
    return run_window(counts,c,F,S,states(),successors)


def feasible(legs,c,target,terminal=False):
    H=max(legs);a,b=target
    if a<0 or b<0 or a>H+c-1 or b>H+c-1+int(terminal):return False
    if terminal and b<1+c:return False
    counts=Counter(legs)
    if not terminal:return ordinary_window(counts,c,target)
    for L in tuple(counts):
        # Terminal right increment consumes at least one event.
        if b-c>L:continue
        counts[L]-=1
        for X in range(a+1):
            if ordinary_window(counts,c,target,(L,X,b)):return True
        counts[L]+=1
    return False


def pure_states(legs,c):
    states={(0,0)}
    for L in sorted(legs):
        z=set(states)
        for x,y in states:
            z.add((max(x,(L+x+c)//2),y))
            z.add((x,max(y,(L+y+c)//2)))
        states=z
    return states


def pure_bounds(legs):
    # Additive-one theorem: P <= M <= P+1. W is a pure terminal
    # witness lower bound, with M <= max(P,W) <= CL <= max(P,W)+1.
    P=max(max(x+y+1-c for x,y in pure_states(legs,c)) for c in (0,1))
    W=0
    for L in set(legs):
        rest=list(legs);rest.remove(L)
        for c in (0,1):
            for x,y in pure_states(rest,c):
                z=(L+y+c+1)//2
                if z>y and z>=1+c:W=max(W,x+z+1-c)
    return P,W


def solve(legs,accelerate=True):
    if not legs:return 1,1
    H=max(legs)
    if accelerate:
        P,W=pure_bounds(legs);totals=(P+1,P)
    else:
        P=W=-1;totals=range(2*H,-1,-1)
    M=P
    for t in totals:
        if t==P:break
        if any(feasible(legs,c,(x,t-1+c-x)) for c in (0,1)
               for x in range(H+c-1,-1,-1) if 0<=t-1+c-x<=x):
            M=t;break
    if W>=M+1:return M,M+1
    for c in (0,1):
        for x in range(H+c-1,-1,-1):
            if feasible(legs,c,(x,M+c-x),True):return M,M+1
    return M,M


if __name__=='__main__':
    import sys
    print(*solve(tuple(map(int,sys.argv[1:]))))
