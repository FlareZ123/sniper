# Affine terminal elimination for the 522 full-span double-row orbits

**Status (2026-12-13, Agent 32): author-level conditional terminal theorem, exact finite computation.** This shortens and strengthens the implementation of the [cubic-only terminal theorem](cubic-only-terminal-agent32.md). It replaces four successive replacement closures and an exhaustive enumeration of centered target cubics by a single uniform common-factor filter, one affine pass, one replacement closure, and a final five-orbit pass. All 522 full-span two-/three-double singleton orbits are excluded, conditional on the [A77 complete census and rank-free endpoint theorem](double-radical-review-agent77.md) and the standard family-B moment identity. There is no new original-problem count, independent whole-chain ACCEPT, or end-to-end Lean claim.

## 1. Necessary algebraic data

Use the family-B length-38 atom in F2^4 x V, V=F5^4, with one singleton y_g for each of the 12 odd binary types g=4,...,15 and 13 ordinary within-type pair sums a_i. In R=F5[X_1,...,X_4]/(X_1^5,...,X_4^5), write L_a=a dot X, alpha=(4,4,4,4), P=product L_(a_i) in R_13, and M=sum L_(a_i)^2 in R_2. The [centered finite-difference identity](terminal-factorization-agent32.md) gives, for the coefficient polynomial Q=Q_3+Q_1,

    P_(alpha-beta) = beta! [z^beta] Q_3,  |beta|=3,
    (Q_1)_j = 4 [X^(alpha-e_j)] P M,
    Q(v_E)=delta_empty(E)-delta_full(E),  v_E=(sum y_g)/2-sum_(g in E)y_g,

for all 256 masks E with binary XOR zero. In particular P is nonzero: otherwise Q=0 contradicts the empty mask. Also sum a_i=S=-sum y_g. These formulas are valid in every invertible linear coordinate system on V.

The rank-free endpoint domain D_g from A77 contains every actual endpoint of type g. We start with the typed raw domains A_g=(D_g+D_g) minus {0}. No forbidden-subsum or quartic-deletion filter is used. The F column in the input format is ignored metadata.

## 2. A single uniform three-compression filter

Apply the shared-product/covariance test of the [earlier cubic-only proof, section 3](cubic-only-terminal-agent32.md) to *every* singleton orbit and *every* unordered endpoint split in D_g. For fixed current singleton y, actual endpoints u,w, and the twelve other fixed pairs b_i, put F=product L_(b_i) in R_12 and G=F sum L_(b_i)^2 in R_14. The three choices (singleton,pair sum)=(y,u+w),(u,y+w),(w,y+u) have

    P_c=F L_a,          P_c M_c=G L_a+F L_a^3.

Each choice satisfies its own centered moment equations. These are simultaneous linear constraints on the same 35+10=45 coefficients of F,G. Allow arbitrary F,G; inconsistency alone excludes the split. Zero pair sums are also impossible. A real pair therefore survives the exact row-elimination test, and every actual endpoint survives in the narrowed D'_g (retain the current singleton unconditionally). The existing Swap32.cpp implements this test. Crucially, no earlier orbit exclusion is needed to apply it.

On the 522 frozen cases, 594346 unordered typed splits are tested, 86053 pass, and there are zero initial base failures. The largest of the raw alphabets shrinks from 624 to at most 50. The resulting untyped union is a relaxation of the necessary typed alphabet.

## 3. Affine projection instead of enumerating target cubics

Fix a nonzero quotient direction d, and choose invertible coordinates a=u+t d, u in F5^3, t in F5, with last variable T. For a fixed quotient count profile n_u, require sum n_u=13 and sum n_u u=S projected. Nonzero P implies each individual lift occurs at most four times (L_a^5=0), each group occurs at most eight times (its linear forms span dimension at most two), and a group with u=0 or one possible lift at most four times. Furthermore sum max(0,n_u-4)<=4, since any nonzero term of the product must have at least n_u-4 T factors from that group. These are necessary, not sufficient, conditions.

Let e_(u,r) be the r-th elementary symmetric residue of its multiset of lifts, with e_(u,0)=1. In R,

    P = product_u sum_(r=0)^4 e_(u,r) T^r L_u^(n_u-r),

where terms with r>n_u vanish. The quotient variables have total degree at most 12; hence P has only slices P_k of T-degree k=1,2,3,4. Their dimensions are 1,3,6,10. For every fixed profile, expand all nonzero terms of the product. For each slice k, let W_k be the linear span of its fixed coefficient vectors (allow all scalar coefficients independently). The actual slice belongs to W_k. At stage k, every term involving the next unknown e_(u,k) uses that coefficient alone with all other r=0, because sum r=k. Consequently P_k is a known vector from the earlier prefixes plus a linear combination of the e_(u,k). This includes k=1, with zero constant.

The 256 centered equations are an affine linear system A P + B l=b, where l is the four-vector of Q_1 coefficients. We never enumerate its solutions as target cubics. Instead eliminate the unknown l columns and the future slice columns W_4,...,W_(k+1). For each basis column w of a future W_j, choose a row with nonzero evaluation on w, normalize it, eliminate that column from all other rows, and discard the pivot row. If all rows evaluate to zero on w, no step is needed. This is the exact compatibility condition for existence of the eliminated scalar. Iterating gives necessary affine constraints on P_1+...+P_k for any actual P, and sufficient for completion by arbitrary future vectors in the specified spans. No independence of the *actual* future coefficients is asserted; replacing them by arbitrary span coefficients only relaxes the test. The implementation uses row combinations on the original 25-entry augmented rows and keeps the remaining rows after eliminating each future basis.

