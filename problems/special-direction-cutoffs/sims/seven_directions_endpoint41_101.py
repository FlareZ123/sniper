"""Exact affine classification of the p=41 seven-special-direction endpoint.
Run after seven_directions_101.cpp has established the moment reduction.
Only integer arithmetic, standard library.
"""
from collections import defaultdict
from itertools import combinations, permutations, product
from math import comb, prod

def reps(p,d):
    H={pow(x,d,p) for x in range(1,p)}
    unseen=set(range(1,p))
    while unseen:
        a=min(unseen);yield a
        unseen-={a*x%p for x in H}

def profiles():
    p=41
    t2=[pow(t,2,p) for t in range(p)]
    t3=[pow(t,3,p) for t in range(p)]
    t5=[pow(t,5,p) for t in range(p)]
    mult=[[d*t%p for t in range(p)] for d in range(p)]
    out=defaultdict(set)
    # Normalize leading coefficient, then expand by all nonzero input scalings.
    for a in reps(p,5):
        for b in range(p):
            z=[(a*t5[t]+b*t3[t])%p for t in range(p)]
            for c in range(p):
                w=[(z[t]+c*t2[t])%p for t in range(p)]
                for d in range(p):
                    h=[0]*p
                    s=q=0
                    for x,y in zip(w,mult[d]):
                        r=x+y
                        if r>=p:r-=p
                        h[r]+=1;s+=r;q+=r*r
                    assert s%p==q%p==0
                    n,v=s//p,q//p
                    for e in range(p):
                        if n==20 and v-n*n==60:
                            for t in range(1,p):
                                out[a*pow(t,5,p)%p].add((b*pow(t,3,p)%p,c*t*t%p,d*t%p,e))
                        zc=h[p-1-e]
                        v+=2*n+1-p*zc;n+=1-zc
    assert len(out)==16 and sum(map(len,out.values()))==136
    return {a:sorted(v) for a,v in out.items()}

def form(t,p):
    return (0,1) if t==p else (1,t)

def det(v,w,p):return (v[0]*w[1]-v[1]*w[0])%p

def transform(v,a,b,c,p):
    ta,tb=det(v,a,p),det(v,b,p)
    return p if ta==0 else tb*det(c,a,p)*pow(ta*det(c,b,p)%p,-1,p)%p

def direction_orbits(p):
    seen=set()
    for extra in combinations(range(2,p),4):
        if extra in seen:continue
        dirs=(p,0,1)+extra
        vectors=tuple(form(t,p) for t in dirs)
        yield dirs
        for a,b,c in permutations(vectors,3):
            new=tuple(sorted(t for v in vectors if (t:=transform(v,a,b,c,p)) not in (p,0,1)))
            assert len(new)==4
            seen.add(new)
    assert len(seen)==comb(p-2,4)

def leading(p,dirs,L):
    return [(-L)%p]+[L*pow(prod((t-u)%p for u in dirs[1:] if u!=t)%p,-1,p)%p for t in dirs[1:]]

def coefficient_key(pr,t,p):
    b,c,d,e=pr;u,w=form(t,p)
    return tuple([b*pow(u,3-j,p)*pow(w,j,p)%p for j in range(4)]
                 +[c*pow(u,2-j,p)*pow(w,j,p)%p for j in range(3)]
                 +[d*u%p,d*w%p,e])

def add_keys(ps,p):return tuple(sum(x)%p for x in zip(*(q[1] for q in ps)))

def all_solutions():
    p=41;A=profiles()
    count=compatible=0
    sols=[]
    for dirs in direction_orbits(p):
        count+=1
        for L in reps(p,5):
            a=leading(p,dirs,L)
            if not all(x in A for x in a):continue
            compatible+=1
            ps=[[(pr,coefficient_key(pr,t,p)) for pr in A[x]] for t,x in zip(dirs,a)]
            left=defaultdict(list)
            for qs in product(*ps[:3]):
                left[add_keys(qs,p)].append(tuple(q[0] for q in qs))
            for qs in product(*ps[3:]):
                key=tuple(((120 if i==9 else 0)-x)%p for i,x in enumerate(add_keys(qs,p)))
                for ls in left.get(key,[]):
                    sols.append((dirs,tuple(a),ls+tuple(q[0] for q in qs)))
    assert (count,compatible,len(sols))==(421,9,35)
    D=(41,0,1,3,4,14,31);a=(34,34,16,25,7,7,34)
    assert {(d,A) for d,A,pr in sols}=={(D,a)}
    triples=set()
    for d,A,pr in sols:
        assert all(b==c==f==0 for b,c,f,e in pr)
        assert sorted(e for b,c,f,e in pr)==[0]*4+[40]*3
        triples.add(tuple(i for i,(_,_,_,e) in enumerate(pr) if e==40))
    assert triples==set(combinations(range(7),3))
    return D,a,triples

def stabilize(D,p):
    V=tuple(form(t,p) for t in D)
    G=set()
    for a,b,c in permutations(V,3):
        W=tuple(transform(v,a,b,c,p) for v in V)
        if set(W)==set(D):G.add(tuple(D.index(t) for t in W))
    return G

def direct(D,a,triples):
    p=41;n=20
    for triple in triples:
        e=[40 if i in triple else 0 for i in range(7)]
        S=set()
        for x,y in product(range(p),repeat=2):
            w=sum((ai*pow(y if t==p else (x+t*y)%p,5,p)+ei)%p
                  for t,ai,ei in zip(D,a,e))
            assert w in (120,161)
            if w==161:S.add((x,y))
        assert len(S)==p*n
        special=[]
        for t in range(p+1):
            N=[0]*p
            for x,y in S:N[(y if t==p else x+t*y)%p]+=1
            if N!=[n]*p:special.append(t)
        assert special==sorted(D)

def main():
    D,a,triples=all_solutions()
    direct(D,a,triples)
    G=stabilize(D,41);assert len(G)==14
    remaining=set(triples);orbits=[]
    while remaining:
        T=min(remaining);O={tuple(sorted(g[i] for i in T)) for g in G}
        remaining-=O;orbits.append((T,len(O)))
    assert orbits==[((0,1,2),7),((0,1,3),14),((0,1,4),7),((0,2,6),7)]
    print("PASS p=41: 136 profiles, 421 direction orbits, 9 leading-compatible cases, 35 normalized solutions.")
    print("Stabilizer order 14, four 820-point affine classes:",orbits)
    print("Four complementary 861-point classes, eight in all.")

if __name__=="__main__":
    main()
