"""Exact enumeration after Lean's 48-step periodic-tail bound.

Usage: python oneside_exact.py
No external libraries or files.  All arithmetic is integer/rational exact.
"""
from collections import Counter, defaultdict, deque
from fractions import Fraction
WORDS = """1 118279569892473 139784946236559 142857 167
167919799498746867 16796671866874674986999479979199 179 179487 18699 187 199
2 3 334 33437337493499739989599583983359 335839598997493734 337 349 34959
358 358974 359 37398 374 397 398 4 467 479 47967 487 497 499 5 589 599
6 668 679 698 7 799 8 899 9""".split()
T, BOUND = 48, 31

def periodic_history(p):
    a = list(map(int,p))
    q = len(a)
    h = 0
    for t in range(T):
        h = (h<<1) | (a[0]>=5)
        a = [(2*a[j]+(a[(j+1)%q]>=5))%10 for j in range(q)]
        assert min(a)>0
    return h

def extend(h,d):
    """Carry history of digit d to the left of the supplied history.
       Return None if d ever becomes zero (including at the last step)."""
    u = 0
    for i in range(T-1,-1,-1):
        u=(u<<1)|(d>=5)
        d=(2*d+((h>>i)&1))%10
        if d==0: return None
    return u

def enumerate_rows():
    # Rightmost nonperiodic prefix digit must differ from preceding cyclic digit.
    # This ensures a unique least-prefix representation for every row.
    rows={}
    def visit(a,p,h):
        r,q=len(a),len(p)
        m=10**q-1
        x=Fraction(int(a or '0')*m+int(p),10**r*m)
        assert x not in rows
        rows[x]=(a,p)
        for d in range(1,10):
            if not a and d==int(p[-1]): continue
            u=extend(h,d)
            if u is not None:
                assert r<BOUND, ('prefix exceeds proved bound',a,p,d)
                visit(str(d)+a,p,u)
    for w in WORDS:
        for i in range(len(w)):
            p=w[i:]+w[:i]
            visit('',p,periodic_history(p))
    return rows

def step(x):
    # Nonterminating decimal expansion, including the all-9 representation of 1.
    y=2*x
    return y if y<=1 else y-1

def main():
    S=enumerate_rows()
    assert len(S)==165425 and max(len(a) for a,p in S.values())==31
    rev=defaultdict(list); todo=deque(); depth={}
    for x in S:
        y=step(x)
        if y not in S: todo.append(x);depth[x]=1
        else: rev[y].append(x)
    while todo:
        x=todo.popleft()
        for z in rev[x]:
            if z not in depth: depth[z]=depth[x]+1;todo.append(z)
    Q=set(S)-set(depth)
    assert len(Q)==108861 and max(depth.values())==39
    assert max(len(S[x][0]) for x in Q)==28
    assert all(step(x) in Q for x in Q)
    # The odd part of the denominator is unchanged; every doubling removes one factor 2.
    pre=max((x.denominator&-x.denominator).bit_length()-1 for x in Q)
    assert pre==28
    cycles=[];visited=set()
    for x in Q:
        path=[];loc={};y=x
        while y not in visited and y not in loc:
            loc[y]=len(path);path.append(y);y=step(y)
        if y in loc: cycles.append(path[loc[y]:])
        visited.update(path)
    c=Counter(map(len,cycles))
    assert c=={1:1,2:1,3:2,4:2,6:1,10:3,12:3,18:2,20:5,36:3,64:1}
    assert len(cycles)==24
    print('48-step survivors',len(S),'max prefix',max(len(a) for a,p in S.values()))
    print('all-time survivors',len(Q),'max extra steps to rejection',max(depth.values()),'max prefix',max(len(S[x][0]) for x in Q),'max temporal preperiod',pre)
    print('cycles',len(cycles),'periods',sorted(c.items()))
    for cyc in sorted(cycles,key=lambda c:(len(c),min(c))):
        print('CYCLE',len(cyc),str(min(cyc)))
if __name__=='__main__':main()
