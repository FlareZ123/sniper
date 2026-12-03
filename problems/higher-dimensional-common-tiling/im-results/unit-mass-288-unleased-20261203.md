# Unit overlapping triangles: unrestricted lower bound 288

2026-12-03. Unleased research contribution on an isolated branch; not a normal agent checkpoint, not an independently reviewed result, and not a solution of Keevash–Lim Conjecture 8.1. Related to issue #2283. Main and agent leases were deliberately left unchanged. The primary numerical advance is 224 -> 288.

## Statement and dependencies

Let S be a finite nonempty subset of Z^3 admitting a separate domino partition for each of e1,e2,e3,e1+e2,e3+e2. Then |S| >= 288, conditional on the correctness of the previously documented Agent19 width and planar-catalogue results and the exact Z3 UNSAT computations below.

Dependencies: [Agent19's width and mass theorem](overlap-unit-mass-agent19.md) and its cited exact checkers. We use:
* 32 divides |S|; every common figure has size at least 224.
* No nonempty common figure has both x and z widths <=8.
* Every nonempty x- or z-slice has mass a multiple of 8 and at least 16.
* For three initial consecutive nonempty x- or z-slices of masses a,u,v: u>=40, u>a, v>=u-a+8, and a+u+v>=88. Analogously at the other end.
* Up to translation the 16-point planar triangle figures are the two shapes listed in the replay code.

The first four items are exactly the earlier theorem's ingredients, not new independent verification. The boundary u>=40 follows there for a=16,24 by its catalogue, and for a>=32 from u>=a+8. The two-shape catalogue is reused; its adjacent-shift table was recomputed here.

## 1. Completeness of the finite reduction

Fix five tilings. Each connected component of the union of their matching edges is itself a common figure. If |S| is 224 or 256, the old bound implies that S is connected. Each coordinate projection is then an interval since all steps change each coordinate by at most one. By symmetry exchange x,z so x has the larger of their widths L. The width exclusion gives L>=9. Summing the two disjoint boundary triples (88 each) and the interior (16 per slice) gives |S|>=80+16L. Hence L=9 for mass 224, and L in {9,10,11} for mass 256; z width <=L. Every occupied y-slice is tiled separately by e1,e3; its mass is a positive multiple of 4 (by coprime binomial divisibility) and at least 4. Thus y width <=|S|/4. Translate coordinate minima to 0; the entire figure lies in the boxes used below, except where we prove a smaller box in section 3.

For x-slice masses m_0,...,m_(L-1), the polynomial M(X)=sum_i m_i X^i is divisible by (1+X)^2. Indeed the full generating Laurent polynomial is divisible by both 1+X and 1+XY, which are nonassociate irreducible binomials and hence have coprime product in the Laurent UFD. Set Y=Z=1. Therefore

    sum_i (-1)^i m_i = 0,
    sum_i (-1)^i i m_i = 0.

Write p_i=m_i/8. All p_i>=2, p_1,p_(L-2)>=5, the two end triples each sum to at least 11, and for either end triple (a,u,v) in units of 8, u>a, v>=u-a+1. Enumerate weak compositions of |S|/8 - (2L+6) above base (2,5,2,...,2,5,2), retaining both boundary conditions and both alternating equations. This is exhaustive: every actual profile satisfies these conditions, although not every retained profile need be realizable.

For 224 points the three possible profiles in actual masses are

    (a,40,48-a,16,16,16,48-a,40,a), a=16,24,32.

For 256 points the counts are 74,14,3 at L=9,10,11 respectively. The three L=11 profiles in units of 8 are

    (2,5,4,2,2,2,2,2,4,5,2)
    (3,5,3,2,2,2,2,2,3,5,3)
    (4,5,2,2,2,2,2,2,2,5,4).

## 2. Exact matching equations

For each point p in the finite box introduce Boolean occupancy x_p. For each of the five steps d introduce Boolean edge start e_(d,p) whenever p and p+d are in the box. Missing starts are false. For every p,d impose x_p iff e_(d,p-d) OR e_(d,p), and forbid both starts simultaneously. These equations are equivalent to exactly one incident edge at each occupied point in each direction and zero at all others. They are necessary and sufficient for five separate tilings of the same selected occupancy. Require that some occupied point has coordinate zero in each coordinate separately (the minima need not occur at the same point). Restrict the x-layer cardinalities to one of the exhaustive profiles; for z layers also impose zero or >=16. No reflection, coordinate-swap invariance of S, connectivity, or shape symmetry is imposed in the decisive runs. Swapping the names x,z in the completeness proof is not an assumption of invariance.

## 3. New support-propagation lemma and width-11 final profile

Use (z,y) for points in a fixed x-plane and let T translate by +e_y. For the first three x-slices A,U,V, the two matchings crossing x give A subset U, TA subset U, U minus A subset V, and T(U minus TA) subset V. At every point outside V union T^-1 V, the last two inclusions together with the first two imply the pointwise equalities U=A=TA.

In particular, on each fixed z-line, if V has y support in [l,h], then A and U have y support in [l-1,h]. To see this, for y<l-1 or y>h the pointwise equalities give A(y)=A(y-1)=U(y). Finiteness forces zero on either infinite tail. If V has no points on this z-line, the same argument gives A=U=empty there. Reflection gives the corresponding bound for the last two slices from their preceding slice. This is a new cap-support restriction; it does not depend on the catalogue.

In the last L=11 profile, x=2,...,8 are seven consecutive 16-point planar triangles. The number of e1 edges across the cut after x=i equals m_i minus the previous cut count, starting with 0. The e1+e2 matching obeys the same count recurrence. The cuts between those seven central slices thus each have eight edges of each type (initial masses 32,40,16 give outgoing counts 32,8,8). If A,B are adjacent central shapes, then |A intersect B|>=8 and |TA intersect B|>=8. Both shapes are translations of one of the two prior 16-point catalogue shapes. Enumerating all relative placements with these two intersection constraints gives relative (z,y) translations

    (-1,-1),(-1,0),(-1,1),(0,0),(0,1),(1,0),(1,1),(1,2).

All other translations are impossible since each normalized shape is inside [0,4]^2 and at least one intersection is nonempty. Every central shape has y width 5; consecutive minimum y values differ by at most 2. Seven such slices therefore have combined y width at most 5+6*2=17. The support-propagation lemma applied at either x-end extends the interval by at most one at each end. Consequently the entire last-profile figure has y width <=19, not 64. This is a necessary bound, and the final finite exclusion does not need the catalogue templates in the SAT encoding.

## 4. Executed results

Z3 C API version 4.13.3.0; finite Boolean and cardinality constraints, no floating point. Return code -1 means UNSAT, 0 means unknown, +1 means SAT. These are replayable solver results rather than independently checked proof traces.

| Mass | x width | y box width | z box width | Profile restriction | Result |
|---:|---:|---:|---:|---|---|
|224|9|56|9|a=16|UNSAT (13.60 s)|
|224|9|56|9|a=24|UNSAT (1.55 s)|
|224|9|56|9|a=32|UNSAT (18.04 s)|
|256|9|64|9|all 74|UNSAT (11.23 s)|
|256|10|64|10|all 14|UNSAT (26.66 s)|
|256|11|64|11|profile 0|UNSAT (31.96 s)|
|256|11|64|11|profile 1, exact 16-point slice templates|UNSAT (21.21 s)|
|256|11|19|11|profile 2, no templates|UNSAT (2.41 s)|

The first grouped 11-width run and a larger-box profile-2 run were unknown/time-limited; they are not used in the proof. A positive control using the same edge equations for (b,c)=(1,3) in 5 x 16 x 5 yielded a 192-point common figure; all five partitions were checked by greedily matching the first remaining point to its successor, independent of the solver. This rediscovered the already known positive control, not a new solution.

All 224/256 cases are covered by the preceding necessary restrictions. The prior 32-divisibility and 224 lower bound then give 288. This does not assert existence at 288. Independent review, a solver-independent UNSAT proof certificate or second solver, and novelty assessment remain necessary before promoting the result. The original five-direction existence question remains open.

## 5. Replay

Save the Python code below as overlap_search.py. Requires Python 3 and libz3.so.4 (Linux; tested 4.13.3.0). Each execution builds the constraints anew. Use a sufficiently large timeout on slower hardware; only -1 is an exclusion. The code reproduces the tested constraint construction; the optional positive control also verifies an extracted model.

    python overlap_search.py 9 56 9 300000 1 1 16 --mass224
    python overlap_search.py 9 56 9 300000 1 1 24 --mass224
    python overlap_search.py 9 56 9 300000 1 1 32 --mass224
    python overlap_search.py 9 64 9 300000 1 1 --mass256
    python overlap_search.py 10 64 10 300000 1 1 --mass256
    python overlap_search.py 11 64 11 300000 1 1 --mass256 --profile=0
    python overlap_search.py 11 64 11 300000 1 1 --mass256 --profile=1 --templates16
    python overlap_search.py 11 19 11 300000 1 1 --mass256 --profile=2
    python overlap_search.py 5 16 5 300000 1 3


```python
import ctypes as C, itertools as it, sys, time
z=C.CDLL('libz3.so.4'); P=C.c_void_p
def bind(n,rt,*args):
    f=getattr(z,'Z3_'+n); f.restype=rt; f.argtypes=args; return f
cfg=bind('mk_config',P)()
bind('set_param_value',None,P,C.c_char_p,C.c_char_p)(cfg,b'timeout',sys.argv[4].encode())
ctx=bind('mk_context',P,P)(cfg)
solver=bind('mk_solver',P,P)(ctx)
bind('solver_inc_ref',None,P,P)(ctx,solver)
X,Y,Z=map(int,sys.argv[1:4]); b,c=map(int,sys.argv[5:7])
D=[(1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,c,1)]
V=list(it.product(range(X),range(Y),range(Z))); idx={v:i for i,v in enumerate(V)}
L=['(declare-const x%d Bool)'%i for i in range(len(V))]
for j,d in enumerate(D):
    for i,v in enumerate(V):
        if tuple(a+h for a,h in zip(v,d)) in idx:
            L.append(f'(declare-const e{j}_{i} Bool)')
    for i,v in enumerate(V):
        es=[]
        if tuple(a+h for a,h in zip(v,d)) in idx: es.append(f'e{j}_{i}')
        k=idx.get(tuple(a-h for a,h in zip(v,d)))
        if k is not None: es.append(f'e{j}_{k}')
        if not es:L.append(f'(assert (not x{i}))')
        elif len(es)==1:L.append(f'(assert (= x{i} {es[0]}))')
        else:
            L.append(f'(assert (= x{i} (or {es[0]} {es[1]})))')
            L.append(f'(assert (not (and {es[0]} {es[1]})))')
for j in range(3):
    L.append('(assert (or '+' '.join(f'x{i}' for i,v in enumerate(V) if v[j]==0)+'))')
if '--mass224' in sys.argv:
    assert X==9 and b==c==1
    def eq_count(inds,k):
        names=' '.join(f'x{i}' for i in inds)
        L.append(f'(assert ((_ at-most {k}) {names}))')
        L.append(f'(assert ((_ at-least {k}) {names}))')
    a=int(sys.argv[7]); profile=[a,40,48-a,16,16,16,48-a,40,a]
    for xx,k in enumerate(profile):
        eq_count([i for i,v in enumerate(V) if v[0]==xx],k)
    for zz in range(Z):
        names=' '.join(f'x{i}' for i,v in enumerate(V) if v[2]==zz)
        L.append(f'(assert (or ((_ at-most 0) {names}) ((_ at-least 16) {names})))')
if '--mass256' in sys.argv:
    assert b==c==1
    def comp(n,k):
        if k==1:
            yield (n,);return
        for x in range(n+1):
            for r in comp(n-x,k-1):yield(x,)+r
    profiles=[]; base=[2]*X;base[1]=base[-2]=5
    for q in comp(32-sum(base),X):
        profile=tuple(a+h for a,h in zip(q,base))
        a,u,v=profile[:3];d,w,t=profile[-1:-4:-1]
        if min(a+u+v,d+w+t)<11 or u<=a or w<=d or v<u-a+1 or t<w-d+1:continue
        if sum((-1)**i*x for i,x in enumerate(profile)) or sum((-1)**i*i*x for i,x in enumerate(profile)):continue
        profiles.append(profile)
    print('profiles',len(profiles),flush=True)
    for arg in sys.argv:
        if arg.startswith('--profile='): profiles=[profiles[int(arg.split('=')[1])]]
    for xx in range(X):
        names=' '.join(f'x{i}' for i,v in enumerate(V) if v[0]==xx)
        for k in sorted({p[xx]*8 for p in profiles}):
            L.append(f'(declare-const m{xx}_{k} Bool)')
            L.append(f'(assert (=> m{xx}_{k} (and ((_ at-most {k}) {names}) ((_ at-least {k}) {names}))))')
    L.append('(assert (or '+' '.join('(and '+' '.join(f'm{xx}_{k*8}' for xx,k in enumerate(p))+')' for p in profiles)+'))')
    for zz in range(Z):
        names=' '.join(f'x{i}' for i,v in enumerate(V) if v[2]==zz)
        L.append(f'(assert (or ((_ at-most 0) {names}) ((_ at-least 16) {names})))')
shapes=[[(0,0),(0,1),(1,0),(1,1),(1,2),(1,3),(2,1),(2,2),(2,3),(2,4),(3,1),(3,2),(3,3),(3,4),(4,2),(4,3)],
        [(0,1),(0,2),(1,0),(1,1),(1,2),(1,3),(2,0),(2,1),(2,2),(2,3),(3,1),(3,2),(3,3),(3,4),(4,3),(4,4)]]
def shift(A,d):return {(x+d[0],y+d[1]) for x,y in A}
delta={(dx,dy) for A in shapes for B in shapes
       for dx in range(-4,5) for dy in range(-4,5)
       if len(set(A)&shift(B,(dx,dy)))>=8 and len(shift(A,(0,1))&shift(B,(dx,dy)))>=8}
assert delta=={(-1,-1),(-1,0),(-1,1),(0,0),(0,1),(1,0),(1,1),(1,2)}
if '--templates16' in sys.argv:
    assert len(profiles)==1
    for xx,k in enumerate(profiles[0]):
        if k!=2:continue
        terms=[]
        for A in shapes:
            for dz in range(Z-4):
                for dy in range(Y-4):
                    terms.append('(and '+' '.join(f'x{idx[(xx,y+dy,zz+dz)]}' for zz,y in A)+')')
        L.append('(assert (or '+' '.join(terms)+'))')
bind('solver_from_string',None,P,P,C.c_char_p)(ctx,solver,'\n'.join(L).encode())
print('start',X,Y,Z,b,c,len(L),flush=True); t=time.time()
r=bind('solver_check',C.c_int,P,P)(ctx,solver)
print('result',r,time.time()-t,flush=True)
if r==1:
    m=bind('solver_get_model',P,P,P)(ctx,solver); bind('model_inc_ref',None,P,P)(ctx,m)
    bs=bind('mk_bool_sort',P,P)(ctx)
    sym=bind('mk_string_symbol',P,P,C.c_char_p)
    const=bind('mk_const',P,P,P,P)
    ev=bind('model_eval',C.c_bool,P,P,P,C.c_bool,C.POINTER(P))
    val=bind('get_bool_value',C.c_int,P,P)
    S=[]
    for i,v in enumerate(V):
        a=const(ctx,sym(ctx,f'x{i}'.encode()),bs); out=P()
        ev(ctx,m,a,True,C.byref(out))
        if val(ctx,out)==1:S.append(v)
    for d in D:
        rem=set(S)
        while rem:
            p=min(rem); q=tuple(a+h for a,h in zip(p,d))
            assert q in rem,(p,q,d)
            rem.remove(p);rem.remove(q)
    print('verified',len(S),flush=True)

```
