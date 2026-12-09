"""Finite diagnostics for the weighted saturated-fan construction.
Fresh top-two labels are distinct, and the two root labels dominate all of them.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from math import factorial

def next_states(state, fresh):
    d=dict(state);f,g=fresh
    vals=sorted(tuple(d)+(f,g))
    for x,y in combinations(vals,2):
        if g>y or (g!=y and g>x) or (f!=y and f>x):continue
        if any(x<=v<y and t and t<y for v,t in state):continue
        out={v:(y if v<y else t) for v,t in state if v>=x}
        out[x]=y
        if y not in d:out[y]=0
        old=tuple(v for v in d if v<x or v in (x,y))
        yield (x,y),tuple(sorted(out.items())),old

def weights(pairs):
    h=len(pairs);A=2*h+1;B=A+1;root=((A,B),(B,0))
    actual={root:1};sim={(root,(A,)):1}
    for f,g in pairs:
        nxt=defaultdict(int);nsim=defaultdict(int)
        for state,m in actual.items():
            for xy,t,old in next_states(state,(f,g)):nxt[t]+=m
        for (state,S),m in sim.items():
            d=dict(state);assert set(S)<=set(d)
            above=sorted(v for v in d if v>g)
            below=sorted(v for v in d if v<g)
            assert len(above)>=2
            x0=max(f,below[-1] if below else f)
            choices=[(x0,g),(g,above[0]),(g,above[1])]
            for x in S:
                if x>g:
                    y=min(v for v in d if v>x)
                    choices.append((x,y))
            assert len(choices)==len(set(choices))
            available={xy:(t,old) for xy,t,old in next_states(state,(f,g))}
            assert set(choices)<=set(available)
            for j,xy in enumerate(choices):
                t,old=available[xy]
                if j<3:Snew=tuple(sorted((g,)+tuple(v for v in S if v>g)))
                else:Snew=tuple(v for v in S if v>=xy[0])
                nsim[(t,Snew)]+=m
        actual=nxt;sim=nsim
    # The tracked-root condition implies actual closure: last action uses A,B.
    a=actual[root];b=0
    for (state,S),m in sim.items():
        if S==(A,):
            assert state==root;b+=m
    assert a>=b
    return a,b

def pairs_from_order(order,h):
    p=[[] for _ in range(h)]
    for j,i in enumerate(order):p[i].append(2*h-j)
    return [tuple(reversed(x)) for x in p]

def exact(h):
    rem=[2]*h;order=[];total=Fraction(0);sim=Fraction(0);count=0
    def go(prob):
        nonlocal total,sim,count
        if len(order)==2*h:
            a,b=weights(pairs_from_order(order,h));total+=prob*a;sim+=prob*b;count+=1;return
        active=sum(x>0 for x in rem)
        for i,x in enumerate(rem):
            if x:
                rem[i]-=1;order.append(i);go(prob/active);order.pop();rem[i]+=1
    go(Fraction(1))
    formula=Fraction(1)
    for i in range(1,h):formula*=Fraction(h+2*i,i)
    assert sim==formula,(h,sim,formula)
    return total,sim,count

if __name__=='__main__':
    for h in range(1,5):
        print(h,*exact(h),flush=True)
    print('all weighted fan checks PASS')
