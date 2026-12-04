#!/usr/bin/env python3
"""Independent exact certificates for DRS connected triples, Agent 14.
All graph checks and matrix operations use integers; analytic topology in manuscript.
"""
from itertools import combinations
from collections import defaultdict, deque

def build_torus(m=5,q=2):
    assert q>=2 and m>=max(5,q+2)
    V=[(r,i) for r in range(4) for i in range(m)]+[(4,i) for i in range(q*m)]
    F=set()
    def tri(*t):
        assert len(set(t))==3
        a=tuple(sorted(t)); assert a not in F; F.add(a)
    for r in range(3):
        for j in range(m):
            k=(j+1)%m
            tri((r,j),(r,k),(r+1,k))
            tri((r,j),(r+1,j),(r+1,k))
    for j in range(m):
        for a in range(q):
            tri((3,j),(4,q*j+a),(4,(q*j+a+1)%(q*m)))
        tri((3,j),(3,(j+1)%m),(4,(q*j+q)%(q*m)))
    for i in range(q*m):
        j=i%m; k=(i+1)%m; h=(i+1)%(q*m)
        tri((4,i),(4,h),(0,k));tri((4,i),(0,j),(0,k))
    return V,F

def graph(V,F):
    H={x:set() for x in V}
    for f in F:
        for x,y in combinations(f,2):H[x].add(y);H[y].add(x)
    E=sorted((x,y) for x,y in combinations(sorted(V),2) if y in H[x])
    return H,E

def check_fns(V,F):
    H,E=graph(V,F)
    assert all(x not in H[x] and all(x in H[y] for y in H[x]) for x in V)
    for x,y in combinations(V,2):
        if y not in H[x]:assert all(a in H[b] for a,b in combinations(H[x]&H[y],2)),(x,y,H[x]&H[y])
    assert {tuple(sorted((x,y,z))) for x,y in E for z in H[x]&H[y] if y<z}==F
    assert all(not(H[x]&H[y]&H[z]) for x,y,z in F)
    return H,E

def unit_elimination(E,F):
    """Integer unimodular elimination of signed edge/triangle matrix.
    Return unit pivots and nonzero residual entries after clearing pivots."""
    ix={e:i for i,e in enumerate(E)}
    M=[{} for e in E]
    for j,(x,y,z) in enumerate(sorted(F)):
        for e,c in [((y,z),1),((x,z),-1),((x,y),1)]:M[ix[e]][j]=c
    rows=set(range(len(E)));cols=set(range(len(F)));piv=0
    while True:
        t=next(((r,c) for r in sorted(rows) for c,a in M[r].items() if c in cols and abs(a)==1),None)
        if t is None:break
        r,c=t;d=M[r][c]
        rows.remove(r);cols.remove(c);piv+=1
        for s in rows:
            if c not in M[s]:continue
            v=M[s][c]*d
            for j,a in M[r].items():
                if j not in cols and j!=c:continue
                k=M[s].get(j,0)-v*a
                if k:M[s][j]=k
                else:M[s].pop(j,None)
        assert all(c not in M[s] for s in rows)
    return piv,sorted(abs(a) for r in rows for c,a in M[r].items() if c in cols and a)

def check_original_klein():
    # Generate quotient by horizontal 10 and glide (1-u,v+5), but
    # use graph distances on a 10x10 doubled torus then pair glide orbits.
    W=[(u,v) for u in range(10) for v in range(10) if (u-v)%2==0]
    glide=lambda x:((1-x[0])%10,(x[1]+5)%10)
    rep=lambda x:min(x,glide(x))
    V=sorted(set(map(rep,W)));H={x:set() for x in V}
    for u,v in W:
        x=rep((u,v))
        for a,b in [(2,0),(-2,0),(1,1),(-1,1),(1,-1),(-1,-1)]:H[x].add(rep(((u+a)%10,(v+b)%10)))
    E=[(x,y) for x,y in combinations(V,2) if y in H[x]]
    F={tuple(sorted((x,y,z))) for x,y in E for z in H[x]&H[y] if y<z}
    assert (len(V),len(E),len(F))==(25,75,50)
    assert all(len(H[x])==6 for x in V)
    H2,E2=check_fns(V,F);assert H2==H and E2==E
    piv,res=unit_elimination(E,F)
    assert piv==49 and res and all(a==2 for a in res)
    print('PASS 25-vertex Klein: 49 unit pivots, residual',res)

