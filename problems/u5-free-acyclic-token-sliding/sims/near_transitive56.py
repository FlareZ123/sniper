#!/usr/bin/env python3
"""Independent literal graph vs. one-apex tournament criterion (Agent56)."""
from itertools import combinations, product
import argparse

def monotone(s):
    return '01' not in s

def criterion(w, k):
    """Feasible ranks only. w_i=1 iff a_i -> z."""
    m = len(w)
    if k == 0:
        return True
    if monotone(w):
        return k == m + 1
    assert 1 <= k <= m
    a, b = w.index('0'), w.rindex('1')
    if (a, b) != (0, m - 1):
        return k == m and criterion(w[a:b+1], b-a+1)
    if k == m:
        return m == 2 or w not in ('0' + '1' * (m-1), '0' * (m-1) + '1')
    l = k - 1
    u = w[1:-1]
    L, R = u[:l], u[len(u)-l:]
    if not monotone(L) or not monotone(R):
        return False
    ones = [i for i, x in enumerate(u) if x == '1']
    zeros = [i for i, x in enumerate(u) if x == '0']
    for r in range(min(L.count('1'), R.count('1')), max(L.count('1'), R.count('1'))+1):
        s = l-r
        if r > len(ones) or s > len(zeros):
            return False
        if r and s and ones[r-1] >= zeros[len(zeros)-s]:
            return False
    return True

def literal(w, k):
    """Triangle-based independent enumeration; no use of monotone-word criterion."""
    m = len(w); n=m+1; z=m
    out = [sum(1<<j for j in range(i+1,m)) | ((1<<z) if w[i]=='1' else 0) for i in range(m)]
    out.append(sum(1<<i for i in range(m) if w[i]=='0'))
    tri=[]
    for i,j,h in combinations(range(n),3):
        mask=(1<<i)|(1<<j)|(1<<h)
        if all((out[v]&mask).bit_count()==1 for v in (i,j,h)):
            tri.append(mask)
    states=[]
    for S in combinations(range(n),k):
        x=sum(1<<i for i in S)
        if all(x&t!=t for t in tri):states.append(x)
    assert states
    pool=set(states)
    def reach(reverse):
        dirs = [((1<<n)-1) ^ ((1<<i)|out[i]) for i in range(n)] if reverse else out
        seen={states[0]};q=[states[0]]
        for x in q:
            for i in range(n):
                if not x>>i&1: continue
                dest=dirs[i]&~x
                while dest:
                    bit=dest&-dest;dest-=bit
                    y=x^(1<<i)^bit
                    if y in pool and y not in seen:seen.add(y);q.append(y)
        return len(seen)==len(states)
    return reach(False) and reach(True),len(states)

def check(max_m):
    words=levels=states=0
    for m in range(1,max_m+1):
        local=0
        for bits in product('01',repeat=m):
            w=''.join(bits);words+=1
            alpha=m+int(monotone(w))
            for k in range(alpha+1):
                exp=criterion(w,k);got,count=literal(w,k)
                assert exp==got,(w,k,exp,got)
                levels+=1;states+=count;local+=1
        print(f'm={m} words={2**m} ranks={local}',flush=True)
    print(f'PASS words={words} ranks={levels} literal_states={states}',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-m',type=int,default=9);check(p.parse_args().max_m)
