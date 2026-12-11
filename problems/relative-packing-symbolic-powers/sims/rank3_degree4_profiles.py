#!/usr/bin/env python3
"""Canonical first-failure witnesses, rank 3 and degree 4, from Hall reduction."""
from itertools import product, permutations, combinations, combinations_with_replacement
from collections import Counter

def bits(x):
    while x:
        b=x&-x;yield b;x-=b

def cover(es,c):return all(e&c for e in es)

def good(es,S,D):
    V=S|D
    if any(not e or (e&f)==e for i,e in enumerate(es) for j,f in enumerate(es) if i!=j):return False
    U=0
    for a,b in combinations(bits(S),2):
        c=D|a|b
        if cover(es,c):U|=c
    for z in combinations(bits(S),4):
        c=sum(z)
        if cover(es,c):U|=c
    if U!=V:return False
    for e in es:
        zero=e&S
        if cover(es,zero):continue
        if any(cover(es,zero|b) for b in bits((S^zero)|D)):continue
        allowed=(S^zero)|(e&D)
        if not any(cover(es,zero|a|b) for a,b in combinations(bits(allowed),2)):return False
    return True

def witnesses():
    choices=[]
    for row in product(range(4),repeat=4):
        s=sum(row)
        if s<=3 and sum(x>0 for x in row)>=2:
            for out in range(3-s+1):choices.append((row,out))
    stats=Counter();seen=set()
    for m in (3,4):
        perms=[p+q for p in permutations(range(m)) for q in permutations(range(m,4))]
        for (a,o0),(b,o1) in combinations_with_replacement(choices,2):
            for qpair in combinations(range(4),2):
                q=tuple(int(j in qpair) for j in range(4))
                mat=(a,b,q)
                ns=[sum((1<<i) for i in range(3) if mat[i][j]) for j in range(4)]
                # Hall circuit and stronger expansion.
                valid=True
                for J in range(1,15):
                    n=0
                    for j in range(4):
                        if J>>j&1:n|=ns[j]
                    h=(J&((1<<m)-1)).bit_count()
                    if n.bit_count()<J.bit_count() or (h==0 or (h==1 and n&4)) and n.bit_count()<=J.bit_count():valid=False;break
                if not valid:continue
                if any(not (ns[j]&3) for j in range(m)):continue
                if any((ns[j]&3)!=3 for j in range(m,4)):continue
                rem=tuple((2 if j<m else 3)-sum(mat[i][j] for i in range(3)) for j in range(4))
                if min(rem)<0:continue
                for u in product(*(range(v+1) for v in rem)):
                    if any(rem[j]==(2 if j<m else 3) and not u[j] for j in range(4)):continue
                    rows=[1]*o0+[2]*o1
                    for j in range(4):
                        rows += [1<<(j+3)]*u[j]
                        for i in range(3):rows += [(1<<i)|(1<<(j+3))]*mat[i][j]
                    d=4|sum(1<<(j+3) for j in range(m))
                    rows=tuple(sorted(rows)+[d]);stats['raw']+=1
                    n=len(rows);S=(1<<(n-1))-1;D=1<<(n-1)
                    assert n<=12
                    es=tuple(sum(1<<j for j,x in enumerate(rows) if x>>i&1) for i in range(7))
                    if not good(es,S,D):continue
                    stats['good']+=1
                    def transform(x,swap,p):
                        return sum(1<<((1-i) if swap and i<2 else i) for i in range(3) if x>>i&1)+sum(1<<(p[j]+3) for j in range(4) if x>>(j+3)&1)
                    canonical=min(tuple(sorted(transform(x,swap,p) for x in rows[:-1])+[d]) for swap in (False,True) for p in perms)
                    if canonical in seen:continue
                    seen.add(canonical)
                    es=tuple(sum(1<<j for j,x in enumerate(canonical) if x>>i&1) for i in range(7))
                    yield m,canonical,tuple(sorted(es)),S,D
    import sys
    print('profile stats',dict(stats),file=sys.stderr,flush=True)
if __name__=='__main__':
    ps=sorted(witnesses())
    import sys
    assert len(ps)==61
    if '--machine' in sys.argv:
        print(len(ps))
        for m,rows,es,S,D in ps:print(m,len(rows),S,D,*es,*rows)
    else:
        print('profiles',len(ps),'hist',Counter((p[0],len(p[1])) for p in ps))
        for i,p in enumerate(ps,1):print(i,*p)
