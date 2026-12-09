#!/usr/bin/env python3
"""Generate and replay exact exclusions and explicit witnesses, no SAT package.

Usage: g++ -O3 -std=c++17 c5_dnf_agent15.cpp -o /tmp/c5-dnf
       python3 c5_minimum_agent15.py /tmp/c5-dnf [15|17|witness|all]
"""
import itertools as it
import math
import subprocess
import sys


def graph(s):
    parts=[];n=0
    for k in s:
        parts.append(tuple(range(n,n+k)));n+=k
    edges=[]
    for i in range(5):
        edges.extend(tuple(sorted((x,y))) for x in parts[i] for y in parts[(i+1)%5])
    eid={e:i for i,e in enumerate(edges)}
    assert len(eid)==len(edges)
    cycs={}
    def add(seq):
        key=sum(1<<x for x in seq)
        lits=tuple((eid[tuple(sorted((x,y)))],x<y) for x,y in zip(seq,seq[1:]+seq[:1]))
        if key not in cycs:
            cycs[key]=lits
        else:
            old=set(cycs[key]); new=set(lits)
            assert old==new or old=={(j,not b) for j,b in new}
    # The only chordless cycles have length four or five. A 4-cycle has
    # two vertices of one part, and two vertices in its neighboring parts.
    for i in range(5):
        for x,y in it.combinations(parts[i],2):
            for u,v in it.combinations(parts[(i-1)%5]+parts[(i+1)%5],2):
                add((x,u,y,v))
    for seq in it.product(*parts):
        add(seq)
    return n,parts,edges,cycs


def dnf(s,t,maxc=21):
    n,parts,edges,cycs=graph(s)
    masks=list(cycs);b=[0]*n
    for i,c in enumerate(masks):
        for v in range(n):
            if c>>v&1:b[v]|=1<<i
    allb=(1<<len(masks))-1;clauses=set()
    for comp in it.combinations(range(n),n-t):
        forbid=0
        for v in comp:forbid|=b[v]
        c=allb^forbid
        assert c  # a zero clause would itself certify exclusion
        if c.bit_count()<=maxc:clauses.add(c)
    # Only a subset of necessary clauses is needed. Remove supersets of
    # retained clauses. The index is merely a speed-up of subset tests.
    mins=[];idx=[[] for _ in masks]
    for c in sorted(clauses,key=lambda c:(c.bit_count(),c)):
        rem=c;redundant=False;opts=[]
        while rem:
            bit=rem&-rem;i=bit.bit_length()-1;rem-=bit
            if any(m&c==m for m in idx[i]):redundant=True;break
            opts.append(i)
        if redundant:continue
        i=min(opts,key=lambda x:len(idx[x]));idx[i].append(c);mins.append(c)
    terms=[]
    for lits in cycs.values():
        p=sum(1<<j for j,b in lits if b);q=sum(1<<j for j,b in lits if not b)
        terms.extend([(p,q),(q,p)])
    D=[]
    for c in mins:
        x=[]
        while c:
            bit=c&-c;i=bit.bit_length()-1;x.extend([2*i,2*i+1]);c-=bit
        D.append(x)
    eid={e:i for i,e in enumerate(edges)}
    def lex(a,b):
        # a <= b lexicographically: either a first differing 0/1 pair,
        # or full equality. Enumerate the common prefix bits explicitly.
        cl=[]
        for j in range(len(a)+1):
            for v in range(1<<j):
                p=q=0
                for h in range(j):
                    bits=(1<<a[h])|(1<<b[h])
                    if v>>h&1:p|=bits
                    else:q|=bits
                if j<len(a):q|=1<<a[j];p|=1<<b[j]
                cl.append(len(terms));terms.append((p,q))
        D.append(cl)
    # A lexicographically least full edge string under within-part
    # permutations and global reversal has these adjacent comparisons.
    for x,y in zip(parts[0],parts[0][1:]):
        lex([eid[(x,v)] for v in parts[1]],[eid[(y,v)] for v in parts[1]])
    for i in range(4):
        for x,y in zip(parts[i+1],parts[i+1][1:]):
            lex([eid[(v,x)] for v in parts[i]],[eid[(v,y)] for v in parts[i]])
    D.sort(key=len)
    print(f'profile={s} edges={len(edges)} cycles={len(masks)} selected={len(clauses)} minimal={len(mins)} lex={len(D)-len(mins)}',flush=True)
    lines=[f'{len(edges)} {len(terms)} {len(D)}']
    lines += [f'{p} {q}' for p,q in terms]
    lines += [' '.join(map(str,[len(d),*d])) for d in D]
    return '\n'.join(lines)+'\n'

