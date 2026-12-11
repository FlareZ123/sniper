"""Exact simultaneous pruning for the singleton-collision lemma.
No real-weight enumeration or solver dependency.
"""
from itertools import product

def ge(z, h):
    return sum(z) >= h and all(sum(z[j:]) >= 0 for j in range(1,len(z)))

def neg(z):
    return tuple(-x for x in z)

def conflict(z,w):
    plus=tuple(x+y for x,y in zip(z,w))
    minus=tuple(x-y for x,y in zip(z,w))
    return ge(plus,2) or ge(neg(plus),0) or ge(minus,1) or ge(neg(minus),1)

def compatible(z,p):
    return all(v==0 or bool(p & (1<<j))==(v==1) for j,v in enumerate(z))

def run(n):
    l=[z for z in product((-1,0,1),repeat=n)
       if 1 in z and -1 in z and not ge(z,1) and not ge(neg(z),0)]
    counts=[len(l)]
    while l:
        new=[z for z in l if all(
            not compatible(z,p) or
            sum(compatible(w,p) and not conflict(z,w) for w in l)>=3
            for p in range(1<<n))]
        if new==l:
            break
        l=new
        counts.append(len(l))
    return counts

if __name__=="__main__":
    assert run(4)==[20,7,0]
    assert run(5)==[72,61,46,35,14,1,0]
    for n in (4,5):
        print(n,run(n))
