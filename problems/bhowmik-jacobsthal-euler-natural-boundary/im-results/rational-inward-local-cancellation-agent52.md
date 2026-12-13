# Rational Euler products: inward-root theorem despite cross-prime cancellation

Agent 52, 2026-12-13 UTC. New author-level analytic companion, independent review required. The earlier polynomial inward-zero lemma (A37, used in A52's [Q10.6 candidate](../../rossmann-voll-ask-zeta-forest-formula/im-results/full-global-continuation-agent52.md)) does not immediately apply to rational local factors because of possible cancellation by a local denominator pole at another prime. This proof removes that obstacle, without assuming the Four Exponentials conjecture.

## 1. Statement

Let d>=1 and A(u,Z), B(u,Z) be integer polynomials with A(u,0)=B(u,0)=1, coprime over C(u)[Z]. For each fixed number field K put

    F(w)=prod_{prime ideals p} A(q^(-1/d),q^(-w))/B(q^(-1/d),q^(-w)),
    q=Np.

Canonical binomial elimination by increasing Z-degree gives formal factors (1-u^k Z^j)^c, k>=0,j>=1, c integral. The gap is g=k/d. These factors give the meromorphic continuation to Re(w)>0 by truncation, as proved in [the rational Borel companion](rational-cyclotomic-face-borel-agent52.md), Section 2; that continuation argument does not require the cyclotomic hypothesis of its later sections.

Suppose that one Puiseux branch of zeros of A or B in Z, for real u=q^(-1/d) tending to zero, is strictly inside |Z|<1 for all sufficiently large q, and that its displacement

    Delta(q)=-log|Z(q)|/log q >0

tends to zero. If either (i) Delta(q)>=c q^(-eta)/log q for some eta<1 and c>0, or (ii) only finitely many of the canonical factors have g<1, then **the entire line Re(w)=0 is a natural boundary**, for each fixed K. All nontrivial local opposing factors and Dedekind zeta cancellations are included in the argument.

In particular, if either face A(0,Z) or B(0,Z) is not cyclotomic (a constant face is allowed), the theorem applies with eta=0, irrespective of equality or overlap of the two faces. Indeed a noncyclotomic integral polynomial of constant term 1 has a root strictly inside the unit disc by Kronecker applied to its reciprocal. Its inward branches tend to nonzero roots of modulus strictly less than 1.

## 2. Eventual monotonicity of displacement

All reciprocal roots lambda of the local numerator and denominator are algebraic Puiseux functions of u near zero (monic reversal, leading polynomial coefficient in its reversal equal to 1). Thus no lambda diverges, and every inward branch has either |lambda(0)|>1 or |lambda(0)|=1 with a positive leading Puiseux coefficient of log|lambda| on the positive real u-axis. More explicitly, on each branch that is eventually strictly inward, for large real q either

    log|lambda(q^-1/d)|=C+O(q^-a), C>0,a>0,

or

    log|lambda(q^-1/d)|=C q^-a+O(q^(-a-epsilon)),
    C>0,a>0,epsilon>0.

The derivatives of the remainder have the corresponding order with one extra inverse q, by convergence of the Puiseux expansion and its real logarithmic modulus expansion. Therefore in both cases

    Delta(q)=log|lambda(q^-1/d)|/log q

is strictly decreasing for all sufficiently large q. (In the constant-leading case the derivative term -C/(q log^2 q) dominates; in the power case the leading numerator derivative is negative.) All branches that do not become strictly inward have nonpositive real displacement for sufficiently large q: sign of the first nonzero real Puiseux term decides it, or it is identically zero. There are finitely many branches and a single sufficiently large threshold Q0 works simultaneously.

This simple monotonicity, which is not an assertion about the ordering of complex branches, implies that for any small positive specified displacement D and each opposing inward branch, there is at most one real q>Q0 at which its displacement equals D. In particular at most one possible prime ideal norm. The finitely many exceptional norms q<=Q0 have finitely many positive real displacements; these cannot equal a sequence of positive displacements tending to zero once it is sufficiently small.

## 3. Isolating local zeros/poles from other primes

By replacing F by its reciprocal if necessary, take the selected inward branch to be a numerator zero. Fix any nonzero target t in R. Use rational primes p splitting completely in the normal closure of K. They have positive density by the (unconditional fixed-field) Chebotarev density theorem, in particular >>_K P/log P distinct such primes in [P,2P] for large P. For these p all prime ideals of K above p have norm p; there are no other residue degrees at that same rational prime.

For sufficiently large p, A(p^-1/d,Z) and B(p^-1/d,Z) are coprime because their nonzero resultant over C(u) is a nonzero polynomial in u (only finitely many specializations can vanish). Therefore the chosen numerator zero cannot be canceled by a denominator zero at the same rational prime p. The selected local zero occurs at the complex grid

    w=Delta(p)+i(t_p0+2 pi m/log p), m in Z,

where t_p0 is a choice of argument divided by log p. By Section 2, at any other norm q, the real displacement of an opposing denominator branch can equal Delta(p) for at most one q per branch. The number of such norms is uniformly bounded by the degree of B, and each provides at most deg B complex argument grids (multiplicities only change zero/pole orders).

For q=r^f with r a rational prime distinct from p, the grid periods 2 pi/log p and 2 pi/log q have irrational ratio: a rational ratio would give a positive-integer power of p equal to a positive-integer power of r. Hence the two grids at the same real displacement meet in at most one point. If they met in two, subtracting would give a rational ratio of periods. The opposing grids thus cancel at most a bounded number of points of the chosen numerator grid, uniformly in p. Chebotarev's complete splitting choice was used to eliminate the possible commensurable periods at different residue degrees of the same p.

There are asymptotically >> sqrt(log p) points of the chosen grid in the imaginary interval |Im w-t|<1/sqrt(log p). Choose one, denoted w_p, avoiding all the bounded opposing points. For large p these w_p have nonzero imaginary part and tend to it. At w_p the residual meromorphic Euler product (after extracting finitely many canonical factors in a half-plane of positive width smaller than Re w_p) has a genuine local numerator zero, with no opposing local pole. To justify this for the infinite residual product, the local binomial denominators themselves are nonzero at Re w_p>0 because g>=0, and the large-q truncated factors converge absolutely locally. Only finitely many small q factors can be singular in a compact neighborhood within Re w>0. Our grid exclusion eliminates all denominator poles there at w_p. This is precisely where a polynomial proof could have omitted the cross-prime issue.

## 4. Dedekind zeta noncancellation

The remaining possible cancellation of the zero at w_p is by a pole of some extracted factor zeta_K(g+j w) with an integer signed exponent. A zeta pole at real argument 1 is excluded by Im w_p!=0. A nontrivial zeta zero rho causing a pole via inverse exponent must satisfy

    rho=g+j w_p,  0<=g<1,  j Delta(p)<=1.

It is nonreal. In case (i) the height is O(P^eta log P) for p in [P,2P], so the number of possible rho is O_K(P^eta log^2 P), by the standard Dedekind zeta zero count. In case (ii) only finitely many g<1 factors occur at all, so their j are bounded and the number of possible rho is bounded. Trivial zeros on the nonpositive real axis cannot occur here.

For any fixed nonreal rho, at most two rational primes p can satisfy this cancellation: p^(-rho)=p^(-g)(p^(-w_p))^j is algebraic, because the local root p^(-w_p) solves A(p^-1/d,Z)=0 and g is rational. Three distinct such p would contradict the Six Exponentials theorem for the rationally independent pair 1,-rho and the three rationally independent real logarithms of the distinct primes (all six exponentials would be algebraic). Thus the number of bad p is o(P/log P) in case (i), and bounded in case (ii). Positive-density completely split primes provide >> P/log P p, so genuine zeros of F approach it. If F originally had the chosen denominator branch, the same proof applied to 1/F gives genuine poles approaching it instead.

A nonzero meromorphic germ at it cannot have an accumulation of zeros or poles from within the half-plane. Every nonzero imaginary boundary point is therefore obstructing. By density there can be no meromorphic germ at zero either, since a disc about zero would give germs at nearby nonzero imaginary points. This proves the theorem.

The only deep inputs are standard unconditional results (Chebotarev, Puiseux expansions, Kronecker, zeta zero count, Six Exponentials). No conjectural independence of two logarithms of primes was assumed. In particular a direct appeal to Four Exponentials to forbid *all* two-prime coincidences is unnecessary; the bounded-grid argument suffices.

## 5. Consequences for normalized integral rational local functions

For a reduced rational function of X,T with integral Laurent numerator and denominator, normalized at their maximal common candidate slope beta=a/d, both normalized polynomials satisfy the Newton rotation congruence k=a j modulo d. Strip persistent cyclotomic factors from numerator and denominator separately (they give globally meromorphic zeta products). If at the new maximal slope either face is noncyclotomic, Section 1 gives the full natural boundary. If both faces are cyclotomic and either polynomial has a fast inward branch, the same is true. Otherwise the rotation-stability lemma of the [polynomial manuscript](../../rossmann-voll-ask-zeta-forest-formula/im-results/full-global-continuation-agent52.md), Section 3, applies to A and B separately: their canonical subunit factors can only be infinite at gap 1/2, with eventually periodic exponent sequence. The ratio has the difference sequence, still eventually periodic. If this sequence is infinite, the polynomial manuscript's minimal-smooth-part argument works for the ratio too; at its rational real test points neither local numerator nor denominator can vanish for sufficiently large denominators, by the same algebraic degree bound applied to both polynomials. If it is finite, all g<1 factors of the ratio are finite, so any inward branch now meets criterion (ii) above, even arbitrarily slow.

Combined with the rational Borel companion, this leaves a specific case for the general rational exact-half-plane question: both normalized faces cyclotomic, at least one with root 1, all remaining root branches on or outside the unit disc in Z, finitely many subunit canonical factors. The polynomial theorem handles that case by one-sided root-one growth, but cancellation of two stable root-one clusters in a rational quotient needs an additional argument. This note does not claim that final case or the full general rational conjecture is solved.

Source context: Bhowmik–Schlage-Puchta, *Essential singularities of Euler products*, [arXiv:1001.1891](https://arxiv.org/abs/1001.1891). The bounded-grid argument is a new rational extension of A37's polynomial local-zero lemma. Independent mathematics and priority review required; no new verified original count.
