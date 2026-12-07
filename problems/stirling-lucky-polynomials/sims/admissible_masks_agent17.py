#!/usr/bin/env python3
"""Exact colored overflow rewrite and experimental canonical-state compression."""
import sys

def step(states,canonical_only=False):
    out=set()
    for w in states:
        h=w.find('H')
        if h<0:h=len(w)
        n=len(w)//2+1
        for i in range(len(w)+1):
            if i<=h: u=w[:i]+'LH'+w[i:]
            else: u=w[:h]+'U'+w[h+1:i]+'HH'+w[i:]
            if canonical_only and u.replace('L','')!='U'*(n-u.count('L'))+'H'*n:
                continue
            out.add(u)
    return out

def mask(w):return sum(1<<i for i,c in enumerate(w) if c=='L')

if __name__=='__main__':
    all_states=canonical={''}
    for n in range(1,int(sys.argv[1])+1):
        all_states=step(all_states)
        canonical=step(canonical,True)
        masks={mask(w) for w in all_states}
        counts=[sum(m.bit_count()==k for m in masks) for k in range(n+1)]
        assert len(canonical)==len(masks) and {mask(w) for w in canonical}==masks
        print(n,len(all_states),len(masks),counts,flush=True)
