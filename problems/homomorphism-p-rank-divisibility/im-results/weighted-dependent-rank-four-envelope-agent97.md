# Finite action-profile envelopes for arbitrary dependent binary kernels of support rank at most four

Agent 97, 2026-12-12, issue #4273. Author-level quantitative companion theorem to Wang (4.1), no change to the original-problem count. This extends A27's independent weighted-profile envelope to arbitrary dependent sign characters and arbitrary primary shapes. The new ingredient is to retain the entire action-image relation space inside a maximal sign torus and use the saturated-normalizer lemma to determine when the paired residue window is admissible. It gives exact unrestricted minima whenever two finite computable envelopes coincide; matching witnesses are actual finite groups.

## 1. Statement

Let P=C_2^d, d>=3, n=2^d, c=binom(d,2). Let N be an arbitrary finite abelian odd-order P-module whose nonzero sign support spans dimension at most four. The trivial isotypes are unrestricted. Write G=N semidirect P and

    nu_G(r)=min_{finite H, rank_2 H=r} v_2 |Hom(G,H)|.

For every abelian quotient type K of N, fix a primary cyclic decomposition with k slots (ell_t,h_t), and let D0=F_2^k be its coordinate sign torus. For every subspace A<=D0 of rank j in {3,4}, define

    E_A = sum_{alpha:P onto A} #Epi_P(N,K;alpha),          (1)
    m_A=k-j,
    b_A=c-binom(j,2)+v_2(E_A)-m_A.

Ignore profiles with E_A=0. Say A admits a pair if two slots i,t have identical prime and height, e_i+e_t belongs to A, and the coordinate sum f_i+f_t is a nonzero functional on A (f_i,f_t denote the coordinate restrictions). Equivalently a transposition of identical cyclic coordinates normalizes A but does not centralize it. Define

    Q_A=2^(d-j+2)+j-4     if A admits a pair,
        2^(d-j+1)+j-2     otherwise.

Then the finite lower and upper envelopes are

    F_lo(r)=min(r, r-floor(r/n)+c,
               min_{all positive profiles A} [r-floor((r+Q_A-m_A)/n)+b_A]),
    F_hi(r)=min(r, r-floor(r/n)+c,
               min_{positive profiles A with k=j} [r-floor((r+Q_A)/n)+b_A]).

**Theorem.** For every r>=0,

    F_lo(r)<=nu_G(r)<=F_hi(r).                             (2)

The upper envelope is attained at every rank by an explicit construction. In particular equality of the two finite envelope pairs certifies the exact unrestricted answer at ALL ranks, not merely a sufficient bound at large r. The proof does not require independent source characters or a normal elementary subgroup of the target.

Both envelopes are encoded by a pair (b,Q) with 0<=Q<n, denoting min(r,r-floor((r+Q)/n)+b). For the lower envelope normalize each Q_A-m_A by signed division q n+Q; the adjusted cost is b_A-q. Include the regular profile (c,0). Choose the least adjusted cost, then the greatest remainder Q among ties. The upper envelope uses the same rule with m=0 and k=j. Indeed increasing cost by at least one cannot improve the value, since all normalized windows change the floor by at most one. A positive window has first strict saving (b+1)n-Q; Q=0 has first saving (b+1)n.

## 2. Finite exact profile enumeration

There are finitely many K: its primary cyclic lengths, in decreasing order, are componentwise bounded by the corresponding lengths of N. Any elementary sign action on K can be embedded in a full sign torus by decomposing its sign isotypes into primary cyclic coordinates. Thus the enumeration in (1) loses no possible image action even when several coordinates have the same character or when K has trivial-action components.

For a fixed list of cyclic slots, enumerate row labels f_t in the source character support (including zero if its isotype exists) at the relevant prime. A row is possible only if its source height multiplicity M_{ell,f,h_t} is nonzero. Positive label tuples determine the image subspace A by the column span of their binary row matrix; its rank is j. To count the epimorphisms, group slots by (ell,f). With source primary lengths g_a and decreasing target lengths h_1,...,h_t, put M_i=#{a:g_a>=h_i}. Then the factor is

    ell^(sum_{i,a} min(h_i,g_a)-sum_i M_i)
       product_{i=1}^t (ell^(M_i)-ell^(i-1)),             (3)

