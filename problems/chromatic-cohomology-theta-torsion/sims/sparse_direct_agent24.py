#!/usr/bin/env python3
"""Direct pair-linear degree-19 realization. Exact Smith diagnostics with SymPy."""
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
from functools import lru_cache

STACK = [(0,2,3,4),(0,3,4,5),(1,2,3,4),(1,2,3,7),
         (0,4,5,6),(0,5,6,9),(1,2,7,8)]
HOLES = [(0,1,3,4),(2,7,8,11),(5,6,9,10)]
P=(3,5,7,9); Q=(3,5,7,11); R=(9,11,11,11); U=(1,1,1,1)
PERMS=list(permutations(range(4)))
def parity(seq):
    return (-1)**sum(a>b for i,a in enumerate(seq) for b in seq[i+1:])

def base_sphere():
    F=set(combinations(range(5),4))
    for v,f in enumerate(STACK,5):
        assert f in F; F.remove(f)
        F.update(tuple(sorted((*g,v))) for g in combinations(f,3))
    deg=Counter(v for f in F for v in f)
    H=[tuple(sorted(h,key=lambda v:(deg[v],v))) for h in HOLES]
    assert len(F)==26 and set().union(*map(set,H))==set(range(12))
    assert all(tuple(sorted(h)) in F for h in H)
    assert [tuple(deg[v]-1 for v in h) for h in H]==[R,Q,P]
    D=defaultdict(list)
    for t in F:
        for i in range(4): D[t[:i]+t[i+1:]].append((t,(-1)**i))
    assert all(len(x)==2 for x in D.values())
    todo=[min(F)]; sig={todo[0]:1}
    for t in todo:
        for i in range(4):
            a=t[:i]+t[i+1:]; u,s=next((u,s) for u,s in D[a] if u!=t)
            q=-sig[t]*(-1)**i*s
            if u not in sig:sig[u]=q;todo.append(u)
            else:assert sig[u]==q
    assert len(sig)==len(F)
    return F,H,sig

def signed_digits(N):
    assert N>=2
    digits=[]; x=N
    while x:
        d=0 if x%2==0 else 2-x%4
        digits.append(d);x=(x-d)//2
    digits.reverse()
    assert digits[0]==1 and all(not(a and b) for a,b in zip(digits,digits[1:]))
    assert sum(d*2**(len(digits)-1-i) for i,d in enumerate(digits))==N
    assert len(digits)-1<=N.bit_length()
    return digits

def presentation(N):
    digits=signed_digits(N); k=len(digits)-1; b=sum(d!=0 for d in digits[1:])
    ng=1; y=x=0; rel=[]
    for d in digits[1:]:
        u,v,w=range(ng,ng+3);ng+=3
        rel.extend([[(u,1),(y,-1)],[(v,1),(y,-1)],[(u,-1),(v,-1),(w,1)]])
        y=w
        if d:
            a,z=ng,ng+1;ng+=2
            rel.append([(a,1),(x,-1)]);x=a
            # R is assigned to w, Q to x, P to the fresh y.
            rel.append([(w,-1),(x,-d),(z,1)]);y=z
    rel.append([(y,1)])
    occ=Counter(g for row in rel for g,s in row)
    pairs=Counter(tuple(sorted((a[0],b[0]))) for row in rel for a,b in combinations(row,2))
    assert len(rel)==ng==3*k+2*b+1 and max(occ.values())<=3
    assert max(pairs.values())==1 and all(len(set(g for g,s in row))==len(row) for row in rel)
    return ng,rel,k,b

@lru_cache(None)
def choose_patterns(profiles,signs):
    for pats in product(*(tuple(p for p in PERMS if parity(p)==s) for s in signs)):
        if max(sum(q[p[j]] for p,q in zip(pats,profiles)) for j in range(4))<=19:
            return pats
    raise AssertionError((profiles,signs))

def collar(inner,outer):
    for a,b,c in combinations(range(4),3):
        yield (inner[a],outer[a],outer[b],outer[c])
        yield (inner[a],inner[b],outer[b],outer[c])
        yield (inner[a],inner[b],inner[c],outer[c])

