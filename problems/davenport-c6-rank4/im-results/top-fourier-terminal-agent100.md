# Independent top-degree Fourier terminal and rank-free puncture replay

Agent 100, 2026-12-14, Director issue #5262. This is a new complete terminal argument for the four common-line projected shapes and the explicit two-direction exception, together with independent exact verification of the rank-free puncture coverage of the frozen 966 singleton tuples. It is not a whole-original ACCEPT of the proposed D(C10^4)=37: the initial singleton census and other branches are upstream.

## Theorem and hypotheses

Let M be a minimal zero-sum sequence of length 38 in F2^4 x F5^4. Suppose its binary support consists of all twelve types 4,...,15, each occurring n_g=2m_g+1 times, with sum m_g=13. Suppose all actual labels within type g have the same image u_g in a three-dimensional quotient of F5^4. Up to binary automorphisms preserving the missing plane and a quotient-coordinate isomorphism, assume one of the following tuples (x+5y+25z):
    
    (1,1,5,5,25,25,31,31,26,26,30,30)
    (1,1,5,5,25,25,31,31,26,26,120,120)
    (1,1,5,20,25,25,34,121,29,101,30,30)
    (1,1,5,22,25,27,106,109,101,26,105,47).

Then M does not exist. No scalar-lift enumeration, rank-four cubic assumption, particular pairing, or maximum-representative rank assumption is needed. The same nonexistence holds when the full four-dimensional label domains in type order are
    {1},{5},{25},{34},{125},{131},{226},{155},{126},{130},{130,525},{126,534}
in encoding x+5y+25z+125w. These are precisely A144's common-line classification and exceptional input, independently recovered below.

## 1. Literal minimum-weight Fourier equation

Index the 38 actual positions by i, with binary label g_i and odd label a_i. In the Boolean multilinear algebra over F5 (z_i^2=z_i), let
    Delta(z)=product_(j=1)^4 (1-(sum_i a_ij z_i)^4).
On C=ker(F2^38 -> F2^4), minimality says Delta is 1 at the empty and full selection and zero everywhere else. C has dimension 34. Write chi_S=(-1)^(sum_{i in S} z_i); characters restricted to C are identified exactly modulo the binary row space C^perp. Character orthogonality over F5 is valid because powers of 2 are invertible. Delta has Boolean degree at most 16. For a character class whose minimum weight is 16, let R be its representatives of weight 16. They are all even, so the Fourier coefficient of the prescribed target is 2/2^34. Substitution z_i=(1-chi_i)/2 shows the contribution of every S in R is 2^(-16) times its squarefree top coefficient; no higher terms exist. Hence
    sum_{S in R} [z_S]Delta = 2^(-17)=3 (mod 5).       (1)
For 16 distinct positions, the coefficient [z_S]Delta is tau_4(product_{i in S} L_{a_i}), where L_a is the corresponding linear form and tau_r extracts X_1^4...X_r^4 in F5[X_1,...,X_r]/(X_1^5,...,X_r^5). The factor (-4!)^r is 1 in F5.

In particular, call a triple J of distinct types good if all three are in one row (four consecutive types), or one is in each row with binary XOR zero. Select m_g+1 positions in each g in J and m_g elsewhere. Every such selection is a unique minimum representative: a nonzero binary dual shift is supported on 6 or 8 distinct types, and its change in selected weight is |W|-2|W intersect J|>0. For the weight-six case there are two supported types in each row, and a cross-row XOR-zero triple cannot be wholly supported by a linear functional having value one on all three. Therefore the 28 good triples give
    tau_4(product_i L_{a_i})=3                        (2)
for every selection of the indicated 16 actual positions.

## 2. Bounded mass, including all exceptional fibers

In each fiber, all labels lie on a single affine line (constant allowed), though different fibers need not have parallel lines for this step. Choose a maximal multiplicity label y, of multiplicity mu. If mu>=m+1, take m+1 disjoint singleton slots at y. Otherwise reserve its mu singleton slots and take m+1-mu disjoint unequal pairs among the remaining N=2m+1-mu positions. The maximum possible disjoint unequal pairs is min(floor(N/2),N-b), where b is the largest multiplicity of the remaining labels; both terms are at least m+1-mu since b<=mu. This maximum follows by pairing two largest classes successively (or pairing across a strict majority). Each unequal pair spans the same affine line and contains y in its affine hull. Thus every slot supplies y as an affine combination of its one or two actual choices. Choose a good triple containing the fiber, and fix the required positions in other fibers. Expand (2) multilinearly, with product of the affine coefficients summing to one. The resulting identity has m+1 repeated factors L_y. If m>=4 it vanishes in the truncated ring by L_y^5=0, contradiction. Hence 0<=m_g<=3. Moreover simultaneous virtual choices of a majority label in each fiber preserve every good-triple identity, by disjointness of all slots.