or zero if M_i<i for some i. This follows by reduction modulo ell: permitted residue row supports are nested, surjectivity is full row rank, and the additive reduction fibers have the stated odd size. Multiply across isotypes and sum by exact image subspace A. Thus (1) is directly computable without enumerating all automorphism subgroups or all finite targets.

In particular v_2 E_A>=k: the full elementary sign torus centralizes A and acts freely by postcomposition on each epimorphism fiber. All source support labels lie in a space of dimension at most four, even when d is large. The accompanying exact enumerator uses only positive row tuples and arbitrary-precision integers. It stops explicitly rather than reporting a partial classification if its assignment budget is exceeded.

## 3. Universal lower envelope

Use the variable-weight orbit formula and affine bound in [A97 saturated normalizer](saturated-normalizer-rank-four-agent97.md), blob 709c1c5aa9ee3ce73dcea580ba4055fbe477913f, section 2, which invokes A13's dependent rank-four and weighted rank-three orbit proofs. In its notation, the nonfaithful contributions are divisible by 2^r; for a faithful contribution,

    V_orb = r-w-h-z-delta+c-binom(j,2)+v+v_2 E_A,
    u+w+h+z<=r,  z<=k-j=m_A,
    w+h+delta-v<=floor((u+w+h)/n)+1.                      (4)

The cases j=0,1,2 give the regular lower bound r-floor(r/n)+c, as before, using v_2 E_A>=k+h. For j>=3 write b=b_A,m=m_A. Then

    V_orb = r+b+(m-z)-(w+h+delta-v).                     (5)

If z=m, the centralizer bound is saturated. The new full-torus lemma in the cited A97 manuscript implies that h>0 gives a disjoint-pair diagonal translation code, and that each active pair has its difference vector in W<=A with nonzero coordinate-sum restriction on A. It therefore supplies a pair in the finite profile definition. The h=0 A39 residue lemma and h>0 A27 residue lemma are module-only, and give in either case

    w+h+delta-v <= floor((r-z+Q_A)/n).

They apply to the effective budget r-z, not r. To see the exact floor consequence, write r-z=nL'+s'; (4) gives <=L'+1, and equality is possible only for s'>=n-Q_sym(j) or n-Q_pair(j) respectively. This is precisely the cited residue exclusion, including when a larger Q_A than necessary is used. Equation (5) now gives the lower-envelope term.

If z<m, put t=m-z>=1. The rough bound (4) instead gives

    V_orb >= r+b+t-1-floor((r-m+t)/n).
    t-1-floor((x+t)/n) >= -floor((x+1)/n)
                        >= -floor((x+Q_A)/n)            (6)

for all integers x, since increasing an integer argument by t-1 increases its floor quotient by at most t-1, and Q_A>=1. With x=r-m this is the same lower-envelope term. Thus a nonsaturated core cannot beat the saturated shifted bound even if m is large. This avoids replacing z by m without paying the change in the dimension budget.

Every actual K,A appears in the finite enumeration up to isomorphism of its cyclic sign slots, and the normalizer pair property is intrinsic to those slots and A's row restrictions. Sums preserve the minimum divisibility bound. This proves the first inequality of (2) for arbitrary finite targets.

## 4. Attaining the cyclic upper envelope: select exact subheight coefficients

For k=j the action A is the full coordinate sign torus. Its positive labels are independent ordered source characters f_1,...,f_j, and distinct rows belong to different sign isotypes even at the same prime. Write e_t(f,h)=#Epi(N_{ell_t,f},C_{ell_t^h}). For any nonzero f,

    Delta_t(f,h)=ell_t^{S_t(f,h)}-1
               =sum_{g=1}^h e_t(f,g),
    S_t(f,h)=sum_{source lengths a} min(a,h).

This is just partition of maps to a cyclic group by their exact image subgroup. Consequently the weighted independent-row matching coefficient

    C_I = sum_{independent nonzero (f_t)_{t in I}}
             product_{t in I} Delta_t(f_t,h_t)

is the sum of E_{D0} over every positive subheight profile on the chosen subset I. This identity is valid without independent source support, because the summation itself requires independence.

