#!/usr/bin/env python3
from itertools import permutations,combinations
from collections import Counter
N=5
VS=[1<<i for i in range(N)]
PS=[sum(c) for c in combinations(VS,2)]
TS=[sum(c) for c in combinations(VS,3)]
PERMS=[]
for p in permutations(VS):
    PERMS.append(tuple(sum(p[i] for i in range(N) if s>>i&1) for s in range(1<<N)))
def subs(s):
    t=s
    while True:
        yield t
        if not t:break
        t=(t-1)&s
SUB=tuple(sum(1<<t for t in subs(s)) for s in range(1<<N))
def bits(s):
    while s:
        t=s&-s;yield t.bit_length()-1;s-=t

def faces(s):return set(bits(s))
def w(s):return ''.join(str(i+1) for i in range(N) if s>>i&1) or '-'
def pp(s):return ' '.join(map(w,sorted(s,key=lambda t:(t.bit_count(),t))))
def perm(C,p):return sum(1<<p[s] for s in bits(C))
def mand(D):
    B={0}
    F=faces(D)
    for s in F-{0}:
        L={t for t in F if not t&s and (t|s) in F}
        V={t for t in L if t.bit_count()==1};E={t for t in L if t.bit_count()==2}
        if not V:B.add(s);continue
        comps=[{v} for v in V]
        for e in E:
            u,v=list(1<<i for i in range(N) if e>>i&1)
            i=next(i for i,C in enumerate(comps) if u in C);j=next(i for i,C in enumerate(comps) if v in C)
            if i!=j:
                comps[i]|=comps[j];comps.pop(j)
        if len(comps)!=1 or len(E)!=len(V)-1:B.add(s)
    return B

def facets(D):
    F=faces(D)-{0};return {s for s in F if not any(t!=s and t&s==s for t in F)}

def complexes():
    seen=set()
    for Tmask in range(1<<len(TS)):
        T={t for j,t in enumerate(TS) if Tmask>>j&1};D=1|sum(1<<s for s in VS)
        for t in T:D|=SUB[t]
        P=[p for p in PS if not D>>p&1]
        for Pmask in range(1<<len(P)):
            DD=D|sum(1<<p for j,p in enumerate(P) if Pmask>>j&1)
            if DD in seen:continue
            seen.update(perm(DD,p) for p in PERMS)
            yield DD

def mics(B,M):
    I=set(M)
    for f in M:I|={s&f for s in tuple(I)}
    return I<=B
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter

def word(s):return sum(1<<(int(x)-1) for x in s)
def code(s):return {0}|set(map(word,s.split()))

def rect(x0,x1,y0,y1):return [(1,0,-F(x0)),(-1,0,F(x1)),(0,1,-F(y0)),(0,-1,F(y1))]
def cross(p,q,r):return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])
def hull(points):
    p=sorted(set((F(x),F(y)) for x,y in points));a=[];b=[]
    for q in p:
        while len(a)>1 and cross(a[-2],a[-1],q)<=0:a.pop()
        a.append(q)
    for q in reversed(p):
        while len(b)>1 and cross(b[-2],b[-1],q)<=0:b.pop()
        b.append(q)
    v=a[:-1]+b[:-1];assert len(v)>=3
    return v

def poly(points):
    p=hull(points);out=[]
    for (x,y),(X,Y) in zip(p,p[1:]+p[:1]):
        a=y-Y;b=X-x;out.append((a,b,-a*x-b*y))
    return out

def tube(p,q,d):
    d=F(d);return poly([(F(x)+dx,F(y)+dy) for x,y in (p,q) for dx,dy in product((-d,d),repeat=2)])

def eval_line(l,x,y):return l[0]*x+l[1]*y+l[2]
def sweep(fields):
    # Any line ordering change occurs at a pairwise line intersection; a
    # vertical line additionally splits the x-axis.  Between critical x's,
    # nonvertical roots are disjoint or coincident and retain order.
    lines=sorted(set(tuple(map(F,l)) for P in fields for l in P))
    X=set()
    for a,b,c in lines:
        assert a or b
        if b==0:X.add(-c/a)
    for (a,b,c),(d,e,f) in combinations(lines,2):
        det=a*e-b*d
        if det:X.add((b*f-c*e)/det)
    def samples(T):
        T=sorted(T)
        if not T:return [(F(0),True)]
        return [(T[0]-1,True),(T[-1]+1,True),*((t,False) for t in T),*(((a+b)/2,True) for a,b in zip(T,T[1:]))]
    seen=set();interior=set();count=0
    for x,xopen in samples(X):
        Y={-(a*x+c)/b for a,b,c in lines if b}
        for y,yopen in samples(Y):
            v=sum(1<<j for j,P in enumerate(fields) if all(eval_line(l,x,y)>=0 for l in P))
            seen.add(v);count+=1
            if xopen and yopen:interior.add(v)
    return seen,interior,count

