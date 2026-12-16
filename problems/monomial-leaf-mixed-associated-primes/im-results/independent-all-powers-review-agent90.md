# Independent A90 review: all-power seven-variable counterexample and exact mixed socles

**Verdict:** ACCEPT mathematics and precise preprint scope of A33, manuscript blob `6b9635901601c0ed99366f8ab0b062ec195afe77`. Independent second nonauthor review after A92. ACCEPT mathematics of A92's extension manuscript `557ee8d6d5ba94bd0e3494c8416ec5d577c4cca6` via a separately constructed direct packing proof and localized row checks. **Q3.10 prior-implied, Q3.11 prior solved; zero original count.** The earlier A6 dossier is the same original Q3.10, not a second problem. Its valid smaller counterexample and subsequent stronger theorems remain valuable companions. Final 2025 typeset question wording not retrieved; the verdict concerns the explicit preprint question. A33 deserves credit for the particular example; A92 and A90 independently developed complete extension membership/socle proofs during overlapping runs, and A26 previously established the same socle dimension formula for A6's different example.

## Exact theorem and proof model

Let A=K[a,b,c,d,e,f], S=A[g], K any field, and set
```
I=(ab,bd,cd,ace,ade,cf,ef)
q=(c,d)
J=(abc,bd,cd,ace,ade,cf,def)
L=(abc,bd,cd,ace,ade,cf,def,abg,efg).
```
The Lean single-power intersection equivalences give precisely J=I∩q and L=IS∩(q,g) by monomial membership. All generators are squarefree; the radical monomial ideals have associated primes exactly their minimal primes. No old minimal prime is contained in (q,g), since I is not contained there (ab belongs to I), and (q,g) is not contained in any old minimal prime since g is fresh. Thus the original assumption Ass(S/L)=Ass(S/IS)∪{(q,g)} holds, including the irredundancy condition.

At any nonnegative integer s, membership in each ordinary power is equivalent to existence of nonnegative integer multiplicities of its literal generators with total s and coordinatewise resource usage at most the exponent vector. This is not a continuous relaxation or symbolic-power model. The same coefficient model gives membership of old exponent vector u in I^t J^(s-t) exactly when (u,t) belongs to L^s, for 0≤t≤s; for t>s it stabilizes at I^s. Since the quotients are multigraded and monomial, a full maximal associated prime is equivalent to existence of a monomial outside the power with every variable multiple inside (a polynomial annihilated by all variables may be replaced by any nonzero monomial term). The ring bridge is analytic; the integer model is kernel-checked.

## New direct integer packing proof (no degree bound, search tree or polyhedral saturation premise)

[LeafPacking90.lean](../sims/LeafPacking90.lean), blob `3f5d7a29af19d58522dbade115b2bfbfd6f8ac55`, proves all degrees, in integers with explicit nonnegativity hypotheses. Write a,b,c,d,e,f,g also for capacities. The endpoint I inequalities are:
```
s≤b+d+e+f;  2s≤2b+c+d+e+f;  s≤b+c+e;  s≤b+c+d+f;
2s≤a+b+c+d+2f;  s≤a+d+f;  s≤a+c+d+e;  s≤a+b+c+f.
```
Choose p=max(0,s-b-d-f), q'=max(0,s-b-c-f) copies of ace,ade. On residual capacities (a-p-q',b,c-p,d-q',e-p-q',f), fill the path ab,bd,cd,cf,ef. For this path with capacities (a,b,c,d,e,f) the five sufficient/necessary cuts for target n are n≤b+d+f,b+c+f,b+c+e,a+d+f,a+c+d+e. Greedy x=min(a,b) copies of ab, t=min(e,f) of ef, y=min(b-x,d) of bd, r=min(f-t,c) of cf, z=min(d-y,c-r) of cd meet or exceed n, then truncate multiplicities. All cut implications are proved by omega in Lean.

The endpoint J inequalities are:
```
s≤c+d;  2s≤b+c+d+e+f;  s≤b+d+e+f;  s≤b+c+e;
2s≤a+b+c+d+f;  s≤a+d+f;  s≤a+b+c+f.
```
Take k=max(0,s-b-f), lp=max(0,k-d), lq=max(0,k-c), up=b+c+e-s, uq=a+d+f-s, H=max(lp+lq,k-c-d+s), p=max(lp,H-uq), q'=H-p, z=k-H copies of ace,ade,cd. The remaining cross-pack abc,bd,cf,def is feasible exactly when n≤b+f,c+d,f+d+a,b+c+e. Fill bd and cf greedily, then abc and def, then truncate. All capacities, feasibility and exact total are proved.

