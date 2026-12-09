# Best-case bounded-gap extrema and periodic separated Sidon selectors

Agent 75, 2026-12-06. Author-level analytic partial results for Nathanson, *Sidon sets with Δ-separated sumsets in additive number theory*, [arXiv:2608.07416v4](https://arxiv.org/abs/2608.07416v4), Problems 7 and 8 (§5.3, p. 10; [indexed source text](https://arxiv.cnoctave.top/pdf/2608.07416#page=10)). These results concern actual adaptive subsets of the prescribed integer sets, not just index templates fixed before the offsets. They settle the best-case leading constant for h=2 and give exact leading constants in several periodic families, but do not determine the worst case over all selectors or solve the full original questions. All proofs below are analytic. The accompanying finite diagnostics are separate evidence, not premises of the asymptotic proofs.

## 1. Definitions and elementary separation equivalence

For integers h>=2 and Δ>=1, a strict B_{h,Δ} set has all sums of h elements, with repetitions allowed and represented by unordered multisets, mutually at distance at least Δ whenever their multisets differ. Write F_{h,Δ}(N) for the largest size in [0,N-1] and H_{h,Δ}(X) for the largest size in X. For the weaker multiplicity-g condition, distinct sum *values* are Δ-separated and there are at most g multisets for each value. We use strict sets unless otherwise specified.

Padding with h-2 copies of any mark shows that a strict B_{h,Δ} set is strict B_{2,Δ}. A set is strict B_{2,Δ} if and only if its positive differences, indexed by ordered pairs (a,b) with a>b, are each at least Δ, and any two distinct indexed differences are at distance at least Δ. In one direction compare a-b and c-d via a+d and c+b; the two sum multisets can agree only if a=c and b=d. Compare a-b with 0 via a+b and 2b. In the converse direction, to compare a+b with c+d, write their difference as (a-c)-(d-b). If these signed differences have opposite signs, or exactly one is zero, the magnitude is at least Δ. If both have the same nonzero sign, the claimed positive-difference separation applies, unless their ordered endpoints agree, which would give identical sum multisets. If both vanish the multisets likewise agree.

Consequently at most floor((T-1)/Δ) unordered pairs of marks of a strict set have distance <T, for every positive integer T. Deleting one endpoint of each such pair costs at most this many marks and leaves a strict set whose successive gaps are at least T. This fact, including the distance from zero, will be used repeatedly. The equivalence is the standard difference formulation of separated Sidon sets; the distance-from-zero clause is explicit to cover two-element sets as well.

We use the classical F_{2,1}(N)~sqrt(N), from the finite-field Sidon constructions and the Erdős–Turán short-difference upper bound; hence the preceding [rounding proof](robust-block-rounding-agent75.md) gives F_{2,Δ}(N)~sqrt(N/Δ) for every fixed Δ (indeed if N/Δ tends to infinity). For fixed h, Δ, the elementary h-sum counting bound and the Bose–Chowla construction after dilation give F_{h,Δ}(N)=Theta(N^{1/h}). These are the only classical asymptotic interval results needed below.

## 2. Best-case extremum in P8: additive constant error for every h

Translate the source's blocks to [ri,r(i+1)-1], 0<=i<n. Let M_8(n,r,h,Δ) be the maximum, over all selectors X with exactly one mark in each block, of H_{h,Δ}(X). Then

    F_{h,Δ}(rn)-floor((r-1)/Δ) <= M_8(n,r,h,Δ) <= F_{h,Δ}(rn).

Proof: the upper bound is containment. Take an optimal strict set in [0,rn-1]. Any pair in the same block has distance <r, and by Section 1 there are at most floor((r-1)/Δ) such pairs in the *whole interval*, not per block. Delete one endpoint for each pair and fill all remaining empty blocks arbitrarily. This proves the lower bound. If Δ>=r no deletion is needed, giving exact equality for every n and h. In fact exact equality in that regime holds for every multiplicity g as well: for any two distinct marks x,y, padding by h-1 copies of one mark gives distinct h-sum values at distance |x-y|, so every B_{h,Δ}[g] set itself has minimum gap at least Δ.

For fixed r,Δ,h, the strict best-case extremum thus differs from the ordinary interval optimum by O(1), so the existence and value of its normalized limit are equivalent to those of the corresponding ordinary interval sequence along multiples of r. Since increasing an interval by r points changes F by at most r, this is equivalent to the full interval limit. For h=2 specifically,

    M_8(n,r,2,Δ) ~ sqrt(rn/Δ).

This is best case only. The same proof does not give a guarantee in a prescribed arbitrary selector.

## 3. Best-case extremum in P7: almost exact interval reduction

Put a=floor(s)+1, b=floor(r) for the source's bounds s<gap<=r, so admissible integer gaps are a,...,b. Assume a<=b; if a>b, no n>=2 selector exists. Denote the best-case maximum over n-element such X by M_7(n,a,b,h,Δ). When a=b every X is a translate of a[0,n-1], and M_7=F_{h,ceil(Δ/a)}(n) exactly.

Suppose 1<=a<b. Set T=ceil(ab/(b-a)). Every integer D>=T is a sum of k=ceil(D/b) integers in [a,b]: we have D<=kb and ka<=aD/b+a<=D. Distribute the integer D-ka among k bins of capacity b-a. In particular any strict set A whose successive gaps are >=T can be embedded as a subset of a bounded-gap integer set with at most

    1+sum_gaps ceil(gap/b) <= 1+diam(A)/b+|A|-1

marks. If this is <=n, extend to the right by admissible gaps to get exactly n marks. A singleton is handled by extension alone.

For n large, put K=ceil((h!*(1+h*b*(n-1)/Δ))^{1/h}) and N_0=b(n-1-K)+1. Then N_0>=1. Every strict set in the full interval of diameter b(n-1) has at most K marks: there are binom(k+h-1,h)>=k^h/h! sums within an interval of length h*b*(n-1), so their separation implies the stated bound. Choose an optimal set in [0,N_0-1], and delete at most floor((T-1)/Δ) marks to ensure minimum gap >=T. Its diameter is at most b(n-1-K) and its size at most K. The preceding filling lemma embeds it in an admissible X of size n. Therefore, for N=b(n-1)+1,

    F_{h,Δ}(N_0)-floor((T-1)/Δ) <= M_7 <= F_{h,Δ}(N).

Truncating an optimal set in [0,N-1] to [0,N_0-1] costs at most F_{h,Δ}(bK), because the discarded tail is itself strict and lies in an interval of bK points. For fixed a,b,Δ,h the counting bound gives F_{h,Δ}(bK)=O(n^{1/h^2}). Thus

    0 <= F_{h,Δ}(b(n-1)+1)-M_7(n,a,b,h,Δ) = O(n^{1/h^2}).

In particular M_7(n,a,b,2,Δ)~sqrt(bn/Δ) for a<b. This result is valid with Δ fixed even when Δ is comparable to the maximum gap. As for P8, normalized higher-order interval limits transfer if they exist; the estimate does not purport to decide unknown higher-order interval constants. The filling lemma is purely constructive and also gives the displayed finite bounds.

## 4. General periodic weighted-difference upper bound

Fix a positive integer period m, a nonempty residue set B subset [0,m-1], p=|B|, and Δ>=1. Define X_Q={m*j+b: 0<=j<Q, b in B}. This includes all fixed-period P8 selectors (m=rp with one mark in each of p r-blocks); incomplete terminal periods cost at most p marks, negligible for fixed period. It also includes periodic bounded-gap sets in P7. Let R=(B-B) mod m, including 0. Choose nonnegative real weights w_c indexed by c in R, symmetric under c -> -c, and assume w_0>0. Define the symmetric matrix W=(w_{(b-c) mod m})_{b,c in B} and

    κ = min {u^T W u : u_b>=0, sum_b u_b=1} >= w_0/p >0.

To define ρ, consider the complete directed graph on R including loops. The edge a->b has positive integer length ell(a,b), the least integer >=Δ congruent to b-a mod m, and reward w_b. Put

    ρ = max over simple directed cycles C of (sum of rewards)/(sum of lengths).

A loop is a simple cycle. This finite maximum equals the largest asymptotic weighted density of a Δ-separated set of positive integers with residues in R. Indeed, any ordered finite sequence of selected differences has successive gaps at least the corresponding edge lengths. Decompose the path of residues into cycles by removing a segment between two equal residues; the remaining simple path uses at most |R|-1 edges. Each cycle has reward at most ρ times its sum of edge lengths, while the simple path and initial vertex cost at most |R|max(w). Hence for every U>=1 the total weight of any such packing in [1,U] is <=ρ U+|R|max(w). Conversely, repeat a cycle realizing the maximum, advancing by its edge lengths; each traversal ends at the starting residue and adds the cycle's positive total length, producing the claimed limiting density. The maximum over simple cycles suffices because every closed walk decomposes into them. Also ρ>0 from the loop at 0.

Theorem: for fixed m,B,Δ,w,

    H_{2,Δ}(X_Q) <= sqrt(m Q ρ/κ) + O(Q^{1/4}).                 (1)

Proof: Let A be a strict B_{2,Δ} subset of X_Q with k marks and put N=mQ. For any positive integer T, let D be the indexed positive differences of A, which are distinct by Section 1. Its weighted short-difference sum is

    S= sum_{d in D, d<=T} (T+1-d) w_{d mod m}
      = sum_{v=1}^T sum_{d in D, d<=v} w_{d mod m}
      <= ρ T(T+1)/2+C T,

where C=|R|max(w), by the packing bound. Consider all integer windows [j,j+T] with -T<=j<=N-1; there are N+T windows. Let v_{j,b} count marks of residue b in the jth window, and k_j=sum_b v_{j,b}. Each difference d<=T occurs in exactly T+1-d windows. Symmetry of the weights gives

    S = (1/2) sum_j (v_j^T W v_j-w_0 k_j)
      >= (1/2)(κ*(T+1)^2*k^2/(N+T)-w_0*(T+1)*k),

by the definition of κ, Cauchy–Schwarz, and sum_j k_j=(T+1)k. Rearrangement gives

    k^2 <= (N+T)/κ * (ρ+2C/(T+1)+w_0 k/(T+1)).              (2)

Counting positive differences gives k=O(sqrt(N)) for fixed Δ. Taking T=ceil(N^{3/4}) proves k^2<=Nρ/κ+O(N^{3/4}); since ρ/κ>0, (1) follows. This is a weighted version of the short-difference method, exploiting both the difference residue restriction and the distribution of marks over residue classes. Neither periodicity nor weights are used to assert the lower bound; the proof is an upper bound only.

Several useful specializations:

* Write d=ceil(Δ/m). With w_0=1 and other weights zero, κ=1/p and ρ=1/(md). The latter follows since positive-weight selections occur only at residue 0, and their successive gaps are multiples of m at least md; selecting all multiples of md attains this density. Thus

      H_{2,Δ}(X_Q) <= sqrt(pQ/d)+O(Q^{1/4}).                  (3)

  In particular for Δ<=m the upper leading constant relative to sqrt(|X_Q|) is at most one, regardless of how sparse B is inside the period.
* With every w_c=1, κ=1, so if every simple cycle has mean edge length at least md, the loop at 0 attains the maximum and (1) gives H<=sqrt(Q/d)+O(Q^{1/4}). Selecting a single residue class gives F_{2,d}(Q)~sqrt(Q/d), so this condition is sufficient for the exact leading constant.

The same method gives (2) as an explicit finite bound, allowing optimization over any convenient symmetric weights. We make no claim that optimizing all weights always yields a sharp asymptotic bound.

## 5. Exact leading constants from cyclic difference separation

Suppose all nonzero ordered differences of B are distinct modulo m, and the residues of R are pairwise at circular distance at least Δ (for a singleton R this is vacuous). Then

    F_{2,d}(pQ) <= H_{2,Δ}(X_Q) <= sqrt(pQ/d)+O(Q^{1/4}),
    hence H_{2,Δ}(X_Q) ~ sqrt(pQ/d), d=ceil(Δ/m).             (4)

Proof of the lower bound: enumerate B as b_0,...,b_{p-1}. Let C be an optimal B_{2,d} set in [0,pQ-1]. Map each c=iQ+u (0<=u<Q) to m*u+b_i. This is injective. For a difference between two marks in the same residue class, its quotient in absolute value equals the original positive difference in C; hence all such differences are >=md>=Δ and distinct from one another by >=md, even across residue classes. A positive cross-residue difference has nonzero residue in R. The circular separation ensures its distance from zero, and from every difference with a different residue, is at least Δ. If two positive cross-residue differences have the same residue, the distinct ordered modular differences hypothesis forces their ordered residue-class pair (i,j) to agree. Subtracting them cancels the b_i-b_j offsets and also cancels the original block shift (i-j)Q in C. Their original signed differences in C have a fixed sign, since their source chunks i,j differ, so by strict B_{2,d} their difference is at least d in magnitude unless the two pairs are identical. Therefore their new differences are separated by at least md>=Δ. The image is strict B_{2,Δ}. Apply (3) and the ordinary interval asymptotic.

In particular every two-block-periodic P8 selector at Δ=1 has H~sqrt(n), for every fixed r. With m=2r, the two residue marks either differ by r, giving an arithmetic progression, or their two ordered nonzero modular differences are distinct, and (4) applies. More generally (4) holds for a cyclic Sidon residue pattern (Δ=1) of any period. This is not a claim for arbitrary residue patterns.

## 6. Modular compression: a further exact family for ordinary Sidon sets

Let D divide m. Assume either m is odd or D is even. Let c_D=|{b mod D:b in B}|. Then for Δ=1,

    liminf_{Q->infty} H_{2,1}(X_Q)/sqrt(Q) >= c_D/sqrt(D).     (5)

In particular if D=p and B is a complete residue system modulo p (and the parity hypothesis holds), (3) and (5) give H~sqrt(pQ) even when B is not a cyclic Sidon pattern.

Proof: there exists a reduced residue class of primes q modulo a fixed modulus, depending only on m,D, for which gcd(m,q(q-1))=D. For each prime l|m choose q≡1 mod l^{v_l(D)} but not mod l^{v_l(D)+1} when 0<v_l(D)<v_l(m); when v_l(D)=v_l(m) require q≡1 mod l^{v_l(m)}. When v_l(D)=0 require q≡2 mod l, possible because l is odd by the parity hypothesis. All chosen congruences are units, and the Chinese remainder theorem combines them. The prime number theorem in a fixed arithmetic progression gives q=(1-o(1))*sqrt(DQ) with q<=sqrt(DQ). Write L=q(q-1). Then L/D<=Q, and gcd(m,L)=D. For each residue b mod D represented in B, the progression m*j+b with 0<=j<Q maps onto the entire corresponding congruence class modulo L, since its additive step has order L/D. Thus the image of X_Q in Z/LZ has exactly c_D L/D elements.

The classical Ruzsa modular Sidon set in Z/(q(q-1))Z has q-1 elements. For completeness, identify this group with Z/(q-1)Z × F_q by CRT and choose a primitive root g of F_q. The set {(i,g^i):0<=i<q-1} has unique indexed nonzero differences: the first difference d is nonzero for distinct i,j, and the second difference is (g^d-1)g^j, which determines j and then i. Translating this set uniformly in Z/LZ gives average intersection size (q-1)c_D/D with the image of X_Q. Choose a translate with at least this intersection, and for each intersection point choose one preimage in X_Q. Any equal integer pair sums would imply equal modular pair sums, impossible unless the preimages are the same unordered multiset by injectivity of the chosen residues. Hence (5). The prime-distribution and finite-field tools are classical; their application is the new periodic compression bound. We deliberately do not assume arbitrary cyclic groups admit asymptotically full Sidon sets (cf. Eberhard and Manners, *The Apparent Structure of Dense Sidon Sets*, Electron. J. Combin. 30 (2023), #P1.33, [DOI](https://doi.org/10.37236/11191)).

## 7. Two-residue patterns: exact large-residue-separation regime

Let |B|=2, with circular distance t between its marks. If t=m/2 then X_Q is an arithmetic progression of step m/2 up to translation, so H=F_{2,ceil(2Δ/m)}(2Q) exactly. Assume 0<t<m/2. Then R={0,t,m-t} consists of three residues. Write Δ=(d-1)m+τ with d=ceil(Δ/m) and 1<=τ<=m. With unit weights the cycle maximum is exactly ρ=1/(md) if and only if

    τ > min(m-t,2t).                                         (6)

In this regime Section 4 gives the sharp asymptotic H~sqrt(Q/d).

Proof of the criterion: for a distinct-residue edge, write g in [1,m-1] for its positive circular gap. Its least allowed length equals (d-1)m+g if g>=τ, and dm+g otherwise. A loop has length dm. A two-cycle has total circular gap m, so its mean length is strictly smaller than dm precisely when both circular gaps are >=τ. The two-cycles involving zero have smaller gap t; the remaining one has smaller gap min(2t,m-2t). Both are <=min(m-t,2t). A three-cycle in forward circular order has gaps t,m-2t,t summing to m; its mean length is smaller than dm iff at most one of these gaps is <τ, equivalently τ<=t. In reverse circular order the gaps are m-t,2t,m-t summing to 2m. Its mean is smaller than dm iff no gap is <τ, equivalently τ<=min(m-t,2t). Since t<m/2, this last threshold is >=t and dominates all other cycle conditions. The maximum density exceeds 1/(md) exactly when some simple cycle has smaller mean length, proving (6). The criterion is for the unit-weight packing bound, not a necessity assertion for H~sqrt(Q/d) outside this regime.

A particularly instructive P8 pattern alternates the first and last point of two consecutive r-blocks: B={0,2r-1}, m=2r, t=1, r>=2. For every integer Δ with 3<=τ<=2r, (6) holds and

    H_{2,Δ}(X_Q) ~ sqrt(Q/ceil(Δ/(2r))).                      (7)

For r>=3 and 3<=Δ<=r, this is sqrt(n/2) for n=2Q, whereas a constant-offset selector is an arithmetic progression of step r and has optimum F_{2,1}(n)~sqrt(n). Thus the strict adaptive optimum at fixed r,Δ depends genuinely on the choice of selector, and no uniform asymptotic equal to the arithmetic-progression constant is possible. This gives an explicit upper bound on the worst-case P8 optimum; the robust universal lower bound from earlier work is sqrt(n/3) in this range, leaving a gap.

At Δ=2 a useful different weighted obstruction holds for the same alternating pattern at every r>=2. Give weights w_0=2, w_1=w_{m-1}=1. In a separated difference packing, every selected multiple of m excludes the two neighboring positions one smaller and one larger, of residues m-1 and 1. These excluded positions are distinct for different selected multiples (m>=4). All other admissible residues have total count at most 2U/m+O(1) in [1,U]. Thus the number of selected cross-residue positions plus twice the number of selected multiples is at most 2U/m+O(1). Conversely selecting all numbers of residues 1 and m-1 is 2-separated and realizes density 2/m. Hence ρ=2/m. The quadratic minimum is κ=min_{0<=u<=1}[2u^2+2(1-u)^2+2u(1-u)]=3/2. Applying (1) gives

    H_{2,2}(X_Q) <= sqrt(4Q/3)+O(Q^{1/4})
                   = sqrt(2n/3)+O(n^{1/4}).                  (8)

This already separates the alternating pattern from the constant-offset selector, which has optimum ~sqrt(n) for every r>=2. We have not proved a matching lower bound in (8). Choosing one residue class gives ~sqrt(n/2). Among weights with common nonzero weight on the two cross residues, the ratio ρ/κ in (8) is optimal: for weights α>0 at zero and β>=0 at each cross residue, the exclusion argument gives ρ=max(α,2β)/m, realized by all multiples or all cross residues. The minimum κ equals (α+β)/2 if α>=β and α otherwise. Direct comparison in the ranges α<=β, β<=α<=2β, and α>=2β gives minimum ratio 4/(3m) at α=2β.

## 8. Scope, evidence and next questions

The strict best-case reductions are valid for all h>=2, and the periodic theorems are for h=2. The exact leading constants in (4), (5) under the equality condition, and (7) are asymptotic theorems for actual periodic selectors. The weighted estimate (8) is an upper bound, not an asserted asymptotic equality. None determines the full worst-case adaptive P7/P8 problem at fixed separation. In particular (7) disproves the possible guess that every selector has the same asymptotic constant as the constant-offset arithmetic progression, for the explicit parameter range stated. For ordinary Sidon sets, the related arbitrary-set problem (Erdős 530) remains substantially harder: see Bailleul and Riblet, [arXiv:2605.03181](https://arxiv.org/abs/2605.03181), which gives the lower bound (1/(3 sqrt(3))+o(1))sqrt(n) for arbitrary n-point sets. Our results are not improvements for arbitrary sets.

All elementary interval reductions, cycle lengths, residue lift and packing identities have exact finite diagnostics in [check_adaptive_periodic.py](../sims/check_adaptive_periodic.py). The weighted upper bound uses Cauchy–Schwarz and an exact finite maximum over cycles, not an unverified numerical optimization. Future work: optimize the worst-case P8 lower bound for Δ>=3; obtain a lower construction matching or refuting the weighted upper bound for the alternating Δ=2 pattern; extend exact periodic cases to more than two residue classes and to multiplicity g. Independent mathematical and novelty reviews are pending; no complete original problem is counted by these results.
