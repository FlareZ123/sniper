"""Polynomial-time exact cooling for explicitly represented spiders.
Three future ordinary mixed markers, four pure phases at most.
Standard-library implementation; high-degree worst-case polynomial.
"""
from collections import Counter
from functools import lru_cache


def m_input(M): return M[1:3]
def m_output(M): return M[3:5]


def targets(queue,final,special):
    out=tuple(m_input(M) for M in queue)
    if len(queue)<3:
        out+=(m_input(special) if special else final,)
        if special:out+=(final,)
    return out


def initial(queue,final,special):
    filled=tuple([(0,0)]+[m_output(M) for M in queue])
    if len(queue)==3:filled=filled[:-1]
    elif special:filled+=(m_output(special),)
    assert len(filled)==len(targets(queue,final,special))
    return queue,filled


def pop_marker(state,successors,final,special):
    queue,filled=state
    if not queue or filled[0]!=m_input(queue[0]):return
    tail=queue[1:]; z=filled[1:]
    if len(queue)<3:
        yield tail,z
        return
    # The phase after the third (old last) marker was not accessible.
    # It enters the window exactly when the first marker is consumed.
    start=m_output(queue[-1])
    yield tail,z+(start,)+((m_output(special),) if special else ())
    for M in successors(queue[-1]):
        yield tail+(M,),z+(start,)


def pure_step(states,L,c,final,special):
    out=set(states)
    for queue,filled in states:
        for j,(z,t) in enumerate(zip(filled,targets(queue,final,special))):
            for i in (0,1):
                v=min(t[i],max(z[i],(L+z[i]+c)//2))
                if v<=z[i]:continue
                zz=(v,z[1]) if i==0 else (z[0],v)
                out.add((queue,filled[:j]+(zz,)+filled[j+1:]))
    return out


def complete(state,final,special):
    queue,filled=state
    return not queue and filled==targets((),final,special)


def run_window(counts,c,final,special,initial_queues,successors):
    states={initial(q,final,special) for q in initial_queues}
    if any(complete(s,final,special) for s in states):return True
    for L,k in sorted(counts.items()):
        if not k:continue
        groups=[set(),set()]
        for s in states:
            q,z=s
            if q and q[0][0]<L:continue
            if q and q[0][0]==L:
                groups[1].update(pop_marker(s,successors,final,special))
            else:groups[0].add(s)
        states=set()
        for used,g in enumerate(groups):
            for _ in range(k-used):
                if not g:break
                g=pure_step(g,L,c,final,special)
                if any(complete(s,final,special) for s in g):return True
            states.update(g)
        if not states:return False
        if any(complete(s,final,special) for s in states):return True
    return any(complete(s,final,special) for s in states)


def ordinary_window(counts,c,final,special=None):
    lengths=tuple(sorted(L for L,n in counts.items() if n))
    upper=m_input(special) if special else final

    @lru_cache(None)
    def successors(prev):
        if prev is None:
            oldL=0;u=v=w=0
        else:
            oldL=prev[0];u,v=m_output(prev);w=min(u,v)
        # Every canonical ordinary mixed pair satisfies both inequalities.
        lo=max(2*w+1,(oldL+c)//2+1 if prev else 1)
        out=[]
        for L in lengths:
            if L<=oldL:continue
            R=L+c
            for X in range(max(u+1,lo),min(upper[0],R-1)+1):
                for Y in range(max(v+1,lo),min(upper[1],R-1)+1):
                    for x in range(u,X):
                        for y in range(v,Y):
                            if 2*X+2*Y+min(X,Y)-x-y-2*c<=L:
                                out.append((L,x,y,X,Y))
        return tuple(out)

    def queues(prefix=()):
        yield prefix
        if len(prefix)<3:
            for M in successors(prefix[-1] if prefix else None):
                yield from queues(prefix+(M,))

    return run_window(counts,c,final,special,queues(),successors)


def feasible(legs,c,target,terminal=False):
    H=max(legs);a,b=target
    if a<0 or b<0 or a>H+c-1 or b>H+c-1+int(terminal):return False
    if terminal and b<1+c:return False
    counts=Counter(legs)
    if not terminal:return ordinary_window(counts,c,target)
    # Guess the single exceptional terminal marker independently of its length.
    for L in tuple(counts):
        counts[L]-=1
        for y in range(b):
            for x in range(a+1):
                for X in range(x,a+1):
                    if X==x:cost=2*b-y-c-1
                    else:cost=2*X+2*b+min(X,b)-x-y-2*c-1-int(b<=X)
                    if cost>L:break
                    if ordinary_window(counts,c,target,(L,x,y,X,b)):return True
        counts[L]+=1
    return False


def solve(legs):
    if not legs:return 1,1
    H=max(legs);M=0
    for t in range(2*H,-1,-1):
        if any(feasible(legs,c,(x,t-1+c-x)) for c in (0,1)
               for x in range(H+c-1,-1,-1) if 0<=t-1+c-x<=x):
            M=t;break
    for c in (0,1):
        for x in range(H+c-1,-1,-1):
            if feasible(legs,c,(x,M+c-x),True):return M,M+1
    return M,M


if __name__=='__main__':
    import sys
    print(*solve(tuple(map(int,sys.argv[1:]))))