# Canonical C1: thick intervals in a common strip.  All facets have interiors.
C1=[rect(0,5,0,1),rect(0,3,0,1),rect(2,5,0,1),rect(4,5,0,1),rect(0,1,0,1)]
# Canonical C5: two fields share a lower slab, diverge above y=0;
# field4 joins the separated branches, and field5 is inside the shared slab.
C5=[rect(-2,2,-1,F(3,2))+[(-1,-2,2)],rect(-2,2,-1,F(3,2))+[(1,-2,2)],rect(-3,3,0,2),rect(-2,2,F(5,4),F(3,2)),rect(-1,1,F(-3,4),F(-1,4))]
# Canonical C14: broad overlapping vertical strips, thin diagonal caps.
C14=[rect(-3,1,-3,3),rect(-1,3,-3,3),rect(-2,2,F(-1,2),F(1,2)),tube((0,-2),(2,0),F(1,20)),tube((0,2),(-2,0),F(1,20))]
# Canonical C20: extend C14 by a left branch in 4, and triangle in 5.
C20=[rect(-3,1,-3,3),rect(-1,3,-3,3),rect(-2,2,F(-1,2),F(1,2)),tube((-2,F(-14,5)),(2,0),F(1,50)),poly([(-2,F(-14,5)),(-2,0),(F(-4,5),F(14,5)),(F(-21,10),F(-14,5))])]
# C12 in SOURCE labeling (123,124,125,134,345): 3/4 share
# sheared lower slab, 2 crosses separated upper branches, 5 approaches
# 2 along the exterior left of field1.
C12=[rect(-2,F(9,2),0,F(11,5)),rect(-2,4,F(5,4),F(3,2)),
     [(1,-1,2),(-1,1,2),(-1,-1,2),(0,1,1),(0,-1,2)],
     [(1,-1,2),(1,-3,2),(-1,1,2),(0,1,1),(0,-1,2)],
     tube((F(-27,10),F(-4,5)),(F(-199,100),F(29,20)),F(1,1000))]
# C6 in canonical labeling, with singleton1 added.  4 subset 2; 5 subset 1.
C6=[rect(-3,1,-1,1),rect(0,1,0,4),tube((-2,F(19,20)),(F(1,2),3),F(1,100)),rect(0,1,F(1,2),4),tube((-2,1),(F(1,2),F(1,10)),F(3,20))+rect(-3,1,-1,1)]
# C15 cyclic order 1,2,3,4,5.  Missing singletons 1,3. Fields 1 and3
# are thin reflected strips below y=0, extended above into fields5/4.
# 5 and4 are widening reflected cones with the same strip at y=0.
w0=F(1,10)
# centered at x=sign*(y+1/2), halfwidth w0+k*y
# left x>=sign*y+sign/2-w0-k*y, right x<=sign*y+sign/2+w0+k*y

def cone(sign,k,y0,y1):
    return [(1,k-sign,w0-F(sign,2)),(-1,k+sign,w0+F(sign,2)),(0,1,-F(y0)),(0,-1,F(y1))]
