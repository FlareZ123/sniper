#!/usr/bin/env python3
"""Exact replay of unrestricted rank n-1, r=0, including silent draws.
Only equal-rate label permutations are grouped; all word masses are exact.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache


def norm(x,r,k):
    return sum(sorted((r,)+tuple(c for g in x for c in g),reverse=True)[:k])


def marks(x,groups):
    for i,((w,_),block) in enumerate(zip(groups,x)):
        for c,m in Counter(block).items():
            b=list(block);b[b.index(c)]+=1
            yield c,w,m,x[:i]+(tuple(sorted(b,reverse=True)),)+x[i+1:]


@lru_cache(maxsize=200000)
def events(x,groups,k):
    base=norm(x,1,k)
    A=B=0
    for _,w,m,y in marks(x,groups):
        d=norm(y,0,k)-base
        assert d in (0,1), (x,y,d)
        A+=w*m*(d==1)
    D=norm(x,0,k)==base-1
    return A,D


def masses(groups,T,silent=0):
    events.cache_clear()
    n=sum(m for _,m in groups); k=n-1
    Q=silent+sum(w*m for w,m in groups)
    state={tuple((0,)*m for w,m in groups):1}
    result=[]; states=transitions=0
    for t in range(T+1):
        nxt=defaultdict(int); A=D=L=G=H=allpos=boundary=0
        for x,mass in state.items():
            alpha,delta=events(x,groups,k)
            occupied=sum(c>0 for g in x for c in g)
            assert delta==(occupied<=n-2)
            A+=mass*alpha;D+=mass*delta
            allpos+=mass*(occupied==n);boundary+=mass*(occupied==n-2)
            if silent:
                nxt[x]+=mass*silent
            for c,w,m,y in marks(x,groups):
                nxt[y]+=mass*w*m
                ay,dy=events(y,groups,k)
                L+=mass*w*m*max(0,alpha-ay)
                if delta and not dy:
                    assert occupied==n-2 and c==0
                    G+=mass*w*m*ay;H+=mass*w*m
                transitions+=1
            states+=1
        assert sum(state.values())==Q**t
        result.append((A,D,L,G,H,allpos,boundary))
        state=nxt
    return result,states,transitions


def verify():
    total=states=transitions=0
    cases=[
        (((1,4),),18),(((1,1),(2,1),(3,1),(200,1)),19),
        (((1,2),(100,2)),20),(((1,1),(7,1),(29,1),(151,1)),17),
        (((1,1),(2,1),(5,1),(20,1),(100,1)),13),
        (((1,3),(1000,2)),19),(((1,2),(5,2),(37,2)),17),
        (((1,5),(100,1)),19),(((2,5),(3,2)),19),
        (((1,4),(30,4)),19),(((1,7),(1000,2)),18),
        (((1,10),(50,2)),15),(((30,12),(47,8)),12),
    ]
    for groups,T in cases:
        n=sum(m for _,m in groups);Q=sum(w*m for w,m in groups)
        ws=sorted(w for w,m in groups for _ in range(m));b=F(ws[0],Q);delta=F(ws[0]+ws[1],Q)
        c=F(n-2,n-1);lam=n*b*(1-b)/(n-1)
        assert lam<=c*delta
        seq,s,m=masses(groups,T);states+=s;transitions+=m
        for t in range(T):
            A,D,L,G,H,U,V=seq[t];A1,D1,*_=seq[t+1]
            # Exact forms of every central inequality in the proof.
            assert n*A >= (n-1)*Q*(Q**t-D)
            assert U*D <= Q**t*V
            assert H>=Q*delta*V
            assert L<=Q**2*lam*U
            assert G>=c*Q*H
            assert H==Q*D-D1
            assert A1>=Q*A-L+G
            assert A1*D>=A*D1
            total+=1
        seq,s,m=masses(groups,min(T,11),silent=17);states+=s;transitions+=m
        for t in range(len(seq)-1):
            # B_original = 17*D (raw masses), since active B vanishes.
            A,D,*_=seq[t];A1,D1,*_=seq[t+1]
            assert A1*D>=A*D1
            total+=1
    print(f'PASS {total} adjacent literal-norm comparisons, {states} equal-rate orbit states, {transitions} exact mark classes, {len(cases)} unequal/equal-rate vectors')


if __name__=='__main__':
    verify()
