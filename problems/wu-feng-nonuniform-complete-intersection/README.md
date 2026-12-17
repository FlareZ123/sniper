# Wu–Feng Problem 4.2: arbitrary nonuniform biased t-intersection

**Status (2026-12-15): negative answer to the proposed Frankl-family maximum, exact first-failure dimension, and exact fixed-codimension algorithm. Author-level results, independent review required.** The unrestricted closed-form maximum remains an open target. No new internally verified count. In particular the 2026 paper itself already settles the star regime, and the t=1 all-bias maximum has earlier weighted-complement-pair characterizations; do not claim those as new.

## Source and exact target

Yongjiang Wu and Lihua Feng, *The Suda–Tanaka–Tokushige conjecture for p-biased intersecting families*, [arXiv:2606.26521v1](https://arxiv.org/abs/2606.26521), 25 June 2026, [Section 4, Problem 4.2](https://arxiv.org/html/2606.26521v1#S4). Given 1>p_1>=...>=p_n>0, take the independent product measure on subsets of [n], with inclusion probabilities p_i. A family is t-intersecting if every two members have at least t common elements (including self-pairs). Problem 4.2 asks for the maximum measure of such families and specifically whether it equals the largest measure of the prefix Frankl families

    F(t,r)={A subset [n]: |A intersect [t+2r]| >= t+r},
    r>=0, t+2r<=n.

There is no all-p_i<=1/2 hypothesis in this problem. Theorem 1.2 of the same paper gives the exact maximum M=prod_{i<=t}p_i when p_(t+2)<=1/(t+1), not a new solution here.

## 1. Strict counterexample to the proposed maximum

Take t=1, n=4 and p=(3/4,5/8,5/8,5/8). Let H consist of sets that either contain 1 and at least one of 2,3,4, or contain all of 2,3,4. Any two sets of the first type intersect at 1, any mixed pair intersects among 2,3,4, and two sets of the second type intersect there too. Its mass is

    mu(H)=(3/4)[1-(3/8)^3]+(1/4)(5/8)^3
         =395/512.

The only admissible r are 0 and 1. Their probabilities are

    mu(F(1,0))=3/4=384/512,
    mu(F(1,1))=Pr(at least two successes with p=(3/4,5/8,5/8))
              =95/128=380/512.

Both are strictly smaller. This is a literal negative answer to the particular Frankl-family prediction, not a purported counterexample to Theorem 1.2.

For every t>=1 the failure already occurs at n=t+3. Use t-1 leading probabilities a_t=1-1/(100t), followed by the above four probabilities, and require all the leading t-1 coordinates together with H on the last four. The family is t-intersecting. Its measure is a_t^(t-1)395/512 >=(99/100)395/512>3/4 (Bernoulli's inequality; when t=1 the leading product is empty). The star F(t,0) has measure <=3/4. The only other admissible r=1 requires t+1 successes among the first t+2 coordinates. Forcing the first t-1 coordinates to 1 can only increase its probability, and leaves the event of at least two successes in the first three of the four tail coordinates. Its measure is therefore <=95/128<3/4.

This is the smallest possible failing dimension. If a family contains a t-set, all members contain it, and its mass is <=M, attained by F(t,0). Otherwise all its members have size >=t+1. For n=t or t+1 the full remaining family is empty or consists of the full set and has mass <=M; for n=t+2 the family of all sets of size >=t+1 is itself t-intersecting and is F(t,1). Hence n<=t+2 always satisfies the proposed maximum.

## 2. Exact formula for n=t+3

Put d=n-t=3. Complement each member A to X=[n]\A. The condition becomes |X union Y|<=3 for all pairs. Let P=prod_{i=1}^n p_i and w_i=(1-p_i)/p_i, so 0<w_1<=...<=w_n. The mass of a complement X is P prod_{i in X}w_i. Because weights are positive an optimum is inclusion-maximal among compatible families.

If a 3-set occurs, every complement is a subset of it, and the optimum of this type is M. Otherwise every complement has size <=2; all empty and singleton complements can be added (they have union size <=3 with every other). The allowed 2-sets form a pairwise-intersecting graph. Every such edge family is contained in a full star or triangle: if two distinct edges ab,ac occur and there is no common vertex, an edge missing a must be bc. Every edge meeting these three lies in the same triangle. A family with at most one edge has a common vertex. Thus, writing S=sum_i w_i, the exact maximum is

    max{ M,
         P[1+S+w_n sum_{i<n} w_i],
         P[1+S+w_(n-2)w_(n-1)+w_(n-2)w_n+w_(n-1)w_n] }.

The second value is F(t,1). Indeed the full complement-edge star at j corresponds exactly to requiring at least t+1 successes outside j. It is maximized at j=n since the difference in edge sum between centers n and j is (w_n-w_j) sum_{i notin {n,j}} w_i>=0. A full triangle is maximized on the three largest odds, i.e. the three smallest probabilities. Every type is realized by a compatible family. This establishes the exact maximum at the minimal failure dimension for all t and all probability vectors, not just for the explicit witness.

Further, if p_n<=1/2 the triangle never strictly improves on both Frankl candidates. For clarity write inclusion odds a_i=p_i/(1-p_i), A0=prod_{i<=t} a_i, L=sum_{i<=t}1/a_i, and c=a_(t+1)>=d'=a_(t+2)>=e=a_(t+3). Factor out the positive Q A0, where Q=prod_i(1-p_i). Directly comparing the triangle and the star F(t,0) yields difference c d' e L-1; comparing the triangle and F(t,1) yields e-c d' L. (For the first comparison, only the core t-set is lost and the n-1 sets missing one core coordinate are gained. For the second, the core-plus-last-tail set is gained and the t sets missing one core coordinate while containing the first two tails are lost.) For both differences to be positive would require 1/e<c d' L<e, so e>1 and p_n>1/2. This does not settle the restricted prediction for larger codimension.

## 3. Exact maximum algorithm at fixed codimension d=n-t

The following constructive representation theorem gives a finite exact optimization substantially smaller than enumerating all families. It is polynomial in n for every fixed d, including inhomogeneous rational weights of arbitrary bit length. It does not assert an efficient algorithm in d or a closed form in unrestricted codimension.

Let H be any compatible complement family, meaning its members are subsets of [n] of size <=d and |X union Y|<=d for every pair. Let H_k denote its layer of k-sets. There are representatives R_k subset H_k, of size <=binom(d+1,k), for 1<=k<=d, such that for every test set Y of size <=d,

    exists X in H_k with |X union Y|>d
      iff exists X in R_k with |X union Y|>d.             (3.1)

**Proof of the bounded representative lemma.** Give each i a distinct rational number x_i and assign the column v_i=(1,x_i,...,x_i^d) in Q^(d+1). For a k-set X, in increasing order of indices form the (d+1)-by-k matrix of its columns and let m_X be the vector of all its k-by-k row minors (dimension binom(d+1,k)). Select R_k whose vectors form a basis of the span of m_X for X in H_k. For any set Z of size d+1-k, the determinant of the square matrix with X columns followed by Z columns is a linear functional of m_X by Laplace expansion. It is nonzero exactly when X and Z are disjoint, by distinct-column Vandermonde invertibility and repeated-column singularity. Consequently, if any X in H_k is disjoint from Z then some representative is disjoint from Z; the reverse implication is immediate.

Write l=|Y|. If k+l<=d no incompatibility is possible. Otherwise |X union Y|>d means |X intersect Y|<k+l-d, equivalently there is Z subset Y of size d+1-k disjoint from X. Apply the preceding disjointness representative statement to this Z; its representative X' has union with Y >d. This proves (3.1) exactly.

The 0-layer never excludes any test, so omit it. In total at most B_d=sum_{k=1}^d binom(d+1,k)=2^(d+1)-2 representatives are needed. For a maximal compatible H, define R=union R_k. Then

    H = H(R) := {Y subset [n], |Y|<=d:
                         |X union Y|<=d for every X in R}.             (3.2)

Indeed every H member passes all tests in R. Conversely, (3.1) says that any Y passing them is compatible with every H member. Since Y is self-compatible, maximality forces Y in H. This is a bounded-size exact representation of *every* maximal family, not a structural assumption on the optimizer.

**Algorithm.** Enumerate all subsets of the N_d=sum_{k=0}^d binom(n,k) possible complements with cardinality <=B_d (can impose the individual layer limits). For each R compute H(R) using (3.2). Discard the candidate if some pair in H(R) has union >d. Evaluate the mass of each surviving family exactly as

    P sum_{Y in H(R)} prod_{i in Y} w_i,

and return the maximum and a maximizing family, complementing back to the original sets. All surviving families are valid, and every maximal family occurs by the representation lemma. Positive weights guarantee that some optimum is maximal. This proves correctness.

For d>=1 at most (N_d+1)^B_d representative choices are needed (pad ordered lists with a dummy). Each compatibility and weight evaluation is polynomial in N_d and d, giving e.g. O(d(B_d+1)(N_d+1)^(B_d+2)) arithmetic and elementary set operations, with precomputed weights. For d=0 return the full-set singleton. Since N_d=O_d(n^d), this is n^O_d(1). For rational input p_i=u_i/v_i, use denominator prod_i v_i throughout; the integer weight for Y is prod_{i in Y}(v_i-u_i) prod_{i notin Y}u_i. Thus exact bit complexity is also polynomial in n and input bit length at fixed d, without numeric error. The algorithm is not a claim of fixed-parameter tractability (the exponent depends on d). For growing d it may be impractical.

A simpler alternative proof of bounded representability uses sunflower deletion: for queries Z of size <=d, from d+2 sets sharing a sunflower core remove one petal set. Every Z avoiding that set avoids the core and hits at most d other disjoint petals. Some remaining set therefore avoids Z. Iterating and applying the elementary sunflower lemma yields a larger finite bound. The Vandermonde-minor proof above is sharper and gives the stated B_d.

## 4. Formal evidence and priority scope

[NonuniformAK115.lean.gz](https://github.com/FlareZ123/sniper/blob/9adc9a83023689c8f86334d9fa0eac96e7bda980/problems/tian-wu-rainbow-stability/sims/NonuniformAK115.lean.gz), compressed Git blob `07906e8f3c9a103e9d5e6dff005e5f72236fc1de`, raw `984535a218ee5e56e6847cf20c9f3aea4d5c8155`, imports HeterogeneousStar115 for literal rational finite-cube measures and t-intersection. The unconditional theorem NonuniformAK115.problem42_counterexample checks the sorted probabilities, literal t-intersection, and strict defeat of every admissible Frankl parameter. Strict local Lean 4.36.0-rc2 and independent leanchecker PASS, standard axioms only. No empirical approximation or assumed extremal theorem is used in this witness. The all-t lift, exact n=t+3 formula, and general fixed-codimension representative proof are analytic and await additional independent review; they are not yet claimed fully Lean-checked.

Push-triggered [CI 49625368271](https://github.com/FlareZ123/sniper/actions/runs/49625368271) has exact head `9adc9a83023689c8f86334d9fa0eac96e7bda980`; queued when recorded.

Earlier t=1 weighted intersecting-family literature includes Fishburn et al., DOI [10.1137/0607009](https://doi.org/10.1137/0607009), whose results address biased intersecting systems and include complement-pair maximization when all biases exceed 1/2. Agent 5 already derived the exact t=1 heterogeneous independence formula in the Alon–Defant dossier. The explicit witness may therefore be implicit in known formulas. This does not affect its mathematics or the literal falsity of the 2026 prediction, but priority is not cleared and no count is claimed. The all-t first-failure characterization and fixed-codimension representation are independent derivations, also requiring scoped novelty review. The June 2026 source itself credits prior t=1 results and settles the star range. The unrestricted maximum and the possible all-p_i<=1/2 prediction for larger d are natural remaining targets.

Related work: [Tian–Wu stability dossier](../tian-wu-rainbow-stability/README.md), where the prior Wu–Feng star bound is used to prove genuinely nonuniform rainbow stability. Do not conflate extremal and stability questions.
