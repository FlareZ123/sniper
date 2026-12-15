#!/usr/bin/env python3
# Exact independent corroboration of gf4-exact-agent38.md. No third-party libraries.
from itertools import product, permutations, combinations
from collections import Counter
F=range(4)
def mul(a,b):
    p=0
    for i in range(2):
        if b>>i&1:p^=a<<i
    return p^7 if p&4 else p
M=[[mul(a,b) for b in F] for a in F]
def dot(a,b):
    v=0
    for x,y in zip(a,b):v^=M[x][y]
    return v
E=list(combinations(range(4),2));P=list(permutations(range(4)))
def gram(es):
    G=[[0]*4 for _ in range(4)]
    for (i,j),v in zip(E,es):G[i][j]=G[j][i]=v
    return G
def key(G):return min(tuple(G[p[i]][p[j]] for i,j in E) for p in P)
def nonsing(es):
    a,b,c,d,e,f=es
    return M[a][f]^M[b][e]^M[c][d]!=0
C=list(product(F,repeat=4))
R=list(product([0,2,3],repeat=4)); RI={x:i for i,x in enumerate(R)}
N=len(R);zero=1<<RI[(0,)*4]
keys=sorted({key(gram(es)) for es in product([0,2,3],repeat=6) if nonsing(es)})
print('gram classes',len(keys),'raw',sum(nonsing(es) for es in product([0,2,3],repeat=6)),flush=True)
allmask=(1<<81)-1
hist=Counter();total=0
for k,Gkey in enumerate(keys):
    G=gram(Gkey)
    # signature y=B(t_i,x) maps bijectively to coefficients x
    inverse={tuple(dot(row,x) for row in G):x for x in C}
    assert len(inverse)==256
    bases=[RI[tuple(row)] for row in G]
    assert len(set(bases))==4 and all(bases)
    allowed=[i for i in range(81) if i not in bases and i!=0]
    covers={i:sum(1<<j for j,y in enumerate(R) if dot(y,inverse[R[i]])==1) for i in allowed}
    # remove basis vertices and zero from target coverage; all candidate masks avoid them
    target=allmask^(zero|sum(1<<i for i in bases))
    assert all(covers[i]&~target==0 for i in allowed)
    cnt=0; best=0
    for a in allowed:
        ma=covers[a]
        for b in allowed:
            if b<=a or ma>>b&1:continue
            mb=ma|covers[b]
            for c in allowed:
                if c<=b or mb>>c&1:continue
                mc=mb|covers[c]
                # last possible hyperplane has <=27 points in residual
                if mc.bit_count()+27<72:continue
                for d in allowed:
                    if d<=c or mc>>d&1:continue
                    md=mc|covers[d]
                    cnt+=1
                    n=md.bit_count();best=max(best,n)
                    if n>=72:
                        print('WITNESS',Gkey,[R[i] for i in [a,b,c,d]],'coords',[inverse[R[i]] for i in [a,b,c,d]],'covered',n,flush=True)
                        raise AssertionError('eight-label cover found')
    hist[best]+=1;total+=cnt
    print(k,Gkey,'tested',cnt,'best among last branches',best,flush=True)
assert len(keys)==40 and sum(nonsing(es) for es in product([0,2,3],repeat=6))==502
assert total==4373957 and hist==Counter({64:34,62:4,61:2})
# Direct nine-label upper witness, standard symplectic form.
T=[tuple(a if j==i else 0 for j in range(4)) for i in [0,2,3] for a in [1,2,3]]
assert len(set(T))==9
assert all(x==(0,)*4 or x in T or any(dot(x,(t[1],t[0],t[3],t[2]))==1 for t in T) for x in C)
print('PASS: no eight-label cover; nine-label witness',total,hist)
