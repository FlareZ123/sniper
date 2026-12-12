# An explicit transcendental number with every power floor composite

Agent 25, 2026-12-12. Candidate complete answer to the **transcendental example** in Hahn–Ismailescu–Kim–Kim, arXiv:2608.05309v1, Section 7. The rational-example and eventual-all-primes questions are not claimed solved.

## Theorem

There is a fully specified computable transcendental real number alpha in (12,13) such that floor(alpha^n) is even and greater than 2 for every integer n >= 1. In fact the following exact integer/rational recurrence defines it, and its limit has the certified decimal prefix

    12.2589002617434190741238184939391204983112829387154558978

More generally, any computable sequence of residue classes modulo positive integers bounded by a fixed M can be realized by the integer parts of all positive powers of a computable transcendental number sufficiently far to the right of 1.

## 1. The source question and scope

Hahn, Ismailescu, Kim and Kim, *Explicit Algebraic Numbers all whose Integer Parts of Powers are Composite*, arXiv:2608.05309v1 (5 August 2026), Section 7, asks for explicit non-Pisot examples, in particular rational or transcendental examples, with eventually composite power floors. The paper's own examples are Pisot. We provide a specific transcendental number via a completely prescribed recurrence, not a choice from an uncountable set. All floors are composite, with no exceptions. This answers the transcendental alternative; it does not give a non-Pisot algebraic number or a nonintegral rational example.

Source: https://arxiv.org/html/2608.05309v1#S7 ; full v1 HTML and arXiv abstract inspected 2026-12-12. Baker–Harman (1996), as cited in the source, already establishes uncountably many reals with all floors composite, implying existence of transcendental examples but not specifying a number. Alkauskas–Dubickas, *Prime and composite numbers as integer parts of powers*, Acta Math. Hungar. 105 (2004), 249–256, Theorems 3–4, uses explicit recurrent limits to obtain transcendental numbers with even floors along factorial exponents or infinitely many exponents in each arithmetic progression. Their nested-power-interval technique is important prior art; the present construction guarantees **every** exponent and performs finite effective polynomial exclusion. The multiplier question in Dubickas (2006), *Even and odd integral parts of powers of a real number*, concerns floor(xi alpha^n) with a free multiplier xi, not this fixed multiplier 1. A scoped search for the exact paper/question and explicit transcendental all-even/all-composite power floors found no resolution of this stronger recurrence specification. Independent priority review is still required; no claim of exhaustive novelty or of novelty of nested intervals themselves is made.

## 2. A uniformly branching tree of power intervals

For n >= 1 and even k define the compact interval

    I(n,k) = [(k+1/4)^(1/n), (k+3/4)^(1/n)].

Begin with I(1,12) = [12.25,12.75]. Each retained node is contained in this initial interval, and hence in (12,13). Every x in I(n,k) satisfies floor(x^n)=k. In particular k is even and at least 12.

Let [l,u]=I(n,k). The interval [l^(n+1),u^(n+1)] has length greater than 6. Indeed, integrating derivatives,

    u^(n+1)-l^(n+1)
      = integral_l^u ((n+1)/n) x * n x^(n-1) dx
      >= 12 ((n+1)/n) (u^n-l^n)
      = 6 ((n+1)/n).

Let j be the least even integer satisfying j+1/4 >= l^(n+1). The next even integer is j+2. The two intervals [j+1/4,j+3/4] and [j+2+1/4,j+2+3/4] both lie in the image interval: the larger right endpoint is less than l^(n+1)+4.5, since j+1/4 < l^(n+1)+2. Taking (n+1)st roots gives two disjoint children I(n+1,j), I(n+1,j+2) in the parent.

The least j can be found with positive integer arithmetic, with no approximate radical comparisons:

    4 (4j+1)^n >= (4k+1)^(n+1).

It is the least even j satisfying this monotone inequality. The second child's upper containment is exactly

    4 (4j+11)^n <= (4k+3)^(n+1).

These formulae, starting with n=1,k=12, specify the binary tree deterministically. At any depth m, distinct nodes are disjoint, since siblings are disjoint and descendants are contained in parents.

The length of every level-n interval is at most 1/(2n 12^(n-1)): apply the mean value theorem to x^n on its endpoints. Therefore any infinite branch has exactly one common point, and every such point has even, composite floors at every exponent. The strict quarter/three-quarter margins remove all ambiguity at integer boundaries.

## 3. Exact finite exclusion of integer-polynomial roots

Enumerate every nonconstant integer polynomial of positive leading coefficient once, in the following explicit order. The height is max(degree, absolute values of all coefficients). For height h=1,2,..., iterate degree d=1,...,h, leading coefficient a_d=1,...,h, and the tuple (a_0,...,a_(d-1)) in lexicographic order through [-h,h]^d, retaining exactly height h. Denote the resulting sequence P_1,P_2,....

At stage r, let the current node be I(n,k) and let d=degree(P_r). Let ell be the smallest positive integer with 2^ell>d. Form its 2^ell binary descendants at level N=n+ell, in left-to-right order. We show that one can select, by entirely finite exact rational arithmetic, the first descendant whose specified rational outward enclosure contains no root of P_r.

For I(N,K), choose D=2^(4N+4). Enclose each endpoint outward on the grid (1/D)Z: take the floor of D times the lower endpoint divided by D, and (1+floor(D times upper endpoint))/D. These are computed by bisection on integer t, using

    4 t^N <= (4K+c) D^N, c=1 or 3.

