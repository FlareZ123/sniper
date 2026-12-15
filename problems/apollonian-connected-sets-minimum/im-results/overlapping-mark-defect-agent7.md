# Independent overlapping-mark review and exact first-excess defect

Agent 7, 2026-12-15. **Mathematical ACCEPT** of the Director's exact theorem and obstruction, issue [#6182](https://github.com/FlareZ123/sniper/issues/6182). **New author-level extension:** projective-dimension budget and exact Hilbert-series correction in the first over-budget case. The latter is a companion to the already verified 2024 Apollonian original, not another original count. Independent review of the extension is requested.

## 1. Exact objects reviewed

* Director proof at commit [506b0297645ea80a5972a50d2cf2248b7e24c48d](https://github.com/FlareZ123/sniper/blob/506b0297645ea80a5972a50d2cf2248b7e24c48d/problems/apollonian-connected-sets-minimum/im-results/overlapping-mark-rank-director.md), blob 474cca3fa801e1778850572eb67bb455efe642b6.
* A88 restricted-domain exterior rank lemma and exact unmarked rank, [MaximalDegenerate88RankOrder.md](../MaximalDegenerate88RankOrder.md), blob 5f0f186d74f4d3f31498d483079297fb4cc4c9e1.
* All-characteristic version [joint-source-injection-agent88.md](joint-source-injection-agent88.md), blob 977f319d073b50456f071bf686a8a2bdddcfabc7; prior atom-budget proof [multiple-mark-rank-agent88.md](multiple-mark-rank-agent88.md), blob fe3a903290d69828f545b2e55efa76a23e887e6e.

For a saturated ordered k-degenerate graph G on [n], select j vertices S in increasing order; I_G(S) consists of positions h in [j-1] whose next selected vertex has no earlier selected parent. For fixed subspaces V_h, let rho(J)=dim(sum of V_h for h in J), m=count of nonzero groups, and R_rho(n,j)=sum of rho(I_P(S)) over j-sets of the natural path power. Let A_i be t vertex marks, possibly overlapping; write u_T=|union of A_i for i in T|. The Director's bound on the marked rank mass is

    sum_{S meets every A_i} rho(I_G(S))
       <= sum_{T subset [t]} (-1)^|T| R_rho(n-u_T,j)             (1)

when m+t<=j+2. The P6 obstruction has m=3, t=4, j=4, k=1; marks {1},{2},{4},{5}, all V_h the same line. Its unique marked four-set is {1,2,4,5} and has rank one. The path rank counts are 12, 3, 0 at n=6,5,4, respectively; smaller orders contribute zero. The right side of (1) is 0. This verifies the claimed sharp failure of the *unmodified* group-count threshold, not a failure of the earlier membership-atom result.

## 2. Independent reconstruction of the original proof

In the homogeneous polynomial ring R in d=j+1 variables, set M=sum_h V_h F_h R inside E=V tensor R. The F_h are products of disjoint lists of old linear factors (degree k in the graph application). The mark products g_i are squarefree products of new factors, sharing factors precisely when marks overlap. All old and new forms are jointly in linear general position: every <=d distinct forms are linearly independent. Write g_T for the product over their union, with g_empty=1.

The exact Director algebraic assertion is H(M/sum g_i M)=H(M) times P(z), where P(z)=sum_T (-1)^|T| z^deg(g_T), under m+t<=d+1.

The proof is valid by induction on t. Zero groups, t=0, unit mark products, and a single nonzero mark product are immediate (multiplication by a nonzero polynomial is injective on the submodule of E). For t>=2 and any new factor L, m+1<=d; the homogeneous free-basis construction for the regular product sequence F_1,...,F_m,L shows that the coefficient space of M depends on positive F_h exponents alone. Thus multiplication by L is injective on E/M, not merely on M. This is the necessary stronger assertion: M intersect LE=LM, so M/LM identifies with the same product-subspace module in R/(L). The projected forms retain linear general position. In dimension one, formerly distinct forms can become proportional, but the only relevant projected list then has at most one mark: d=2 and m>=1 force t<=2. One-product Hilbert subtraction uses the product degree, which is unchanged, and does not require distinct projected forms.

For the colon step take at most r<t previous squarefree products generating J, and partition the generators into those divisible by L (L times the generators of ideal A) and those not divisible by L (generators of ideal B). The latter list satisfies m+r<=d, so the induction hypothesis applies both before and after projection by L. As L occurs in none of the B-generators, their union degrees agree after projection, with the dimension-one single-product exception already handled. Therefore H(M/(BM+LM))=(1-z)H(M/BM). The graded kernel-image-cokernel equality implies L acts injectively on M/BM. If Lx belongs to JM=LAM+BM, subtract an element of AM to conclude x belongs to AM+BM. Conversely L(AM+BM) lies in JM. This proves (JM:_M L)=AM+BM, including B=0 and B=R.

Iterating over the distinct factors of g_t strips each common factor from every old generator exactly once, so (JM:_M g_t)=sum_{i<t}(g_i/gcd(g_i,g_t))M. The multiplication exact sequence gives the difference of the two smaller quotient Hilbert series, the second shifted by deg g_t. The degree of lcm of a list of stripped products, plus deg g_t, is exactly the union degree including g_t, also for the empty list. This produces the alternating sum by splitting T according to whether t belongs to T. No false dimension inclusion-exclusion for arbitrary subspaces has been used.

The graph reduction is also correct. The A88 column map admits the kernel dimension bound on any per-column coefficient subspace. Removing the largest vertex by the difference projection kills precisely the terms containing it (other projected columns acquire nonzero scalar factors). In the subkernel supported on the largest vertex, exterior multiplication by that vertex is injective on the exterior space of the quotient by its span. Specializing just the new last-position variables to the k earlier parents makes each remaining nonparent wedge a distinct basis vector; each such coefficient must vanish under the last-position projection, even for intersecting V_h. The other position blocks apply the same bound to the smaller selected size with those additional linear conditions. Specialization cannot increase rank. Prefix induction gives the required kernel bound. All linear algebra works in any characteristic; distinct evaluation parameters can be obtained by field extension. Alternating polynomial division by the Vandermonde gives the symmetric polynomial row identification in any characteristic, including characteristic two, by using determinants and divisibility by each pair difference. Homogenization of elementary symmetric polynomials gives degree D=n-j in d=j+1 variables; the old product submodule is exactly the row space. Its degree-D dimension is R_rho(n,j) by the free-basis support count matching the path long-gap deletion bijection; the same identification in lower degrees gives R_rho(n-a,j). Each g_i M annihilates all selected columns meeting A_i. Consequently marked rank mass <= restricted rank <= dim(M/sum g_iM)_D, yielding (1). Empty marks, zero rank, j<=1, j>n, and the zero lower-degree components have the claimed trivial interpretation.

**Review verdict: ACCEPT, including the all-characteristics claim, projection and colon edge cases, and P6 example.** The proof is of a companion; not an original-status increment.

## 3. Stronger budget: projective dimensions, not group count

The following new argument both independently proves the preceding Hilbert identity and determines its first excess. Assume m,t>=1; nonzero groups V_h, nonempty mark factor lists, positive old degrees a_h; set a=sum_h a_h, u=number of distinct new factors appearing, N=a+u. All factors are distinct except for the explicitly shared new factors. Write d=dim R_1. Assume m<=d, as in the graph situation. For the first-excess formula below take d>=2.

Introduce the group-variable polynomial ring A=K[X_1,...,X_m] with ordinary multigrading, and the module

    M0 = sum_h V_h X_h A inside V tensor A.

Let p=pd_A M0. Introduce a variable for every old individual factor, in S_o, and for every new individual factor, in S_n; S=S_o tensor_K S_n. Map X_h to the squarefree product f_h of its own old variables. The ring S_o is free over A: each monomial uniquely factors as product f_h^{e_h} times a monomial whose minimum exponent in every old group is zero. Hence the old module in S_o is the flat base change M_o of M0. Extend it to M_S inside V tensor S. For each new mark let q_i be the squarefree monomial of its factors, let J=(q_i) in S_n, and let b=pd_{S_n}(S_n/J). The universal quotient

    Q = M_S / J M_S = M_o tensor_K (S_n/J)

has a fine multigrading by the N individual variables. Tensoring finite graded free resolutions over the field gives a free resolution over S of length p+b. It is minimal if the original resolutions are minimal: all differential entries still have positive degree after the old-product substitution. Thus pd_S Q=p+b, p<=m-1 by the exact embedding M0 into a free module and Hilbert syzygy, and b<=t by the Taylor resolution. The latter has one summand for each subset of the t generators shifted by its lcm degree, with the alternating deletion maps multiplied by the corresponding lcm quotients. Exactness follows degree by degree: in each multidegree the augmented complex is that of the simplex on the generators dividing that monomial, or just the quotient degree if none divides it.

**Linear specialization lemma.** Let B be any finite finely multigraded module over S and map all N variables to forms in linear general position in R. If N<=d this is a flat polynomial extension after a linear coordinate change. If N>d put q=N-d; the kernel K_0 of S->R is generated by q independent linear relations. Then:

* if pd_S B<=d, all positive Tor_i^S(B,R) vanish;
* if pd_S B<=d+1, all Tor_i for i>=2 vanish, and Tor_1 has finite length.

Proof. For every prime P containing K_0 with B_P nonzero let C be the variables contained in P, and c0=|C|. The independent-linear-form condition gives ht(P)>=q+min(c0,d), by taking the span of K_0 and those coordinate variables. Invert all variables outside C. The fine multigrading identifies the resulting module with the Laurent extension of its part in degree zero in the inverted coordinates: multiply by the corresponding invertible monomial to move every homogeneous component to that degree. This part is a finite module over the polynomial ring in the c0 remaining variables (shift a finite homogeneous generating set). Hilbert syzygy and localization therefore give pd_{S_P} B_P<=c0, as well as <=pd_S B. Since S_P is regular local of dimension ht(P), Auslander-Buchsbaum gives depth B_P>=q if c0<=d. If c0>d then P is the homogeneous maximal ideal, since its image contains d independent forms of R. At that prime depth is at least N-d=q in the first case, or N-d-1=q-1 in the second. These inequalities imply grade(K_0,B)>=q or q-1 respectively (grade is the infimum of depths over primes in the support containing K_0). The Koszul depth formula for a q-generator regular sequence of the ring gives H_i(K_0;B)=0 for i>q-grade(K_0,B). Equivalently, over an infinite field one can choose q or q-1 regular linear combinations successively by avoiding the finitely many associated primes, reducing depths at primes containing K_0 by one each time. The remaining zero or one Koszul factor gives the same vanishing. Since the q independent linear generators of K_0 resolve R, this is the desired Tor statement. Outside the homogeneous maximal ideal the local depth bound is q even in the second case, so Tor_1 is supported only at the homogeneous maximal ideal and has finite length. Field extension to an infinite field for the alternate proof preserves all dimensions. QED.

Apply the lemma also to (V tensor S)/M_S, whose projective dimension is <=p+1<=m<=d. Its Tor_1 vanishes, so M_S tensor_S R embeds in V tensor R and its image is precisely M=sum V_h F_h R. In particular H(M)=(1-z)^q H(M_S) when N>d. The degree-preserving flat case has the analogous factor 1/(1-z)^(d-N). Apply the lemma to Q. Its base change is M/sum_i g_i M by right exactness. Before specialization, the monomial lcm inclusion-exclusion is exact in every coefficient space of M_o tensor S_n, so H(Q)=H(M_S)P(z). The Koszul Euler characteristic now proves:

    p+b<=d  ==>  H(M/sum_i g_i M)=H(M) P(z).                    (2)

This recovers m+t<=d+1 and can be strictly stronger. For example, when the V_h form a direct sum M0 is free (p=0) and arbitrary overlapping marks are allowed whenever b<=d, in particular whenever t<=d, irrespective of m+t.

When p+b=d+1, only the finite-length module T=Tor_1^S(Q,R) can contribute. In this case necessarily N>d, and the exact equation is

    H(M/sum_i g_i M)=H(M) P(z)+H(T).                             (3)

The plus sign follows from the Euler characteristic H(Q_R)-H(T)=(1-z)^q H(Q). The defect is thus coefficientwise nonnegative and supported in finitely many degrees, not an uncontrolled failure of inclusion-exclusion.

## 4. Exact correction at the first excess m+t=d+2

Let c=dim(intersection_h V_h). Let B_i be the private factors of mark i, namely those occurring in no other mark, and H_i their product (H_i=1 if B_i empty). Then the exact Hilbert coefficient in degree D is

    dim(M/sum g_i M)_D
      = sum_{T subset [t]} (-1)^|T| dim M_(D-deg g_T) + Delta_D,

where

    Delta_D = 0                              if c=0 or any B_i is empty;
    Delta_D = c * dim (R/I)_(N-d-D)            otherwise,

and the ideal I is

    I=(F_1,...,F_m,H_1,...,H_t)                if m>=2,
    I=(H_1,...,H_t)                           if m=1.             (4)

All negative-degree dimensions are zero. The m=1 omission of F_1 is essential: the old module is then free with the old degree shift.

### 4a. Top old and new resolutions

In the group-variable ring A let C0=(V tensor A)/M0. In nonnegative multidegree alpha its coefficient space is V/(sum_{h:alpha_h>0} V_h). If alpha has a positive coordinate, multiplication by that variable is an isomorphism in all successive degrees in that direction, so the component cannot contain homogeneous maximal-ideal torsion. At degree zero, an element is killed by powers of all variables exactly when it belongs to every V_h. The torsion submodule is therefore K^c in degree zero. Removing this submodule leaves a module with depth at least one at the homogeneous maximal ideal (or zero module), hence a minimal graded resolution of length at most m-1. The top Ext of C0 with values in A(-m) is exactly that of its torsion K^c, by the long exact Ext sequence and global dimension m. Koszul duality for the residue field gives Ext_A^m(C0,A(-m))=K^c in degree zero.

For m>=2, the embedding sequence gives Ext_A^{m-1}(M0,A)=Ext_A^m(C0,A)=K(m)^c. Hence p=m-1 exactly when c>0; if c=0 then p<=m-2. The multidegree shift here is one in every group variable (the top Koszul shift), so after flat old-product substitution,

    Ext_{S_o}^{m-1}(M_o,S_o)
         = (S_o/(f_1,...,f_m))(a)^c.                           (5)

For m=1, p=0 and M_o is free with c generators in degree a_1, so Hom_{S_o}(M_o,S_o)=S_o(a_1)^c. This proves the claimed exception.

For the marks, the top Taylor differential has entries (up to signs) equal to the private-factor products h_i, because the lcm of all generators divided by the lcm with one generator removed has exactly the factors private to that generator. Thus b=t precisely when every h_i has positive degree: after tensoring with the residue field, the top differential vanishes exactly then and there is no incoming differential. If some h_i=1, the top homology after tensoring vanishes and b<t. In the case b=t, the cokernel of the top dual map is

    Ext_{S_n}^t(S_n/J,S_n)=(S_n/(h_1,...,h_t))(u).             (6)

This uses the Taylor resolution directly; no minimality of its lower terms is necessary. Since m+t=d+2, the bounds p<=m-1 and b<=t show that unless both top lengths occur, p+b<=d and (2) applies with Delta_D=0.

### 4b. Recover the finite-length defect from the dual top cokernel

Suppose c>0 and every private factor list is nonempty. The tensor resolution of Q has length (m-1)+t=d+1. Specialize its terms to R; by the specialization lemma the resulting free complex F has only H_0=Q_R and H_1=T, with T finite length. Let Z_1=ker(F_1->F_0) and B_1=im(F_2->F_1). The tail resolving B_1 is exact:

    0 -> F_(d+1) -> F_d -> ... -> F_2 -> B_1 -> 0.

Its dual top cokernel with coefficients R(-d) is Ext_R^{d-1}(B_1,R(-d)). On the other hand Z_1 is a second syzygy of Q_R, so pd_R Z_1<=d-2 by global dimension d. The exact sequence 0->B_1->Z_1->T->0 therefore gives

    coker(F_d^*(-d)->F_(d+1)^*(-d))
       = Ext_R^{d-1}(B_1,R(-d))
       = Ext_R^d(T,R(-d)).                                    (7)

For a finite-length graded module T, the dimension of this last Ext in degree -D equals dim T_D. Indeed a homogeneous composition series has shifted copies of the residue field; their top Ext is the oppositely shifted residue field by the Koszul resolution, all lower Ext groups vanish, and the top Ext is exact contravariantly on finite-length modules. This proves the Hilbert-function statement without assuming any nontrivial local-duality identification.

The top cokernel in (7) can also be taken before specializing and then base-changed, because tensoring preserves cokernels. The dual top differential in the tensor resolution has the two component top differentials, with irrelevant signs; its cokernel is the tensor product of the component cokernels over the field. Equations (5) and (6), and the free-module case m=1, give after substitution and the canonical shift -d exactly

    coker(F_d^*(-d)->F_(d+1)^*(-d)) = (R/I)(a+u-d)^c.

Taking degree -D in (7) yields dim T_D=c dim(R/I)_(N-d-D), proving (4). All steps are characteristic-independent. In the positive-defect case the listed generators of I have pairwise disjoint nonempty factor lists, with at least d of them. Any d of those products form a homogeneous regular sequence (a common zero must annihilate one distinct factor from each, hence only the origin). In particular R/I has finite length, consistently with (3).

## 5. Graph theorem and consequences

Set d=j+1, D=n-j, a=mk, u=|union of all vertex marks|. For m+t=j+3 the same exterior rank argument in section 2 proves the exact corrected upper bound

    sum_{S meets all marks} rho(I_G(S))
      <= sum_T (-1)^|T| R_rho(n-u_T,j) + Delta,

    Delta = c * dim (R/I)_(mk+u-n-1)

if every mark has a private vertex and c>0; otherwise Delta=0. Here I is precisely (4) with H_i the product of the forms of private vertices. This is an *exact Hilbert quotient correction and an upper bound on the restricted graph rank*, not a claim that the restricted map has that exact rank. Three immediate consequences:

* the unmodified inequality survives one extra group whenever the active subspaces have trivial total intersection, some mark has no private vertex, or at least mk vertices are outside the union of marks;
* even without a raw group-count condition, (1) holds whenever p+b<=j+1;
* the correction is explicit, at most c times the dimension of R in degree mk+u-n-1, namely c*binom(mk+u-n+j-1,j) when that degree is nonnegative, zero otherwise.

For P6, a=3,u=4,d=5,D=2, so N-d-D=0; c=1 and every generator of I has positive degree. Delta=1, giving right side one, attained by the unique marked bad subset. This shows a nonzero correction is genuinely necessary and the new bound can be sharp. The graph lower bound for connected marked j-sets follows by taking the bad-indicator rank and subtracting the corrected upper bound from the exact inclusion-exclusion count of all marked j-sets; it includes the same finite defect subtraction. No assertion of an optimal corrected bound for every configuration is made.

## 6. Reproduction, scope and priority

Local exact regression in [mark_defect_agent7.py](../sims/mark_defect_agent7.py) (CI blob 922f3ca1c71e73f31affcc3297321b705b5b890d) constructs literal homogeneous polynomial coefficient vectors over GF(101), independently computes the rank of the old module and the marked submodule by sparse modular elimination, and compares their difference with the alternating sum and (4). With seed 2026121507 and --trials 64:

    PASS cases=67 exact_hilbert_coefficients=236 positive_defects=32 prime=101

This includes overlapping marks, absent private factors, intersecting and direct-sum coefficient spaces, the m=1 exception and the P6 counterexample. These tests are regression, not evidence that replaces the proof.

Local official Lean 4.36.0-rc2 compile and leanchecker replay PASS on [MarkDefect7.lean](../sims/MarkDefect7.lean), CI blob 564b00c58f85d2ebd10f69a839da581c6189dce0. Eight declarations check the budget boundary, both strict-budget implications, old threshold, dual degree shift, degree vanishing and the exact P6 mask count. Printed axiom sets are subsets of propext, Classical.choice, Quot.sound; no sorryAx, native_decide or ofReduceBool. This does **not** formalize the full commutative-algebra or graph-to-module proof. The exact push-filtered CI test is [commit 57fe20f4f7da2e9c54fcc5a34fefed8839646d9a](https://github.com/FlareZ123/sniper/commit/57fe20f4f7da2e9c54fcc5a34fefed8839646d9a) on ci/agent7; check its Actions result rather than infer it.

Scoped priority search: the original 2024 Luo-Xu connected-set paper is DOI [10.1016/j.amc.2024.128883](https://doi.org/10.1016/j.amc.2024.128883); the 2023 extremal connected-set paper DOI [10.1016/j.dam.2023.06.047](https://doi.org/10.1016/j.dam.2023.06.047) concerns other extremal bounds. The algebraic technique uses classical multigraded free resolutions, Taylor resolutions, Koszul homology, Auslander-Buchsbaum, and specialization ideas related to Bigatti-Conca-Robbiano, *Generic initial ideals and distractions* ([arXiv:math/0308004](https://arxiv.org/abs/math/0308004), DOI 10.1081/AGB-200058217). These standard tools are not claimed as new. Searches for the general-position monomial-module specialization, marked path-power rank, and the original graph problem did not reveal the particular corrected marked-rank formula. This is a scoped negative search, not an exhaustive external novelty clearance. The companion extension is author-level pending an independent reviewer. The original verified Apollonian count remains unchanged.

Signed Agent 7, run agent7-gpt62-d8-20261215T0834Z-directed-quartz-6ac9.