def check_original_mapping_torus():
    # Independent representation: numeric labels B=0..2, T=3..8, U=9..14.
    F=set();b=lambda j:j%3;t=lambda i:3+i%6;u=lambda i:9+i%6
    def tri(*z):F.add(tuple(sorted(z)))
    for i in range(6):
        tri(t(i),t(i+1),b(i));tri(t(i+1),b(i),b(i+1))
        tri(t(i),t(i+1),u(i));tri(t(i+1),u(i),u(i+1))
    for j in range(3):
        tri(u(2*j),u(2*j+1),b(j));tri(u(2*j+1),u(2*j+2),b(j));tri(u(2*j+2),b(j),b(j+1))
    V=list(range(15));_,E=graph(V,F);assert (len(V),len(E),len(F))==(15,48,33)
    assert unit_elimination(E,F)==(33,[])
    W,T=dranishnikov(V,E,F)
    _,E2=check_fns(W,T);assert (len(W),len(E2),len(T))==(162,492,330)
    assert unit_elimination(E2,T)==(330,[])
    print('PASS 162-vertex original: all 33 and 330 unit pivots')

def dranishnikov(V,E,F):
    """Old vertices indexed 0..n-1, new edge midpoints next, then 3 per face."""
    id={v:i for i,v in enumerate(V)};n=len(V)
    mid={e:n+i for i,e in enumerate(E)};nextid=n+len(E);T=set()
    def tri(*z):assert len(set(z))==3;T.add(tuple(sorted(z)))
    for x,y,z in sorted(F):
        p=[mid[tuple(sorted((z,x)))],id[x],mid[tuple(sorted((x,y)))],id[y],mid[tuple(sorted((y,z)))],id[z]]
        d=list(range(nextid,nextid+3));nextid+=3
        tri(*d)
        for i in range(3):
            tri(p[2*i],p[2*i+1],d[i]);tri(p[2*i+1],p[(2*i+2)%6],d[i]);tri(p[(2*i+2)%6],d[i],d[(i+1)%3])
    return list(range(nextid)),T

def presentation_complex(g,rels):
    # Each signed generator k (1..g) is a length-3 base cycle with common 0.
    V=list(range(2*g+1));F=set();n=len(V)
    for word in rels:
        seq=[]
        for s in word:
            k=abs(s);a,b=2*k-1,2*k
            seq.extend([0,a,b] if s>0 else [0,b,a])
        L=len(seq);assert L>=3
        T=list(range(n,n+L));c=n+L;V+=T+[c];n+=L+1
        for i in range(L):
            j=(i+1)%L;x,y=seq[i],seq[j]
            for z in [(T[i],T[j],x),(T[j],x,y),(c,T[i],T[j])]:
                f=tuple(sorted(z));assert f not in F;F.add(f)
    return V,F

def profile(m):
    l=m.bit_length()-1;w=m.bit_count();g=l+1
    rels=[(i+2,-(i+1),-(i+1)) for i in range(l)]
    rels.append(tuple(i+1 for i in range(l+1) if m>>i&1))
    V,F=presentation_complex(g,rels);_,E=graph(V,F)
    assert (len(V),len(E),len(F))==(1+3*g+3*(3*l+w),3*g+12*(3*l+w),9*(3*l+w))
    piv,res=unit_elimination(E,F)
    assert piv==len(F)-1 and res and all(a==m for a in res),(m,piv,res)
    W,T=dranishnikov(V,E,F);_,E2=check_fns(W,T)
    assert len(W)==132*l+42*w+7
    # Check all subdivision matrix pivots at a small range (not needed by proof).
    if m<=10:
        piv,res=unit_elimination(E2,T);assert piv==len(T)-1 and res and all(a==m for a in res),(m,piv,res)
    print('PASS characteristic modulus',m,'vertices',len(W),'residual',res[:3],flush=True)

if __name__=='__main__':
    check_original_klein();check_original_mapping_torus()
    for q in range(2,9):
        for m in range(max(5,q+2),max(5,q+2)+3):
            V,F=build_torus(m,q);H,E=check_fns(V,F)
            assert (len(V),len(E),len(F))==((4+q)*m,(4*q+11)*m,(3*q+7)*m)
            piv,res=unit_elimination(E,F)
            if q==2:assert piv==len(F) and res==[]
            else:assert piv==len(F)-1 and res and all(a==q-1 for a in res),(m,q,piv,res)
            print('PASS direct strip torus',m,q,len(V),len(E),len(F),piv,res[:3],flush=True)
    for m in [2,3,4,5,6,7,10,15,30,77,210,2310]:profile(m)