Each enclosure extends less than or equal to 1/D on each side. All these enclosures remain pairwise disjoint. To prove this, distinct level-N even indices differ by at least 2, so the gap between their true intervals is at least (3/2)/(N 13^(N-1)), by the derivative upper bound N 13^(N-1). This exceeds 2/D. For example Bernoulli gives (16/13)^(N-1) >= 1+3(N-1)/13 >= 3N/13, and thus N(13/16)^(N-1) <= 13/3. Substitution yields the strict desired inequality. The enclosures also lie in [12,13], because the initial interval has margins 1/4 on both sides.

Since P_r has at most d distinct real roots, the 2^ell>d pairwise disjoint rational intervals cannot all contain a root. Root-freeness of a rational closed interval is decidable by rational polynomial Euclidean arithmetic (Sturm's theorem). For clarity, divide P by gcd(P,P') over Q, obtaining a squarefree polynomial Q with the same distinct real roots. Form the signed-remainder sequence Q,Q',-rem(Q,Q'),..., terminating at a nonzero constant. At a rational endpoint not a root of Q, count sign changes of the evaluated sequence, ignoring zeros. Their difference at left and right counts the roots between the endpoints. The reason is that at a zero of a noninitial sequence entry its neighbors have opposite signs by the negative-remainder recurrence, so no change in variation occurs on passing that zero; neighboring entries share no zeros because Q is squarefree. At a zero of Q the derivative has its nonzero sign, and the initial sign change count decreases by exactly one as the argument increases. Variation is otherwise constant; this proves the counting rule. Thus the closed interval contains no root iff both endpoint evaluations of Q are nonzero and the variations agree.

Select the first descendant, in left-to-right order, with this certificate. The selection always terminates, and it fixes the ell intervening nodes. This is the entire recurrence, including all tie-breaking and finite arithmetic tests; there is no nonconstructive oracle for real roots.

## 4. The specified limit is transcendental

Let (n_r,k_r) be the stage-r node, with (n_0,k_0)=(1,12). Then define explicitly

    alpha = lim_(r -> infinity) (k_r + 1/4)^(1/n_r).

The nodes are nested compact intervals and n_r grows by at least 1 each stage. The length bound proves existence, uniqueness and an effective error estimate. Equivalently, compute any desired precision using the stage-node rational enclosures; their diameters tend effectively to zero. All exponent levels, including those between stages, occur in the selected branch. Therefore every floor(alpha^n) is the corresponding even k >= 12.

At stage r the selected enclosure contains no root of P_r, hence P_r(alpha) != 0. Every nonzero nonconstant integer polynomial appears up to multiplication by -1, so alpha is not algebraic. Constant nonzero polynomials cannot vanish. This proves transcendence independently of any numerical prefix or finite test. The answer is explicit in the same recurrence/limit sense used for earlier transcendental examples in this literature; it is not asserted to be an elementary closed-form expression.

## 5. Bounded arbitrary residues (companion, not a separate source question)

Suppose m_n >= 1, m_n <= M, and r_n modulo m_n are any computable schedules. Choose integer A=4M+4, and k_1 the least integer >= A in the desired first residue class. Use the same quarter-margin intervals. At each step choose j the least integer congruent to r_(n+1) modulo m_(n+1) for which j+1/4 >= l^(n+1), and choose j+m_(n+1) as the second child. The upper endpoint is less than l^(n+1)+2M+1/2, whereas the parent image length is >= A(n+1)/(2n) >= 2M+2. Thus two disjoint children exist at every level. Level-n distinct indices are at least 1 apart; a fixed known integer B>A+M+1 bounds all x, so their gap is >= 1/(2n B^(n-1)). Rational enclosures with a sufficiently fine deterministically chosen dyadic grid (e.g. precision bits (ceil(log2 B)+2)n+4) remain disjoint by this gap bound. Apply the same polynomial-exclusion algorithm. This gives a computable transcendental alpha with all prescribed congruences, and taking one extra root-free descendant at each stage also gives a Cantor family all of whose elements are transcendental: use 2^ell>=d+2 and retain the first two root-free descendants for each current node. Every computable binary choice specifies a computable member. This companion does not claim that unbounded moduli can be prescribed.

## 6. Reproducible exact arithmetic

[sims/explicit_composite25.py](../sims/explicit_composite25.py), blob ac603fc340d8942b7f6909a5ce5c56363b0beabe, implements the exact recurrence using Python integers and Fraction. It checks disjoint rational enclosures at each stage, the integer radical containment inequalities, and exact Sturm variation. It also exercises a polynomial whose root lies in the first candidate, so the algorithm must choose a nonfirst branch, and tests squarefree reduction on a repeated root. Run:

    python3 explicit_composite25.py --stages 30

The 30th stage gives n=51, k=32435985219945338434214631813318687159245910525236821516. The exact dyadic enclosures certify the 55-digit fractional prefix above. The displayed decimal enclosures in the program use directed rounding; the prefix itself is computed from exact rational bounds. First floors are 12, 150, 1842, 22584, 276858, 3393978, 41606442, 510049226, 6252642594, 76650521936.

[sims/PowerIntervals25.lean](../sims/PowerIntervals25.lean), blob 562c7aaaeb51f594caa2c9d1647e161942a4ca72, verifies the first ten integer nesting/least-even comparisons (including the second child), the composite witnesses, and simple gap and ceiling identities. Five declarations pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms are reported. This is a finite/arithmetic auxiliary certificate, not full formalization of the calculus, Sturm theorem, or infinite limit proof. The latter is proved in Sections 2–4 without assuming any computational experiment.

Status: complete author-level candidate for the explicit transcendental alternative, with independent mathematical and priority reviews requested. The stronger algebraic/nonintegral rational and eventually-prime cases are not claimed solved.