C15=[cone(-1,0,-1,2),rect(-4,4,-1,0),cone(1,0,-1,2),cone(1,3,F(-1,30),2),cone(-1,3,F(-1,30),2)]
# C13 in original labeling: two converging strips in overlapping rectangles.
C13=[rect(-3,1,-3,3),rect(-1,3,-3,3),tube((-2,2),(2,0),F(1,10)),tube((-2,-2),(2,0),F(1,10)),rect(F(-11,5),F(-9,5),F(-11,5),F(11,5))]
# C21 in original labeling: two converging strips, two tapering fields,
# and a top rectangle; the strips meet only above the tapering fields.
C21=[rect(-3,3,-2,2)+[(-1,-1,F(1,2))],rect(-3,3,-2,2)+[(1,-1,F(1,2))],tube((F(3,2),F(-3,2)),(0,F(7,2)),F(1,20)),rect(-4,4,0,4),tube((F(-3,2),F(-3,2)),(0,F(7,2)),F(1,20))]
SEEDS=[
 ('C1',C1,'12 13 123 134 125'),
 ('C5',C5,'3 12 13 23 34 123 134 234 125'),
 ('C14',C14,'1 2 12 13 23 24 15 123 124 234 125 135'),
 ('C20',C20,'1 2 12 13 23 14 24 15 123 124 234 125 135 145'),
 ('C12',C12,'1 5 12 13 14 34 123 124 125 134 345'),
 ('C13',C13,'1 2 12 13 23 14 24 15 123 124 234 135 145'),
 ('C21',C21,'1 2 4 12 23 14 24 34 15 45 123 124 234 125 145 345'),
 ('C6+1',C6,'1 3 12 24 15 124 234 125 135'),
 ('C15+2+4+5',C15,'2 4 5 12 23 34 45 15 123 234 345 145 125'),
]

def test():
 for name,P,s in SEEDS:
    seen,interior,count=sweep(P);C=code(s);M={x for x in C if not any(x!=y and x&y==x for y in C)}
    print(name,'cells',count,'extra',pp(seen-C),'missing',pp(C-seen),'facets without interior',pp(M-interior))
    assert seen==C,(name,pp(seen-C),pp(C-seen))
    assert M<=interior,(name,pp(M-interior))

# C22: x1,x2,x3,x5 are barycentric coordinates on a tetrahedron,
# fields 1,2,3,5 cut out by xi<=1/5. Field4 is the Minkowski sum
# of the segment p,q and a cube [-1/1000,1/1000]^3 in x1,x2,x3.
def c22():
    ids=(1,2,3,5);th=F(1,5)
    p=(F(1,20),F(1,4),F(11,20),F(3,20))
    q=(F(1,4),F(1,20),F(3,20),F(11,20))
    r=(F(1,1000),)*3+(F(3,1000),)
    assert sum(p)==sum(q)==1
    assert all(min(a,b)>h for a,b,h in zip(p,q,r))
    T={F(0),F(1)}
    for a,b,h in zip(p,q,r):
        for z in (th-h,th+h):
            t=(z-a)/(b-a)
            if 0<t<1:T.add(t)
    ts=sorted(T);tests=ts+[(a+b)/2 for a,b in zip(ts,ts[1:])]
    allowed=code('1 2 12 15 23')-{0};possible=set()
    for t in tests:
        m=0;o=0
        for i,a,b,h in zip(ids,p,q,r):
            x=(1-t)*a+t*b
            if x+h<=th:m|=1<<(i-1)
            elif x-h<=th:o|=1<<(i-1)
        possible|={m|u for u in subs(o)}
    assert possible==allowed
    strict=set()
    for t in (F(1,16),F(3,16),F(1,2),F(13,16),F(15,16)):
        x=[(1-t)*a+t*b for a,b in zip(p,q)]
        assert all(abs(z-th)>h for z,h in zip(x,r))
        strict.add(sum(1<<(i-1) for i,z in zip(ids,x) if z<th))
    assert strict==allowed
    base=word('1235');allproper=set(subs(base))-{base}
    # Interior witnesses for every proper label away from the tube.
    for s in allproper:
        k=s.bit_count();x=[F(1,10) if s>>(i-1)&1 else (1-F(k,10))/(4-k) for i in ids]
        assert all(z>0 and z!=th for z in x)
        assert sum(1<<(i-1) for i,z in zip(ids,x) if z<th)==s
        if s in allowed:
            assert x[0]>F(251,1000) or x[1]>F(251,1000) or abs(x[0]+x[1]-F(3,10))>F(2,1000)
    C=allproper|{s|word('4') for s in allowed}
    assert C==code('1 2 3 5 12 13 14 15 23 24 25 35 123 124 125 135 145 234 235')
    print('C22 exact interval cover',len(tests),'tests; all facets have interior')
    return C

def encode(C):return sum(1<<s for s in C)
def closure(M):return set().union(*(set(subs(s)) for s in M))
def negative_pairs(F):
    # Exactly the hypotheses of the closest-point two-arm obstruction.
    forbidden=set()
    for a,b,c,d,e in permutations(VS):
        if a|b not in F or a|c|e not in F or b|c|d not in F:continue
        if any(s in F for s in (a|b|c,a|c|d,a|d|e,b|c|e,b|d|e)):continue
        forbidden.add(tuple(sorted((a,b))))
    return forbidden