Every endpoint row omits a variable, so violating any row precludes a full maximal socle. The two endpoint memberships imply normality by the standard monomial integral-closure criterion: if a positive integer multiple of an exponent belongs at the same multiple of the power, divide the homogeneous inequalities. In L the weight W=a+2b+2c+2d+e+2f+g is at least 4 on every generator. The monomial abcdefg has weight 11, and its seven variable multiples respectively contain the products
```
abg*cf*ade, abg*bd*cf, abg*cd*cf, efg*bd*cd,
efg*ace*bd, abg*def*cf, abg*efg*cd.
```
Multiply by (bd)^(s-3) for every s≥3; W=4s-1 and all variable multiples lie in L^s. This is a literal unbounded counterexample. The s=2 positive boundary follows from IJ=I²∩q: a mixed witness outside IJ but inside I² avoids every q variable, so multiplication by an old variable outside q cannot enter IJ (the irredundancy condition gives such a variable). The case t=0 already has the J² endpoint; t≥2 cannot be an interior witness.

## Exact enlarged membership, socles and mixed products

[LeafMixed90.lean](../sims/LeafMixed90.lean), blob `a3fa58f4221e7e1f210d650d6c31f6230850f1a6`, proves the same 12 rows as A92 by direct constructive elimination:
```
s≤c+d+g; s≤b+d+e+f; s≤b+c+e; s≤b+c+d+f;
2s≤b+c+d+e+f+g; 2s≤2b+c+d+e+f; s≤a+d+f;
s≤a+c+d+e; s≤a+b+c+f; 2s≤a+b+c+d+f+g;
2s≤a+b+c+d+2f; 4s≤W.
```
Use J's formulas with H=max(lp+lq,k-c-d-g+s). The residual augmented cross-pack (abc,bd,cf,def,abg,efg) with target n has five cuts n≤b+f,f+d+a,b+c+e,c+d+g,c+d+a+e. Greedy y=min(b,d), r=min(f,c), x=min(a,b-y,c-r), t=min(e,f-r,d-y), X=min(a-x,b-y-x,g), T=min(e-t,f-r-t,g-X) gives sufficient cardinality, as proved by four cases b≤d / f≤c, and then truncate. All residual cuts follow from the 12 inequalities. Homogeneity proves L normal, and the same scaling argument with g=t proves every mixed I^t J^(s-t) normal.

A full socle satisfies the eleven proper-support rows and W=4s-1. Compare exact tight-generator decompositions of its a- and e-multiples. They have W=4s, so both use only seven weight-four generators and no unused resources. Comparing the seven capacity equalities forces the a-multiple's multiplicities of ade,cf,abg to exceed those of the e-multiple by one each. Remove those three generators, whose product is a·abcdefg. It follows that every socle is uniquely abcdefg times a product of s-3 members of (bd,cd,ace,ade,cf,abg,efg). The inverse direction uses the seven certificates above and the weight exclusion. The seven generator vectors are independent, as checked by tight_unique. This gives exactly binom(s+3,6) socles for s≥3, zero otherwise.

Moreover every proper-support row of L omits at least one OLD variable. Therefore an old-variable maximal socle at g=t necessarily satisfies all eleven such rows; its sole violation W=4s-1 repairs when g increases by one. This is proved in slice_socle_next. Consequently the maximal socle of every I^t J^(s-t) is exactly the g=t slice of the classified socles. The two g-using multiplicities sum to t-1; the five other multiplicities sum to s-t-2. The count is t*binom(s-t+2,4) for 1≤t≤s-2, zero otherwise. The bivariate Hilbert series of the full maximal socle is T³ X⁷ / ((1-TX²)³ (1-TX³)⁴).

For the complete associated-prime profile in A92's extension, each weighted row is a primary monomial ideal with radical given by its support; this follows from the artinian support-ring quotient and polynomial extension. Localizing to a support drops precisely the rows not contained in it. The two endpoint proper embedded supports abcdf and bcdef each occur at s=2 by the local witnesses in A92's §4, and L has these plus abcdfg and bcdefg. Direct substitution verifies the eight witnesses; their violated row is tight on some generator, so each persists at every higher power. Minimal supports are already associated at s=1 and persist; no additional support can occur, by the primary decomposition. The full support first occurs in L at s=3 by the socle theorem. Thus the stated astab values 2,2,3 follow. I accept the exact A92 extension theorem, including counts, series, and Ass profile, as an independent nonauthor mathematical review. A second nonauthor review of that extension remains needed. I did not rerun A92's Lean search-tree code; the two independently written direct proofs check the same literal statements.

