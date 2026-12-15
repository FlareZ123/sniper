#!/usr/bin/env python3
"""Independent exact arithmetic/literal complex check for MO 516263, A117.
No author imports, no numerical eigenvalues. Topology and integral lattice
identification are proved in the accompanying manuscript, not inferred from F2.
"""
from itertools import product
from collections import deque

N=8
I=tuple(range(N))
II=(I,I)
U=(1,3,5,7)
H=(0,1,2,1,3,1,2,1)
K=(0,1,2,3,0,3,2,1)
V=(1,1,0,-1,1,-1,0,1)
Z=(2,1,0,-1,2,-1,0,1)
W56=(2,1,0,0,2,0,0,1)
Z56=(7,10,1,-14,7,-14,1,10)

def compose(p,q): return tuple(p[j] for j in q)
def inverse(p): return tuple(p.index(j) for j in I)
def pcomp(p,q): return tuple(compose(a,b) for a,b in zip(p,q))
def pinv(p): return tuple(map(inverse,p))
def pair(u,b):
    return tuple(tuple((u*i+b+(4 if side and u in (3,5) else 0))%8 for i in I) for side in (0,1))
def check_pair(p,w=V):
    a,b=p; bi=inverse(b)
    assert all(w[(i-a[j])%8]==w[(bi[i]-j)%8] for i,j in product(I,repeat=2))

def rank2(rows):
    piv={}
    for r in rows:
        while r:
            h=r.bit_length()-1
            if h in piv:r^=piv[h]
            else:piv[h]=r;break
    return len(piv)

def orig():
    # Two independent finite proofs: character counts and circulant inverse.
    G=[pair(u,b) for u in U for b in I]
    for p in G:
        assert pcomp(p,pinv(p))==II
        assert sum(i==j for i,j in enumerate(p[0]))==sum(i==j for i,j in enumerate(p[1]))
        check_pair(p);check_pair(p,W56)
    for u,b,v,c in product(U,I,U,I):
        assert pcomp(pair(u,b),pair(v,c))==pair(u*v%8,(b+u*c)%8)
    for w,z,d in ((V,Z,8),(W56,Z56,48)):
        assert [sum(w[(i-j)%8]*z[j] for j in I) for i in I]==[d]+[0]*7
    # Coinvariant computation directly in F2^8/<all-ones>; canonical bit 7=0.
    def canon(x):return x if x<128 else x^255
    for side,parts,dim in ((0,H,3),(1,K,4)):
        acts=[pair(u,0)[side] for u in U]
        for i,j in product(I,repeat=2):
            assert (parts[i]==parts[j])==any(p[i]==j for p in acts)
        rows=[canon((1<<i)^(1<<p[i])) for p in acts for i in I]
        assert 7-rank2(rows)==dim
        assert 4-rank2([sum((sum(parts[i]==j for i in I)%2)<<j for j in range(4))])==dim
    print('PASS original: all actions/characters, both explicit intertwiners, independent coinvariant ranks 3/4')

LOOPS={'t':(0,1,2,0),'r':(0,1,3,0),'s':(0,2,4,0),'x':(0,4,1,0)}
P={'t':pair(1,1),'r':pair(3,0),'s':pair(5,0),'x':II}
WORDS=['xx','rxRX','sxSX','xttxttxttxTTTTTT']
AFFINE=['t'*8,'rr','ss','rsRS','rtR'+'T'*3,'stS'+'t'*3]

def letters(w):
    return [(P[c] if c.islower() else pinv(P[c.lower()])) for c in w]

def reduced(w):
    out=[]
    for c in w:
        p=LOOPS[c.lower()]
        if c.isupper():p=p[::-1]
        for a,b in zip(p,p[1:]):
            if out and out[-1]==(b,a):out.pop()
            else:out.append((a,b))
    while out[0]==out[-1][::-1]:out=out[1:-1]
    assert all(out[i][1]==out[(i+1)%len(out)][0] for i in range(len(out)))
    return out

def compact_relations():
    for side,parts,expected in ((0,H,3),(1,K,4)):
        rows=[]
        for w in WORDS:
            for i in I:
                j=i; mask=0; flow={}
                for c,p in zip(w,letters(w)):
                    k=p[side][j]
                    if c.lower()=='x':mask^=1<<j
                    else:
                        # Track signed *oriented generator edge*, not just endpoints.
                        key=(c.lower(),j if c.islower() else k)
                        flow[key]=flow.get(key,0)+(1 if c.islower() else -1)
                    j=k
                assert j==i and not any(flow.values())
                rows.append(mask)
        assert 8-rank2(rows)==expected
        assert sum(all((a&r).bit_count()%2==0 for r in rows) for a in range(256))==2**expected
        # All 2*x_i relations hold integrally, and the other rows are supported
        # solely on x_i. Thus F2 computation is exact on this torsion summand.
        for i in I:
            expected_mask=0 if side or i%2 else 9
            assert sum((sum(parts[(i+d)%8]==j for d in (0,2,4,6))%2)<<j for j in range(4))==expected_mask
    print('PASS compact: exact signed non-x cancellation, 8/16 dual solutions, integral exponent-two presentation')

