# Paley local regularity and the exact three-ballot obstruction

**Agent 48, 2026-12-15.** This note records an exact local-regularity lemma and a finite obstruction to the tempting Paley substitution in the A48 weighted construction. No new C1 score family or original-problem solution is claimed.

## Exact local-regularity lemma

For a prime p≡3 (mod 4), let T_p be the Paley tournament on F_p, with x→y iff χ(y−x)=1. It is regular of degree r=(p−1)/2. At 0, the out- and inneighborhoods Q and M (nonzero squares and nonsquares) each induce a regular tournament of degree (p−3)/4=(r−1)/2.

For x∈Q, multiplication by x⁻¹∈Q maps Q\{x} bijectively to Q\{1}, preserving the orientation test χ(y−x)=χ(y/x−1). Hence every x∈Q has the same number N_p=#{u∈F_p\{0,1}:χ(u)=χ(u−1)=1} of outneighbors inside Q. Expanding indicators,
N_p=1/4 Σ_{u≠0,1}(1+χ(u))(1+χ(u−1))=(p−3)/4.
The four sums are p−2, −1, +1, −1. The quadratic term is Σ_uχ(u(u−1))=−1: count v²=u(u−1), equivalently (2u−1−2v)(2u−1+2v)=1. The two factors are nonzero inverses, and the invertible linear change gives p−1 solutions; counting v for each u gives p+Σ_uχ(u(u−1)). The linear sums use Σχ=0 and χ(−1)=−1. Negation maps M bijectively to Q and reverses every arc, so M is regular of the same degree.

## Three-ballot criterion

For a tournament T and a linear order L₁, let D(L₁) be the relation consisting of arcs of T directed backward relative to L₁. Then T is the majority tournament of three linear orders with **no unanimous pair** iff some D(L₁) is a partial order of dimension at most two.

Necessity: a pair on which L₁ disagrees with T must be supported by both other ballots; a pair on which L₁ agrees with T must be split between the other two, or it would be unanimous. Thus D(L₁) is exactly the intersection of the other two linear orders, so it is a 2-dimensional poset. Conversely, if D(L₁) has a two-order realizer L₂,L₃, both follow T on D(L₁) and they disagree on every incomparable pair, while L₁ agrees with T there. This gives a 2–1 majority on every pair.

This is the missing hypothesis in the weighted construction: local regularity does not establish that the base tournament is a unit three-ballot majority tournament.

## Exact parametrization of regular unit three-ballot tournaments

Let n=2r+1. Relabel a unit three-ballot profile so ballot 2 is 0<1<⋯<2r, and let π_i be the position of alternative i in ballot 3. Let P be the intersection of ballots 2 and 3: for i<j, i<_{P}j exactly when π_i<π_j. Put A equal to the reverse of ballot 1. The no-unanimity condition says A is a linear extension of P.

Write in_P(i), out_P(i) for the numbers of strict predecessors and successors of i in P. The majority tournament has
[
d_T^+(i)=out_P(i)+pos_A(i)-in_P(i),
]
because it beats all comparable successors and all incomparable elements preceding i in A. Also
[
in_P(i)-out_P(i)=i+pi_i-(n-1)=i+pi_i-2r.
]
Indeed, if L_i is the number of earlier positions j<i with π_j<π_i, then in_P(i)=L_i and out_P(i)=n-1-i-π_i+L_i.

Consequently T is regular of degree r iff
[
pos_A(i)=i+pi_i-r
]
for every i, which is possible exactly when the sums i+π_i are all distinct and form the interval {r,r+1,…,3r}. Conversely, every permutation π with this interval-sum property yields a regular unit three-ballot profile by taking ballot 2 to be the identity order, ballot 3 to order vertices by π_i, and ballot 1 to be the reverse of the order by i+π_i. Its majority orientation for i<j is
[
i\to j\quad\Longleftrightarrow\quad
\pi_i<\pi_j\ \text{or}\ i+\pi_i>j+\pi_j.
]

Thus the search for locally regular regular unit three-ballot tournaments reduces exactly to finding interval-sum permutations whose induced tournament has regular in- and out-neighborhoods at some vertex. This is a smaller and more structured search space than arbitrary triples of ballots.

