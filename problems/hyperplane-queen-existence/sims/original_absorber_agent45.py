"""Independent exact checks for the hyperplane-queen cyclotomic disproof.

No giant-modulus placement is enumerated. The original F7 certificate is
fully checked. A small negative certificate replays the general two-stage
symbolic construction, supplementing the analytic incidence proof.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import comb


def dot(x, y, p):
    return sum(a*b for a,b in zip(x,y)) % p


def normals(d):
    return tuple(v for v in product((-1,0,1), repeat=d)
                 if any(v) and next(a for a in v if a) == 1)


def normalize(v, p):
    a = next(a for a in v if a)
    return tuple(x*pow(a,-1,p) % p for x in v)


def orbit(rep):
    result = set()
    for perm in set(permutations(rep)):
        for signs in product((-1,1), repeat=3):
            v = tuple(a*b % 7 for a,b in zip(perm,signs))
            result.add(normalize(v,7))
    return result


def original_certificate():
    rows = (
        ((0,0,1),3,(2,1,0),1),
        ((0,1,1),6,(2,1,3),1),
        ((0,1,2),12,(4,0,0),0),
        ((1,1,1),4,(0,2,0),1),
        ((1,1,2),12,(0,2,3),1),
        ((1,1,3),12,(0,2,0),-1),
        ((1,2,3),8,(0,0,2),-1),
    )
    columns = ((1,0,0),(1,1,0),(1,1,1))
    directions = set()
    weights = {(0,0,0):-23}
    for rep, size, kernels, weight in rows:
        orb = orbit(rep)
        assert len(orb)==size
        assert not directions.intersection(orb)
        directions.update(orb)
        actual = tuple(sum(dot(v,r,7)==0 for r in orb) for v in columns)
        assert actual==kernels, (rep,actual,kernels)
        for r in orb:
            for scalar in range(1,7):
                point=tuple(scalar*a%7 for a in r)
                assert point not in weights
                weights[point]=weight
    assert len(directions)==57 and len(weights)==343
    positive=sum(max(x,0) for x in weights.values())
    negative=sum(max(-x,0) for x in weights.values())
    assert (positive,negative)==(150,143)
    for v in normals(3):
        marginal=[0]*7
        for point,weight in weights.items():
            marginal[dot(v,point,7)] += weight
        assert marginal==[1]*7, (v,marginal)
    # Each nonzero difference has a signed annihilator, agreeing with the
    # subset-sums proof that H_3(7)=1.
    for z in product(range(7),repeat=3):
        if any(z):
            assert any(dot(v,z,7)==0 for v in normals(3))
    s=13
    initial_terms=(positive+negative)*(2**s-1)
    pairs=s*negative
    final_terms=initial_terms+pairs*(2*(2**(s-1)-1)-2)
    N=(final_terms-7)//2
    assert (initial_terms,pairs,final_terms,N)==(2399963,1859,17621455,8810724)
    C=s*N*(N-1)+1
    k=49*C
    assert C>=N and k>2*s*comb(N,2) and k%49==0
    print("PASS F7: seven disjoint orbits, 57 directions, 343 weights, 91 unit fibers")
    print("PASS signed mass +150/-143; 342 nonzero differences annihilated")
    print("absorber term counts:",initial_terms,"initial,",pairs,"pairs,",N,"negative")
    print("one sufficient fixed index k =",k)


def small_signed_certificate():
    p=5
    V=normals(2)
    w=Counter({(t,2*t%p):1 for t in range(p)})
    kernels=tuple((v[1]%p,-v[0]%p) for v in V)
    for mask in range(1<<len(V)):
        point=tuple(sum(kernels[j][r] for j in range(len(V)) if mask>>j&1)%p
                    for r in range(2))
        w[point] += (-1)**mask.bit_count()
    assert any(z<0 for z in w.values())
    for v in V:
        marginal=[0]*p
        for u,z in w.items(): marginal[dot(v,u,p)]+=z
        assert marginal==[1]*p
    return p,V,w


def symbolic_replay():
    p,V,w=small_signed_certificate()
    s=len(V)
    copies=[]
    for low,weight in sorted(w.items()):
        for _ in range(abs(weight)):
            copies.append((low,1 if weight>0 else -1))
    paired={}
    pairs=[]
    for j,v in enumerate(V):
        for r in range(p):
            pos=[i for i,(u,e) in enumerate(copies) if e==1 and dot(v,u,p)==r]
            neg=[i for i,(u,e) in enumerate(copies) if e==-1 and dot(v,u,p)==r]
            assert len(pos)==len(neg)+1
            for ip,im in zip(pos,neg):
                pair_id=len(pairs)
                pairs.append((j,ip,im))
                assert (ip,j) not in paired and (im,j) not in paired
                paired[ip,j]=paired[im,j]=pair_id
    terms=[]
    for i,(low,sign) in enumerate(copies):
        for mask in range(1,1<<s):
            subset=[j for j in range(s) if mask>>j&1]
            if len(subset)==1 and (i,subset[0]) in paired: continue
            support=frozenset((0,i,j) for j in subset)
            terms.append((low,support,sign*(-1)**(len(subset)+1)))
    for pair_id,(j,ip,im) in enumerate(pairs):
        other=[l for l in range(s) if l!=j]
        for mask in range(1,1<<len(other)):
            subset=[other[a] for a in range(len(other)) if mask>>a&1]
            for i,base_sign in ((ip,1),(im,-1)):
                low,_=copies[i]
                support=frozenset([(0,i,j)]+[(1,pair_id,l) for l in subset])
                terms.append((low,support,base_sign*(-1)**(len(subset)+1)))
    npos=sum(e==1 for _,_,e in terms)
    nneg=sum(e==-1 for _,_,e in terms)
    assert npos-nneg==p
    for l,v in enumerate(V):
        incidence=defaultdict(Counter)
        residues_by_support=defaultdict(set)
        for low,support,sign in terms:
            form=frozenset(block for block in support if block[2]!=l)
            residue=dot(v,low,p)
            incidence[residue,form][sign]+=1
            if form: residues_by_support[form].add(residue)
            if sign==-1: assert form
        assert len(residues_by_support)==nneg
        assert all(len(rr)==1 for rr in residues_by_support.values())
        for r in range(p): assert incidence[r,frozenset()]==Counter({1:1})
        for (r,form),counts in incidence.items():
            if form: assert counts==Counter({1:1,-1:1})
        # Distinct nonempty supports are automatically nonproportional,
        # since every retained block is a nonzero restriction of v.
    print("PASS symbolic replay:",len(copies),"low copies,",len(pairs),"paired zero vertices")
    print("PASS separated incidences:",npos,"positive,",nneg,"negative across",s,"parts")


if __name__=="__main__":
    original_certificate()
    symbolic_replay()
