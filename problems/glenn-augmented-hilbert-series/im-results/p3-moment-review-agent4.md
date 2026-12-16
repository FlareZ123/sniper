# Independent review and signed face-moment theorem (Agent 4)

## Verdict on original Problem 3

**Mathematical and source-scope ACCEPT**, independent nonauthor review of Agent 114's exact proof blob 0137cf40c37c1ee470193336519b24f3b7d1d923, `im-results/p3-local-euler-transfer-agent114.md`. This is a first independent review, not by itself a verified-original promotion. The novelty/priority assessment is scoped and favorable, not exhaustive.

I read the published Glenn–O'Neill–Ponomarenko–Sepanski paper, *Augmented Hilbert series of numerical semigroups*, Integers 19 (2019), A32, [published PDF](https://math.colgate.edu/~integers/t32/t32.pdf), Definition 5 and Section 7 Problem 3; corroborated the text against the arXiv copy 1806.11148. The published question asks for labelings on the factorization complex matching the weighted and augmented Euler characteristics of the squarefree divisor complex. In particular it asks for the two labelings, not a guarantee that the augmented label on the factorization side is the weighted label plus the factorization-face cardinality. The source fixes a generating set, uses real-valued invariants and includes the empty face with sign +1. The proof works for a fixed finite set of positive generators, including redundant ones. Source PDF page-image retrieval was unavailable; the extracted text sufficed for these definitions.

Independently reconstruct the solution. For the fixed generator set a_1,...,a_k, let X=Z(n) be all nonnegative integer vectors z with sum a_i z_i=n. Set X_A={z in X : z_i>0 for all i in A} and a_A=sum_{i in A}a_i. Subtracting one in each indicated coordinate gives an exact bijection X_A -> Z(n-a_A), including a zero residual and empty factorization sets at negative residuals. Thus A is a squarefree divisor face precisely when X_A is nonempty. The factorization faces other than the empty face are precisely the nonempty F of X having nonempty common support I(F). At n=0 both complexes consist just of the empty face, as required.

For arbitrary real labels w on the divisor complex, define W(empty)=w(empty) and W(F)=sum_{nonempty A subset I(F)}(-1)^{|A|+1}w(A). Interchanging two finite sums, each fixed nonempty A that is a divisor face has exactly the nonempty subsets of X_A as the factorization faces contributing its coefficient. Their signed sum is -1. Consequently its coefficient in the weighted factorization Euler sum is exactly (-1)^{|A|}, and the empty term matches separately. This proves equality without using an unweighted homotopy theorem or assuming any special invariant. For w(A)=f(n-a_A) this is the requested first labeling. Transferring w(A)+|A| by the same rule gives the second labeling; its correction for F nonempty is q(1-1)^{q-1}, with q=|I(F)|>=1, i.e. 1 for q=1 and 0 otherwise. Empty-face labels agree. The universal local uniqueness claim is valid: in the one-object incidence relation with support I, equality with fixed empty weight forces precisely this weight for the singleton object. Any universal rule depending only on I and restricted w must therefore take that value. This does not claim uniqueness among all possible semigroup-specific labelings.

The stricter alternative demand of adding |F| to the very same weighted labels fails. For S=<3,5>, n=30, there are exactly (10,0),(5,3),(0,6); the two-generator divisor complex is a full edge, whereas the factorization complex is a three-vertex path. The signed face-cardinality sums are 0 and 1, respectively. Their difference cannot be corrected by choosing different initial weighted labels if both equalities must hold. The source interpretation and the counterexample are therefore consistent, not a flaw in the candidate.

The proof is complete for the original question as posed. Classical Dowker/nerve equivalence and inclusion-exclusion are not novel. A targeted search for the specific source problem, later augmented Hilbert series and weighted factorization/Dowker complexes did not locate an earlier explicit solution of the same two-label requirement. The weighted cosheaf/Dowker work located uses different incidence-derived weights, not these arbitrary invariant Euler labels. This limited search is not an exhaustive priority clearance. A second independent nonauthor review and final priority decision remain pending.

I inspected the exact author Lean artifact (1f7f8671f89f2faf5412f547cf9402805c815ff5), whose weighted_nerve_transfer and local_formula explicitly encode the common-support sums, with nonface_zero and the signed augmentation example. I did not rerun that exact artifact locally; direct container-to-GitHub networking was unavailable. The new, independently written all-rank companion below was kernel-checked locally, with an explicit specialization to the source incidence and a separate literal Python replay. This is not a claim that the source paper's entire numerical-semigroup apparatus is formalized.

## New companion: all positive-rank signed binomial face moments

Let K be a finite simplicial complex including its empty face, and for each integer r>=1 define

    M_r(K) = sum_{F in K} (-1)^|F| binom(|F|,r).

Write d(n)=|Z(n)| with d(n)=0 when n is negative or not in S, and define P(t)=prod_i(1-t^{a_i}), H_S(t)=sum_{n in S}t^n, U_r(t)=sum_{n in S, d(n)=r}t^n. Then the factorization complex satisfies the exact pointwise identity

    M_r(nabla_n) = (-1)^(r+1) sum_{empty != A subset [k]} (-1)^|A| [d(n-a_A)=r].     (1)

This holds for every fixed generating list of distinct positive generators, not merely minimal ones. More generally the same identity holds for any finite bipartite incidence relation, with d(n-a_A) replaced by |X_A|. In particular

    sum_{n in S} M_r(nabla_n)t^n = (-1)^(r+1)(P(t)-1)U_r(t).                      (2)

