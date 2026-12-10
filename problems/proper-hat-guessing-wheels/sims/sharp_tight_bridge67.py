#!/usr/bin/env python3
"""Sharp path bridges for consecutive-factor tight pairs a^2,(a-1)^2."""
from itertools import combinations
from twice_prime67 import templates
from sharp_multitrack67 import widths,get_perm
from sharp_prime67 import inverse,conjugate

def cols(M):
    q=len(M);return [sum(1<<x for x in range(q) if M[x]>>z&1) for z in range(q)]
def complement(M):
    q=len(M);return [((1<<q)-1)^(1<<x)^m for x,m in enumerate(M)]
def cap(A,C):
    return max((a&b).bit_count() for a in A for b in cols(C))

def bridge(a,F,O):
    assert a>=4 and a%2==0
    b=a-1;s=a*b//2;m=2*s;q=4*s;w=a*a;d=b*b
    source_pairs=[O[w][2*j:2*j+2] for j in range(m)]
    edges=list(combinations(range(a),2));incident=[[i for i,e in enumerate(edges) if c in e] for c in range(a)]
    src_at={(c,e):source_pairs[c+a*j] for c,ee in enumerate(incident) for j,e in enumerate(ee)}
    target_pairs=[]
    for bit in (0,1):
        target_pairs.extend([[src_at[c,e][bit] for c in edge] for e,edge in enumerate(edges)])
    assert sorted(x for pp in target_pairs for x in pp)==list(range(q))
    B=[0]*q
    for c,ee in enumerate(incident):
        for own in ee:
            x0,x1=src_at[c,own]
            other=[e for e in ee if e!=own]
            h=(b-1)//2
            doubles0={own,*other[:h],*(e+s for e in other[:h])}
            doubles1={own+s,*other[h:],*(e+s for e in other[h:])}
            assert doubles0.isdisjoint(doubles1)
            for j,(z0,z1) in enumerate(target_pairs):
                edge=edges[j%s]
                if c in edge:
                    z=z1 if edge[0]==c else z0
                    if j in doubles0:B[x1]|=1<<z
                    elif j in doubles1:B[x0]|=1<<z
                    else:raise AssertionError(j)
                else:
                    B[x0]|=1<<z0;B[x1]|=1<<z1
    assert all(m.bit_count()==d and not m>>i&1 for i,m in enumerate(B))
    assert all(m.bit_count()==d for m in cols(B))
    assert all((a&b).bit_count()==s for a in F[w] for b in cols(B))
    A=complement(B)
    order=[x for pp in target_pairs for x in pp];p=[0]*q
    for x,y in zip(O[d+1],order):p[x]=y
    next_A=conjugate(F[q-2-d],p)
    assert cap(A,complement(next_A))<=s
    return A,p

def chain(a):
    assert a>=4 and a%2==0
    s=a*(a-1)//2;q=4*s;F,O=templates(2*s);W=widths(s);L=[F[W[0]]];perm=list(range(q));i=0
    while i<len(W)-1:
        r,t=W[i:i+2]
        if r==a*a and q-1-t==(a-1)**2:
            A,p=bridge(a,F,O);L.append(conjugate(A,perm));perm=[perm[x] for x in p]
            assert W[i+2]==t-1
            L.append(conjugate(F[t-1],perm));i+=2;continue
        p=get_perm(s,r,q-1-t,O);perm=[perm[x] for x in p];L.append(conjugate(F[t],perm));i+=1
    pi=[0]*q;r=2*s
    for j in range(2*s):
        for b in (0,1):pi[O[r][2*j+b]]=O[r][2*((j+b*s)%(2*s))+b]
    ip=inverse(perm);pi_actual=[perm[pi[ip[x]]] for x in range(q)]
    R=[conjugate(A,pi_actual) for A in L]
    for C in (L,R):
        for w,A in zip(W,C):
            assert all(m.bit_count()==w and not m>>i&1 for i,m in enumerate(A))
            assert all(m.bit_count()==w for m in cols(A))
        for A,B in zip(C,C[1:]):assert cap(A,complement(B))<=s
    assert all((x&y).bit_count()==s for x in L[-1] for y in R[-1])
    print('PASS a=',a,'s=',s,'p_s=',2*len(W)+1,'widths',W,flush=True)
    return L,R
if __name__=='__main__':
    import sys
    for a in (list(map(int,sys.argv[1:])) or [4,6,8,10]):chain(a)