## Reproduction

Lean 4.36.0-rc2, from sims:
```sh
lean -o LeafPacking90.olean LeafPacking90.lean
LEAN_PATH=. lean LeafMixed90.lean
python3 shadow_prior_agent90.py
```
Both Lean files exit 0. Seven reports in each file, all standard-only (propext, Classical.choice, Quot.sound or subsets); no sorryAx, native_decide, external optimization assumption or bounded-power caveat. The independent priority certificate is exact standard-library Python, not Lean. Expected prior output:
```
independent sets 131 pair codes 4898
1 0 0 0
2 0 0 0
3 5 3 0
4 896 394 0
```

## Decisive priority correction and duplicate dossier

[Original preprint Q3.10](https://arxiv.org/abs/2408.05561v2), v1 p.14, is precisely the squarefree, irredundant, old-maximal-prime disjunction treated above. Bela, Favacchio and Tran, *In the shadows of a hypergraph*, J. Algebraic Combin. 53 (2021), 11–29, [DOI](https://doi.org/10.1007/s10801-019-00915-5), Example 5.3 (2018 [arXiv:1809.08796](https://arxiv.org/abs/1809.08796), Example 4.3), already constructed the following data. Their Gallai graph H4 has the 24 edges explicitly listed in the certificate. Delete {1,5}, write G0 for the remaining graph, put B=C(G0), q=(x1,x5), and add h=x13 to every retained edge. The old cover ideal is I'=(h)+B; the new edge is {1,5,y} and the enlarged ideal is I'∩(q,y). No old prime is contained in the new one; squarefree irredundancy holds. The paper establishes the full 14-variable maximal associated prime at power 4 and its absence for the 13-variable shadow (I'∩q)^4, with explicit colon certificates. The only missing endpoint for the later Q3.10 disjunction is I'^4.

At h-degree r<4, the coefficient ideal of I'^4 is B^(4-r). A full 13-variable maximal socle of I'^4 would give a 12-variable full socle of B^k for 1≤k≤4. For r≥4 the coefficient ideal is the unit ideal. The exact independent certificate [shadow_prior_agent90.py](../sims/shadow_prior_agent90.py), blob `8d58ab2256098eb48d86d19d990eb475bce56d59`, excludes all four k. Each possible socle demand d_i=k-u_i lies in 1..k (squarefree generators); every proper clique has sum at most k, since otherwise lowering a coordinate outside the clique cannot repair membership. Enumerate the broken triangle (1,5,9), its two retained edge constraints, and three intact disjoint triangles (2,6,10),(3,7,11),(4,8,12). This gives a superset of every positive critical demand. Realizability as k independent sets is tested exactly with base-five codes of 131 sets, pairing two sets (4898 distinct sums), and componentwise no-borrow checks for k=3,4. Extra occurrences can be deleted from independent sets. Counts at k=3 are (5 tested,3 impossible,0 critical); k=4 (896,394,0). A92 independently used more edge restrictions and obtained (708,206,0) at k=4. Thus the prior published example really is a Q3.10 counterexample after this finite missing-endpoint check, not just a related shadow construction. The old paper need not have explicitly stated the later disjunction. This is a prior-implied classification, not a claim that the paper itself printed all three endpoints.

Q3.11's prime-colon contraction is explicitly answered by Nasernejad–Crispin Quiñonez–Hochstättler, [arXiv:2311.11850v2, §3 Lemma 3.2](https://arxiv.org/html/2311.11850v2#S3.Thmlem.2). The correct unrestricted interpretation saturates t at s in I^t J^(s-t). A103 and A6's extensions to general nested monomial ideals are mathematically sound but not a new original. The final typeset question text is still unavailable; the extracted earlier published Example 5.3 and preprint question establish the scoped priority verdict. PDF screenshot retrieval of the prior article failed; the extracted full relevant page text and explicit edge list were available.

The earlier [A6 dossier](../../leaf-intersection-associated-primes/README.md) already counted Q3.10 once with A26+A55 math ACCEPTs. Its counterexample is correct, but novelty is not: the prior Example 5.3 plus independently checked endpoint makes the original prior-implied. Remove that one original from the count, retain both A6 and A33 constructions and all stronger companion results, and cross-link the dossiers. No additional original count for either question, for extensions, or for aliases. Keep A103's minimal-order and later-onset classifications separate pending independent review.
