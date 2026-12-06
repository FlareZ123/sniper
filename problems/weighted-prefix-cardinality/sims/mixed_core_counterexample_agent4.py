#!/usr/bin/env python3
"""Independent literal checks and exact weighted feasibility for the A4 family."""
from collections import Counter
from itertools import product
from fractions import Fraction
import sys
V = [(0,0,0),(0,1,0),(1,2,0),(2,3,0),(0,4,3),(0,5,4),(0,6,4)]
T = [(0,3,3,4),(0,4,3,3),(2,5,3,0),(0,2,3,5),(2,3,1,4),(0,3,2,5),
     (0,1,3,6),(0,2,2,6),(2,3,0,5),(2,4,2,2),(0,0,3,7),(0,1,2,7),
     (0,0,2,8),(0,2,1,7),(0,1,1,8),(0,2,0,8),(0,0,1,9),(0,1,0,9),(0,0,0,10)]
def word(g): return 'a'.join('b'*x for x in g)
def family(k):
    return ['b',word((4*k,4*k))]+[word((k*g[0],*(k*a+r for a,r in zip(g[1:-1],rs)),k*g[-1]))
      for g in V+T for rs in product(range(k),repeat=len(g)-2)]
def residuals(C):
    R={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    done=set()
    while R:
        if '' in R: return None
        new=R-done
        if not new: return done
        done.update(new)
        R={v[len(u):] for u in C for v in new if v.startswith(u)}|{u[len(v):] for u in C for v in new if u.startswith(v)}
    return done
def profile(C):
    W=Counter()
    for w in C: W[len(w)]+=2**w.count('a')
    return W
def pf(C): return len(set(C))==len(C) and all(not v.startswith(u) for u in C for v in C if u!=v)
WITNESS = ["b","aa","aba","abbab","abbbabb","abbbbabbb","abbbbbbbb","abbbbbabbbb","abbbbbbabbbb","abbaabbbbbbbb","abbbaabbbbbbb","abbbababbbbbb","abbbbaabbbbbb","abbbbababbbbb","abbbbabbabbbb","abbbbbaabbbbb","abbbbbababbbb","abbbbbabbabbb","abbbbbabbbabb","abbbbbbaabbbb","abbbbbbababbb","abbbbbbabbabb","abbbbbbabbbab","abbbbbbbaabbb","abbbbbbbababb","abbbbbbbabbab","abbaaabbbbbbb"]
def suffix_greedy(k):
    # Histograms only: exact weighted Kraft check and descending greedy.
    W=Counter()
    for u,v in product(range(k),repeat=2):W[3*k+1+u+v]+=38
    assert sum(Fraction(w,3**l) for l,w in W.items())<=1
    A=[1]
    for l in range(1,max(W)+1):
        A=[(A[i] if i<len(A) else 0)+(A[i-1] if i else 0) for i in range(len(A)+1)]
        remain=W[l]
        for i in range(len(A)-1,-1,-1):
            n=min(A[i],remain>>i);A[i]-=n;remain-=n<<i
        assert remain==0
    return True
def main():
    C=family(1); R=residuals(C)
    assert len(C)==len(set(C))==28 and R is not None and len(R)==40
    assert Counter(w.count('a') for w in R)=={1:24,2:8,3:8}
    assert pf(WITNESS) and len(WITNESS)==27 and profile(C)==profile(WITNESS)
    for k in range(1,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 11):
        D=family(k);S=12*k-2;t=8*k
        assert len(D)==len(set(D))==2+7*k+19*k*k
        score=sum(max(0,S-w.count('b')+1) for w in D if w.count('a')==2)+sum(w.count('a')==3 and w.count('b')<=S for w in D)
        cap=sum(max(0,S-s+1) for s in range(t))
        assert 2*(score-cap)==k*(k+1)
        if k<=4: assert residuals(D) is not None
        assert suffix_greedy(k)
        print(k,len(D),score,cap,score-cap)
    print("PASS")
if __name__=="__main__": main()
