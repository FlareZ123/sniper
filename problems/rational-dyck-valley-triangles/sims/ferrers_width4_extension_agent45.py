"""Exact width-four extension interlacing: 96 infinite-domain certificates.
Requires SymPy and ferrers_low_degree_agent45.py in the same directory.
Optional command-line argument 1,2,3,4 selects a single principal minor.
"""
from ferrers_low_degree_agent45 import width,bezout,ordered,to_newton
from itertools import permutations
from math import lcm
from collections import defaultdict
import sys

def mul(A,B):
    C=defaultdict(int)
    for a,x in A.items():
        for b,y in B.items():
            C[tuple(i+j for i,j in zip(a,b))]+=x*y
    return {a:x for a,x in C.items() if x}

def detint(M,R):
    n=len(M)
    L=lcm(*(int(c.denominator) for row in M for p in row for c in p.values()))
    A=[[{e:int(c*L) for e,c in p.items()} for p in row] for row in M]
    C=defaultdict(int)
    for p in permutations(range(n)):
        sign=(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
        v={(0,)*R.ngens:sign}
        for b in sorted((A[i][p[i]] for i in range(n)),key=len):
            v=mul(v,b)
        for e,x in v.items():C[e]+=x
    return R.from_dict({e:x for e,x in C.items() if x})

def certify(B,C,R,minors):
    count=0
    for i in minors:
        D=detint([r[:i] for r in B[:i]],R)
        for perm in permutations(range(R.ngens)):
            NC=to_newton(ordered(C,R,perm),R)
            ND=to_newton(ordered(D,R,perm),R)
            assert all(c>0 for c in NC.values()),(i,perm,'guard sign')
            assert all(c>0 for c in ND.values()),(i,perm,'minor sign')
            assert all(any(all(b<=a for b,a in zip(be,ae)) for be in ND) for ae in NC),(i,perm,'support coverage')
            count+=1
        print('minor',i,'cells',count,flush=True)
    return count

if __name__=='__main__':
    R,g=width(4)
    v=R.gens[-1]
    f=[p.compose(v,v+1) for p in g]
    minors=[int(sys.argv[1])] if len(sys.argv)>1 else list(range(1,5))
    assert all(1<=i<=4 for i in minors)
    count=certify(bezout(g[::-1],f[::-1],R),g[-1],R,minors)
    assert count==24*len(minors)
    print('PASS',count,'exact ordered-cell/minor certificates')
