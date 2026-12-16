#!/usr/bin/env python3
"""Symbolic equality-pattern proof for rank-two, mark-only star equality.
No capacity/endpoint search and no prime cutoff assumption.
"""
from collections import Counter
from itertools import combinations, product
from math import comb, prod

# H pattern = j of the three mark-only a copies, and mask of 3 odd partners.
PATS = [(j,J) for j in range(4) for J in range(8)]
INDEX = {q:i for i,q in enumerate(PATS)}
COMP = [INDEX[3-j,7^J] for j,J in PATS]
FIRST = [(0,1),(0,2),(0,4),(0,7),(1,0),(1,3),(1,5),(1,6)]
def canonical(a,b,c):
    if a<0 or (a==0 and b<0):return -a,-b,-c
    return a,b,c

def lines(m):
    return [(a,b,c) for a,b in ((1,0),(0,1),(1,1),(1,-1))
            for c in range(-m,m+1)]

def arrangements(m,p=None):
    """All possible line-incidence sets; empty and each singleton included
    even if not realizable in a small finite field (safe overapproximation)."""
    L=lines(m)
    out={frozenset(),*(frozenset((l,)) for l in L)}
    for (a,b,c),(d,e,f) in combinations(L,2):
        det=a*e-b*d
        if not det:continue
        nx=c*e-b*f;ny=a*f-c*d
        # All determinants are +-1,+-2; no inversion needed.
        if p is None:
            out.add(frozenset(l for l in L if l[0]*nx+l[1]*ny==l[2]*det))
        else:
            out.add(frozenset(l for l in L if (l[0]*nx+l[1]*ny-l[2]*det)%p==0))
    return sorted(out,key=lambda s:(len(s),sorted(s)))

# Difference conditions for the two coordinates of each pair of corners.
# Normalize a=(1,0), first partner total g_B=(0,1), g_C=(x,y), g_D=(u,v).
# x eq: j-j' + C*x + D*u=0; y eq: B + C*y + D*v=0.
PAIRS=[]
for i,(j,J) in enumerate(PATS):
    for k,(h,K) in enumerate(PATS[:i]):
        a=((J>>1)&1)-((K>>1)&1);b=((J>>2)&1)-((K>>2)&1)
        c=-(j-h);d=-((J&1)-(K&1))
        PAIRS.append((i,k,canonical(a,b,c),canonical(a,b,d)))

def condition(l,inc,p):
    a,b,c=l
    if not a and not b:return c==0 or (p is not None and c%p==0)
    return l in inc

def partition(xinc,yinc,p):
    par=list(range(32))
    # Each equality is exact for actual incidence patterns. DSU harmless for
    # overapproximate patterns: they can only add candidate classes we test.
    def root(i):
        while par[i]!=i:i=par[i]
        return i
    for i,k,x,y in PAIRS:
        if condition(x,xinc,p) and condition(y,yinc,p):par[root(i)]=root(k)
    return tuple(root(i) for i in range(32))

def partitions(p=None):
    # y=0 or v=0 would make a partner parallel to a, disallowed.
    Y=[s for s in arrangements(1,p) if (1,0,0) not in s and (0,1,0) not in s]
    X=arrangements(3,p)
    out=set(partition(x,y,p) for x in X for y in Y)
    return len(X),len(Y),sorted(out)

# 2 means unknown; -1,0,1 are fixed signed sums. For each independent
# complementary pattern, a forbidden target fixes its signed sum to zero.
# At H-target 0 or T, only the empty or full outside subset is possible.
def status(part,w,p=None):
    zero,total=part[0],part[31]
    if zero==total:return None
    even={part[i] for i,(j,J) in enumerate(PATS)
          if (j+J.bit_count())%2==0 and i not in (0,31)}
    if zero in even or total in even:return None
    sign=[(-1)**j*prod(w[k] for k in range(3) if J>>k&1) for j,J in PATS]
    coeff=Counter()
    for i,(j,J) in enumerate(PATS):coeff[part[i]]+=comb(3,j)*sign[i]
    K=coeff[zero]
    safe={s for s,c in coeff.items() if s not in even and
          (c==K if p is None else (c-K)%p==0)}
    st=[]
    for pat in FIRST:
        k=INDEX[pat];s=part[k]
        if s not in safe:st.append(0)
        elif s==zero:st.append(sign[k])
        elif s==total:st.append(-sign[k])
        elif s==part[COMP[k]]:st.append(0)
        else:st.append(2)
    return tuple(st)

# Four consequences of deletion of two a marks, or of two partner groups.
# Variables xB,xC,xD,xT,y0,yBC,yBD,yCD; last entry = right-hand side.
E=((2,0,0,0,2,2,2,-4,-1),(0,2,0,0,2,2,-4,2,-1),
   (0,0,2,0,2,-4,2,2,-1),(0,0,0,2,-4,2,2,2,1))
COMB=((1,1,1,0),(0,0,0,1),(0,0,1,-1),(0,1,0,-1),(1,0,0,-1),
      (0,0,1,0),(0,1,0,0),(0,1,1,1),(1,0,1,1),(1,1,0,1))
WITNESSES=tuple(tuple(sum(c[i]*E[i][j] for i in range(4)) for j in range(9))
                for c in COMB)
DIFFS={1,2,3,4,5,8,9}

def witness(st):
    for row in WITNESSES:
        if any(x==2 and row[i] for i,x in enumerate(st)):continue
        diff=abs(sum(x*row[i] for i,x in enumerate(st) if x!=2)-row[-1])
        if diff in DIFFS:return diff
    return 0

SIGNS=[w for w in product((1,-1),repeat=3) if prod(w)==-1]
# At p>=53, line incidences agree with characteristic zero (Cramer
# determinants <=2; test numerator <=18), and all signed coefficient
# differences have magnitude <=48. All smaller primes >=7 are explicit.
SMALL=(7,11,13,17,19,23,29,31,37,41,43,47)

def run(p=None):
    nx,ny,parts=partitions(p);S=set();count=0
    for part in parts:
        for w in SIGNS:
            st=status(part,w,p)
            if st is not None:S.add(st);count+=1
    assert all(witness(st) for st in S)
    want=(78,27,855,2596,112) if p==7 else ((134 if p==11 else 150),27,951,2932,103)
    assert (nx,ny,len(parts),count,len(S))==want,(p,nx,ny,len(parts),count,len(S))
    print('p',p,'x,y patterns',nx,ny,'partitions',len(parts),
          'admissible',count,'statuses',len(S),flush=True)
    return S

if __name__=='__main__':
    import sys
    S=run()
    for p in SMALL:S|=run(p)
    assert len(S)==118
    counts=Counter(witness(st) for st in S)
    assert counts=={1:46,2:9,3:26,4:12,5:18,8:6,9:1},counts
    print('universal statuses',len(S),'witness discrepancies',dict(sorted(counts.items())))
    if '--lean' in sys.argv:
        print('[\n  '+',\n  '.join('['+', '.join(map(str,st))+']' for st in sorted(S))+'\n]')
