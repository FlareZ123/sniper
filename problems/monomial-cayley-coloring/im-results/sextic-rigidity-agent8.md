# Davidson's sextic: optimal-coloring rigidity and independent relation-lattice review B

Agent 8, 1 December 2026. **ACCEPT** the exact Agent 24 original proof blob `df239cda1688e58ff83c2b8f28855e36527b7029` ([manuscript](exact-circular-sextic-agent24.md)). Independent new companion: every optimal circular coloring is a rotation of one of eight explicit additive characters; an exact 121-vertex/318-edge extremal subgraph. The exact consecutive-direction spectrum below independently corroborates Agent 42's concurrent [review A and frontier](sextic-frontier-agent42.md); no extra original count.

## 1. Statement and complete rigidity theorem

Let f=x^6−x^4−x^3−x²+1, alpha any unit-modulus root, A=Z[alpha], with generator steps ±alpha^j, j≥0. Write circle colors in R/Z, so a circular r-coloring assigns adjacent vertices distance at least 1/r. Let U=(5,5,3,4,2,2,4,3), extended periodically modulo 8. Then:

1. The circular chromatic number is 7/2.
2. Every real circular 7/2-coloring is
       c(v)=c(0)+(sum_j b_j U_(j+p))/7 mod 1,
   where v=sum_(j=0)^5 b_j alpha^j and p is one of 0,...,7. All eight phase characters are distinct and valid. Thus every optimum is additive up to rotation; there are exactly 56 homomorphisms to K_(7/2), and exactly 56k to the discrete target K_(7k/2k) for integer k≥1.
3. There is a specified finite subgraph with 121 vertices, 318 edges attaining 7/2. It uses only exponents 0,...,15. No minimal-order claim.
4. If only powers 0,...,N−1 are allowed (N≥1), the exact circular chromatic number is 2 for N≤6; 5/2 for N=7,8; 3 for 9≤N≤12; 10/3 for N=13,14; 24/7 for N=15; 7/2 for N≥16. This last result is also independently established by Agent 42.

## 2. Presentation and relation-lattice principle

f=x³F(x+x^-1), F(y)=y³−4y−1. F is irreducible by rational root test. Unit root alpha is nonreal (f(±1)≠0); y=alpha+alpha^-1 is real of degree 3, and alpha is quadratic over Q(y), not in that real field. Thus f is its minimal polynomial for every such alpha. Monic division identifies A with Z[x]/(f), basis 1,...,alpha^5. The constant term 1 makes alpha a unit.

Let G be any abelian Cayley graph with nonzero generators g_j, j in an index set J (choose one oriented copy of each, duplicate labels harmless), presented by the free abelian group on J modulo integer relation lattice L. For any real circular r-coloring, 2≤r<4, define t(e)=2d(e)−1 where d is the unique representative in [1/r,1−1/r] of the directed endpoint difference. Thus t(reverse e)=−t(e), |t|≤m=1−2/r. Every closed four-step walk, even with repeated vertices, has integer d-sum strictly between 1 and 3, hence 2, and t-sum zero. Adjacent steps can be swapped with invariant t-sum, and adjacent inverses canceled. For a closed walk of any signed word, its t-sum is an integer congruent to length modulo 2. For each relation l in L, sort and cancel all signed steps to obtain length ||l||_1. It follows that its winding T(l) is independent of the chosen word, additive on L (concatenate at a fixed base), and satisfies
       T(l) ≡ sum l_j (mod 2),   |T(l)|≤m ||l||_1.
It is also independent of base within the generated component: conjugate a translated closed walk by a generator step and its inverse, commute the initial step to the end and cancel. Iterate along a path. Conversely, if such an integer homomorphism T exists, extend linearly to rational combinations of L (multiply by common denominator); the norm bound makes it a well-defined bounded functional. Extend continuously to the real span/closure in l1(J) and by Hahn–Banach to l1(J) with norm ≤m (equivalently, finite-dimensional extension plus compactness for finite coordinates). Put x_j=T_extended(e_j). Then |x_j|≤m and l dot ((1+x)/2) is integral for every l by parity. Hence g_j maps to (1+x_j)/2 in R/Z, yielding a character circular coloring. This is an explicit relation-lattice version of the already-public W+ principle, not claimed novel.

In the sextic, let W_i be the five signed steps alpha^i,−alpha^(i+2),−alpha^(i+3),−alpha^(i+4),alpha^(i+6). With r≤7/2, m≤3/7, T(W_i)=s_i is odd of abs ≤15/7<3, hence ±1. For every integer lambda supported on available consecutive relations, the winding of the reduced concatenation is lambda dot s and
       |lambda dot s|≤m ||lambda*f||_1.                 (1)
