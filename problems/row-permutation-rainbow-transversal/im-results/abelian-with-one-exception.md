# Row-permutation rainbow transversals: abelian actions with one exceptional row

**Status:** proved restricted-family theorem using two classical results; general problem remains open in this work. Independent review, formal verification and broader priority search pending. Unleased research handoff, 2026-12-02; not an agent checkpoint or a claim of a complete original-problem solution.

## Problem and provenance

Dominic van der Zypen, MathOverflow question 518350, https://mathoverflow.net/questions/518350/ (accessed 2026-12-02), asks whether every array with N-1 rows, N columns, and each row a permutation of the N symbols admits a transversal using every row. Equivalently, N-1 indexed perfect matchings of K_{N,N}, repetitions permitted, should admit a rainbow matching of size N-1. This is a restricted case of the older Aharoni–Berger conjecture for k matchings of size k+1 in an arbitrary bipartite graph. See e.g. A. Pokrovskiy, *Rainbow matchings and rainbow connectedness*, Electron. J. Combin. 24(1) (2017), P1.13, https://arxiv.org/abs/1504.05373. Thus the recent question must not be treated as a wholly new original conjecture. The present argument does not resolve its unrestricted form. A literal search of the current portfolio found no corresponding row under the MO ID, Aharoni–Berger, rainbow matching, or Latin transversal terms. A limited web search did not identify this particular exceptional-row theorem; this does not establish priority.

## Theorem

Let X and Y be sets of cardinality N>=2, and let f_1,...,f_{N-1}: X -> Y be bijections. Suppose that, after one common identification of Y with X and after excluding at most one row, all the remaining permutations commute pairwise. Then there are distinct x_i in X such that all f_i(x_i) are distinct.

The conclusion includes an arbitrary exceptional permutation and commuting permutations with multiple orbits, not just regular abelian group tables. One may equivalently require that, after deleting at most one row, all remaining relative permutations f_j^{-1}f_i (with a fixed remaining reference row j) commute. The identification is immaterial to the existence of a transversal.

## Classical inputs

H (Hall): For a finite abelian group G of order s and an indexed sequence d_1,...,d_s of elements of G with sum zero, there are distinct x_i such that the x_i+d_i are distinct. Necessity follows by summing both permutations. M. Hall Jr., *A combinatorial problem on abelian groups*, Proc. Amer. Math. Soc. 3 (1952), 584–587, DOI 10.1090/S0002-9939-1952-0050579-7. This theorem concerns repeated differences as well as distinct differences.

E (order-length Erdős–Ginzburg–Ziv): Among 2s-1 elements of an abelian group of order s, there is an indexed subsequence of length s with zero sum. This is the order-length version, not the generally smaller exponent-length version. Reference: https://encyclopediaofmath.org/wiki/Erdos-Ginzburg-Ziv_theorem. It also follows from the cyclic EGZ theorem by induction: choose a nontrivial proper subgroup H of size h and quotient of size q=s/h. Repeatedly remove 2h-1 disjoint q-term subsequences whose quotient sums vanish. Before the final removal, at least (2hq-1)-(2h-2)q=2q-1 terms remain. Their sums in H form a sequence of length 2h-1, from which the induction hypothesis selects h with zero sum. Their union has hq=s terms. The trivial and cyclic groups are the base cases.

## Local consequences

Represent the ordinary rows on each orbit of their generated abelian permutation group by translations on a finite abelian group G. To justify this: if A is the generated subgroup, x is an orbit representative, and A_x its stabilizer, then A/A_x acts regularly on that orbit by commutativity. Different orbits may have different groups and the row translations may be correlated across orbits; none of our selections require independence.

For an orbit of size s, the following statements hold.

1. Any s ordinary rows with sum of their translations zero can fill that orbit, by H.
2. Any s-1 ordinary rows can be assigned distinct inputs and outputs within that orbit. Pad with one dummy translation minus the sum of the others, apply H, delete the dummy. Moreover, the unique unused input OR the unique unused output can be prescribed arbitrarily: translate every assigned input and output simultaneously by a common group element. No claim is made that both holes can be prescribed independently.
3. For s>=2, any s-2 ordinary rows and one arbitrary permutation row preserving the orbit can use s-1 entries. Choose any edge (u,v) of the exceptional row on this orbit, put d=v-u, and pad the ordinary shifts with d and a further shift minus their total. Apply H to the s translations. Translate all its edges together so that the labeled edge of shift d starts at u, hence ends at v. Replace that edge by the chosen exceptional row entry, and delete the other dummy edge.
4. For s-1 ordinary rows and a chosen exceptional edge (u,v), if the ordinary shifts plus v-u sum to zero, all s entries can fill the orbit. Apply H and translate together as in (3), with no deleted edge. This includes s=1.

