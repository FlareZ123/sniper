"""Exact finite support-shape and orientation checks for the mixed theorem."""
from itertools import combinations, permutations, product

def mask(xs): return sum(1<<x for x in xs)

def families(t,V):
    V=tuple(V)
    if t==3:
        for Q in combinations(V,5):
            for P in combinations(Q,2):
                R=tuple(x for x in Q if x not in P)
                yield frozenset(mask(P+r) for r in combinations(R,2))
    elif t==5:
        for Q in combinations(V,5):
            yield frozenset(mask(e) for e in combinations(Q,4))
    elif t==9:
        for W in combinations(V,6):
            for P in combinations(W,3):
                if W[0] not in P: continue
                R=tuple(x for x in W if x not in P)
                yield frozenset(mask(p+r) for p in combinations(P,2) for r in combinations(R,2))
    else: raise ValueError(t)

def size(t): return 5 if t in (3,5) else 6

def shape(H,t):
    V=0
    for e in H: V|=e
    vs=[i for i in range(V.bit_length()) if V>>i&1]
    return len(H)==t and len(vs)==size(t) and H in families(t,vs)

def census(t,s):
    a,b=size(t),size(s)
    A=next(families(t,range(a)))
    seen=set()
    for r in range(min(a,b)+1):
        for P in combinations(range(a),r):
            Q=P+tuple(range(a,a+b-r))
            for B in families(s,Q):
                if A&B: continue
                H=A|B
                if H in seen: continue
                seen.add(H)
                splits=[]
                for C in families(t,range(a+b-r)):
                    if C<=H and shape(H-C,s):
                        if t==s and tuple(sorted(C))>tuple(sorted(H-C)): continue
                        splits.append(C)
                assert len(splits)==1,(t,s,H,splits)
    return len(seen)

def rel_orders(k,r):
    # First tuple fixed at (0,...,k-1). The second has r shared
    # coordinates, and new coordinates labeled by their tuple position.
    for old in combinations(range(k),r):
        new=tuple(range(k,k+k-r))
        for e in permutations(old+new):
            if tuple(x for x in e if x>=k)==new: yield e

def ranks(n): return list(permutations(range(n)))
def majority(e,L): return sum(L[a]>L[b] for a,b in zip(e,e[1:]))<=1
def between(e,L): return (L[e[0]]<L[e[1]]<L[e[2]]) or (L[e[0]]>L[e[1]]>L[e[2]])

def pair_check(k, fn, xor):
    out=[]
    for r in range(k):
        Ls=ranks(2*k-r)
        f=[fn(tuple(range(k)),L) for L in Ls]
        vals=[]
        for e in rel_orders(k,r):
            if xor: vals.append(sum(a!=fn(e,L) for a,L in zip(f,Ls)))
            else: vals.append(sum(a and fn(e,L) for a,L in zip(f,Ls)))
        out.append((min(vals),len(Ls)))
    return out

def triple_check(Q):
    n=1+max(max(e) for e in Q)
    Ls=ranks(n)
    # On a triple, monotonicity depends only on designated middle.
    vals=[]
    for mids in product(*Q):
        es=[tuple(x for x in e if x!=m)[:1]+(m,)+tuple(x for x in e if x!=m)[1:] for e,m in zip(Q,mids)]
        vals.append(sum(sum(between(e,L) for e in es)==1 for L in Ls))
    return max(vals),len(Ls)

if __name__=='__main__':
    u=[census(t,s) for t,s in ((3,3),(5,5),(5,9),(9,9))]
    assert u==[292,26,280,516],u
    print('unique shape decompositions:',u)
    p=pair_check(4,majority,True)
    assert p==[(20160,40320),(2108,5040),(240,720),(28,120)],p
    assert all(30*a>=7*b for a,b in p)
    print('4-edge majority disagreement:',p)
    q=pair_check(3,between,False)
    assert all(12*a>=b for a,b in q),q
    assert all(12*a>b for a,b in q[:2]),q
    print('3-edge joint monotonicity:',q)
    a=triple_check(((0,1,2),(0,1,3),(0,1,4)))
    b=triple_check(((0,1,2),(0,1,3),(0,2,3)))
    assert a==(66,120) and b==(14,24),(a,b)
    print('exactly one monotone of three:',a,b)