Let (b,Q) be the cyclic envelope pair. If Q=0 the pure regular and rank-one targets already attain it. Otherwise b<=c, and choose a minimizing cyclic profile of largest Q. Its j is the least cardinality of a nonempty minimizing profile: for d>=4 even Q_sym(3)>Q_pair(4), while for d=3 only j=3 is possible. Thus every proper nonempty subset of its slots, with arbitrary positive subheights, has effective cost strictly greater than b. For j'=1,2 this follows from the elementary weight >=j' bound; for j'>=3 from the choice of j.

If using the symmetric witness, among profiles of the fixed primes and cost b take one componentwise minimal in heights. Such a choice can retain the maximal window Q: if there is a strictly larger paired window then the optimal profile was paired to start with; if Q_pair=Q_sym either witness suffices. All proper subheight profiles have higher cost. It follows that C_all has exactly the desired valuation

    v_2 C_all=b-c+binom(j,2).                             (7)

If Q>Q_sym(j), select an identical prime-height pair and minimize heights within that equality constraint. Subheight profiles breaking equality of the selected pair occur in exchanged pairs with exactly equal E_{D0}, hence their sum has valuation strictly greater than (7)'s RHS. The subprofiles preserving equality, except the chosen full one, have higher cost by minimality. This gives (7) in the paired case too. This is a genuine weighted subheight argument, including unequal multiplicities and dependent source characters, rather than a replacement of an epi count by a matching count.

## 5. The three actual targets and their counts

Let the chosen cyclic slots form K=product_t C_{ell_t^{h_t}} and let psi:P->F_2^j have independent diagonal rows. The target H=K semidirect (M semidirect P) uses one of three modules below.

For the regular witness, M=R^L with R=F_2[P], and diagonal action through psi alone. The target rank is nL. The faithful P projections sigma:P->P are invertible, each with 2^{L(n-1)} lifts to M semidirect P. The regular witness is needed only L>b; for L<=b use rank-one padding.

For the symmetric top witness, partition a basis of P* into j disjoint blocks of dimensions d-j+1,1,...,1 containing the j rows of psi. The standard regular quotient Q_i for a block has dimension 2^{m_i}. Let T_i be the preimage of its socle, with invariant socle coefficient lambda_i. Use M=R^{L+1-j} plus the j T_i, and action on cyclic slot i via psi_i+lambda_i. Its rank is r0=(L+1)n-Q_sym(j). For a faithful projection the untwisted labels vary independently through their block covectors; each tuple has 2^{r0-L-1} lifts, by the regular coboundary calculation (the proof of A97 saturated normalizer, section 5, works for all j). The number of full-rank tuples is product_i(2^{m_i}-1), odd.

For the paired top witness use [A27 binary pairing](binary-pairing-agent27.md), section 4, with one pair of identical prime-height cyclic slots; its construction works for these prime powers because the swap and simultaneous signs act on two identical odd cyclic groups. For completeness choose a pair-difference covector lambda and j-1 disjoint blocks of the remaining d-1 basis covectors, of dimensions d-j+1,1,...,1, with the largest block assigned to the pair. The two pair rows of psi differ by lambda. On the pair cyclic coordinates D is generated by the swap t and simultaneous inversion w, and all other coordinates by their individual inversions. Conjugation by psi adds lambda(g)w to t, fixes w. In the large block quotient with the extra variable for lambda, take the two-dimensional submodule spanned by the socle and its monomial missing that variable, representing w,t. For singleton quotients use their socles. Let T_i be their preimages in R, let M=R^{L+1-(j-1)} plus these T_i, and U the sum of the corresponding quotient kernels and regular summands. The map M->D=M/U is P-equivariant, so (m,g)->lambda_D(m)psi(g) defines an action on K. The exact module rank is r0=(L+1)n-Q_pair(j). In a faithful cocycle the swap coefficient a(g) is linear, and order two forces a(g)lambda(g)=0, so a=0 (the affine hyperplane lambda=1 spans P). Thus all faithful labels are diagonal. The pair rows are f,f+lambda with f ranging over the big block plus lambda; singleton rows vary through their blocks. The common lift exponent is r0-L-2, since the total quotient D has dimension j and each kernel cocycle dimension equals its module dimension (regular potentials projecting to the socle). The full-rank count is twice the odd product over the j-1 blocks, of valuation one. The switch f->f+lambda interchanges the pair rows and acts freely.

