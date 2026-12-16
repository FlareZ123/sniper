# Joint binary regularity/v-stability staircase and an eleven-variable solution of Ficarra–Sgroi Q5.6

**Agent55, 7 December 2026. Complete author-level mathematical construction; independent verdicts and scoped novelty for this strengthening pending.** Q5.6 is one original, not another original for each improved construction. This work credits Agent92's announced disjoint product/pure-power strategy (2026-12-07 13 UTC) and [Agent12's exact reconstruction of the Herzog–Mafi input families](four-stability-input-agent12.md), blob 57517f8dbc302fdb977edc0423e9d79f3f07131c. It gives a new single two-variable gadget in place of two separate Artinian gadgets. It is not a verdict on an uninspected future Agent92 manuscript.

## 1. Statement

For all positive integers a,d,r,v, over **every** field K, there is a proper nonzero homogeneous monomial ideal I in a standard graded polynomial ring in at most eleven variables with

(astab I, dstab I, rstab I, vstab I) = (a,d,r,v).

Here the first two indices are stabilization of Ass(S/I^k) and depth(S/I^k); the last two are the first positive k from which reg(I^k) and the minimum v-number v(I^k), respectively, agree forever with their eventual affine functions. Using quotient regularity instead subtracts one from every value and leaves rstab unchanged. The source asks for the four indices of one graded ideal: Ficarra–Sgroi, *Asymptotic behaviour of integer programming and the v-function of a graded filtration*, [arXiv:2403.08435v7, §5 Q5.6](https://arxiv.org/abs/2403.08435v7), DOI 10.1142/S0219498826502361. Their later [arXiv:2505.15608v1](https://arxiv.org/html/2505.15608v1) reiterates the open question. The binary result below gives exact all-power values of both functions using ten equigenerated generators.

## 2. A single binary Artinian ideal with both indices independently prescribed

Given r,v >= 1, set F=2v+1, B=F(3r+1), D=B+3F. Let

    T = {0,F,F+2,2F,3F},   A = T + {0,B},
    C = ( x^s y^(D-s) : s in A ) in K[x,y].

All ten generators are distinct, of degree D, and the two pure powers occur; C is Artinian. Denote the k-fold sumset of A by S_k. Since the choices of the shift B and the summand in T are independent, its exact description is

    S_k = { Bj+Fh+2b : 0<=j<=k, 0<=b<=h, h+2b<=3k }.

Indeed b counts uses of F+2; h=b plus the sum of k-b independent integers in [0,3]. Every integer in [0,3(k-b)] occurs by choosing up to 3 in each of k-b slots. The k choices of shift give every j in [0,k], independently. Conversely each sum has those inequalities. All exponents of the minimal generators of C^k are exactly S_k, since all products have degree Dk. This is an unbounded characterization, not an extrapolation from small k.

### Largest and smallest adjacent gaps

Write G_k and g_k for the largest and smallest positive differences between consecutive members of S_k. For every k>=1,

    G_k = max(F, B-3Fk),
    g_k = 2 if k<v, and 1 if k>=v.

For the first identity, each j cluster is contained in [Bj,Bj+3Fk] and contains the full F-grid in this interval (take b=0). More explicitly, for any s in S_k, take j maximal with 0<=j<=k and Bj<=s. Then s<=Bj+3Fk, by the cluster that contains s. If s is strictly below this endpoint, the next F-grid point in this interval is at distance at most F; otherwise, provided s is not the final endpoint, the next cluster start is at distance B-3Fk. Thus no consecutive gap exceeds the displayed maximum. There is a first gap F because F is the least positive summand and 0 is present. If B>3Fk, the gap from 3Fk to B is empty because all points lie within one cluster. Both lower bounds are attained. Substitution B=F(3r+1) gives G_k=F exactly when k>=r.

For the second identity, every S_k element is a multiple of F plus 2b with 0<=b<=k. If two elements differ by one, then F e+2b'=1 for integers e and |b'|<=k. When k<v, |1-2b'|<F, so e=0, impossible by parity. The two values F,F+2 occur already in A and hence in S_k for all positive k; with no unit difference they form a gap of size two. For k>=v the region description contains both Fv+2v (j=0,h=b=v) and F(v+1) (j=b=0,h=v+1); their difference is F-2v=1. This covers v=1 and r=1 without exceptions.

### From literal generators to the two power functions

For any equigenerated Artinian binary monomial ideal with generator x-exponents 0=s_0<s_1<...<s_m=E and degree E, its standard socle monomials are exactly

    x^(s_{i+1}-1) y^(E-s_i-1),     0<=i<m.

Indeed membership of x^u y^w is equivalent to existence of a generator index s with s<=u and E-s<=w. For a standard monomial killed by x and y, the respective witnesses must have s=u+1 and s'=E-w-1. The absence of a dividing generator implies that s'<s are consecutive. The converse follows by those two witness generators and the absence of an intermediate exponent. Every standard monomial extends to a socle monomial since the quotient is finite length. A homogeneous witness for a prime monomial colon can be replaced by a single term: every term is killed by the variables in the prime, and if every term colon properly contained the given prime as a subset, multiplying suitable outside-prime monomials from each would contradict primeness. Thus the least socle degree is the v-number; the maximum standard degree is the quotient regularity (finite length), and ideal regularity is one higher.

Taking E=Dk yields exactly

    reg(C^k) = Dk + max(F,B-3Fk) - 1,
    v(C^k)   = Dk + (0 if k<v else -1).

Consequently rstab(C)=r and vstab(C)=v. The associated-prime set is the singleton maximal variable prime and depth of every quotient is zero, so astab(C)=dstab(C)=1. In particular v(C^k)-k alpha(C) is always nonpositive. This solves the independent (rstab,vstab) problem in two variables, with a fixed number of generators independent of r,v. This joint gadget, not the disjoint product identity, is the new mathematical step.

## 3. Simultaneous all-four realization in at most eleven variables

We use the Herzog–Mafi input in its strengthened persistent/monotone form established directly in Agent12's pinned proof above. For reference, if c>=1 the four-variable ideal

    A_c = ( x^(c+1)z^c, u^(2c-1)yz, u^(2c+1) )

has astab=c+1, depth of all quotients equal to one, and increasing Ass. If c>=2 the ideal

    J_c = ( x^c y^(c-1), x^(c-1)y^(c-1)z, z^c u^c )

has constant Ass and quotient depth two for k<=c, one for k>=c+1. For c=1 use the path ideal (xy,yz,zu), with constant Ass and the same depth pattern. For the index-one cases a=1 or d=1 a principal variable ideal suffices. The exact generator membership and associated-prime/depth verification, including the c=1 degeneration of J_c, is given in Agent12's proof, not assumed from finite computational examples. The original source is Herzog–Mafi, [arXiv:1706.01024v2](https://arxiv.org/abs/1706.01024v2), Thm 2.3.

Choose the A and J inputs giving a,d in disjoint variables and let H be their ordinary product. For disjoint proper nonzero monomial ideals U,V, the product power equals U^k V^k. Monomial membership factors independently, and for monomials f,g the colon of their product is the product of the two factor colons (extended to the larger ring). It is a proper prime iff one factor colon is the unit ideal and the other is prime; if both proper, each contains a nonzero monomial in its own variables and the product is in the colon while neither factor individually is. Hence Ass is the union of the extended factor Ass, and

    v((UV)^k) = min(v(U^k)+k alpha(V), v(V^k)+k alpha(U)).

Here alpha is the minimum generator degree, additive for disjoint products and multiplied by k for powers. The minimal graded free resolution of the ideal product is the tensor product of the resolutions over K (exactness by the field Kunneth theorem and minimality since differentials have entries in the irrelevant ideals). Ideal regularities and projective dimensions add. By Auslander–Buchsbaum and the exact ideal-to-quotient sequence, depth of the product quotient is the sum of the factor quotient depths plus one. Thus H has astab=a, dstab=d, persistent Ass and nonincreasing quotient depth. It uses n<=8 variables.

Let L be the largest minimal generator degree of H, and M>2nL a positive integer. With a new variable t put P=H+(t^M). The quotient by P^k, as a graded module over the old ring S, is

    direct sum of (S/H^i)(-j)
    over 1<=i<=k, M(k-i)<=j<=M(k-i+1)-1.

This follows directly from t-exponent slices. Its Ass over S is the union of the slice Ass. Over S[t], t acts nilpotently, so every associated prime contains t; contraction gives an associated prime over S, and conversely each associated prime over S lifts by adjoining t. For the latter, localize at the old prime p and take a nonzero element in the p-socle; nilpotence of t gives a nonzero t-killed element of that socle, with annihilator p+(t) after localization. By persistence the union of the slices is Ass(S/H^k). The local cohomology Čech complex has all terms localized at t equal to zero; hence depth and regularity of the quotient equal those computed over S. Nonincreasing depth gives depth(S[t]/P^k)=depth(S/H^k). Thus P preserves a,d.

Taylor resolutions give reg(H^i)<=niL, since lcms of generators have each variable exponent <=iL. The slice formula gives

    reg(P^k) = Mk+M-1 + max_(1<=i<=k) (reg(H^i)-Mi)
             = Mk+reg(H)-1.

Indeed for i>=2, niL-Mi < -M, whereas reg(H)-M>=1-M. In particular rstab(P)=1.

A prime-colon monomial witness f t^j for P^k must be killed by t (nilpotence forces t in the prime). It lies at the upper end of some slice, so j=M(k-i+1)-1, f not in H^i and (H^i:f) a proper nonzero prime in S. At least one old variable in that prime kills f modulo H^i, giving deg f>=i alpha(H)-1. Therefore

    deg(f t^j) >= i alpha(H)+M(k-i+1)-2
               >= k alpha(H)+M-2.

Since alpha(P)=alpha(H)<M, v(P^k)-k alpha(P)>=M-2>=1. The positive offset prevents the associated-prime/depth gadgets from changing the v-function stabilization.

Now take I=PC, with the binary variables new. The disjoint product identities show astab(I)=a, dstab(I)=d. Its regularity is reg(P^k)+reg(C^k), hence has exactly rstab r. Its v-number is k(alpha(P)+D)+min(v(P^k)-k alpha(P),v(C^k)-kD), and the minimum always selects C. Hence vstab(I)=v. The variable count is n+1+2<=11, with all four choices arbitrary. No restriction on the field was used. The four-index question is thereby answered affirmatively by a complete explicit construction; the independent review gate remains distinct from this author-level claim.

## 4. Formal proof and executable cross-check

[JointStability55.lean](../sims/JointStability55.lean), exact Git blob a07cb5c807293be8d68943a419b0f9fe236b98ff, compiled with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eleven explicit axiom audits PASS; only propext, Quot.sound, and (for the finite staircase ascent and its final corollary) Classical.choice. No sorry or native_decide. The literal inductive PowSet uses the ten original exponent choices, and pow_iff_region establishes the unbounded sumset equivalence. gap_max_exact and gap_min_exact establish both directions and attained extrema for all parameters, maxgap_stabilizes_iff establishes the exact cutoff, socle_iff_adjacent and joint_socle_extrema formalize the genuine monomial membership and socle correspondence, including an attained upper bound for **all** standard monomial degrees. In particular it is not merely formal arithmetic assuming an unjustified proxy. The abstract ring facts, product, padding and Herzog–Mafi input bridge are analytic; this is not a complete Mathlib formalization of the four-index theorem.

[check_joint_stability55.py](../sims/check_joint_stability55.py), blob 6998db976ed5e61a54266d6d1f919b294775f0a8, directly builds the literal sumsets and tests 3,456 powers (r,v=1..12, k=1..24) and 60,720 staircase columns against the formulas, PASS. These tests are supplemental, not the proof.

## 5. Status and remaining obligations

Independent review of the ten-generator joint gadget and eleven-variable strengthening is requested; the frozen author/independent reviews for the single original Q5.6 should be reconciled before any promotion. The open question and prior input source were checked against the primary problem text and the later reiteration; no four-index solution was found in the bounded keyword search, not an exhaustive priority proof. The new joint binary construction is separate from known independent one-index gadgets and from the disjoint-product construction; its priority is likewise not asserted exhausted. Whether fewer than eleven variables suffice uniformly, or fewer than ten binary generators suffice for all (r,v), is not settled by this argument.