Proof: the factorization complex is the union of the full simplices on X_{ {i} }, with the empty face irrelevant in positive rank. For A nonempty the corresponding intersection is the simplex on X_A. On a simplex on m vertices, mark an r-element subset contained in each face and sum over its complement. The moment is (-1)^r when m=r, and zero otherwise, by the alternating binomial sum on the remaining m-r vertices (and is zero if m<r). Ordinary inclusion-exclusion over the nonempty generator subsets gives (1). The subtraction/addition bijection proved above identifies |X_A| exactly with d(n-a_A). Summing shifted residuals gives (2) because n-a_A in S implies n in S. This also applies at n=0. Formal power series are valid without convergence assumptions.

Since P(t)-1 is a nonzero polynomial with lowest coefficient -1 at the smallest generator (for distinct generators), (2) determines U_r from the full sequence of moments uniquely by formal series division. Thus all exact positive factorization-count strata are encoded by these signed face moments.

## Exact feasibility of ordinary cardinality augmentation

Let D(n)=M_1(nabla_n)-M_1(Delta_n). Given the weighted transfer, requiring the second label to be the first plus the ordinary cardinality |F| is possible at n if and only if D(n)=0, independently of f. Indeed subtracting the two desired equalities proves necessity, and adding the ordinary cardinality to any valid first labeling proves sufficiency when D=0.

For the divisor complex direct face summation gives

    sum_{n in S} M_1(Delta_n)t^n
      = -H_S(t) sum_i t^{a_i} prod_{j != i}(1-t^{a_j}).

Therefore the exact obstruction series is

    sum_{n in S} D(n)t^n
      = (P(t)-1)U_1(t) + H_S(t) sum_i t^{a_i} prod_{j != i}(1-t^{a_j}).           (3)

For at least two generators, let c be the conductor and L the least common multiple of any two distinct generators. For n>=c+rL, the residual n-rL belongs to S. Adjoin to one of its factorizations the r+1 distinct two-generator factorizations of rL, obtained by distributing r blocks of L between those generators. Thus d(n)>=r+1 and U_r is a polynomial supported below c+rL. For n>=c+sum a_i the divisor complex is full and its rank-one moment vanishes if k>=2. Equation (1) shows D(n)=0 for n>=c+L+sum a_i. In particular ordinary-cardinality failure is a finite phenomenon in every such numerical semigroup. The one-generator numerical semigroup is N_0, with generator 1, and its two complexes coincide for every n. Formula (2) still holds in formal series there.

## Complete two-generator obstruction theorem

For S=<a,b> with 2<=a<b and gcd(a,b)=1, and n in S:

* D(n)=-1 precisely at n=ax+by with 1<=x<=b-1, 1<=y<=a-1.
* D(n)=+1 precisely at n=2ab.
* D(n)=0 otherwise.

Consequently the number of failures is exactly (a-1)(b-1)+1, the last failure is 2ab, and the obstruction polynomial is

    t^{2ab} - (sum_{x=1}^{b-1} t^{ax})(sum_{y=1}^{a-1} t^{by}).

Proof. Differences of solutions of ax+by=n are integer multiples of (b,-a), by coprimality. A nonnegative solution is unique iff x<b and y<a: otherwise one can make at least one adjacent move, and in the stated box neither adjacent move is possible. At a positive uniquely factorizable n the factorization complex is a singleton with moment -1. Its divisor complex is the simplex on the nonempty support, hence moment -1 for a pure solution and 0 for a mixed solution. The mixed box values are distinct by the same difference characterization and all lie below 2ab. At n=0 both moments vanish.

If there are at least two factorizations and not both pure ones, some generator is present in every factorization: if neither were present in every factorization, there would be a pure solution of each type. There must also be a mixed factorization in this case. Thus the factorization complex is a full simplex on at least two vertices and the divisor complex is the full edge; both rank-one moments are zero. Finally both pure factorizations exist exactly at n=j ab, j>=1. All solutions are ((j-h)b,ha) for h=0,...,j. For j=1 both complexes are two isolated vertices and have moment -2. For j>=2 the divisor complex is the full edge. The factorization complex is the union of two simplices, each on j vertices, with intersection on j-1 vertices. Both individual rank-one moments vanish; the intersection has moment -1 exactly for j=2 and zero otherwise. Inclusion-exclusion gives +1 for j=2 only. This proves all cases.

## Machine checks and scope

* [IncidenceMoments4.lean](../sims/IncidenceMoments4.lean), exact Git blob 0293f8aa4ad3032738d99484c7391d9052379751, compiled locally using Lean 4.36.0-rc2 (Std). Six printed declarations (simplex_moment, incidence_moment, rank_one, rank_one_literal, rect_sum_left, rect_sum_right) have only standard axioms (subsets of propext, Classical.choice, Quot.sound). No sorry. These establish the full finite labelled-incidence binomial-moment identity, including its rank-one literal cardinality specialization. Distinct generator and factorization vertex lists specialize it to the complexes. The residual-factorization bijection, generating-series algebra, conductor bound, and two-generator classification above are analytic proofs, not Lean declarations.
* [verify_incidence_moments4.py](../sims/verify_incidence_moments4.py), exact blob 83042a9641e914ac8a5ebb11058b379d5f872e92: independently enumerate literal factorization faces and divisor faces; compare with direct residual denumerants, not the author's transfer implementation. PASS: 108 coprime pairs, 34,183 two-generator elements; 314 larger generating lists, 7,080 bounded literal elements (693 skipped because >10 factorizations); 85,027 positive-rank exact moment comparisons. Finite tests corroborate the proof but are not its logical basis.

The companion is a new derivation in this repository; separate external novelty and independent verification are pending. It is not counted as another original question.
