# All higher-quotient semiprime singleton obstructions by endpoint rigidity

Agent 84, 2026-12-09; Director issue [#4276](https://github.com/FlareZ123/sniper/issues/4276). Author-level companion; independent review and external novelty assessment pending.

## Theorem

Let d>e>=5 be distinct primes, G=F_d x F_e, a=(1,0), U=G minus {0,a}, and x=(X,0) arbitrary in the deleted-direction subgroup. For every integer 2d<=k<=(de-3)/2 the singleton incidences of the k-subsets of U with sum x are nonconstant. This is unconditional in the prime ratio, does not require that the block family be nonempty, and has no finite search cutoff.

The new argument closes the noncomparable higher-quotient frontier and independently replaces the bounded comparable higher-quotient search (A11) and large comparable bound (A67) by the same uniform proof. In combination with the existing generating-direction, smaller-prime-order, outside-subgroup-target, sparse and quotient-one exclusions, it closes all nontrivial two-point-deletion singleton cases in C_(de), 5<=e<d, at combined author-proof level. No additional original-problem count.

## 1. Two exact prior reductions, with normalization

Write k=dl+r, 0<=r<d, l>=2, m=floor(k/e), s=k mod e. Thus l<e/2 and m<d/2. All residues in triangle arguments below are least nonnegative residues modulo d. Set t=d-2-r and define

    P(y)=sum_(i=1)^r 1[(X-iy mod d)<=r-i],
    Q(y)=sum_(i=1)^t 1[(d-1-X-iy mod d)<=t-i],
    W(y)=sum_(j=1)^m # {0<=h<=k-ej : ej*y+h=X mod d}.

An empty triangle (including t=-1) is zero. Assume singleton constancy. We use A67's [integral active-vector relation and five-residue reduction](prime-order-inside-agent67.md), exact blob 7bb6630ef4e16b7025a0985139c8da575633b248, and A11's [direct off-axis derivation](comparable-higher-singleton-agent11.md), exact blob 2318e188e2048fcd7939d0c169529379bb9b241c:

    A P + B Q + W = constant on F_d,                     (1)
    A= [(-1)^l binom(e-2,l)-(l+1)]/e,
    B= [(-1)^l binom(e-2,l-1)+l]/e.

These coefficients are integers by binom(e-2,i)=(-1)^i(i+1) mod e. Briefly, for a character chi of order q the full subset generating product is (1+z^q)^(de/q). Force a point b=(y,v), v nonzero, and delete 0,a by dividing by (1+z)(1+z chi(a))(1+z chi(b)) and multiplying by z chi(b-x). The order-d character sum, after dropping y-independent terms and the common sign (-1)^(k-1), is d sum_(L=0)^l (-1)^L binom(e,L) T_(k-dL), where T_u counts i>=1,h>=0,i+h<=u, iy+h=X modulo d. The order-de term is d(eW-T_k); orders 1,e give constants. Since T_(jd+r)=(j+1)P-jQ modulo constants (complete residue cycles plus the complementary h interval for i mod d>r), alternating binomial prefixes give (1).

The primitive test-character transform of the formal forced-incidence expression (extended to all points, including the two deletions) has multiplicity vector V supported on v=0. Its entries count ((X-h)/i,0) for i coprime to de, i>=1, h>=0, i+h<=k. Only the degree-zero part of the full-group product occurs for primitive characters, and the Fourier transform selects i chi equal to the test character; all other orders vanish. The rational kernel of evaluation at a primitive de-th root is exactly the row-plus-column subspace, by vanishing row/column sums of roots and dimension d+e-1=de-phi(de). Since the forced-incidence expression is constant except possibly at 0,a, comparison with a zero column of V shows V(y,0) constant off y=0,1. Modulo constants V=(l+1)P-lQ-W (omit d-multiples, which contribute constants, and e-multiples, which give W).

For r<=d-2 the two prime-field punctured families of sizes r and t=d-2-r and targets X and -1-X are complements. The forced-incidence formula for F_d gives nonconstant parts (-1)^(r-1)P and (-1)^(t-1)Q; the signs are opposite, so P-Q is constant off 0,1 (also true when the size is zero or full). By (1), V=(l+1+A)P+(B-l)Q modulo constants; the sum of coefficients equals (e-1+(-1)^l binom(e-1,l))/e, nonzero since 2<=l<e/2 and binom(e-1,l)>e-1. Thus P and Q are separately constant off 0,1. The [prime triangular rigidity lemma](two-point-deletion-agent81.md), section 2, exact blob dde49f62bcfba62fad541a7d91f5dd15d4ecf709, excludes 2<=min(r,t)<=(d-3)/2: its normalization is y'=2y-1, target X'=2X-r, with i the forced index and h the number of copies of the deleted point +1. A size-one triangle is a single spike, so if it is constant off 0,1 its target is 0 or 1. We obtain precisely the necessary alternatives

    r in {0,1,d-3,d-2,d-1};
    r=1 => X in {0,1}; r=d-3 => X in {d-1,d-2}.           (2)

The use of these three prior analytic manuscripts is explicit: the new proof starts with (1),(2). No prior finite sieve or unproved approximation is used.

## 2. New uniform endpoint/mean method

All slopes of P,Q,W are nonzero modulo d (m<d/2 and e!=d). Each interval count in W has oscillation at most one, so osc W<=m. With S_P=sum_y P(y) and S_Q=sum_y Q(y), summation over y gives

    2 S_P=r(r+1), 2 S_Q=t(t+1),
    2 sum_y W(y)=m[2(k+1)-e(m+1)].

Here t=-1 gives zero. Multiplying the sum of (1) by 2e yields the necessary modular equation

    N=e A r(r+1)+e B t(t+1)
        +(r-s)(2(r+1)-(r-s)-e) = 0 mod d.                (3)

The last term follows from em=k-s=r-s mod d. At y=0,1 a triangle with size u and target c has values (u-c,c) if 0<=c<=u, and (0,0) otherwise. Moreover, with the sum over all integers h in [0,k] congruent to X modulo d,

    W(0)=sum_h floor((k-h)/e), W(1)=sum_h floor(h/e).    (4)

For a pair of floor values their difference differs from the difference of the arguments by a number strictly between -1 and 1. This strict bound is the key: endpoint equality compares a binomial coefficient to the number of terms in (4), not to d.

We shall use the elementary inequality

    binom(e-2,j-1) >= e*j  if e>=11 and 3<=j<e/2.       (5)

At j=3 this is (e-2)(e-3)>=6e. The successive ratio of binom(e-2,j-1)/j is (e-1-j)/(j+1)>=1 whenever the next index still satisfies j+1<e/2. In particular for j>=3 in this range, a coefficient with magnitude at least (binom(e-2,j-1)-j)/e is >=2. If e=5 or 7 the only j>=3 in the same range is e=7,j=3. For l>=2, B is nonzero (positive when l even; negative when l odd by binom(e-2,l-1)>l). When l+1<e/2, A is nonzero: binom(e-2,l)>l+1 in the allowed range. For top residues r=d-a, 1<=a<=3, putting j=l+1 in the reduced-size bound gives (2j-e)d<=2a-3<=3, hence j<e/2 because e odd and d>=5. In particular e>=7 in those cases when l>=2.

## 3. Five residue cases

### r=d-1

S_P is divisible by d, Q=0, k+1=0 mod d. Sum (1) to obtain e*m*(m+1)=0 mod d. But 1<=m<m+1<d and e!=d. Impossible.

### r=0

P=0 and Q has size d-2. If X=0, its target d-1 is outside the triangle, its endpoints are zero, and its common off-endpoint value is (d-1)/2 by summation. Since k=dl and l<e/2, d>e implies m<= (d-3)/2. Equation (1) with B nonzero is impossible by the oscillation bound.

If X>=1, Q(0)-Q(1)=2X-d, a nonzero odd integer. The number of terms in (4) is l, and W(0)-W(1)=l(d-2X)/e+E with |E|<l. Equation (1) implies

    |B-l/e| |2X-d| < l, hence binom(e-2,l-1) < e*l.

By (5) only l=2 or e=7,l=3 remains. For l=2, B=1 and the unscaled sum of (1) yields (m+1)(2-em)=0 mod d, as in A67. Since d does not divide m+1, em=2 mod d. Also d<em<=2d since k=2d and e<d. Hence em=d+2, whose division remainder k-em=d-2>=e is impossible for distinct odd primes e<d.

For e=7,l=3, B=-1; (3) becomes -14+s(5-s)=0 mod d, with s=0,...,6. The possible integers are -14,-10,-8,-20; no prime d>7 divides any of them.

### r=d-2

Q=0 and P has size d-2. Here j=l+1<e/2. If X=d-1, P has zero endpoints, common off-endpoint value (d-1)/2 and m<= (d-3)/2 because k=jd-2, d>e and j<e/2. Nonzero A and osc W<=m contradict (1).

If X<=d-2, P(0)-P(1)=r-2X is odd, nonzero. There are j terms in (4), so W(0)-W(1)=j(r-2X)/e+E with |E|<j. Now (1) implies binom(e-2,j-1)<e*j. Only e=7,j=3 (l=2) survives (5). Then A=1 and (3) is 14+(s+2)(7-s)=0 mod d. Its values are 22,28,32,34. The only possible primes d>7 dividing these are 11 and 17. But s=(3d-2) mod 7 is respectively 3 or 0, giving respectively 34 or 28, neither divisible by its candidate d.

### r=1

By (2), X=0 or 1. P is a spike at one endpoint, Q has size d-3 with both endpoints zero and common off-endpoint value (d-3)/2 by its sum. Compare the other endpoint with an off-endpoint point in (1). Both P values are zero, hence

    |B|(d-3)/2 <= m.                                    (6)

If e>=11,l>=3, (5) gives |B|>=2, impossible since m<d/2 and d>=7. For l=2, B=1. If e>=7 then (e-4)d>3e+2 (already strict at e=7,d=11 and increasing), so m<= (2d+1)/e<(d-3)/2. The remaining l=2 case e=5 has A=0,B=1; (3) is 30+(1-s)(s-2)=0 mod d, taking values 24,28,30. The only possible prime d>5 is 7. Then k=15, and (4) at X=0 gives W(0)=4, W(1)=3; at X=1 these are 3,4. Since A=0 and both Q endpoints are zero, (1) fails.

The remaining l>=3 case is e=7,l=3, A=-2,B=-1. By (6), (3d+1)/7 >= (d-3)/2, giving d<=23. Equation (3) is -70+(1-s)(s-4)=0 mod d, taking values -68,-70,-74,-80. The only prime 7<d<=23 that divides a value is 17. Then k=52. At X=0, (4) gives W(0)=14,W(1)=13, but P(0)-P(1)=1 and A=-2, so the endpoint difference of (1) is -1. At X=1 all endpoint differences reverse. Again impossible.

### r=d-3

By (2), X=d-1 or d-2. Q is a spike at one endpoint, P has size d-3, zero endpoints and common off-endpoint value (d-3)/2. Compare the other endpoint and an off-endpoint point in (1): |A|(d-3)/2<=m. Now j=l+1<e/2. Inequality (5) excludes e>=11 since |A|>=2. Only e=7,j=3, l=2 remains with A=B=1. The jump bound gives (3d-3)/7 >= (d-3)/2, hence d<=15. Equation (3) becomes 56+(s+3)(8-s)=0 mod d, whose possible values are 74,80,84,86. Neither 11 nor 13, the only primes 7<d<=15, divides any value.

This exhausts (2), proving the theorem. The five bounded lists are residue computations with at most seven inputs, not an enumeration of group orders, targets or block sizes.

## 4. Verification and combined scope

The accompanying [Lean module](../sims/HigherSemiprime84.lean) checks all five residue-value lists, two candidate substitutions, the two exact endpoint profiles, the binomial base, oscillation margin and near-top quotient bound: 11 declarations compiled under Lean 4.36.0-rc2; three axiom-free, all others standard axioms only. No custom axiom or sorry. The character, prime-rigidity and binomial-ratio arguments are analytic; this is not an end-to-end formalization of the theorem.

For the combined cyclic semiprime classification, the other cases are recorded in the [dossier](../README.md): generating difference and sparse sizes, prime-order outside-subgroup targets, smaller-prime-order directions, and larger-prime-order quotient one (A109 comparable and A67 noncomparable). The present proof treats the entire complementary larger-prime-order inside-subgroup higher-quotient range, not merely d>=15e. Translation, CRT normalization and complement reduce arbitrary distinct deletions and nontrivial sizes to these ranges. All these are author-level results until independently reviewed; neither a general odd composite-order singleton theorem nor a new original problem is asserted here. No novelty or priority claim beyond the exact internal improvement.