## Proof of theorem

There are exactly N-2 ordinary rows and one exceptional row e; if all commute, declare any one exceptional. Work after the common identification of input and output sets. Let L be the largest ordinary orbit size.

**Case I: some largest orbit A has an outgoing exceptional edge (u,v) to a different orbit B.** Reserve A and B. Fill each other orbit C, of size c, one at a time with c currently unused ordinary rows. At that step the number of unused ordinary rows is at least c+|A|+|B|-2 >= 2c-1, because |A|=L>=c and |B|>=1. Thus E supplies c indexed rows with zero sum on C, and local consequence (1) fills C. There remain |A|+|B|-2 ordinary rows. Assign any |A|-1 of them within A with unused input u, and the remaining |B|-1 within B with unused output v, using (2). Include e(u)=v. The inputs and outputs are all distinct, including the crossing edge. All N-1 rows are represented.

**Case II: no largest orbit has an outgoing exceptional edge, and the largest orbit A is unique.** The exceptional permutation preserves A: its injective image is contained in A and has the same size. Here L>=2, since N>=2. Reserve A. Fill every other orbit C by E and (1); when processing it there are at least c+L-2>=2c-1 ordinary rows, because c<=L-1. Exactly L-2 ordinary rows remain, plus e. Apply local consequence (3) on A.

**Case III: no largest orbit has an outgoing exceptional edge, and there are at least two largest orbits A,B of equal size L.** Both are invariant under e. Reserve two such orbits. Fill every other orbit C by E and (1); the available ordinary row count is at least c+2L-2>=2c-1, since c<=L and L>=1. There are now 2L-2 ordinary rows and e. On A choose any exceptional edge (u,v). Regard its displacement d=v-u as one additional *indexed* shift, distinct in its row label even if equal as a group element to an ordinary shift. Apply E to these 2L-1 shifts to select L with zero sum.

- If the selected labels include e, use (4) to fill A with L-1 ordinary rows and the exceptional row. The remaining L-1 ordinary rows fit B by (2).
- If the selected labels do not include e, fill A by (1). The remaining L-2 ordinary rows and e fit B by (3). This alternative requires L>=2 automatically, because otherwise there are no ordinary rows left to select.

In all cases, disjoint orbits and the expressly reserved endpoints guarantee a global transversal of size N-1. The proof covers N=2; N=1 is vacuous. QED.

## Consequences and limits

- A counterexample to the original row-permutation question must fail the abelian-after-one-deletion criterion for every common identification. In particular, if N-1>=2 and all but one row take at most two distinct permutation values, normalize one of these to the identity; the ordinary family then consists of identity and powers of one permutation. No such instance is a counterexample.
- The proof is constructive given algorithms for H and E. It uses no numerical assumptions, asymptotics, or unproved structural lemmas.
- Treating all ordinary rows as elements of a single regular group would miss intransitive cases. Merely applying EGZ to the penultimate tied orbit also fails: there may be only 2L-2 ordinary rows. Case III's indexed exceptional shift is essential to repair that deficit.
- This is not a solution to the unrestricted Aharoni–Berger conjecture or the unrestricted MO question. The next mathematical target is the case of two arbitrary exceptional rows, where two crossing edges may interact with orbit capacities and the Hall translation need not align two independently chosen exceptional edges.

## Exact diagnostic

A deterministic local Python diagnostic generated 3,000 block-translation families with N=2,...,12, orbit sizes at most six, cyclic factors and optional C2 x C2 factors. Each ordinary row was independently translated on each block; the exceptional row was either a random global permutation or random permutations within the blocks. The allocation algorithm follows the cases above; it finds zero sums by combinations of indexed shifts and verifies each local assignment by exact backtracking. It checks every input/output distinctness and original row entry. Seed 20261202. Counts: crossing 1510; unique largest 1250; tied largest with exceptional shift selected 153; tied largest with exceptional shift not selected 87. All passed. This is supporting diagnostic evidence, not the proof and not an exhaustive test of all commuting families. The following replay is the actual algorithm used (standard library only).

