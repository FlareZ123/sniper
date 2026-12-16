"""Exact independent reproduction of A43's threshold-four signed-word pruning."""
from itertools import product

def ge(z,h):
    return sum(z)>=h and all(sum(z[j:])>=0 for j in range(1,len(z)))
def neg(z): return tuple(-x for x in z)
def add(z,w): return tuple(x+y for x,y in zip(z,w))
def sub(z,w): return tuple(x-y for x,y in zip(z,w))
def conflict(z,w):
    return ge(add(z,w),2) or ge(neg(add(z,w)),0) or ge(sub(z,w),1) or ge(sub(w,z),1)
def compatible(z,p):
    return all(v==0 or (v==1)==bool(p>>i&1) for i,v in enumerate(z))
def prune(n):
    words=[z for z in product((-1,0,1),repeat=n)
           if 1 in z and -1 in z and not ge(z,1) and not ge(neg(z),0)]
    rows=[[z for z in words if compatible(z,p)] for p in range(2**n)]
    ok={z:{w for w in words if not conflict(z,w)} for z in words}
    live=set(words)
    counts=[len(live)]
    while live:
        bad=set()
        for p,row in enumerate(rows):
            here=set(row)&live
            for z in here:
                if len(here&ok[z])<4: bad.add(z)
        if not bad: break
        live-=bad
        counts.append(len(live))
    return counts

if __name__=="__main__":
    expected={4:[20,3,0],5:[72,45,11,0],6:[246,227,206,182,151,123,102,87,71,48,27,5,0]}
    for n,answer in expected.items():
        counts=prune(n)
        print(n,counts)
        assert counts==answer