# All three dihedral profiles at order 19 with alpha+2<=ceil(n/2).
WITNESSES=(
    ((3,3,3,5,5),((4,2,1),(4,2,1),(24,20,3),(24,22,5,10,19),(4,5,1,2,3))),
    ((3,3,4,5,4),((4,2,1),(12,10,1),(24,6,20,11),(8,12,6,3,9),(2,4,1,5))),
    ((3,4,4,4,4),((8,4,3),(12,3,10,5),(8,4,2,1),(12,3,10,5),(2,4,4,1))),
)
# Agent 41's separately discovered strict witness, pinned source blob
# a15c7457560e7ceaa53b14d5d56df26b1d031426, independently replayed here.
STRICT=((5,)*5,((3,17,24,12,6),(26,13,22,11,21),(3,17,24,12,6),
               (26,13,22,11,21),(3,21,24,13,6)))


def verify_profiles():
    def comps(n):
        for cuts in it.combinations(range(1,n),4):
            v=(0,*cuts,n);yield tuple(v[i+1]-v[i] for i in range(5))
    def canon(s):
        return min(v[i:]+v[:i] for v in (s,s[::-1]) for i in range(5))
    profiles={}
    for n in range(5,26):
        ps={canon(s) for s in comps(n) if max(s[i]+s[(i+2)%5] for i in range(5))+2<=(n+1)//2}
        profiles[n]=ps
        if n<15 or n in (16,18):assert not ps
        if n<25:
            assert all(max(s[i]+s[(i+2)%5] for i in range(5))+2>=(n+1)//2 for s in ps)
    assert profiles[15]=={(3,)*5}
    assert profiles[17]=={(3,3,3,4,4)}
    assert profiles[19]=={s for s,_ in WITNESSES}
    print('positive size-profile checks passed through order 25',flush=True)


def witness(exe,s,R,t):
    n,parts,edges,_=graph(s)
    arcs=[]
    for i in range(5):
        assert len(R[i])==s[i]
        j=(i+1)%5
        for x,u in enumerate(parts[i]):
            assert 0<=R[i][x]<(1<<s[j])
            for y,v in enumerate(parts[j]):
                arcs.append((u,v) if R[i][x]>>y&1 else (v,u))
    assert {tuple(sorted(e)) for e in arcs}==set(edges) and len(arcs)==len(edges)
    data=f'{n} {t} {len(arcs)}\n'+''.join(f'{u} {v}\n' for u,v in arcs)
    out=subprocess.check_output([exe,'witness'],input=data,text=True)
    assert f'checked={math.comb(n,t)} PASS' in out
    print(f'{s}: {out.strip()}',flush=True)


if __name__=='__main__':
    exe=sys.argv[1];case=sys.argv[2] if len(sys.argv)>2 else 'all'
    assert case in ('15','17','witness','all')
    verify_profiles()
    for tag,s,t,expected in [('15',(3,)*5,9,4345),('17',(3,3,3,4,4),10,4636985)]:
        if case in (tag,'all'):
            out=subprocess.check_output([exe],input=dnf(s,t),text=True)
            assert f'result=0 nodes={expected} ' in out
            print(out.strip(),flush=True)
    if case in ('witness','all'):
        for s,R in WITNESSES:witness(exe,s,R,11)
        witness(exe,*STRICT,13)