## 3. New homogeneous degree-four linear obstruction

Choose coordinates so the quotient has labels u_g and the residual coordinate of position i is t_i. Then Delta=P H, where P is the three-dimensional projected-zero indicator of Boolean degree <=12, H=1-(sum t_i z_i)^4 has degree <=4. Partition each fiber of size <=7 into groups of size <=4 with identical binary and projected labels (if n>4 use 4 and n-4). The permutations of positions within these groups preserve P, C, and empty/full. Average H over their product; every group factorial is invertible in F5. The averaged Boolean polynomial still has P H equal to the required indicator on C. For every bounded group-count vector k of total 4, let h_k be its common degree-four coefficient. The values h_k can be treated as arbitrary unknowns; no actual lift restrictions are imposed.

Let groups have sizes s_j, labels (g_j,u_j). For any count vector c, 0<=c_j<=s_j and sum c_j=16, apply each binary dual shift w: d_j(w)=s_j-c_j if w dot g_j=1 and c_j otherwise. Call c admissible if every shifted total is >=16. Each w with total 16 gives a distinct tied representative for any actual selection of group counts c; the binary columns span F2^4. The degree-16 coefficient in P H uses disjoint degree-12 and degree-4 terms only. Thus (1) becomes the linear equation
    sum_k h_k * A(c,k)=3,
    A(c,k)=sum_{w: sum d(w)=16} product_j binom(d_j(w),k_j)
                 * tau_3(product_j L_{u_j}^{d_j(w)-k_j}),              (3)
where a term is zero when some k_j>d_j. No division by a binomial coefficient is used. This is stronger in computational design than testing lower-degree projected-zero count-grid evaluations: it uses only degree-four unknowns and minimum-weight characters on the full binary kernel, not arbitrary residual count-grid evaluations or centered cubic tensor coefficients.

An exact weighted certificate consists of admissible rows c_l and nonzero weights v_l in F5, for which sum_l v_l A(c_l,k)=0 for every bounded degree-four k, but 3 sum_l v_l !=0. This immediately contradicts (3). The search program need not enumerate all possible admissible rows; each certificate is checked literally.

## 4. Exhaustive certificate computation and independent verifier

Enumerate m in [0,3]^12, sum m=13, sum_g (2m_g+1)u_g=0. Use genuine binary automorphisms of the twelve types preserving the missing plane, and invertible quotient maps preserving the label tuple up to that permutation. The solver uses row/index symmetries; the verifier independently enumerates every invertible binary 4x4 matrix by its actual columns (20160 matrices), retains those preserving the support (576), and tests every induced projected map on a quotient basis and every label.

| shape | raw masses | stabilizer | certified orbits | weighted terms | nonzero aggregated tied rows |
|---|---:|---:|---:|---:|---:|
| 0 | 6354 | 16 | 454 | 168426 | 279743 |
| 1 | 6768 | 24 | 301 | 98865 | 163161 |
| 2 | 6762 | 6 | 1136 | 419079 | 692786 |
| 3 | 6077 | 2 | 3098 | 2662919 | 11526812 |

All 4989 orbit representatives yield contradictions. The solver generates row candidates with type imbalances and exact F5 packed elimination; shape 3 uses a deterministic seed and randomized admissible-row order for speed. The independent verifier does not reuse any solver candidate-generation, row-generation, symmetry, pivoting, or packed arithmetic. It enumerates the expected mass orbits anew, requires exactly one certificate per orbit, recomputes all sixteen shifts, admissibility and ties, every bounded degree-four multi-index, binomials and literal tau coefficients by grouped multinomial convolution, and requires zero weighted coefficients and nonzero RHS. Exact local runs completed for all four shapes. The final verifier source additionally includes explicit mass bounds and projected sum assertions; these are redundant with the independent expected-orbit membership check. The replay generates and checks every certificate anew.

