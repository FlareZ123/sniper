#!/usr/bin/env python3
"""Exact rank-three first-gap degree-five marked-witness generator.

Uses the one-replication/Hall reduction and residual covers after removing
any one, two, or three feasible marked members.  Standard library only.
Machine mode emits all canonical marked incidence masks and reconstructed edges.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import Counter
from functools import lru_cache
import sys
T=5
NP=T-1
NX=T
Q=NP-1
NMARK=NP+NX

def bits(x):
    while x:
        b=x&-x;yield b;x-=b

def hits(es,c):return all(e&c for e in es)

def small_residual_cover(es,zero,dcost,S,D,budget):
    miss=tuple(e for e in es if not e&zero)
    if not miss:return True
    if not budget:return False
    e=min(miss,key=int.bit_count)
    for b in bits(e):
        c=dcost if b&D else 1
        if c<=budget and small_residual_cover(miss,b,dcost,S,D,budget-c):return True
    return False

def good(es,S,D):
    if any(not e or (e&f)==e for i,e in enumerate(es) for j,f in enumerate(es) if i!=j):return False
    U=0
    for k,d in ((T-2,D),(T,0)):
        for a in combinations(bits(S),k):
            c=d|sum(a)
            if hits(es,c):U|=c
        if U==S|D:break
    if U!=S|D:return False
    for j in (1,2,3):
        for J in combinations(es,j):
            s=0;dc=0
            for e in J:
                if s&e&S:break
                s|=e&S;dc+=bool(e&D)
                if dc>2:break
            else:
                z=s|(D if dc==2 else 0)
                if not small_residual_cover(es,z,2-dc,S,D,T-j-1):return False
    return True

def witnesses():
    choices=[]
    for npos in (2,3):
        for ix in combinations(range(NX),npos):
            a=tuple(int(j in ix) for j in range(NX))
            choices.append((a,0))
            if npos==2:
                choices.append((a,1))
                for j in ix:choices.append((tuple(x+(i==j) for i,x in enumerate(a)),0))
    choices.sort()
    stats=Counter();seen=set()
    for m in (3,4,5):
        perms=[p+q for p in permutations(range(m)) for q in permutations(range(m,NX))]
        for pp in combinations_with_replacement(choices,NP-1):
            for qpair in combinations(range(NX),2):
                mat=tuple(a for a,o in pp)+(tuple(int(j in qpair) for j in range(NX)),)
                col=tuple(sum(row[j] for row in mat) for j in range(NX))
                rem=tuple((2 if j<m else 3)-col[j] for j in range(NX))
                if min(rem)<0:continue
                ns=tuple(sum(1<<i for i in range(NP) if mat[i][j]) for j in range(NX))
                if any((ns[j]&((1<<Q)-1)).bit_count()<(1 if j<m else 2) for j in range(NX)):continue
                # Hall circuit and residual-cover expansion for a feasible group of X.
                valid=True
                for J in range(1,(1<<NX)-1):
                    n=0
                    for b in bits(J):n|=ns[b.bit_length()-1]
                    j=J.bit_count();h=(J&((1<<m)-1)).bit_count()
                    if n.bit_count()<j or ((h==0 or (h==1 and n>>Q&1)) and n.bit_count()<=j):valid=False;break
                    if h<=2 and (n&((1<<Q)-1)).bit_count()<j+1-h:valid=False;break
                if not valid:continue
                stats['matrix_raw']+=1
                # Canonicalize the incidence matrix BEFORE assigning private X singles.
                # P-free rows permute arbitrarily; their outside-X counts accompany them.
                # X columns permute within the d-containing/d-free classes.
                mat_key=tuple(pp)+( (mat[Q],0), )
                def perm_key(p):
                    # p is old column at new position.
                    aa=tuple(sorted((tuple(a[j] for j in p),o) for a,o in pp))
                    return aa+((tuple(mat[Q][j] for j in p),0),)
                if any(perm_key(p)<mat_key for p in perms):continue
                stats['matrix_canonical']+=1
                stab=tuple(p for p in perms if perm_key(p)==mat_key)
                for u in product(*(range(v+1) for v in rem)):
                    if any(tuple(u[j] for j in p)<u for p in stab):continue
                    rows=[]
                    for i,(a,o) in enumerate(pp):rows += [1<<i]*o
                    for j in range(NX):
                        rows += [1<<(NP+j)]*u[j]
                        for i in range(NP):rows += [(1<<i)|(1<<(NP+j))]*mat[i][j]
                    d=(1<<Q)|sum(1<<(NP+j) for j in range(m))
                    rows=tuple(sorted(rows)+[d]);stats['profiles_pre_good']+=1
                    n=len(rows);S=(1<<(n-1))-1;D=1<<(n-1)
                    assert n<=16
                    es=tuple(sum(1<<j for j,x in enumerate(rows) if x>>i&1) for i in range(NMARK))
                    if not good(es,S,D):continue
                    stats['profiles_good']+=1
                    # The canonical matrix plus stabilizer canonical private counts uniquely
                    # encodes an incidence profile modulo the permitted marked relabelings.
                    assert rows not in seen;seen.add(rows)
                    yield m,rows,tuple(sorted(es)),S,D
    print('profile stats',dict(stats),file=sys.stderr,flush=True)

if __name__=='__main__':
    ps=sorted(witnesses())
    if '--machine' in sys.argv:
        print(len(ps))
        for m,rows,es,S,D in ps:print(m,len(rows),S,D,*es,*rows)
    else:
        print('profiles',len(ps),'hist',sorted(Counter((p[0],len(p[1])) for p in ps).items()))
        for i,p in enumerate(ps,1):print(i,*p)
