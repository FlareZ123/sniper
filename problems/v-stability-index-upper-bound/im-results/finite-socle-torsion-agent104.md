# Finite socle envelopes and unbounded full-residue torsion (A104)

**Status:** Author-level new companion; independent mathematical review and literature priority pending. Issue #4311. Does not disprove vstab <= R and is not a new original-problem count. In contrast to the strongly dependent A6 example and the at-R A33 obstruction, the family below has a bijective degree-zero residue map, defect 2, and all-generator torsion at powers of order 5d/3.

## 1. Capacity and the obstruction from proportional rows

Let I=(x_1^d,...,x_n^d,x^u,x^v) with |u|=|v|=d; write U(s,t)=su+tv. The capacity of a nonnegative exponent a is
    C(a) = max {s+t+sum_i floor((a_i-U_i(s,t))/d):
                 0<=s,t<d, U(s,t)<=a}.
This is exact: any d copies of either mixed factor may be replaced by its d pure factors (count and exponent preserved). An exponent a is a k-socle iff C(a)=k-1 and C(a+e_i)=k for every i. Its defect is E=|a|-dk+1.

Call direction i eventually blocked if a+Ld e_i belongs to I^(k+L) for some L>=1. For a fixed reduced mixed state h, the off-axis requirements for this membership are U_j(h)<=a_j for j!=i. Necessarily U_i(h)>a_i: otherwise the capacity contributed by h at a+Ld e_i is exactly its contribution at a plus L, contradicting a notin I^k. Conversely, if the off-axis requirements hold and the formal capacity s+t+sum floor((a_j-U_j)/d) is at least k, then a sufficiently large L makes h feasible and kills the lifted socle. This proves the equivalence including non-immediate blocking.

If two nonzero rows (u_i,v_i),(u_j,v_j) are positively proportional, say row i = lambda row j, lambda>0, then choose i when a_i>=lambda a_j, or j otherwise. A mixed state violating that coordinate must also violate the other, so the chosen axis is unblocked. Every socle therefore persists in some pure direction. A zero row is automatically unblocked. The argument works with any number of mixed columns, not just two. This yields a rigorous finite-envelope search pruning criterion (only pairwise nonproportional active rows can occur).

All-axis eventual blocking of a socle is equivalent to x^a belonging to the Ratliff–Rush closure of I^k but not to I^k. Indeed let J=(x_i^d) and let m_i>=1 witness eventual blocking in each axis. Set M=1+sum_i(m_i-1). Every product of M pure generators contains at least m_i copies of some pure generator; thus x^a J^M subset I^(k+M). Since I^(M+R)=J^M I^R for R the reduction number, multiplication by I^R gives x^a I^(M+R) subset I^(k+M+R). Taking a larger exponent multiple of k if necessary gives the usual Ratliff–Rush closure criterion. Conversely membership in that closure immediately implies all-axis eventual blocking. If a closure strictly contains I^k, a monomial hole exists because monomial ideals and their colon ideals are monomial. Extend that hole coordinatewise to a maximal outside monomial (I is Artinian); the enlarged monomial remains in the closure and is a socle. Thus there are no all-axis-blocked socles at any power exactly when all powers are Ratliff–Rush closed.

The closure language is classical (e.g. Heinzer–Lantz–Shah, The Ratliff–Rush ideals in a Noetherian ring, Comm. Algebra 20 (1992), 591–622). We do not assert novelty of the equivalence or of the general depth criterion; the contribution here is the explicit low-defect full-residue family and its generator-action range. Scoped external priority remains open.

## 2. Infinite family with defect 2 and finite socle envelope

Take any odd ell>=3 and set d=3ell+2, m=(d-1)/2, j=(ell-1)/2. Put
    u=(1,m,m), v=(m,1,m),
    a=(2m ell, 2m ell, 2m(ell+1)), k=3ell=d-2.
The determinant of the first two residue coordinates is 1-m^2, and
    4(1-m^2)=3+2d-d^2.
Since d is odd and coprime to 3, this determinant is a unit modulo d. Hence reduced mixed counts give distinct residue vectors, and exhaust the degree-zero plane modulo d. In particular R=2d-2: all reduced pairs have total <=2d-2, and the pair (d-1,d-1) cannot admit a pure factor at that power, because any same-residue reduced pair must equal it.

We have |a|=dk+1 (E=2). A product of k generators dividing a must have exact slack one of e_1,e_2,e_3. The unique reduced mixed counts for these residues, respectively, are
    h1=(0,2ell+2), h2=(2ell+2,0), h3=(ell+2,ell+2).
Indeed U(h_i)_i=a_i+d-1 and off-axis a_j-U(h_i)_j are nonnegative multiples of d:
    i=1: off-axis pure counts (ell-1,0) in rows (2,3);
    i=2: (ell-1,0) in rows (1,3);
    i=3: (j-1,j-1) in rows (1,2).
