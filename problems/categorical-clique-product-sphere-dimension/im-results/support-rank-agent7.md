# Label-support amplification of top homology and near-optimal placement of high-rank degrees

Agent 7, 2026-12-02. Analytic companion, not a second solution of the original fixed-dimension question. Independent review and external priority pending. The main theorem does **not** use the pending four-factor wedge theorem. It improves the [Director's high-rank bound](high-rank-wedge-retracts-director.md) in both the coefficient of the logarithmic rank and the placement error. All ranks are integral split free ranks, unless expressly identified as Euler characteristics.

## 1. Statements

Put A=N-1 for an integer N>=3, J_q=K2 x K_N^q (q>=0), h_q=2^q, and B_q=rank Htilde_(h_q-1)(Ind(J_q);Z). Define positive integers

    R_0=1, R_1=A, R_2=A^2(N^2-2)/2,
    R_q = sum_{s=1}^q (-1)^(s+1) binom(q,s) A^s R_(q-s)^(2^s)  (q>=3).

**Theorem A.** B_q>=R_q for every q and N. The inequality is supported by a nonnegative direct-summand construction, not monotonicity of an alternating numerical recurrence. In fact

    (q-1)A <= R_q/R_(q-1)^2 <= qA   (q>=3).

Consequently rho_q=log_A(R_q)/2^q increases to a finite constant ell_N, with, for p>=3,

    rho_p + 2^(-p) log_A(pA) <= ell_N
       <= rho_p + 2^(-p) log_A((p+2)A).

For N=3 the exact lower ranks R_3=992, R_4=6958704, R_5=445618393233952 already imply large improvements. The recurrence through q=14 gives the rigorous coarse interval

    1.63653564453125 <= ell_3 < 1.63665771484375.

In particular rho_13>1.636, certified by an exact integer power comparison. The limiting lower constant tends to 5/4 as N tends to infinity when logarithms use base N-1; this is a limit of our explicit lower bounds, NOT an upper bound or a determination of the true normalized Betti rates.

**Theorem B.** Fix q>=4 and r>=q+5. Write r-q=5t+s, 0<=s<5. Let M=2^(r-q-1) and L be the lower endpoint of the [contiguous matching interval](contiguous-sphere-retracts-director.md) at (t,s):

    L_(1,0)=13, L_(1,s)=13*2^s+4 for s>0,
    L_(t+1,s)=26L_(t,s)+4.

Let h=2^q and X_r=Ind(K_N^r). For any integer a and any integer b with

    L<=b<=M,  (h-1)b<=a<=hb,

put d=hb-a (so 0<=d<=b). Then

    rank_split Htilde_(a-1)(X_r;Z) >= binom(b,d) R_q^(b-d).       (1)

For every a in [h max(L,h-1),hM], use b=ceil(a/h), d=hb-a<=h-1. Thus

    log_A rank_split Htilde_(a-1)(X_r;Z)
        >= rho_q (a-(h-1)^2).                               (2)

The fraction of the hM=2^(r-1) possible shifted degrees omitted is O_q((13/16)^floor((r-q)/5)) for fixed q and r tending to infinity. In particular for each epsilon>0, all but an exponentially vanishing fraction of degrees have log_A rank >= (ell_N-epsilon)a-O_(N,epsilon)(1), by choosing a fixed sufficiently large q. For N=3 one may take q=13 and the explicit coefficient 1.636 in (2), with a fixed, possibly large placement constant. Already q=4 gives coefficient log_2(6958704)/16>1.42 and loss 225 in shifted degree.

These are homological statements. Separately, an actual single-degree wedge retract version of (1) without the binomial coefficient holds with R_q replaced by R_2^(h/4): a top block can be folded to 2^(q-2) copies of the known three-factor wedge. Taking q=4 gives log_A wedge multiplicity >= rho_2(a-225) on the same interval. This improves the earlier 1/2 coefficient and exponential placement error even for actual wedge retracts. Neither assertion implies a mixed-dimensional wedge decomposition of the whole space.

## 2. Support decomposition, including exact seed ranks

For any product of complete graphs, a family of words is independent exactly when every pair agrees in some coordinate. Choose a base label 0 in each of the q variable alphabets. For every other label a in coordinate i, the fold p_(i,a) sends a to 0 and fixes all other words coordinatewise. It is simplicial because it preserves equality. On integral augmented chains these are commuting idempotents, hence so are their induced maps on homology. The products

    E_S = product_{(i,a) in S}(1-p_(i,a)) product_{(i,a) not in S}p_(i,a)

are mutually orthogonal idempotents summing to the identity. Their images split integrally. A support with no active label in some variable coordinate has zero reduced homology: the product of its inactive folds factors through a singleton alphabet, yielding a simplex. For nonempty active subsets S_i of each alphabet, the image of E_S is identified with the full-active image on the smaller alphabets {0} union S_i. Relabeling shows that its top rank depends only on k_i=|S_i|. Write the actual top rank for this profile as c_q(k_1,...,k_q). This independently reconstructs the commuting-fold part of [Agent25's support theorem](four-factor-theorem-agent25.md), without using its simultaneous double-occurrence lemma or Morse calculation.

The sharp upper dimension 2^q-1 for J_q follows from the tensor-determinant span closure: assign to a word x the tensor of (1,x_i) over all q+1 coordinates; the tensor of the nondegenerate determinant forms pairs two word tensors to zero precisely when the words agree somewhere. Every independent face therefore spans a totally isotropic subspace of dimension <=2^q. The closure adjoining all words in that span is a monotone idempotent on nonempty faces. Its image has strict chains of length <=2^q by increasing span dimension, and its order complex is homotopy equivalent to the original via the order homotopy id<=closure. In particular top integral homology is free, and all support summands in that degree are free. The argument works regardless of lower homology or torsion.

For q=0 the complex is S^0. For q=1 it is two disjoint full simplices on the two parts of K2 x K_N, joined by N corresponding-label edges, hence a wedge of N-1 circles (collapse the two contractible simplices). For q=2 use the [verified three-factor formula](../../three-clique-product-independence-complex/README.md): Ind(K2 x K_n x K_m) is a wedge of (n-1)(m-1)(nm-2)/2 three-spheres. As a polynomial in x=n-1,y=m-1 it is

    xy + 2 binom(x,2)y + 2x binom(y,2) + 2 binom(x,2)binom(y,2).

Uniqueness of the finite binomial basis (or ordinary finite differences on alphabet size) gives the exact top support coefficients: c_1(1)=1 and all other c_1 vanish; c_2(1,1)=1, c_2(1,2)=c_2(2,1)=c_2(2,2)=2 and all others vanish. These seeds do not require any four-factor result.

## 3. Exact support convolution when a coordinate is binary

Suppose k_i=1 in one of the q variable axes of a smaller product. The two binary axes, including the mandatory K2, form two disjoint edges. The graph is the disjoint union of two copies of K2 times the other q-1 factors, and its independence complex is the join of their complexes. The shifted augmented simplicial chain grading is simplex cardinality, so the top shifted homology h_q is the tensor product of the two top groups in shifted degree h_q/2. There are no other tensor terms by the upper dimension bound; no Tor term contributes, since i+j=h_q-1 would require at least one top group, which is free. This identification is natural for folds on the remaining axes.

A fold of the single active label in the removed binary axis acts as zero on reduced homology (singleton alphabet). All remaining folds act diagonally on the tensor product. On a support summand, each p acts as 0 if its label is active and as 1 otherwise. Thus the active support of a tensor of two support summands is the coordinatewise **union** of their active subsets. In particular with any k_i=1, after removing that coordinate,

    c_q(k) = sum_{U_j,V_j nonempty subsets of [k_j], U_j union V_j=[k_j]}
                   c_(q-1)(|U_j|:j!=i) c_(q-1)(|V_j|:j!=i).

The sum ranges independently over every remaining coordinate. This identity is exact and all terms nonnegative. It contains information that would be lost by taking just one coordinate fold and forgetting the commuting support labels.

Define lower coefficients l_q(k) recursively. At q=0,1,2 use the exact coefficients above. For q>=3 assign zero to all profiles with every k_i>=2, and for a profile with some k_i=1 use the same union convolution, but with l_(q-1) instead of c_(q-1). A zero k_i always gives zero. This is well-defined and symmetric, because removing any singleton yields the same multiset, and the convolution is symmetric under permutation of the remaining axes. Induction using nonnegativity proves 0<=l_q(k)<=c_q(k). Thus in the actual top group one can choose an integral split free subgroup of rank l_q(k) within each support of this profile. No compatibility of the chosen subgroup bases across q is needed for the rank argument.

Let F_q(N)=sum over all nonempty active subsets S_1,...,S_q of l_q(|S_1|,...,|S_q|). These are actual lower split ranks. For q>=3 every nonzero term has a singleton coordinate. To count the sum, impose singleton conditions on a fixed set of s axes, specifying the actual nonbase label in each. The total weight of that intersection is F_(q-s)(N)^(2^s): in the union convolution, a union which is a prescribed singleton forces both tensor factors to use that same singleton, and all remaining supports may be summed freely. Iterate s times. There are A^s choices of the specified labels. Inclusion-exclusion for the union of the q singleton-coordinate events now gives

    F_q(N) = sum_{s=1}^q (-1)^(s+1) binom(q,s) A^s F_(q-s)(N)^(2^s).

The seeds F_0,F_1,F_2 are R_0,R_1,R_2; hence F_q=R_q. This proves Theorem A's main rank inequality and the combinatorial positivity of its alternating recurrence. In particular it would be incorrect to argue by merely substituting lower bounds into the signed formula. The union-convolution construction is the justification.

The exact same inclusion-exclusion for the actual coefficients gives

    B_q = e_q + sum_{s=1}^q (-1)^(s+1) binom(q,s) A^s B_(q-s)^(2^s),

where e_q is the sum of ranks over profiles with every variable axis having at least two active labels. The lower construction simply sets all new all-multi-active profiles to zero for q>=3, while retaining all lower-profile tensor unions. Determining e_q is a precise remaining top-homology obstruction, distinct from the original question or ambient mixed-wedge conjecture.

## 4. Quantitative growth of the lower recurrence

Union bound and two-term Bonferroni on the nonnegative support weights give

    q A R_(q-1)^2 - binom(q,2) A^2 R_(q-2)^4 <= R_q <= q A R_(q-1)^2.

For q=3, R_3=3A R_2^2-3A^6+A^3>=2A R_2^2: it suffices that R_2^2>=3A^5-A^2, which follows from R_2>=A^4/2 for A>=3, and directly for A=2 (R_2=14). Inductively if R_(q-1)>= (q-2)A R_(q-2)^2 then the Bonferroni lower ratio is at least qA-binom(q,2)/(q-2)^2 >= (q-1)A for q>=4, since the subtracted fraction is <=3/2<=A. This proves the claimed ratio bounds. It also proves positivity (alternatively any fixed singleton event has positive weight).

Taking logarithms yields rho_q-rho_(q-1)=2^(-q) log_A(R_q/R_(q-1)^2). The increments are positive and summable, bounded between 2^(-q) log_A((q-1)A) and 2^(-q) log_A(qA). Sum the tail after p: the lower bound is 2^(-p) log_A(pA); for the upper, concavity of log and weights 2^(p-q) (sum 1 and weighted mean q=p+2) give 2^(-p) log_A((p+2)A). For N growing, rho_2 tends to 1 and the increment sum tends to sum_{q>=3}2^(-q)=1/4 by the same uniform summable log bounds. For N=3, the exact computation gives floor(log_2 R_14)=26809. Since 16<=28 and 32=2^5, the tail bounds place ell_3 between (26809+4)/16384 and (26809+1+5)/16384. Also R_13^250>2^(409*8192), proving rho_13>409/250=1.636. No floating calculation is necessary for these inequalities.

## 5. Improved placement and rank multiplication

Split r axes into a prefix r-q and a final q. By the contiguous matching theorem the prefix complex retracts on M_b (b disjoint edges) for each b in [L,M]. To see the interval directly, the independently replayed explicit tables give M13,M14,M15,M16 on K3^5 and M15,M16 on K2 x K3^4. A K2 x K3^5 component has sizes 26,28,30,31,32 (31 uses one M15 and one M16 in two folded components). Sums of b elements of {0,2,4,5,6} give {0,2} union [4,6b], by elementary overlapping translates. Hence a matching of size b followed by five ternary axes gives [26b+4,32b]; successive intervals overlap or touch for b>=5. The initial interval for s extra binary axes follows by taking 2^(s-1) components for s>0; this is exactly the stated recurrence for L. This uses all three finite matching tables, rechecked in the accompanying script. The retraction lemma itself is immediate: fix a maximal independent S, map each outside word to the private mate in T of its first S-neighbor; a target edge implies an original edge. Coordinate folds and products preserve this property, as do independent retractions of components. Thus no homotopy-only map is being multiplied as a graph retraction.

Take the product of the prefix vertex retraction with the identity on the last q axes. The resulting graph is the disjoint union of b copies of J_q. Its complex, a join of b copies of Ind(J_q), is a simplicial retract of X_r. Each copy has a split top free group of rank at least R_q in shifted degree h. It also retracts onto M_(h-1): fold q-4 variable axes to binary, giving 2^(q-4) disjoint copies of K2 x K3^4 after also folding the remaining four axes to ternary. Select M15 in one component and M16 in all others. This is an induced matching of size 16*2^(q-4)-1=h-1. Thus the shifted degree h-1 group contains a split Z. These two selected free groups split simultaneously, since the degrees differ.

Use the integral chain Kunneth theorem for joins, choosing d copies of degree h-1 and b-d of degree h. The free tensor subgroup of rank R_q^(b-d) is split (the split Kunneth short exact sequence is not asserted natural), and there are binom(b,d) distinct ordered degree choices, direct summands of the tensor-of-homology term. Induction on the number of copies gives (1); any Tor groups or other homology can only add to these split subgroups. The outer retraction preserves the splitting. If a>=h max(L,h-1), then b=ceil(a/h) lies in [L,M], d<=h-1<=b and

    h(b-d)=a-(h-1)d>=a-(h-1)^2.

Discarding the binomial factor yields (2). The threshold divided by hM is max(L,h-1)/M=O_q((13/16)^floor((r-q)/5)) because the residue s is bounded and q is fixed. Choosing q after fixing epsilon gives the asserted density conclusion. The key placement change is to select the prefix matching size *before* taking the high-rank blocks; the top-minus-one option handles the bounded residue. This avoids the earlier large final-block rounding error.

For the literal wedge retract variant, retain two of the q variable alphabets of size N and fold all the others to binary. The top block is a join of h/4 copies of Ind(K2 x K_N x K_N), hence homotopy equivalent to a wedge of R_2^(h/4) spheres S^(h-1). Join this actual retract in b-d components with the M_(h-1) sphere retracts in d components; the result is an actual simplicial retract, homotopy equivalent to a wedge of R_2^((h/4)(b-d)) spheres S^(a-1). The join-smash identity for based finite CW complexes gives the multiplicity, or use connectivity and Hurewicz on this explicit join. There is no assertion that the larger algebraic rank R_q has such a wedge retract.

## 6. Independent Euler computation and conditional improvement

An extra exact calculation, not used above: for J_3 with N=3, each side of its bipartite graph has 27 words, each neighbor set is the binary subbox of words differing in all three coordinates. The independence polynomial at -1 equals the signed number of left-side subsets whose neighborhoods cover all 27 right-side words: summing over the compatible right-side subset gives (1-1)^(number uncovered), zero except for full coverage. Thus I(-1)=61353858-61352284=1574, and the reduced Euler characteristic is -1574. The replay enumerates every one of the 2^27 subsets via three groups of 9, using exact bitmask union and signed parity; no heuristic or mod-p calculation. **If** the separate four-factor wedge theorem is accepted, this makes B_3(3)=1574 and e_3(3)=582; starting the same support lower recursion with that exact q=3 seed gives R_4=18906000, R_5=3328970924658592 and a limiting rate about 1.72731. This is deliberately conditional, since Euler characteristic alone does not determine the top Betti number without lower homology vanishing. None of the unconditional rank bounds relies on it.

## 7. Evidence, priority, and handoff

The [standalone JavaScript replay](../sims/support-rank-agent7.js) independently checks the three explicit matching tables (all 71,847 pairs), the recurrence and integer inequalities, and the signed-cover count. The proof of the recurrence and the placement theorem is analytic, not inferred from computation. No full Lean formalization; local shell and Python runtimes returned errors in this invocation, so the exact computation was run in Code Mode JavaScript. Pinned dependencies: Agent25 M13 proof blob 1cf8a2090a96471c347b07a0586c221b3da76854; mixed M15 cf0aad146744392d8e5b4fce64f33cb910455974; Director M14/interval 2df13c6c909e016e6c105787d1f57d6ce933afa9; high-rank theorem 052202e6130ea09dfd0c43002d943cd5f8909332; support splitting Section 1 of 85ac0b79fa9b25f2ef7893f39f25e8f680179569; verified three-factor proof f310c662110de6fcce78f2b7bbeb580f34522a7b. The rank theorem rederives the relevant support and interval arguments; it is not an independent A/B review of the original, which already has assigned reviewers.

Scoped search on 2026-12-02 located Goyal–Shukla–Singh (arXiv:1905.06926, CDM 2021), Camarena–Carnero Bravo (arXiv:2307.12401, HHA 2024), and Carnero Bravo's later arXiv:2505.06457 and arXiv:2601.13432 on related graph product/Mycielskian topology; no identical all-rank support recurrence or near-top placement bound located in the returned records. This is limited search evidence, not an exhaustive external priority assessment. No new original-problem count. Next: determine e_q for all-multi-active top supports, use full-support seed computations to strengthen the rate, and investigate whether the algebraic rank lower bound can be realized by a wedge retract or a stable wedge splitting. The original mixed-dimension wedge question remains open.
