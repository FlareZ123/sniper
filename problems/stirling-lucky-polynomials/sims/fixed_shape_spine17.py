#!/usr/bin/env python3
"""Literal fixed-plan fiber and nested-spine diagnostics; stdlib only.

Usage: python fixed_shape_spine17.py [max_coordinate_count] (default 7).
Checks are finite evidence, not the proof of the all-order inequalities.
"""
from collections import defaultdict
from itertools import product
from math import factorial
from sys import argv


def carry(c):
    q, x = [], 0
    for y in c:
        x = max(0, x+y-1)
        q.append(x)
    return q


def moves(c):
    n = len(c)
    q = carry(c)
    e = q[-1]
    q += list(range(e-1, -1, -1))
    top = max((i for i,x in enumerate(c) if x==1), default=-1)
    for j in range(max(0,top),n):
        if c[j] and (c[j]==2 or j==top):
            b = next(i for i in range(j,len(q)) if q[i]==0)
            yield j,b,b-j,c[:j]+(c[j]-1,)+c[j+1:]


def histories(c):
    if not any(c):
        yield (),(),()
        return
    for j,b,d,v in moves(c):
        for w,l,ep in histories(v):
            yield (d,)+w, (j,)+l, (b,)+ep


def plan(c,l,ep):
    seen, shape, inherited = {}, [], []
    for t,(j,b) in enumerate(zip(l,ep)):
        if c[j]==1:
            shape.append(-2)
            inherited.append(b)
        elif j not in seen:
            seen[j]=t
            shape.append(-1)
        else:
            shape.append(seen[j])
    return tuple(shape),tuple(inherited)


def audit_spine(c,w,shape,inherited,group):
    n = len(c)
    e = carry(c)[-1]
    p = sum(c)-e
    P = p-sum(b<n for b in inherited)
    E = e-sum(b>=n for b in inherited)
    h = (P+1)//2
    assert len(group)<=factorial(h)
    close = {o:t for t,o in enumerate(shape) if o>=0}
    reserve = set(inherited)
    state = c
    remaining = group
    blocks = {}  # (a,b) -> list of counted exterior openings, and terminal flag
    num_splits = 0
    old_states = {}
    used_times = {}
    total_sides = 0
    split_checks = 0
    stop = None
    for t,s in enumerate(shape):
        q = carry(state)
        old_states[t]=state
        # All previous contributing excursions stay unchanged.
        for (a,b),block in blocks.items():
            assert state[a:b+1]==block['state']
            assert (a==0 or q[a-1]==0) and q[b]==0 and all(q[a:b])
            assert b not in reserve
        opts = defaultdict(list)
        for l,ep in remaining:
            opts[l[t],ep[t]].append((l,ep))
        if s!=-1:
            assert len(opts)==1
            j,b=next(iter(opts))
            assert b in reserve
            reserve.remove(b)
            state=state[:j]+(state[j]-1,)+state[j+1:]
            continue
        internal=[(j,b) for j,b in opts if b<n]
        external=[(j,b) for j,b in opts if b>=n]
        assert len(external)<=1
        if E==0 or not external:
            stop=t
        for j,b in internal:
            assert b not in reserve
            a=max((i+1 for i in range(j) if q[i]==0),default=0)
            z=sum(x==2 for x in state[a:b+1])
            assert 0< w[t] <= 2*z-1
            assert q[-1]==E  # no still-reserved exterior closes at this opportunity
            data=blocks.setdefault((a,b),{'state':state[a:b+1],'z':z,'opps':[],'final':False})
            assert z==data['z']
            if stop is not None:
                assert not data['final']
                data['final']=True
            else:
                data['opps'].append(t)
        if stop is not None:
            if E>0:
                total_sides+=len(internal)
            else:
                assert P%2==0
                if num_splits:
                    assert total_sides<=P//2
                else:
                    assert total_sides+len(internal)<=h
            break
        total_sides+=len(internal)
        j,b=external[0]
        C=j+w[close[t]]
        assert C<b and b not in reserve and C not in reserve
        # Every member of the chosen branch has the reserved closing endpoint.
        remaining=opts[j,b]
        assert all(ep[close[t]]==C for l,ep in remaining)
        used_times[t]=(j,b,C,E)
        reserve.add(C)
        E-=1+(C>=n)
        P-=C<n
        num_splits+=C<n
        state=state[:j]+(state[j]-1,)+state[j+1:]
    if stop is None:
        stop=len(shape)
        assert E==P==0
    assert len(remaining)>0
    assert sum(x['z'] for x in blocks.values())<=P//2
    for (a,b),data in blocks.items():
        z=data['z']
        times=data['opps']; K=len(times); I=int(data['final'] and E>0)
        assert K+I<=z
        if not K:
            continue
        assert used_times[times[0]][3]<=2*z-1
        split_index=next((k for k,t in enumerate(times) if used_times[t][2]<n),None)
        if split_index is None:
            assert 2*K+E<=2*z-1 and K<=z-1
            continue
        t=times[split_index]
        j,B,C,e0=used_times[t]
        end=close[t]
        if end>=stop:
            assert K==split_index+1 and I==0
            assert 2*split_index+1<=2*z-1
            continue
        # Actual chosen nested pairs, all opened exterior-first; none can be counted against B.
        descendants=[x for x in used_times if t<x<close[x]<end and used_times[x][0]<=C]
        assert all(used_times[x][2]>C and x not in times for x in descendants)
        u=len(descendants)
        assert carry(old_states[t])[C]==1+2*u
        assert e0+split_index-u<=z
        assert K-split_index+u+E<=e0
        assert K+E<=z
        split_checks+=1
    if E>0:
        assert total_sides<=h
    return split_checks


def main(max_n=7):
    for n in range(1,max_n+1):
        groups_count, histories_count, split_checks = 0,0,0
        for c in product(range(3),repeat=n):
            if not any(c):
                continue
            groups=defaultdict(list)
            for w,l,ep in histories(c):
                sh,rs=plan(c,l,ep)
                groups[w,sh,rs].append((l,ep))
                histories_count+=1
            for (w,sh,rs),g in groups.items():
                split_checks+=audit_spine(c,w,sh,rs,g)
                groups_count+=1
        print(n,groups_count,histories_count,split_checks,'PASS',flush=True)


if __name__=='__main__':
    main(int(argv[1]) if len(argv)>1 else 7)