def complex_for(N):
    ng,rel,k,b=presentation(N);F0,H,sig=base_sphere()
    requests=defaultdict(list)
    for e,row in enumerate(rel):
        for j,(g,s) in enumerate(row):
            if len(row)==3:
                h=H[j]; q=(R,Q,P)[j]
                # h is ordered by nondecreasing incidence; map sorted h boundary
                # to generator sphere with the requested sign.
                p=-sig[tuple(sorted(h))]*parity(h)*s
            elif len(row)==2: q=P;p=1 # equality: same orientation parity at both ends
            else:q=U;p=1
            requests[g].append((e,j,q,p))
    mappings={}
    for g,rs in requests.items():
        pats=choose_patterns(tuple(z[2] for z in rs),tuple(z[3] for z in rs))
        for (e,j,q,p),pat in zip(rs,pats):
            mappings[e,j]=[4*g+pat.index(i) for i in range(4)]
    facets=set()
    for e,row in enumerate(rel):
        if len(row)==1: block={tuple(sorted(mappings[e,0]))}
        elif len(row)==2:
            block={tuple(sorted(t)) for t in collar(mappings[e,0][::-1],mappings[e,1])}
        else:
            m={v:u for j,h in enumerate(H) for v,u in zip(h,mappings[e,j])}
            block={tuple(sorted(m[v] for v in f)) for f in F0-set(HOLES)}
        assert len(block)=={1:1,2:12,3:23}[len(row)]
        assert facets.isdisjoint(block);facets.update(block)
    d=Counter(v for f in facets for v in f)
    assert len(d)==4*ng==12*k+8*b+4 and max(d.values())<=19
    assert len(facets)==47*k+35*b+1
    return facets,d

def torsion(facets):
    """Tor H2 = Tor coker boundary_3; integral unit elimination."""
    rows={};cols=[]
    for t in sorted(facets):
        c={}
        for i in range(4):
            f=t[:i]+t[i+1:];r=rows.setdefault(f,len(rows));c[r]=(-1)**i
        cols.append(c)
    inv=defaultdict(set)
    for j,c in enumerate(cols):
        for i in c:inv[i].add(j)
    while True:
        pivot=None
        for i,S in inv.items():
            if len(S)==1:
                j=next(iter(S))
                if abs(cols[j][i])==1:pivot=(i,j);break
        if pivot is None:
            candidates=[(len(inv[i])*len(c),i,j) for j,c in enumerate(cols) for i,a in c.items() if abs(a)==1]
            if not candidates:break
            _,i,j=min(candidates);pivot=(i,j)
        i,j=pivot;c=cols[j];p=c[i]
        for k in list(inv[i]-{j}):
            d=cols[k];a=d[i]*p
            for u,b in c.items():
                v=d.get(u,0)-a*b
                if v:d[u]=v;inv[u].add(k)
                else:d.pop(u,None);inv[u].discard(k)
        for u in c:inv[u].discard(j)
        cols[j]={}
    rem=[c for c in cols if c];rr=sorted({i for c in rem for i in c})
    if not rem:return [],(0,0)
    from sympy import Matrix, ZZ
    from sympy.matrices.normalforms import smith_normal_form
    M=Matrix([[c.get(i,0) for c in rem] for i in rr]);D=smith_normal_form(M,domain=ZZ)
    return [abs(int(D[i,i])) for i in range(min(D.shape)) if abs(D[i,i])>1],M.shape

if __name__=='__main__':
    import sys
    Ns=list(map(int,sys.argv[1:])) or list(range(2,65))+[127,128,255,256,257,1000,65535,65536,2**32-1,2**64-59]
    # All parity combinations for the only nontrivial incidence profiles.
    for qs in [(P,P,P),(Q,P,P),(R,P),(Q,P),(P,P)]:
        for ss in product((-1,1),repeat=len(qs)):choose_patterns(qs,ss)
    for N in Ns:
        F,d=complex_for(N);t,shape=torsion(F)
        assert t==[N],(N,t,shape)
        print(N,len(d),len(F),max(d.values()),shape,t,flush=True)
    print('PASS',len(Ns))