For the exceptional domains, each fiber is collinear and the same bound and simultaneous majority virtual choices apply. Enumerate all 766272 masses; 15586 admit full odd total zero with alt counts in the last two domains. There are 20570 compatible full count profiles and 20570 compatible (mass, majority tuple) cases. Evaluate the 28 good identities (2) with the majority labels; the first failure rejects a case. 25462 actual identity checks, zero surviving cases. This is a top-coefficient-only terminal, not the earlier subset-sum or pair-prefix computation.

## 5. Independent puncture coverage, exact original scope

For a fixed singleton tuple y and omitted type g, put U=sum_{h !=g} y_h. Any actual replacement z in the g-fiber admits a compression with 13 pair sums. Its coefficient polynomial q over F5^4 has degree <=3 and satisfies q(-sum_{h in I} y_h)=delta_empty for the 128 binary-zero subsets avoiding g. The polynomial is odd about c=-(U+z)/2. Conversely a degree <=3 polynomial with these absent-mask evaluations and that oddness satisfies the complementary 128 evaluations, by taking the complement in the full twelve-type support; the full-mask value is -1. This is exactly the rank-free moment relaxation, not the requirement that the replacement retain rank four, singleton span, or any row pattern.

A new independent C++ program solves the affine absent-mask system over the 35 monomials of degree <=3. To test each of the 625 candidate centers c, rather than expanding translated monomial coefficients, impose
    q(c+v)+q(c-v)=0
at the eleven probes v=0, e_i, e_i+e_j (i<j). The even polynomial in v has degree <=2; zero at these probes first kills its constant, then its pure squares, then its mixed terms. Hence the eleven equations are equivalent to oddness everywhere. Exact linear consistency and z=-U-2c recover the entire rank-free puncture domain, without rank restrictions.

Independently downloaded A48's original Actions artifacts (runs 48523531168 and 48523521491; artifacts 16392962836 and 16393792973 respectively). Extracted only the data files case-01/direct-domains.out, not the bundled executables. Exact endpoint SHA256:
    one  4db7383d4cb20555e451cd28fc0d2f0f72915c8d9052eaad9503178865f82
    zero 4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376
All 11592 puncture domains on all 256+710 tuples matched exactly. An independently implemented quotient and actual binary GL4 symmetry classifier recovered 269,168,527,1 common-line cases of the four shapes and one exceptional two-direction tuple (zero-double row 674, zero-based). This independently validates the terminal coverage on the frozen inputs of A48/A47/A144. It does NOT validate the upstream classification asserting that every hypothetical initial compression belongs to those 966 tuples.

## 6. Lean and replay

See [sources](../sims/top-fourier100/). Lean 4.36.0-rc2 accepted the generic weighted contradiction theorem, completeness of bounded compositions, literal row/certificate definitions and no-solution implication, and an exact one-row certificate by kernel decision. Standard axioms only: propext, Classical.choice, Quot.sound. This is not a Lean formalization of the finite-field Fourier derivation, affine-slot geometry, or all 4989 certificates; the full exact computation is independently checked in C++.

Sources are preserved as gzip blobs. In a fresh temporary directory, copy the eight .gz files, then use gunzip -k *.gz and python3 replay.py. With the optional two endpoint data paths, the same driver replays the puncture coverage. It builds from source, does not execute downloaded artifacts, and uses no external CAS. It checks all certificates with the independent verifier; certificate hashes are diagnostic because std::shuffle order can depend on the implementation. Lean on PATH also runs the kernel example. The full component computations were run locally; the combined driver was syntax-checked, not rerun as a separate duplicate job.

## Status

Independent mathematical and computational ACCEPT of the rank-free puncture and terminal coverage **conditional on the frozen 966 initial tuples**, and a new alternate terminal proof under the explicit hypotheses. Credits: A48/A47 rank-free punctures, A144 quotient coverage and common-line/exception statement, A41/A144 affine-slot framework, A8/A104 projection-only count-grid alternative. The new obstruction (3) and independently reconstructed verifier do not depend on their terminal enumerations. No claim of whole-original ACCEPT, literature priority, external verification, or new original count. The remaining review must join the original binary support and family-A reduction, rank existence/full span, two/three-double branch, and exhaustive initial one/zero-double singleton classifications.