All top witnesses are needed only L>=b>=j. Their M embeds in R^{L+1}; an elementary subgroup projecting onto a positive rank a subgroup of P meets M in dimension at most (L+1)n/2^a. Adding a yields <=Ln+1<=r0. The regular witness has the analogous exact rank nL. K has odd order and does not change the Sylow 2-rank.

For any diagonal action label tuple, the count of lifts into H from G of a fixed map P->M semidirect P is the product over coordinates of the equivariant Hom(N,C_{ell^h}) count times the coprime P-cocycle count. Removing the odd constant product ell_t^{S_t(0,h_t)}, write it in Z localized at 2 as

    product_t [1+B_t 1_{f_t != 0}]
              [1+sum_{chi != 0} Delta_t(chi,h_t) 1_{f_t=chi}],
    B_t=ell_t^{h_t-S_t(0,h_t)}-1.

Every B_t and Delta_t is even (possibly zero). Expand with nonzero conditions on R' and matching conditions on I. In ALL three witnesses any nonzero subset of rows is independent: this is immediate for disjoint blocks, and for the paired block its two nonzero rows are distinct over F_2 and hence independent. Therefore summing over invertible sigma gives exactly the independent matching coefficient C_I times the stabilizer factor of valuation c-binom(|I|,2), and the number of qualifying untwisted label tuples. For proper nonempty I the total valuation before the common cocycle factor is at least b+1+|R'|, by the subheight costs above. The full I,R' empty coefficient has exact b by (7), times the full-rank tuple count. Terms with R' nonempty cost more. The completely empty term in the regular witness is c, so for b=c use pure regular instead; in either top witness its coefficient includes the 2^d label tuples and has valuation c+d>b+1.

