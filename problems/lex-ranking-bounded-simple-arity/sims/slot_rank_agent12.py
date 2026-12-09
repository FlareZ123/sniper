"""Exact weighted counts, lex ranks and derivatives for bounded-slot classes.

This is self-contained: the finite control remembers decorated pattern
occurrences, not an externally supplied insertion DFA.  Run as a script
for independent exhaustive and random-weight checks.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations
from math import prod
import random


def standardize(word):
    idx = {x:i+1 for i,x in enumerate(sorted(word))}
    return tuple(idx[x] for x in word)


def contains(p, q):
    return any(standardize([p[i] for i in I]) == q
               for I in combinations(range(len(p)), len(q)))


def slot_width(p):
    """Independent slot-width predicate (number of runs above a threshold)."""
    return max((sum(x>j and (i==0 or p[i-1]<=j)
                    for i,x in enumerate(p))
                for j in range(len(p)+1)), default=0)


def first_sign(*xs):
    return next((x for x in xs if x),0)


class Control:
    def __init__(self,B):
        self.B = frozenset(tuple(q) for q in B)
        self.P = frozenset(standardize([q[i] for i in I])
                          for q in self.B
                          for r in range(len(q)+1)
                          for I in combinations(range(len(q)),r)) | {()}
        self.start = frozenset({((),())})

    @lru_cache(None)
    def step(self, profile, s, mode):
        # Slot s lies between old segments s and s+1, numbered from 0.
        if () in self.B:
            return None
        def image(a):
            if mode=='f': return a-(a>s)
            if mode=='m': return a+(a>s)
            return a
        pivot = s+int(mode in ('r','m'))
        out = set()
        for p,col in profile:
            c = tuple(map(image,col))
            out.add((p,c))
            # New value is the largest; its position is at the old slot.
            r = sum(a<=s for a in col)
            q = p[:r]+(len(p)+1,)+p[r:]
            if q in self.B:
                return None
            if q in self.P:
                out.add((q,c[:r]+(pivot,)+c[r:]))
        return frozenset(out)


def edges(state,K,ctrl,j,target):
    slots,P,signs=state
    k=len(slots)
    for s,(a,b) in enumerate(slots):
        # At width K, only the end positions can be chosen.
        positions=range(a,b+1) if k<K else ((a,) if a==b else (a,b))
        for i in positions:
            left=((a,i-1),) if a<i else ()
            right=((i+1,b),) if i<b else ()
            mode = 'm' if left and right else 'r' if left else 'l' if right else 'f'
            P1=ctrl.step(P,s,mode)
            if P1 is None: continue
            if target is None:
                sign1=()
            else:
                z=(j>target[i])-(j<target[i])
                if mode=='f':
                    sign1=signs[:s]+(first_sign(signs[s],z,signs[s+1]),)+signs[s+2:]
                elif mode=='l':
                    sign1=signs[:s]+(first_sign(signs[s],z),)+signs[s+1:]
                elif mode=='r':
                    sign1=signs[:s+1]+(first_sign(z,signs[s+1]),)+signs[s+2:]
                else:
                    sign1=signs[:s+1]+(z,)+signs[s+1:]
            yield i,(slots[:s]+left+right+slots[s+1:],P1,sign1)


def weighted(W,K,B=(),target=None,gradient=False,ctrl=None):
    """Return count, or (less,equal,greater) if target is given.

    If gradient, also return d/dW of that count (with target: of less).
    Keep zero-valued reachable states, so zero cell weights pose no problem.
    Integer weights may have either sign.  A target is a one-line permutation
    with values 1,...,n, but the code works for any equal-length integer word.
    """
    n=len(W)
    if n==0:
        total=int(() not in B)
        ans=(0,total,0) if target is not None else total
        return (ans,[]) if gradient else ans
    if K<1 or () in B:
        total=(0,0,0) if target is not None else 0
        return (total,[[0]*n for _ in range(n)]) if gradient else total
    ctrl=Control(B) if ctrl is None else ctrl
    layer={(((0,n-1),),ctrl.start,(0,0) if target is not None else ()):1}
    F=[layer] if gradient else None
    for j in range(1,n+1):
        new=defaultdict(int)
        for state,v in layer.items():
            for i,t in edges(state,K,ctrl,j,target):
                new[t]+=v*W[i][j-1]
        layer=new
        if gradient: F.append(layer)
    if target is None:
        total=sum(layer.values())
    else:
        z=[0,0,0]
        for (_,_,signs),v in layer.items(): z[signs[0]+1]+=v
        total=tuple(z)
    if not gradient: return total
    D=[[0]*n for _ in range(n)]
    out={s:int(target is None or s[2]==(-1,)) for s in F[-1]}
    for j in range(n,0,-1):
        before=defaultdict(int)
        for state,v in F[j-1].items():
            for i,t in edges(state,K,ctrl,j,target):
                o=out.get(t,0)
                D[i][j-1]+=v*o
                before[state]+=W[i][j-1]*o
        out=before
    return total,D


def unrank(W,K,B,r):
    """Weighted lex unranking, W nonnegative integers; one word per copy.

    At row i use a single reverse pass to obtain all conditional cell masses.
    """
    n=len(W)
    W=[list(row) for row in W]
    ctrl=Control(B)
    total=weighted(W,K,B,ctrl=ctrl)
    if not 0<=r<total: raise ValueError('rank outside weighted class')
    result=[]
    for i in range(n):
        total,D=weighted(W,K,B,gradient=True,ctrl=ctrl)
        for j in range(n):
            mass=W[i][j]*D[i][j]
            if r<mass:
                result.append(j+1)
                W[i]=[W[i][k] if k==j else 0 for k in range(n)]
                break
            r-=mass
        else: raise AssertionError('missing completion')
    return tuple(result)


def run_tests():
    rng=random.Random(921107)
    Bsets=[(),((2,3,1),),((3,2,1),),((2,1,4,3),),((2,4,1,3),(4,1,3,2)),((1,2,3,4),)]
    countcases=rankcases=gradientcases=offsets=0
    for n in range(0,8):
        ps=list(permutations(range(1,n+1)))
        widths={p:slot_width(p) for p in ps}
        ones=[[1]*n for _ in range(n)]
        for B in Bsets:
            bs=[p for p in ps if all(not contains(p,b) for b in B)]
            for K in range(1,min(3,n or 1)+1):
                valid=[p for p in bs if widths[p]<=K]
                ctrl=Control(B)
                assert weighted(ones,K,B,ctrl=ctrl)==len(valid),(n,K,B)
                countcases+=1
                if n<=6:
                    # Independent weighted total and all-cell derivative.
                    W=[[rng.randint(-2,3) for _ in range(n)] for _ in range(n)]
                    U=rng.choice(ps)
                    expected=[0,0,0]
                    der=[[0]*n for _ in range(n)]
                    full_der=[[0]*n for _ in range(n)]
                    for p in valid:
                        ws=[W[i][x-1] for i,x in enumerate(p)]
                        expected[(p>U)-(p<U)+1]+=prod(ws)
                        for i,x in enumerate(p):
                            q=prod(ws[:i]+ws[i+1:])
                            full_der[i][x-1]+=q
                            if p<U: der[i][x-1]+=q
                    got,D=weighted(W,K,B,target=U,gradient=True,ctrl=ctrl)
                    assert got==tuple(expected),(n,K,B,U,got,expected)
                    assert D==der,(n,K,B,U,D,der)
                    got,D=weighted(W,K,B,gradient=True,ctrl=ctrl)
                    assert got==sum(expected) and D==full_der
                    rankcases+=1; gradientcases+=2
                if n<=5 and valid:
                    # Nonnegative weights with zeros, copies and complete offsets.
                    W=[[rng.randrange(4) for _ in range(n)] for _ in range(n)]
                    blocks=[]; total=0
                    for p in valid:
                        w=prod(W[i][x-1] for i,x in enumerate(p))
                        if w:
                            blocks.append((total,total+w-1,p)); total+=w
                    for a,b,p in blocks[:3]+blocks[-3:]:
                        for r in {a,(a+b)//2,b}:
                            assert unrank(W,K,B,r)==p,(n,K,B,W,r,p)
                            offsets+=1
        print('n',n,'counts',countcases,'rank',rankcases,'grad',gradientcases,'offsets',offsets,flush=True)
    print('PASS',countcases,rankcases,gradientcases,offsets)


if __name__=='__main__': run_tests()
