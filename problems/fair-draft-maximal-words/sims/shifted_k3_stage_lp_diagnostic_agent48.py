#!/usr/bin/env python3
"""Exploratory finite LP for mixtures of permutation-round stages.

Floating point is used only to discover candidate proportions. A theorem
must separately certify an explicit rational construction and exact defects.
"""
from fractions import Fraction
from itertools import permutations
import json
import numpy as np
from scipy.optimize import linprog

ARCS=((0,1),(0,2),(1,0),(1,2),(2,0),(2,1))
PERMS=tuple(permutations(range(3)))


def block(u,p):
    u=list(u)
    d=[0]*6
    for k,x in enumerate(reversed(p),1):
        for a,(i,j) in enumerate(ARCS):
            if x==i:
                d[a]-=k
                u[a]=max(u[a]-1,0)
            elif x==j:
                d[a]+=k
                u[a]+=1
            else:
                d[a]+=u[a]
    return tuple(u),tuple(d)


def main():
    start,_=block((0,)*6,(0,1,2))
    transitions={}
    loops={}
    pending=[start]
    while pending:
        u=pending.pop()
        if u in transitions:
            continue
        transitions[u]=set()
        loops[u]=[]
        for p in PERMS:
            v,a=block(u,p)
            if v==u:
                loops[u].append((p,a))
            else:
                transitions[u].add(v)
                pending.append(v)
    paths=[]
    def dfs(path):
        u=path[-1]
        if not transitions[u]:
            paths.append(path)
        else:
            for v in sorted(transitions[u]):
                dfs(path+[v])
    dfs([start])
    results=[]
    for path in paths:
        columns=[(u,p,a) for u in path for p,a in loops[u]]
        A=np.array([a for u,p,a in columns]).T
        result=linprog([-3]*len(columns),A_ub=A,b_ub=np.ones(6),bounds=(0,None),method='highs')
        assert result.success,result.message
        used=[]
        for x,(u,p,a) in zip(result.x,columns):
            if x>1e-8:
                used.append({'u':u,'p':''.join(str(t+1) for t in p),'a':a,
                             'x':str(Fraction(float(x)).limit_denominator(10000))})
        results.append({'ratio':-result.fun,'path':path,'used':used})
    print(json.dumps({'states':len(transitions),'paths':len(paths),
                      'best':sorted(results,key=lambda r:-r['ratio'])[:5]},indent=2))


if __name__=='__main__':
    main()
