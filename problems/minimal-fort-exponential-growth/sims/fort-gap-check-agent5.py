"""Reproduce constants and check the branching/witness lemma on weighted rows."""
from fractions import Fraction
from random import Random
D,L=5,10
delta=Fraction(1,L*2**L)
A=2*(1-delta)
assert all(A**k >= 2**k-1 for k in range(1,L+1))
assert (1-delta)**5 < (1-2*delta)**2
p=Fraction(2*(D-1),L-1+2*(D-1))
assert p==Fraction(8,17)
assert Fraction(578,579) < 1-delta
print('Exact parameter inequalities PASS; base =', float(A)*(1-2*float(delta))**(-2/5))

def ws(row,s):
    a,b=row
    return (a&s).bit_count()+2*(b&s).bit_count()

def local(rows,s):
    if not s or any(ws(r,s)==1 for r in rows): return False
    covered=0
    for a,b in rows:
        w=ws((a,b),s)
        if w==2: covered|=a&s
        elif w==3: covered|=b&s
    return covered&s==s

def subsets(mask):
    s=mask
    while True:
        yield s
        if not s: break
        s=(s-1)&mask

def check(n,rows):
    full=(1<<n)-1
    expected={s for s in subsets(full) if local(rows,s)}
    found=set(); nodes=[0,0,0]
    def recur(free,selected):
        active=[]
        for row in rows:
            w=ws(row,selected)
            if w>=2 or (w==0 and not (row[0]&free)): continue
            q=(row[0]|row[1])&free
            if not q: return
            active.append((row,q,w))
        high=next((1<<v for v in range(n) if free>>v&1 and sum(q>>v&1 for _,q,_ in active)>=D),None)
        if high is not None:
            nodes[0]+=1
            recur(free^high,selected)
            recur(free^high,selected|high)
            return
        small=next(((r,q,w) for r,q,w in active if q.bit_count()<=L),None)
        if small is not None:
            nodes[1]+=1
            r,q,w=small
            for s in subsets(q):
                if w+ws(r,s)!=1: recur(free^q,selected|s)
            return
        nodes[2]+=1
        k=free.bit_count()
        for s in subsets(free):
            if local(rows,selected|s):
                assert 17*s.bit_count()<=8*k, (n,rows,free,selected,s)
                found.add(selected|s)
    recur(full,0)
    assert expected==found
    return nodes

rng=Random(20261201)
tot=[0,0,0]
for n in range(1,11):
    for _ in range(80):
        rows=[]
        for j in range(rng.randrange(n+1)):
            a=b=0
            for i in range(n):
                w=rng.randrange(3)
                if w==1: a|=1<<i
                elif w==2: b|=1<<i
            rows.append((a,b))
        for i,k in enumerate(check(n,rows)):tot[i]+=k
# Exact saturation of the terminal incidence bound: 4 rows, common 9 zeros,
# one disjoint selected pair per row. Every row length 11, max occurrence 4.
rows=[(((1<<9)-1)|(3<<(9+2*j)),0) for j in range(4)]
assert local(rows,((1<<8)-1)<<9)
for i,k in enumerate(check(17,rows)):tot[i]+=k
print('800 random weighted systems and one sharp terminal example PASS; nodes',tot)