```python
import itertools as it, random, collections

def full_or_partial(rows, columns, symbols=None):
    if symbols is None: symbols=columns
    cols=tuple(columns); syms=set(symbols)
    def dfs(i, cm, used):
        if i==len(rows): return []
        for x in cm:
            y=rows[i][x]
            if y in syms and y not in used:
                ans=dfs(i+1,tuple(z for z in cm if z!=x),used|{y})
                if ans is not None: return [(x,y)]+ans
        return None
    return dfs(0,cols,set())

def run_construct(blocks, rows, special):
    N=sum(len(v) for v,_ in blocks)
    assert len(rows)==N-2
    R=list(range(N-2)); chosen={}
    groups={}
    for B,mods in blocks:
        groups[tuple(B)]=list(it.product(*(range(m) for m in mods)))
    def get_zero(B, candidates, k):
        coords=groups[tuple(B)]; idx={x:i for i,x in enumerate(B)}
        mods=next(m for b,m in blocks if b==B)
        shifts={i:coords[idx[(special if i==-1 else rows[i])[B[0]]]] for i in candidates}
        for S in it.combinations(candidates,k):
            if all(sum(shifts[i][j] for i in S)%m==0 for j,m in enumerate(mods)): return list(S)
        raise AssertionError("no zero sum")
    def allocate(B,S, cols=None, symbols=None):
        mats=[special if i==-1 else rows[i] for i in S]
        ans=full_or_partial(mats,B if cols is None else cols,B if symbols is None else symbols)
        assert ans is not None,(B,S)
        chosen.update(zip(S,ans))
        for i in S:
            if i!=-1:R.remove(i)
    largest=max(len(b) for b,_ in blocks)
    big=[b for b,_ in blocks if len(b)==largest]
    cross=next(((B,x,special[x]) for B in big for x in B if special[x] not in B),None)
    if cross:
        A,x,y=cross; B=next(b for b,_ in blocks if y in b)
        for C,_ in blocks:
            if C!=A and C!=B: allocate(C,get_zero(C,R,len(C)))
        allocate(A,R[:len(A)-1],[z for z in A if z!=x])
        allocate(B,R[:],[*B],[z for z in B if z!=y])
        chosen[-1]=(x,y)
        case="cross"
    elif len(big)==1:
        B=big[0]
        for C,_ in blocks:
            if C!=B: allocate(C,get_zero(C,R,len(C)))
        allocate(B,R+[-1])
        case="unique"
    else:
        A,B=big[:2]
        for C,_ in blocks:
            if C!=A and C!=B: allocate(C,get_zero(C,R,len(C)))
        S=get_zero(A,R+[-1],len(A))
        allocate(A,S)
        allocate(B,R+([] if -1 in S else [-1]))
        case="tie_with_exception" if -1 in S else "tie_without_exception"
    assert not R and set(chosen)==set(range(-1,N-2))
    assert len({x for x,y in chosen.values()})==N-1
    assert len({y for x,y in chosen.values()})==N-1
    assert all((special if i==-1 else rows[i])[x]==y for i,(x,y) in chosen.items())
    return case

def random_case(rng):
    N=rng.randint(2,12); left=N; blocks=[]
    while left:
        k=rng.randint(1,min(6,left))
        mods=(2,2) if k==4 and rng.randrange(2) else (k,)
        blocks.append((list(range(N-left,N-left+k)),mods)); left-=k
    rows=[]
    for _ in range(N-2):
        p=[None]*N
        for B,mods in blocks:
            coords=list(it.product(*(range(m) for m in mods)))
            indices={c:i for i,c in enumerate(coords)}
            t=rng.choice(coords)
            for x,c in zip(B,coords):
                d=tuple((a+b)%m for a,b,m in zip(c,t,mods))
                p[x]=B[indices[d]]
        rows.append(p)
    special=list(range(N))
    if rng.randrange(3)==0:
        for B,_ in blocks:
            vals=B[:];rng.shuffle(vals)
            for x,y in zip(B,vals):special[x]=y
    else:rng.shuffle(special)
    return blocks,rows,special

rng=random.Random(20261202)
counts=collections.Counter(run_construct(*random_case(rng)) for _ in range(3000))
print(counts)
```
