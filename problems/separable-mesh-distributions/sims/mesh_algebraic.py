#!/usr/bin/env python3
"""Finite polynomial systems for algebraic length-two mesh distributions.

Each state (q, active, pending) tracks the bounded quadrant count(s),
whether to weight the internal occurrence count, and whether to weight
one unbounded quadrant count. The equation generator does not enumerate
permutations or store unbounded statistics. Requires mesh_dp.py.
"""
from collections import Counter
from itertools import product
import argparse
from mesh_dp import params, dp


def bounded(q):
    return any(q & w == w for w in (3, 5, 10, 12))


def system(mask, theta):
    """Return (states, rules, initial, output).

    state = (root, bounded_counts, active, pending), root -1 singleton.
    rule = (left_state, right_state, exponent_shift); weight x per singleton.
    """
    A,B,C = params(mask,theta)
    a,b=bounded(A),bounded(B)
    if not (a or b):
        raise ValueError('quadratic/non-D-finite class')
    both=a and b
    # If exactly one unbounded count can survive an occurrence-crossing
    # edge, the active and pending bits cannot coexist.
    survives = (C[theta][0][0] if not a else C[theta][1][1]) if not both else 0
    contexts = [(i,0) for i in (0,1)] if both else [
        (i,j) for i,j in product(range(2),repeat=2) if not (survives and i and j)]
    qs = list(product(range(2),repeat=2 if both else 1))
    states=[(e,q,i,j) for e in (-1,0,1) for q in qs for i,j in contexts]
    rules={s:[] for s in states}
    initial={s:s[3] for s in states if s[0]==-1 and all(s[1])}
    output=[s for s in states if s[2:]==(1,0)]
    for e in (0,1):
        (al,ar),(bl,br),(cl,cr)=C[e]
        d=e==theta
        for ql,qr in product(qs,repeat=2):
            if both:
                q=al*ql[0]+ar*qr[0],bl*ql[1]+br*qr[1]
            elif a:
                q=(al*ql[0]+ar*qr[0],)
            else:
                q=(bl*ql[0]+br*qr[0],)
            if max(q)>1:continue
            for i,j in contexts:
                il,ir=i*cl,i*cr
                if both:
                    jl=jr=0
                    w=i*d*ql[0]*qr[1]
                elif a:
                    jl=j*bl
                    jr=j*br+i*d*ql[0]
                    w=0
                else:
                    jl=j*al+i*d*qr[0]
                    jr=j*ar
                    w=0
                assert (il,jl) in contexts and (ir,jr) in contexts,(mask,theta,e,i,j,ql,qr)
                for el,er in product((-1,1-e),(-1,0,1)):
                    rules[e,q,i,j].append(((el,ql,il,jl),(er,qr,ir,jr),w))
    return states,rules,initial,output


def finite_dp(mask,theta,N):
    states,rules,initial,output=system(mask,theta)
    hist={s:[Counter() for n in range(N+1)] for s in states}
    if N:
        for s,w in initial.items():hist[s][1][w]=1
    for n in range(2,N+1):
        for s in states:
            h=hist[s][n]
            for L,R,w in rules[s]:
                for k in range(1,n):
                    for i,a in hist[L][k].items():
                        for j,b in hist[R][n-k].items():
                            h[i+j+w]+=a*b
    return [sum((hist[s][n] for s in output),Counter()) for n in range(N+1)]


def validate(N):
    count=0
    for theta in (0,1):
        for m in range(512):
            A,B,_=params(m,theta)
            if not (bounded(A) or bounded(B)):continue
            h=finite_dp(m,theta,N)
            want=dp(m,theta,N)
            assert h==want,(m,theta,h,want)
            assert all(max(c,default=0)<=max(n-1,0) for n,c in enumerate(h))
            count+=1
    print(f'{count} algebraic masks; {count*N} complete coefficient histograms agree through n={N}')


def print_system(mask,theta):
    states,rules,initial,output=system(mask,theta)
    names={s:f'Y{i}' for i,s in enumerate(states)}
    for s in states:
        terms=Counter((names[L],names[R],w) for L,R,w in rules[s])
        parts=[]
        if s in initial:parts.append('x'+(f'*t^{initial[s]}' if initial[s] else ''))
        for (l,r,w),c in sorted(terms.items()):
            parts.append((f'{c}*' if c>1 else '')+l+'*'+r+(f'*t^{w}' if w else ''))
        print(f'{names[s]} = '+(' + '.join(parts) or '0')+f'    # {s}')
    print('G = '+' + '.join(names[s] for s in output))


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check',type=int)
    parser.add_argument('--mask',type=int,default=511)
    parser.add_argument('--descending',action='store_true')
    args=parser.parse_args()
    if args.check is not None:validate(args.check)
    else:print_system(args.mask,int(args.descending))