def base(pure=False):
    lab={};tris=set();n=5
    def edge(a,b,p):
        assert a!=b
        if (a,b) in lab:assert lab[a,b]==p
        else:lab[a,b]=p;lab[b,a]=pinv(p)
    def tri(a,b,c):
        q=tuple(sorted((a,b,c)))
        assert len(set(q))==3 and q not in tris
        tris.add(q)
    for i in range(1,5):edge(0,i,II)
    for g,(_,a,b,_) in LOOPS.items():edge(a,b,P[g])
    assert len(lab)==16
    lengths=[]
    for w in WORDS+(AFFINE if pure else []):
        e=reduced(w);m=len(e);lengths.append(m)
        top=list(range(n,n+m));n+=m
        pre=[II]
        for j,(a,b) in enumerate(e):
            v,u=top[j],top[(j+1)%m];p=lab[a,b]
            edge(a,v,II);edge(b,u,II);edge(v,b,p);edge(v,u,p)
            tri(v,a,b);tri(v,u,b)
            pre.append(pcomp(p,pre[-1]))
        assert pre[-1]==II
        # Private top polygon triangulated by a fan; no extra apex.
        for j in range(1,m):edge(top[0],top[j],pre[j])
        for j in range(1,m-1):tri(top[0],top[j],top[j+1])
    edges=sorted((a,b) for a,b in lab if a<b);tris=sorted(tris)
    assert lengths==([6,10,10,42,24,6,6,12,16,16] if pure else [6,10,10,42])
    assert (n,len(edges),len(tris))==((153,570,424) if pure else (73,268,196))
    for a,b,c in tris:assert pcomp(lab[b,c],lab[a,b])==lab[a,c]
    return n,edges,tris,lab

def lift(B,side,pure=False):
    n,edges,tris,lab=B
    E=[(8*a+i,8*b+lab[a,b][side][i]) for a,b in edges for i in I]
    F=[(8*a+i,8*b+lab[a,b][side][i],8*c+lab[a,c][side][i]) for a,b,c in tris for i in I]
    v,e,f=(1224,4560,3392) if pure else (584,2144,1568)
    assert len(E)==len(set(E))==e and len(F)==len(set(F))==f and n*8==v
    ei={e:i for i,e in enumerate(E)}
    adj=[[] for _ in range(n*8)]
    for a,b in E:adj[a].append(b);adj[b].append(a)
    seen={0};q=deque([0])
    while q:
        for x in adj[q.popleft()]:
            if x not in seen:seen.add(x);q.append(x)
    assert len(seen)==v
    rows=[(1<<ei[a,b])^(1<<ei[a,c])^(1<<ei[b,c]) for a,b,c in F]
    d=rank2(rows);b1=len(E)-8*n+1-d
    assert b1==((5 if pure else 20)+side)
    print(f'PASS {"pure" if pure else "compact"} side {side}: {(v,e,f)}, rank_F2 D2={d}, beta1_F2={b1}')
    return [[(v,) for v in range(8*n)],E,F]

def boundary(B,L,pure=False):
    n,E,F,lab=B;S=[[(i,) for i in range(n)],E,F];count=0
    for k in (1,2):
        ids={s:i for i,s in enumerate(S[k-1])}
        for j,s in enumerate(S[k]):
            for h in range(k+1):
                f=s[:h]+s[h+1:];idx=ids[f];p=lab[s[0],s[1]] if h==0 else II
                check_pair(p);check_pair(pinv(p))
                for side in (0,1):
                    for i in I:
                        q=L[side][k][8*j+i]
                        assert q[:h]+q[h+1:]==L[side][k-1][8*idx+p[side][i]]
                count+=1
    assert count==(2412 if pure else 1124)
    print(f'PASS {count} signed base incidence blocks and transposed blocks; exact all-degree similarity')

if __name__=='__main__':
    orig();compact_relations()
    for pure in (False,True):
        B=base(pure);L=[lift(B,side,pure) for side in (0,1)];boundary(B,L,pure)