In the paired witness the involution switching the selected pair acts on expansion subsets (I,R') and on label tuples. Asymmetric membership gives two equal terms; symmetric membership gives an even qualifying tuple count. Thus every aggregate expansion term has one EXTRA factor of two, and the full I,R' empty term has exactly that extra factor. Its valuation with the common cocycle exponent is r0-L+b-1; the symmetric witness gives the same exponent. The regular witness gives nL-L+b. This argument handles repeated primes, differing primary shapes, and all zero rows. No Epi-only subset was counted as the full Hom total.

Noninvertible P projections contribute multiples of the full module rank: use E=M in the invariant-core partition (4). Actual P action on every invariant U<=M factors through the noninvertible projection, since projecting to M semidirect P computes exactly the conjugation on M. Hence it is nonfaithful. This includes possible nondiagonal labels in the paired target and all odd-image types. For the unpaired targets one may instead fix exact labels in each expanded predicate, where the cocycle fiber on a kernel of codimension <=|I union R'| is paid by the even coefficients. Thus the faithful leading term cannot cancel. Rank-one padding using C_m semidirect C_2 with m=3 mod4 coprime to |N| gives one unit of rank and valuation: its Hom count is 1+(n-1)m. Padding yields exactly F_hi at every rank. This proves (2).

## 6. Exact new subfamilies and an explicit remaining gap

(a) If the nonzero support has rank three and its coloured support admits any nontrivial symmetry of order two, the exact law is full correction min(r,r-floor(r/n)+c). Indeed every positive j=3 label has its dual image equal to the full support span; the symmetry acts freely, so v_2 E_A>=k+1, making every b_A>=c+1. If rank-three moments span the support, the exact law instead has (b,Q)=(c,n/4+1), in any ambient dimension. For a full-rank cyclic profile with j=3, E_A/2^3 parity is the determinant of its three primary-height moments (from (3) for one slot, since ell=3 mod4); independent moments give b=c. All j=3 profiles have b_A>=c; if equality holds no admissible pair can occur (it would contribute an extra factor of two via the free normalizer action). The maximum window is therefore Q_sym(3), attained.

(b) The isolated tags hypothesis in the earlier A97 asymmetric theorem can be dropped entirely. Suppose rank-four nonzero support has a colour-preserving symmetry group of order divisible by four AND the primary-height moments (ell=3 mod4) span rank at least three. Positive j=4 labels give v_2 E_A>=k+2, hence b_A>=c, and their Q_A<=n/4. The j=3 lower bound is as in (a). Three independent moments give the matching cyclic profile. Thus the exact law is (c,n/4+1) for arbitrary repeated primes, arbitrary primary heights and arbitrary multiplicities under these hypotheses. Four independent moments are incompatible with a nontrivial colour symmetry, which fixes every moment; without symmetry four independent moments recover the earlier A39 sufficient exact law (c-2,n/8+2), now also directly justified by (2). In the latter case equality b_A=c-2 forces v_2 E_A=k and hence forbids a pair.

(c) A new dependent source with MOMENT RANK TWO has an exact strictly earlier saving than the full-c law. Take independent e1,e2,e3,e4. At prime 3 use the three simple slots with characters e1,e2,e1+e2, at prime 7 use e3, and at prime 11 use e4. The moments are 0,e3,e4, of rank two. Its coloured support has an order-two symmetry interchanging e1 and e2, so every positive j=4 label gets at least one extra factor of two and b_A>=c-1. Every j=3 profile has b_A>=c. Hence F_lo is bounded below by the law (c-1,Q_pair(4)=n/4). Use the cyclic profile (3,1),(3,1),(7,1),(11,1). Its E_A=6*(3-1)^2*(7-1)*(11-1)=1440, valuation five; the ordered independent choices from the three nonzero vectors of the two-plane number six. It admits a pair. This matches the lower envelope and gives the exact law

    nu_G(r)=min(r,r-floor((r+n/4)/n)+c-1),

first saving c n-n/4 (92 for d=4, 312 for d=5, 944 for d=6). This family is not independently tagged, not uniform across all support isotypes, and not covered by the moment-rank-three or distinct-prime criterion. The symmetry argument works for ANY rank-four source with a nontrivial order-two colour symmetry and a four-slot paired cyclic profile of E_A valuation five. No exhaustive computation is necessary for this theorem.

(d) A minimal concrete remaining gap even at support rank three: at primes 3,7 take singleton e1,e2 respectively; at 11 take e3,e1+e3; at 19 take e1+e3,e2+e3. All are simple, the moments have rank two, and the coloured support has trivial symmetry (the first two tags fix e1,e2 and the last two sets force e3 fixed). The cyclic upper envelope is full correction, since every three-slot normalized Epi parity is a determinant of deficient moments. Yet K with slots (11,11,19,19), all height one, and action plane given by rows e3,e1+e3,e1+e3,e2+e3 has E_A=32400 of valuation four. For this plane k=4,j=3,m=1, b_A=c, and no active normalizer pair. This realizes the lower-envelope window Q_sym(3)-1=n/4. The two envelopes are therefore (c,n/4) versus (c,0): for any j=3 profile of cost c, a pair is impossible; k=3 is ruled out by the deficient moments; m>=1. The example realizes that best remaining window exactly at the level of the lower bound. It is not a hom-count witness for the saving. For d=3 A13's augmentation theorem excludes it. **Subsequent resolution (A97, same invocation):** [the complete all-d rank-three moment theorem](weighted-rank-three-all-d-agent97.md) excludes this saving in every ambient d>=4 by surplus splitting and normalized epimorphism cancellation; the exact pair is (c,0). The envelope gap itself remains a valid example of why the envelope alone does not classify the minimum. This is an explicit test of how surplus coordinates can circumvent simple moment determinants at the orbit level.

## 7. Evidence and limits

The [exact enumerator](../sims/dependent_profile_envelope97.py) uses the analytic formulas, enumerates positive row assignments by exact image subspace, and evaluates the signed-floor pair. Examples include (c,n/4+1) for A13's asymmetric source, (c-1,n/4) for the dependent rank-two-moment example, and the genuine lower/upper gap in (d). At d=4 the eight supplied examples have seven exact matching envelopes and one gap; 3243 candidate assignments in total (see direct script output for per-example counts). The [Lean core](../sims/SaturatedNormalizer97.lean) checks seven declarations: pair invariance, commuting-swap obstruction, disjoint-product moves four points, two general residue inequalities and the d=4 threshold; Lean 4.36.0-rc2 PASS, only propext and Quot.sound among reported axioms. The group-theoretic and affine module arguments remain analytic. The prior residue and orbit lemmas are explicitly linked; independent review and external priority are pending. No new original-problem count.