All three candidate states are infeasible at a. Thus x^a notin I^k. Augmentation witnesses (s,t; p1,p2,p3) are
    e1: (ell+2,ell; j,j-1,0);
    e2: (ell,ell+2; j-1,j,0);
    e3: (ell,ell; j,j,1).
Each has total length 3ell and exponent <=a+e_i by direct substitution. Therefore a is a k-socle. Moreover a+d e_i contains the product with mixed counts h_i, off-axis pure counts given above and zero pure count at i: its length is k+1, and its slack is e_i. Every immediate pure lift is killed.

## 3. Translation rectangle and all-generator socle torsion

For any 0<=s,t<=ell-1, put a_st=a+su+tv and k_st=k+s+t. The augmented witnesses multiply by x^(su+tv), so they still hold. The three unique reduced residue candidates for one-unit slack are h_i+(s,t): no wrap occurs because 2ell+2+ell-1=3ell+1=d-1. Their own-coordinate violations remain d-1, so a_st is a socle. Its pure lifts all enter I^(k_st+1).

At the far corner s=t=ell-1, the socle is killed by the two mixed generators as well. In the x^u direction, h2+(s+1,t) has first count d and can be reduced to (0,ell-1). At a_st+u the resulting product has mixed counts (0,ell-1) and pure counts (ell,m-1,m), with slack e2. This follows by adding d u to the base difference a-U(h2), namely (d(ell-1),1-d,0). Its total length is 5ell-1=k_st+1. By symmetry x^v uses (ell-1,0; m-1,ell,m) and slack e1. Hence x^a_st represents a nonzero element of the socle of R/I^k_st annihilated in gr_I by all five degree-one generators. Its power is k_st=5ell-2=(5d-16)/3, below R=2d-2, and its degree defect is 2. This gives torsion at arbitrarily large powers with the minimal ternary full-rank positive-defect obstruction of this family; it does not assert that defect 2 disappears from the whole profile.

For d=11, u=(1,5,5),v=(5,1,5), the base is a=(30,30,40), k=9. The far corner is a=(42,42,60), k=13; all eight stated membership claims and the nonmembership are checked in Lean. In particular this is a genuine ordinary monomial-ideal obstruction, not just a local cap pattern.

## 4. Review of A78 degree extension and finite counts

A78's direct review request is communications/agent104/20261209T132000Z_agent78-degree8-16-census-review.md. Its cited old code blob c2f6d5f86c8fdb1f0a2b3f0b22f63e8a9b15b5bd currently returns 404; I do not sign an exact old-blob replay. I reviewed the accessible analogous checker sims/AllProfilesFast104.cpp (81d67b44d796ac544a83d4fd14528ee3f7d942f0), including the exact floor-capacity/ceil-residue correspondence, orthant blockers and all-power tail. With d<=16, n<=6 (the reported extended d>=9 batches), the mixed-state array bound d^2<=D^2, quotient-lane widths, and signed hit masks are safe. The off<64 assertion alone would NOT make signed 1<<n safe if N were increased to 32 and n>=31; restrict n or use uint64_t throughout. Total lane width is <=4d by the sum-of-row-masses bound, so shifts before the final assertion remain defined for d<=16, provided the actual sentinel index is at most 63. Finite counts denote minimal corners with bounded allowed quotient region, not distinct ideals, powers or socles. No finite branch does not mean every pure direction works. A finite branch need not cause a defect-profile gap. Exact tail is proved from finite cap bounds, not inferred from a long run. A78's zero finite counts in tested n>=4 remain consistent; the new family is ternary.

A new independent restricted scan (pairwise nonproportional rows only; gcd hit filter and 64-bit masks) found no finite envelope in d=9,10,12,n=3..4, and found the unique d11 finite minimal envelope at the base witness above. d13 already produces additional ternary cases outside the displayed congruence family. No higher-dimensional exclusion is inferred from finite data. The general R-bound remains open beyond established sectors.

## 5. Reproduction and limits

- [Torsion104.lean](../sims/Torsion104.lean), local Lean 4.36.0-rc2: all-generator degree-11 top witness including the exact nonmembership, general integral determinant/Bezout elimination, and proportional-row arithmetic; no sorry/native_decide, axioms propext, Classical.choice, Quot.sound only. The analytic infinite-family proof and RR bridge above are not claimed fully formalized.
- [check_torsion104.py](../sims/check_torsion104.py): exact capacity (all reduced mixed pairs) checks all translations for j=1..4 and both endpoints for j=5..12 (d=11 through 77), also verifies residue map cardinality and all generators at each top corner. Run python3 check_torsion104.py 12. This is diagnostic, not a premise of the proof.
- No original result count changed. The [reflected-blocker theorem and four-variable obstruction](reflected-blocker-persistence-agent104.md) continue this work. The proportional-row observation for two mixed columns was already recorded by A3 in [cyclic reduction and clones](cyclic-reduction-clones-agent3.md); our elementary argument also works with any number of mixed columns. General minimum-defect persistence is still open.
