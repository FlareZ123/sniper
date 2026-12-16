#!/usr/bin/env python3
"""Universal degree 18 via octahedral generator spheres and signed linear rows."""
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
from functools import lru_cache
from sparse_direct_agent24 import (P,Q,R,U,HOLES,base_sphere,parity,signed_digits,
                                    collar,choose_patterns,torsion)

def presentation18(N):
    ds=signed_digits(N); k=len(ds)-1; b=sum(d!=0 for d in ds[1:])
    ng=1; y=x=0; rel=[]
    for d in ds[1:]:
        u,v,w=range(ng,ng+3);ng+=3
        rel.extend([[(u,1),(y,-1)],[(v,1),(y,-1)],[(u,-1),(v,-1),(w,1)]])
        y=w
        if d:
            h,a,z=range(ng,ng+3);ng+=3
            rel.extend([[(h,1),(x,-1)],[(a,1),(h,-1)],[(w,-1),(a,-d),(z,1)]])
            x=h;y=z
    rel.append([(y,1)])
    occ=Counter(g for row in rel for g,s in row)
    pairs=Counter(tuple(sorted((a[0],b[0]))) for row in rel for a,b in combinations(row,2))
    assert len(rel)==ng==3*k+3*b+1 and max(occ.values())<=3
    assert max(pairs.values())==1 and sum(t==3 for t in occ.values())==k+b-1
    return ng,rel,occ,k,b

def octa_options(i):
    """P profile, diagonal pair i, all signed interface maps into octahedral ball."""
    j,k=[a for a in range(3) if a!=i]
    for bj,ck in product(range(2),repeat=2):
        tet=(2*i,2*i+1,2*j+bj,2*k+ck)
        orient=-parity((i,j,k))*(-1)**(bj+ck)
        for p in permutations(range(4)):
            vals=[2]*6;vals[2*i]=vals[2*i+1]=3
            vals[tet[2]]=vals[tet[3]]=1
            for u,rank in zip(tet,p):vals[u]+=P[rank]
            yield tuple(vals),orient*parity(p),(tet,p)

@lru_cache(None)
def choose_octa(signs):
    A,B,C=[list(z for z in octa_options(i) if z[1]==s) for i,s in enumerate(signs)]
    for a,b in product(A,B):
        ss=tuple(x+y for x,y in zip(a[0],b[0]))
        if max(ss)>18:continue
        for c in C:
            if all(x+y==18 for x,y in zip(ss,c[0])):return (a[2],b[2],c[2])
    raise AssertionError(signs)

def shell(i,tet):
    j,k=[a for a in range(3) if a!=i]
    return {tuple(sorted((2*i,2*i+1,2*j+b,2*k+c))) for b,c in product(range(2),repeat=2)}-{tuple(sorted(tet))}

def complex18(N):
    ng,rel,occ,k,b=presentation18(N);F0,H,sig=base_sphere()
    offsets={};size=0
    for g in range(ng):offsets[g]=size;size+=6 if occ[g]==3 else 4
    requests=defaultdict(list)
    for e,row in enumerate(rel):
        for j,(g,s) in enumerate(row):
            if len(row)==3:
                h=H[j];q=(R,Q,P)[j];p=-sig[tuple(sorted(h))]*parity(h)*s
            elif len(row)==2:q=P;p=1
            else:q=U;p=1
            requests[g].append((e,j,q,p))
    mappings={};extra=defaultdict(set)
    for g,rs in requests.items():
        off=offsets[g]
        if len(rs)==3:
            assert all(q==P for e,j,q,p in rs)
            for i,((e,j,q,p),(tet,ranks)) in enumerate(zip(rs,choose_octa(tuple(z[3] for z in rs)))):
                mappings[e,j]=[off+tet[ranks.index(a)] for a in range(4)]
                extra[e].update(tuple(off+u for u in t) for t in shell(i,tet))
        else:
            pats=choose_patterns(tuple(z[2] for z in rs),tuple(z[3] for z in rs))
            for (e,j,q,p),pat in zip(rs,pats):mappings[e,j]=[off+pat.index(i) for i in range(4)]
    facets=set()
    for e,row in enumerate(rel):
        if len(row)==1:block={tuple(sorted(mappings[e,0]))}
        elif len(row)==2:block={tuple(sorted(t)) for t in collar(mappings[e,0][::-1],mappings[e,1])}
        else:
            m={v:u for j,h in enumerate(H) for v,u in zip(h,mappings[e,j])}
            block={tuple(sorted(m[v] for v in f)) for f in F0-set(HOLES)}
        assert len(block)=={1:1,2:12,3:23}[len(row)]
        assert block.isdisjoint(extra[e]);block.update(extra[e])
        assert facets.isdisjoint(block);facets.update(block)
    d=Counter(v for f in facets for v in f)
    assert len(d)==size==14*(k+b)+2 and max(d.values())<=18
    assert len(facets)==56*(k+b)-8
    for g in range(ng):
        if occ[g]==3:assert all(d[offsets[g]+i]==18 for i in range(6))
    return facets,d

if __name__=='__main__':
    import sys
    for signs in product((-1,1),repeat=3):choose_octa(signs)
    Ns=list(map(int,sys.argv[1:])) or list(range(2,65))+[127,128,255,256,257,1000,65535,65536,2**32-1,2**64-59]
    for N in Ns:
        F,d=complex18(N);t,shape=torsion(F)
        assert t==[N],(N,t,shape)
        print(N,len(d),len(F),max(d.values()),shape,t,flush=True)
    print('PASS',len(Ns))