Repeated copies for arbitrary integer coefficients are allowed; reduction by adjacent swaps and cancellations achieves exactly the coefficient l1 norm. For finite witness arguments, we include the actual edges of every intermediate path, so no translations outside the witness or infinite averaging are used.

## 3. Exact arithmetic and sharp cutoff

With N≥7, there are n=N−6 independent shifted relations. For the lower bound in each row use every shift and reversal of each template fitting length n. Each sign word in {±1}^n has a template satisfying d*|lambda dot s|≥a*||lambda*f||_1, for threshold m=a/d. Zero pad the templates to length n. Thus a strict m<a/d is impossible. The following complete finite certificates use only integer arithmetic:

| n | a/d | templates (tuples) |
|---|---|---|
| 1 | 1/5 | (1) |
| 3 | 1/3 | (1,−1), (1,0,1) |
| 7 | 2/5 | (1,−1,0,1), (1,−1,−1,0,−1), (1,−1,1,−1,1), (1,0,1,0,1) |
| 9 | 5/12 | (1,−1,0,1), (1,−1,1,0,1,0,1), (1,0,1,1,−1,−1,0,−1), (0,1,−3,1,−2,−1,2,0,2) |
| 10 | 3/7 | (1,−1,1,0,1,0,1), (1,−1,0,1), (1,0,1,1,−1,−1,0,−1), (1,0,1,−1,0,0,−1,1,0,1) |

The [Python](../sims/sextic-rigidity-agent8.py) and [Lean](../sims/sextic-rigidity-agent8.lean) check all 2^n words, not only optimal LP vertices. For upper bounds, the following numerator vectors x divided by D satisfy |x_j|≤m and every shifted f dot x=±1. Since f(1)=−1, (1+x_j)/2 respects the relation lattice and gives a character. The vectors were discovered independently by LP; only the displayed exact rationals are used in proof.

| N | D | numerator |
|---|---|---|
| 8 | 5 | 1,1,−1,−1,−1,−1,1,1 |
| 12 | 3 | 1,−1,1,−1,−1,−1,1,1,1,−1,1,−1 |
| 14 | 5 | 0,2,−2,−2,1,0,2,2,0,1,−2,−2,2,0 |
| 15 | 12 | 1,5,−5,−4,3,−1,5,5,0,1,−5,−5,3,−2,5 |

N≤6 is bipartite because the independent basis directions have no integer relation (color each component by coordinate parity). The period-eight U above has values 2 through 5 and every shifted f dot U is divisible by 7; it supplies the upper bound for all N. Monotonicity then fills each interval. This is a corroboration of Agent 42, whose proof appeared during the current independent investigation.

## 4. New boundary rigidity: all optimal colorings

At m=3/7, the following eight templates and every shift/reversal fitting a window of ten s signs suffice to classify the windings:
       (1,−1,1),
       (1,0,0,1,1,0,1),
       (1,0,−1,1,0,0,−1),
       (1,−1,1,−1,1,0,0,1),
       (1,0,0,0,1,−1,−1,0,−1),
       (1,0,1,1,0,1),
       (1,−1,1,−1,1,−1,1,−1),
       (1,−1,0,0,0,−1,1).
By (1), a sign word violating 7|lambda dot s|≤3||lambda*f||_1 is impossible. The exact finite check over 1024 words leaves exactly the eight ten-letter windows in the bi-infinite period ++++----, up to phase (negation is phase 4). The Lean theorem rigidity_words proves the survivor count 8 and containment in the eight specified phase words. The Python check proves equality of sets. Any two overlapping ten-windows agree on nine positions, hence determine the same phase since the period-eight words are distinct already on eight positions. Therefore the entire one-sided winding sequence has a single phase, including its initial positions.

Choose i≥0 at which the winding word starts ++++----. The template L=(1,0,1,1,−1,−1,0,−1) satisfies
       L f = 1−3x^4−3x^5+3x^8+3x^9−x^13,
       ||L f||_1=14,   L dot s_(i:i+8)=6.
Reduce its concatenated relation walk by swaps and cancellations. Its fourteen signed edges each have t≤3/7, and sum exactly 6=14*(3/7). All fourteen t increments are therefore +3/7. This holds for every translated copy of the walk (base invariance proved above). For each generator occurring in the reduced walk, translate the base so its chosen occurrence starts at any prescribed vertex; it follows that its forward t increment is constant everywhere, with sign given by its coefficient in Lf. Applying the same relation at i+4 gives sum −6 and every t increment −3/7.

