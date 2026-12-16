#!/usr/bin/env python3
"""Sharp path construction when the reduced-width gcd criterion holds."""
from twice_prime67 import templates
from sharp_prime67 import inverse,image,conjugate
from math import gcd

def reduced_map(s,w,d):
    """Position permutation in reduced paired-interval orders.
    Even-width source/target rows start at pair boundaries.
    """
    q=4*s
    if w%2:
        assert gcd(w,q)==1
        return [w*j%q for j in range(q)]
    if w%4==2:
        k=w//2; m=2*s; assert gcd(k,m)==1
        return [2*(k*j%m)+j//m for j in range(q)]
    k=w//4; assert gcd(k,s)==1 and (w*d)%(4*s)!=0
    if d%2==0:
        shift=(s-1)//2
    else:
        shift=(k*((d+1)//2))%s
    return [2*(2*((k*(j//2)+shift*(j%2))%s)+j%2)+(j//2)//s for j in range(q)]

def get_perm(s,r,d,O):
    q=4*s; g=gcd(gcd(r,d),s); h=s//g
    valid=lambda w:gcd((w//g)//gcd(w//g,4),h)==1
    if not valid(r):
        if not valid(d): raise ValueError((s,r,d,g))
        return inverse(get_perm(s,d,r,O))
    w=r//g;v=d//g;local=reduced_map(h,w,v)
    out=[0]*q
    # Split into g equal tracks; retain source pair alignment if w even.
    # If both reduced widths are even, use target pair blocks for split.
    for j,x in enumerate(O[d]):
        if w%2==0 and v%2==0:
            b=(j//2)%g; a=2*((j//2)//g)+j%2
        else:
            b=j%g;a=j//g
        y=local[a]
        if w%2:
            y=g*y+b
        else:
            y=2*(g*(y//2)+b)+y%2
        out[x]=O[r][y]
    return out

def widths(s):
    r=3*s-1; out=[r]
    while r>2*s:
        r=4*s-1-4*s*s//r;out.append(r)
    return out

def criterion(s):
    q=4*s
    for r,t in zip(widths(s),widths(s)[1:]):
        d=q-1-t;g=gcd(gcd(r,d),s);h=s//g
        if all(gcd((w//g)//gcd(w//g,4),h)>1 for w in (r,d)):
            return False
    return True

def chain(s):
    q=4*s;F,O=templates(2*s);W=widths(s);L=[F[W[0]]];perm=list(range(q));U=(1<<q)-1
    for r,t in zip(W,W[1:]):
        d=q-1-t;p=get_perm(s,r,d,O);assert sorted(p)==list(range(q)),(s,r,d)
        perm=[perm[x] for x in p];A=conjugate(F[t],perm)
        cols=[U^(1<<z)^sum(1<<y for y in range(q) if A[y]>>z&1) for z in range(q)]
        assert max((x&y).bit_count() for x in L[-1] for y in cols)<=s,(s,r,d,t)
        L.append(A)
    pi=[0]*q; r=2*s
    for j in range(2*s):
        for b in (0,1): pi[O[r][2*j+b]]=O[r][2*((j+b*s)%(2*s))+b]
    ip=inverse(perm);pi_actual=[perm[pi[ip[x]]] for x in range(q)]
    R=[conjugate(A,pi_actual) for A in L]
    assert all((x&y).bit_count()==s for x in L[-1] for y in R[-1])
    for C in (L,R):
        for w,A in zip(W,C):
            assert all(x.bit_count()==w and not x>>i&1 for i,x in enumerate(A))
            assert all(sum(x>>j&1 for x in A)==w for j in range(q))
        for A,B in zip(C,C[1:]):
            cols=[U^(1<<z)^sum(1<<y for y in range(q) if B[y]>>z&1) for z in range(q)]
            assert max((x&y).bit_count() for x in A for y in cols)<=s
    print('PASS',s,2*len(W)+1,W,flush=True)
    return L,R
if __name__=='__main__':
    import sys
    for s in (list(map(int,sys.argv[1:])) or [1,2,4,8,9,10,12,16,18,20,25,27,32,49,64,81]):
        assert criterion(s);chain(s)