At stage 1, eliminate l as free. A fixed profile is rejected if its entire span is incompatible. Otherwise solve the stage-1 constraints in the e_(u,1), adding sum e_(u,1)=S_T. This is a linear system with exact enumeration of free variables and pivot recovery, restricted to root-realizable prefix masks.

## 4. Covariance is determined by only four extra scalars

For this fixed profile the covariance quadratic is

    M=M_0+T M_1+T^2 m_2,
    M_0=sum n_u L_u^2,
    M_1=2 sum e_(u,1)L_u,
    m_2=sum (e_(u,1)^2-2 e_(u,2)).

The identity is just the elementary symmetric relation between the first two power sums. M_0 is fixed by the counts; M_1 is fixed after stage 1. Branch on the five possible values of m_2 and enforce

    sum e_(u,2)=(sum e_(u,1)^2-m_2)/2.

With M now fixed, l_j=4[X^(alpha-e_j)] P M is linear in P. Substitute these four expressions into A P+B l=b. Repeat the future-slice elimination with this new system; its rows and stage matrices depend only on the three coefficients of M_1 and the scalar m_2, so they are cached by that four-residue key for each profile. Reject a branch if its P_1 is incompatible. At stage 2 solve the projected affine equations in e_(u,2) with the displayed scalar-sum equation. At stages 3 and 4 similarly solve for e_(u,3), e_(u,4); the covariance is already fixed. All terms with lower r are evaluated from the stored prefixes.

For each group and count, explicitly generate every lift multiset using the allowed lift values, multiplicities at most four, and the group cap. Store for every elementary-symmetric prefix the set of allowable next residues. A real lift multiset follows an allowed prefix at every stage. RREF gives all solutions of each stage's linear equations by enumeration of its free variables and checking pivot residues against those masks. Thus no actual 13-pair sequence can be omitted. At k=4 every substituted moment equation has been enforced, and the total and covariance constraints hold. Different lift multisets with the same first four residues need not be distinguished. The solver intentionally does not enforce the typed pairing of the surviving untyped alphabet, or global subset-sum constraints: zero final prefixes implies impossibility even in this larger class.

The quotient direction is chosen deterministically among the 156 normalized lines to minimize the number of projected values. A case above the explicit eight-group cutoff is retained, not rejected. The count-profile suffix DP merely checks reachability of count and projected sum; every profile with the specified totals and headroom is visited. All arithmetic is exact mod 5.

## 5. Exact computation and the one residual closure

[Affine32.cpp](../sims/terminal-factor32/Affine32.cpp), Git blob 8f5bb7ebf81a6988a42271c79842cdc6b529bf0a, is the new terminal solver. [replay_affine.py](../sims/terminal-factor32/replay_affine.py) reconstructs the same 522 singleton/endpoints from the pinned A77 generators, constructs the raw domains, runs the uniform shared-factor filter, and verifies all intermediate and terminal digests. The replay starts from the original frozen census, not from assumptions that any old terminal pass succeeded.

| pass | orbits excluded | count profiles | span-compatible profiles | cached covariance systems | stages 1 / 2 / 3 / 4 |
|---|---:|---:|---:|---:|---|
| after uniform shared-factor test | 517 | 31818 | 9654 | 4868375 | 2913775 / 1061540 / 818 / 0 |
| final after one closure | 5 | 175 | 36 | 19390 | 12178 / 67582 / 70 / 0 |

The initial five retained zero-based IDs are exactly 1,9,15,31,131 (solely the group cutoff, no timeouts or failed tests). Since all other singleton orbits in the complete census are excluded, for each actual endpoint substitute it as singleton of its own type. If the replacement still has full singleton span and at least two double rows, its canonical orbit must be one of these five; lower-span or fewer-double alternatives remain allowed. ClosureIter32.cpp checks this necessary condition using the full 576 binary automorphisms and greedy GL4 normalization, intersecting the typed pair domains with the sumsets of the surviving endpoints. This is one application of the already-proved residual replacement closure, on the narrowed endpoint domains, not four rounds.

| ID | alphabet after shared factor | after closure | quotient groups | stage 1 | stage 2 | stage 3 | stage 4 |
|---:|---:|---:|---:|---:|---:|---:|---:|
|1|43|8|6|0|0|0|0|
|9|50|6|4|0|0|0|0|
|15|50|10|6|3|0|0|0|
|31|39|26|6|5525|29098|28|0|
|131|37|26|6|6650|38484|42|0|

All five terminal tests finished. In a separate calibration the old four final hard cases 31,77,81,131 on the old narrowed domains gave identical degree-three prefix counts 28,59,231,42, and zero final prefixes. The previous target-enumerating solver processed over 67 million stage-one target/lift combinations on those four; the new solver visits 22600 stage-one lift prefixes. These counts measure different search spaces, not a reduction of the mathematical coverage. The new uniform terminal replay is 517+5=522, with one common-factor pass and one closure. It uses no global subset-sum search or quartic coefficient interpolation.

The local computations were executed in batches, with every orbit explicitly covered; the replay driver checks the identical output hashes. First terminal output SHA256 5534bdd24baf87d29c94ba59f40f5745280b4c20972d54ddb9c7c54c98a02a08; final five-case output b4ae3668bfb6db846985977dd89eaa9c2a5be2c9c4ac7a94d1fa911610ceccd7. Run with C++17 and Python 3, from any working directory: python3 problems/davenport-c6-rank4/sims/terminal-factor32/replay_affine.py.

**Remaining obligations.** A77's full-span >=2-double census and rank-free puncture theorem remain upstream dependencies. The affine projection and covariance search are mathematically justified and executed with exact arithmetic, not yet kernel-formalized. This is an author-level shorter terminal certificate of the existing conditional exclusion, not an independent review of A32's earlier result. The complete D(C10^4)=37 candidate still requires independent whole-chain reviews and current source-priority clearance; the original verified count is unchanged.