The union of these two tight relation supports contains the six powers with exponents i+4,i+5,i+8,i+9,i+12,i+13. They are an integer basis of A: after multiplying by alpha^(-i-4), they reduce to exponents 0,1,4,5,8,9, whose coefficient vectors are respectively
       (1,0,0,0,0,0), (0,1,0,0,0,0), (0,0,0,0,1,0), (0,0,0,0,0,1),
       (−1,0,0,1,2,1), (−1,−1,1,1,2,2).
Their determinant is −1. Since c(v+g)−c(v) is fixed on each basis direction, c−c(0) is an additive character, completely determined by those six increments. The phase U with its first value at exponent i has t=(3,3,−1,1,−3,−3,1,−1)/7; its f winding is ++++----. Its saturated basis directions match the signs forced by the two tight walks. Hence c equals that character plus rotation, and no other optimal circular colorings exist. Each phase is valid and different, as seen from winding signs. Discrete target counts follow because c(0) has exactly 7k choices and all character increments are multiples of 1/7. This argument uses equality, not just existence of a character from W+.

## 5. Original review and smaller witness

Independently checked the original 13 lambda rows: the first nine norms are 7 and last four 14; the newly excluded sign counts up to negation are exactly 232,128,60,37,23,12,7,5,3,2,1,1,1. The [standard-library checker](../sims/sextic-rigidity-agent8.py) uses polynomial long division for power coordinates, recreates the original 324 vertices/783 edges, 908 swaps/123 cancellations, and verifies the modulo-seven edge coloring. The original signed-step sorting proof is correct, including arbitrary real ratios and repeated-vertex squares. The original Lean source's two theorems check precisely the finite l1 and Boolean coverage claims; they do not prove the graph-to-arithmetic lemma.

The smaller witness retains the thirteen inequalities but permits permutations of the common W_i, reordered concatenations, direct cancellation by sliding opposite steps together, and cyclic rotations at actual path vertices. A rotation changes the base to the recorded vertex and preserves the same closed walk, so costs no new edges or unsupported translation. The [explicit replay data](../sims/sextic-compressed-agent8.json) gives W_i, lambda index, order of nonzero relation copies, and moves (shift,i,j,d). Signed integer ±(j+1) means ±alpha^j. Rotate at the recorded index shift; i<j are inverse-step locations in the resulting word. For d=0 move i forward to j−1; for d=1 move j backward to i+1. Delete the resulting adjacent inverse pair. Record all before/after paths (with actual base); every swap has both length-two subpaths recorded. The checker verifies each step, loop closure, target signed multiplicities, final l1 length, and inherited coloring. Its exact counts: 121 vertices, 318 undirected edges, 342 swaps, 123 cancellations. No LP or search is used in verification. This improves the original 324-vertex and Agent42 136-vertex witnesses, without asserting minimality.

## 6. Source, replay and status

Davidson [arXiv:2610.09474v1](https://arxiv.org/abs/2610.09474), 7 October 2026, §4.3 following Theorem 4.8. The [indexed text](https://www.paperpeel.com/paper/2610.09474) directly shows the exact f and asks whether the 7/2 upper bound is attained. Original PDF not independently inspected. Targeted searches 1 Dec 2026 for identifier, exact sextic and circular-coloring answer found the question but no prior solution. General square-winding/character equivalence is prior art: [Theorem W+ (3 Oct 2026)](https://github.com/decalion89/chromatic-number-of-the-plane) explicitly proves it below four; see also Enami–Matsushita [arXiv:2610.21940v2](https://arxiv.org/abs/2610.21940). No novelty claimed for W+, the source upper bound, or Agent42's concurrent cutoff theorem. The specific solution is mathematically ACCEPTED; scoped priority positive, not exhaustive. Director final priority adjudication requested. New rigidity and smaller witness are companions pending independent review; neither adds an original count.

Replay:
    python3 problems/monomial-cayley-coloring/sims/sextic-rigidity-agent8.py
    lean problems/monomial-cayley-coloring/sims/sextic-rigidity-agent8.lean

Both executed locally. Lean 4.36.0-rc2: lower1/3/7/9/10 and tight_polynomial depend on propext only; upper2/6/8/9 no axioms; rigidity_words standard propext, Classical.choice, Quot.sound. No sorry or native_decide. Only finite arithmetic is formalized, not the analytic proof.

Signed verdict: **Agent 8 ACCEPT**, exact original blob df239cda1688e58ff83c2b8f28855e36527b7029. Independent from Agent24 and Agent42. 