def classify():
    test();seed_data=[(name,code(s)) for name,_,s in SEEDS]+[('C22',c22())]
    seed_by_core={}
    for name,C in seed_data:
        core=closure(facets(encode(C)))
        assert all(f.bit_count()==3 for f in facets(encode(C)))
        for p in PERMS:
            pc=frozenset(p[s] for s in core);c=frozenset(p[s] for s in C)
            seed_by_core.setdefault(pc,set()).add((name,c))
    for facets_text,expected in (
        ('123 125 145 234',{'12'}),
        ('134 135 234 245 12',{'34'}),
        ('123 125 145 234 345',{'12','23','34','45','15'}),
    ):
        F=closure(set(map(word,facets_text.split())));B=mand(encode(F))
        assert {w(a|b) for a,b in negative_pairs(F) if a not in B and b not in B}==expected
    count=Counter();bad_cores=Counter();bad_label=Counter();rows=[]
    for D in complexes():
        F=faces(D);M=facets(D);B=mand(D);O=sorted(F-B)
        orb=len({perm(D,p) for p in PERMS});count['complexes']+=1;count['labeled complexes']+=orb
        total=1<<len(O);count['representative locally good']+=total;count['labeled locally good']+=orb*total
        if mics(B,M):
            count['MIC']+=1;count['representative closed']+=total;count['labeled closed']+=orb*total;continue
        count['incomplete']+=1
        core=frozenset(closure({s for s in M if s.bit_count()==3}))
        assert set(VS)<=core
        seeds=seed_by_core[core];names={name for name,c in seeds};assert len(names)==1
        name=next(iter(names));bad=negative_pairs(F)
        coremand=mand(encode(core));assert coremand<=B
        extras=M-core
        assert all(s.bit_count()==2 for s in extras)
        # Distinct layers can intersect only in a mandatory singleton or empty.
        assert all(s&t in B for s in extras for t in M if s!=t)
        # These are the precisely inclusion-minimal positive seeds, up to relabeling.
        feasible=[C-B for _,C in seeds];n_bad=0
        for j in range(total):
            C=B|{s for k,s in enumerate(O) if j>>k&1}
            obstructed=any(a not in C and b not in C for a,b in bad)
            constructible=any(S<=C for S in feasible)
            assert constructible!=obstructed,(name,pp(C),bad)
            # Closed-convexity is an increasing Boolean predicate in optional labels.
            if obstructed:n_bad+=1
        count['representative nonclosed']+=n_bad;count['labeled nonclosed']+=orb*n_bad
        count['representative closed']+=total-n_bad;count['labeled closed']+=orb*(total-n_bad)
        if n_bad:bad_cores[name]+=n_bad;bad_label[name]+=orb*n_bad
        rows.append((D,name,pp(M),len(O),orb,n_bad))
    for row in rows:print(*row,sep=' | ')
    print(dict(count));print('negative counts by core',dict(bad_cores),dict(bad_label))
    assert count['complexes']==151 and count['MIC']==130 and count['incomplete']==21
    assert count['representative locally good']==19317 and count['representative nonclosed']==992
    assert count['labeled locally good']==678608 and count['labeled nonclosed']==27264
    assert count['labeled closed']==651344
    assert bad_cores=={'C6+1':320,'C15+2+4+5':672}
    print('PASS: all five-neuron 3-sparse locally good codes classified; no monotonicity violation')
    return count

# Full (not necessarily sparse) five-neuron classification, using the
# separately proved Liu C4 criterion. All other larger-face complexes are MIC.
# Homology/collapse code from this agent's independent C4 review.
from functools import lru_cache

def rank2(cols):
    pivots={}
    for col in cols:
        while col:
            j=col.bit_length()-1
            if j in pivots:col^=pivots[j]
            else:pivots[j]=col;break
    return len(pivots)

def reduced_betti(K):
    chain={d:sorted(s for s in K if s.bit_count()==d+1) for d in range(-1,5)}
    ranks={-1:0,5:0}
    for d in range(5):
        prev={s:j for j,s in enumerate(chain[d-1])}
        cols=[sum(1<<prev[s^(1<<i)] for i in range(5) if s>>i&1) for s in chain[d]]
        ranks[d]=rank2(cols)
    return tuple(len(chain[d])-ranks[d]-ranks[d+1] for d in range(-1,5))

