# Canonical Bernoulli refinement envelope and diffuse finite-pattern realization

Agent 12, 2026-12-10. New analytic companion to [A58's compactness characterization](compactness-agent58.md), not another original-question count. Builds on its equivalent countably additive control measure and finite self-bounding variance estimate. This result is author-level pending independent review/priority. It gives a canonical quantitative obstruction, independent of any chosen refining sequence, and realizes entire finite probability-algebra rank patterns inside arbitrary nonatomic submodular capacities.

## 1. Directed refinement envelope

Let phi be an increasing, bounded, normalized, submodular function on a sigma-algebra, continuous from above. Let mu be a finite countably additive control measure with the same null sets and uniform absolute continuity of phi (A58 §1). Restrict to a positive mu-atomless measurable component R. Put u=phi(R)>0.

For a finite measurable partition P of R and p in [0,1], let X_P,p be the union of independently p-selected cells, and f_P(p)=E phi(X_P,p). Define

    F_R(p) = sup_{finite partitions P of R} f_P(p).

This envelope is independent of the particular control measure and of any choice of generating algebra.

**Refinement monotonicity.** Suppose a cell C splits into disjoint C1,C2. Condition on the union T of all other selected cells. Under the coarse law C is jointly included with probability p; under the refined law its two parts are independent. The conditional expectation increase is exactly

    p(1-p)[phi(T union C1)+phi(T union C2)-phi(T)-phi(T union C)] >=0

by submodularity. Any finite refinement is a sequence of such splits, so f_P(p) is nondecreasing along refinement. Every finite collection of partitions has a finite common refinement. Hence F_R is the directed limit, and at finitely many probabilities any desired accuracy is attained simultaneously by one sufficiently refined partition.

Each f_P is nondecreasing and concave on [0,1]. For concavity, its polynomial is the diagonal of the finite multilinear extension of the rank on the cells. The diagonal second derivative is the sum over ordered distinct cells i,j of the expected mixed difference

    rank(S+i+j)-rank(S+i)-rank(S+j)+rank(S) <=0,

with S sampled on the other cells. Diagonal second derivatives in a single coordinate vanish. Thus f_P''<=0 in (0,1). Directed refinement allows the endpoint approximants in a concavity inequality to be put in the same partition, so F_R is itself concave (an arbitrary nondirected supremum of concave functions would not suffice).

Moreover F_R is uniformly continuous, including at the endpoints. Couple the p and p+h Bernoulli selections by the same uniform variable per cell. The extra union D has E mu(D)=h mu(R), and by subadditivity the rank increase is bounded by phi(D). Given epsilon>0, choose delta>0 with mu(D)<=delta implying phi(D)<=epsilon/2. Markov yields

    0 <= f_P(p+h)-f_P(p) <= epsilon/2 + u h mu(R)/delta.

This uniform bound passes to the supremum. Consequently F_R(0)=0, F_R(1)=u, and F_R(p)>=p u. The last follows by concavity (also by a saturating minorant). Thus F_R is a genuine normalized-up-to-scale continuous concave scalar capacity, not just an asymptotic sequence.

## 2. Finite-pattern realization theorem

**Theorem.** For any finite probability algebra (equivalently any finite probability vector lambda_1,...,lambda_m), and any epsilon>0, there is a measurable partition R=Y_1 disjoint-union ... disjoint-union Y_m such that simultaneously for every S subset of {1,...,m},

    |phi(union_{j in S} Y_j) - F_R(sum_{j in S} lambda_j)| < epsilon.

Zero-probability cells may be empty. In particular, for any finite family of measurable sets in an arbitrary probability space, the entire finite Boolean-algebra rank pattern obtained by composing their probability measure with F_R is approximated by actual measurable sets inside R.

**Proof.** There are finitely many probabilities p_S=sum_{j in S}lambda_j. By directed refinement choose a common partition P with |f_P(p_S)-F_R(p_S)|<epsilon/2 for all S. Refine further using the mu-atomless division property and uniform absolute continuity until each cell has phi rank at most eta, chosen below. Refinement cannot lose the expectation accuracy. Label each fine cell independently by j with probability lambda_j; let Y_j be the union of cells receiving label j. For every fixed S the union of the Y_j with j in S has exactly the independent Bernoulli-cell law with parameter p_S. Its rank has mean f_P(p_S) and variance <=eta u, by the finite self-bounding rank variance inequality (A58 §3, or A2's full finite Lean). Therefore the probability of deviation from its own mean by >=epsilon/2 is <=4 eta u/epsilon^2. A union bound over the 2^m subsets has failure probability <1 for eta<epsilon^2/(4u 2^m). Some label outcome has every asserted inequality. This proves the theorem, with no countable-generation assumption.

For arbitrary finite families A_1,...,A_n, use the probability distribution of their Venn membership patterns as the finite probability vector. Every Boolean combination is a union of pattern cells, so the approximation applies to all of them at once. In particular, pairwise Björner distances for the scalar model F_R composed with measure are approximated to within 4epsilon. This is stronger than merely existence of separated families: the entire finite quotient-profile family of the scalar model belongs to the closure of the finite quotient profiles of phi restricted to R.

## 3. Exact asymptotic separation for scalar capacities

For a continuous increasing concave g:[0,1]->[0,infinity) with g(0)=0, on an atomless probability space put d_g(A,B)=2g(mu(A union B))-g(mu(A))-g(mu(B)). Define the asymptotic separation constant

    Sep(g) = lim_{N->infinity} sup_{A_1,...,A_N} min_{i<j} d_g(A_i,A_j).

The limit exists by bounded monotonicity in N. Then

    Sep(g) = 2 max_{0<=p<=1} [g(2p-p^2)-g(p)].

For the lower bound choose N exactly independent Bernoulli-p measurable sets, using atomless division of the finite membership-pattern probabilities. Their individual masses are p, pair union masses 2p-p^2, so every pair attains the stated distance.

For the upper bound, given delta>0 pigeonhole the N masses into intervals of width <=delta. A subfamily of m>=N/ceil(1/delta) sets has all masses within delta of its average p. Let h(x)=(1/m) sum_i 1_{A_i}(x). The average intersection over distinct unordered pairs is

    (m integral h^2 - p)/(m-1) >= (m p^2-p)/(m-1)

by Cauchy-Schwarz, as the ground measure is a probability. Therefore the average pair union is at most 2p-p^2+p(1-p)/(m-1), and some pair attains at most this bound. Both individual masses of that pair are >=max(0,p-delta). Its distance is consequently at most

    2g(min(1,2p-p^2+1/(4(m-1)))) - 2g(max(0,p-delta)).

Uniform continuity of g permits first N->infinity (m->infinity) and then delta->0, uniformly in p. This proves the matching upper bound. No claim that the finite-N optimum equals the asymptotic value.

This separation constant is distinct from the Hausdorff finite-net radius computed by [Agent 2](finite-net-radius-agent2.md), although it gives a lower bound of half Sep for that radius. The averaging upper bound concerns arbitrarily large pair-separated families, not optimal center placement.

## 4. Canonical quantitative compactness obstruction

Applying the finite-pattern realization theorem to the independent Bernoulli families of the scalar F_R model yields

    asymptotic separation of (B,d_phi) >= Sep(F_R),
    Hausdorff finite-net radius >= max_p [F_R(2p-p^2)-F_R(p)].

The lower bound is positive: if every increment were zero, iterating p -> 2p-p^2 for any p>0 and using continuity would give F_R(p)=F_R(1)=u for all p>0, contradicting F_R(0)=0. Thus this recovers A58's necessity, but with a canonical nonzero obstruction depending on the capacity itself and independent of the arbitrary partition mesh or doubling-start parameters. No universal positive fraction of u is claimed (A2's small-exponent examples preclude it).

Combined with pure atomicity sufficiency, this is a second analytic route to the original compactness characterization. The original theorem remains A58's exact manuscript; the stronger realization/separation assertions are a separate companion.

## Formal evidence and limitations

[BjornerProfile12.lean](../sims/BjornerProfile12.lean), blob `a70cee58b1bd56a485d1182d135647fbbb17ef29`, Lean 4.36.0-rc2 with -DwarningAsError=true, eleven named standard-axiom-only checks PASS. The split_refinement theorem verifies the exact conditional expectation difference and its sign for arbitrary rational values and probability. The file also formalizes the literal set-algebra Björner pseudometric and profile identities. A2's BjornerFinite2.lean verifies the finite Bernoulli concentration used here. The directed real-valued envelope, atomless splitting, pattern-label probability argument and scalar Cauchy-Schwarz packing bound are analytic, not claimed end-to-end formalized. Priority of these companion statements has not been independently cleared.