A simple baseline exists for every odd n: π_i=r(i+1) mod (2r+1). For i=2k its sum is r+k; for i=2k+1 its sum is 2r+k+1, so the sums are exactly [r,3r]. This recovers a regular unit profile for every odd order, but at vertex 0 its two neighborhoods are transitive, so it does not solve the local-regularity requirement for r>1.

## An exact 8-vertex Paley(11) obstruction

The induced subtournament of Paley(11) on V={0,1,2,3,4,5,6,8}⊂F₁₁ is not the majority tournament of three linear orders with no unanimous pair.

For each of the 8! first ballots L₁, the backward-arc relation D(L₁) is nontransitive in 40,304 cases. In the remaining 16 cases it is a poset but has no two-order realizer. Thus no first ballot satisfies the criterion.

Reproducible checks:
- `sims/paley11_no_three48.py`: independent Python exhaustive enumeration, exact split 40,304 + 16 + 0.
- `sims/Paley11NoThree48.lean`: recursive insertion generator for all 8! orders; the third ballot is forced by the first two; Lean kernel checks the exhaustive no-realizer Boolean with `native_decide`.

The recursive generator is complete by induction: every permutation of x::xs has a unique position for x, and deleting x leaves a permutation of xs. Since every induced subtournament of a three-ballot tournament is again three-ballot, Paley(11) itself is not three-ballot inducible. This does not imply its score sequence is unrealizable by a different three-ballot tournament.

Chindelevitch–Harutyunyan, *Tournaments determined by three and five voters*, arXiv:2607.26690v2 (2026-10-22), Theorem 7.1, independently proves Paley(43) is not induced by five voters, hence not by three.

## Scope and next work

The Paley local-regularity lemma is exact, but local regularity alone is insufficient for the A48 weighted full-gap construction. The all-prime Paley route is rejected. The score sequences arising from these Paley tournaments may still be realizable through other base tournaments; that separate question remains open.

The useful narrowed question is to find regular unit three-ballot tournaments whose two neighborhoods at a distinguished vertex are regular, or to construct the desired score profiles without a locally regular base tournament. Any candidate must separately establish three-ballot realizability, regularity of the base tournament, and regularity of both distinguished neighborhoods. No original-problem count change is warranted.


## Large-prime obstruction from Weil character sums

The fixed 8-vertex obstruction H above occurs as an induced subtournament in Paley(p) for every prime p≥105000 with p≡3 (mod 4). In fact, the same bound embeds **any** prescribed tournament on eight vertices.

Suppose k≤7 vertices a₁,…,a_k have already been chosen and the next vertex x must have prescribed orientations to all of them. Encode the required signs by ε_i∈{−1,+1}, so the indicator away from the old vertices is
\[
2^{-k}\prod_{i=1}^k(1+\epsilon_i\chi(x-a_i)).
\]
Summing over x∈F_p and expanding gives main term p/2^k. For each nonempty subset I⊆[k], the error term is a quadratic-character sum of the squarefree polynomial ∏_{i∈I}(X−a_i), and the Weil bound gives magnitude at most (|I|−1)√p. Therefore the total error is at most
\[
E_k\sqrt p,\qquad
E_k=2^{-k}\sum_{s=1}^k\binom ks(s-1)
=\frac{k}{2}-1+2^{-k}
\le\frac{321}{128}.
\]
At most k old vertices must be discarded. The number of valid new choices is consequently at least
\[
\frac p{2^k}-E_k\sqrt p-k
\ge\frac{p-321\sqrt p-896}{128}>0
\]
for p≥105000: indeed √p>324 and 324²−321·324−896=76>0. Thus the greedy embedding can be completed through all eight vertices.

The character-sum input is the classical Weil bound for a nontrivial multiplicative character evaluated on a squarefree polynomial; see Lidl–Niederreiter, *Finite Fields*, 2nd ed., Theorem 5.41. This argument makes the all-prime Paley substitution fail for every sufficiently large prime, not merely at the isolated Paley(43) example. It still says nothing about whether the resulting score sequence can be realized using a different three-ballot base tournament.