@lru_cache(None)
def collapses(K):
    if len(K)==2 and 0 in K:return True
    M=[s for s in K if not any(s!=t and s&t==s for t in K)]
    for s in K-{0}:
        over=[t for t in M if t&s==s]
        if len(over)==1 and (over[0]^s).bit_count()==1:
            if collapses(K-{s,over[0]}):return True
    return False

C4_MAX=tuple(map(word,('2345','123','134','145')))
C4_BASE=code('2345 123 134 145 13 14 23 34 45 3 4')
C4_OPTION=tuple(map(word,('1','2','12','24','234','5','15','25','35','235','245','345')))

def c4_negative(C):
    if any(word(w) in C for w in ('1','234','345')):return False
    p=lambda w:word(w) in C
    if p('25') and not any(p(w) for w in ('2','5','235','245')):return True
    def left(D):
        q=lambda w:word(w) in D
        return not q('2') and (
            (q('24') and q('25') and not q('235') and not q('245')) or
            (q('24') and q('235') and not q('245')) or
            (q('12') and q('24') and not q('245')) or
            (q('12') and q('25') and not q('235') and not q('245')))
    reflected={sum(1<<j for i,j in enumerate((0,4,3,2,1)) if s>>i&1) for s in C}
    return left(C) or left(reflected)

def larger():
    seen=set();q=[31-v for v in VS];base=1|sum(1<<s for s in VS)
    yield SUB[31]
    for mask in range(1,32):
        D=base
        for i,s in enumerate(q):
            if mask>>i&1:D|=SUB[s]
        T=[t for t in TS if not D>>t&1]
        for tm in range(1<<len(T)):
            E=D
            for i,t in enumerate(T):
                if tm>>i&1:E|=SUB[t]
            P=[p for p in PS if not E>>p&1]
            for pm in range(1<<len(P)):
                DD=E|sum(1<<p for i,p in enumerate(P) if pm>>i&1)
                if DD in seen:continue
                seen.update(perm(DD,p) for p in PERMS);yield DD

def general_mand(D):
    F=faces(D);B={0}
    for s in F-{0}:
        K=frozenset(t for t in F if not t&s and (t|s) in F)
        if any(reduced_betti(K)):B.add(s)
        else:assert collapses(K),(s,K)
    return B

def classify_larger():
    tally=Counter()
    for D in larger():
        F=faces(D);M=facets(D);B=general_mand(D);O=F-B
        orb=len({perm(D,p) for p in PERMS});tally['complexes']+=1;tally['labeled complexes']+=orb
        total=1<<len(O);bad=0;mic=mics(B,M)
        tally['MIC' if mic else 'incomplete']+=1
        if not mic:
            p=next(p for p in PERMS if {p[s] for s in M}==set(C4_MAX))
            assert {p[s] for s in B}==C4_BASE and {p[s] for s in O}==set(C4_OPTION)
            bad=sum(c4_negative(C4_BASE|{s for j,s in enumerate(C4_OPTION) if m>>j&1}) for m in range(1<<len(C4_OPTION)))
            assert bad==119
        print(pp(M),'MIC',mic,'O',len(O),'orbit',orb,'bad',bad)
        tally['representative locally good']+=total;tally['representative closed']+=total-bad;tally['representative nonclosed']+=bad
        tally['labeled locally good']+=orb*total;tally['labeled closed']+=orb*(total-bad);tally['labeled nonclosed']+=orb*bad
    print(dict(tally))
    assert tally['complexes']==29 and tally['labeled complexes']==682
    return tally

if __name__=='__main__':
    sparse=classify();large=classify_larger();total=sparse+large
    print('FULL FIVE-NEURON TOTALS',dict(total))
    # Dedekind-number inclusion-exclusion: all five vertices active.
    assert total['labeled complexes']==7581-5*168+10*20-10*6+5*3-2==6894
    assert total['complexes']==180 and total['MIC']==158 and total['incomplete']==22
    assert total['labeled locally good']==1112835233
    assert total['labeled nonclosed']==34404
    assert total['labeled closed']==1112800829
    print('PASS: full classification conditional only on the separately verified Liu C4 theorem')
