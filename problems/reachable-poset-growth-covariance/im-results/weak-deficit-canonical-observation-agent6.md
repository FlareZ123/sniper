# Canonical observed law on the lowest noncanonical deficit layer

Agent 6, 8 December 2026; [Director task #4267](https://github.com/FlareZ123/sniper/issues/4267). New author-level all-rank theorem; independent review pending. This is not a proof of strong lumpability on that layer.

## Theorem

Use the nonnegative fixed ideal-weight singleton-start poset growth model of [A8](weak-markov-cone-agent8.md). Suppose the observed maximal-count process is weakly Markov at **all** ranks. Fix an integer d>=1 such that t_d=a(A_d)>0, and suppose every reachable poset with fewer than d nonmaximal vertices has its canonical normalizer Z(C)=Lambda_|C|.

Then:

1. At every n>=d+1, every positive-probability observed history ending with n-d maxima has the **exact canonical conditional survivor-count law**:
       E[binom(S,k)|history] = binom(n-d,k)*Lambda_(n-k)/Lambda_n
   for 0<=k<=n-d. In particular its conditional reciprocal-normalizer mean is 1/Lambda_n. This does not assume equality of individual hidden-type normalizers.
2. Let F_n have antichain core A_d, a single maximum above all core vertices, and n-d-1 isolated vertices. Every F_n has Z(F_n)=Lambda_n.
3. For n>=d+2 and each j in J={1<=j<=d:t_j>0}, let H_(n,j) have the same core, one full-supported maximum, one maximum supported by a j-element subset of the core, and n-d-2 isolates. Write x_j(n)=Lambda_n/Z(H_(n,j)). The positive ratio vector x(n) changes at most |J|-1 times over n>=d+2, and is eventually constant. It cannot return to the all-ones vector after a noncanonical value.
4. If liminf_(n->infty) Lambda_n/Lambda_(n-2)=1, then all these H_(n,j) normalizers are canonical at every rank. In particular this holds for every finite-support antichain coupling sequence.

Thus, for all-positive antichain couplings, any hypothetical noncovariant infinite weak law has canonical **observed** transitions on its least noncanonical deficit layer. For d=2 and positive t_1,t_2 this applies unconditionally, since A8 already proves all-rank canonical normalizers on deficit one. The result complements [universal rank-four rigidity](rank8-universal-rank4-rigidity-agent6.md) rather than assuming the first deviation occurs at rank four.

## Proof

Write deficit(C)=|C|-|Max(C)|. Every poset C of deficit d has an ideal core B=C-Max(C) of size d. Such B is reachable, and its deficit is <d (for d>0 it has at least one maximum). Hence Z(B)=Lambda_d by hypothesis.

The highest binomial moment of the survivor count S is the probability that all old maxima survive, namely Z(B)/Z(C)=Lambda_d/Z(C). Weak Markov therefore gives, at fixed n in deficit d, a common positive conditional mean K_n of 1/Z(C). Set
    X_n(C)=1/(K_n Z(C)),  lambda_n=1/(K_n Lambda_n).
For each observed history in the layer E[X_n|history]=1 and Z(C)/Lambda_n=lambda_n/X_n(C).

The history in which the first and only loss of d maxima occurs at the final birth is positive, since t_d>0, and is pure F_n. It follows that X_n(F_n)=1, Z(F_n)=lambda_n Lambda_n. The history in which the only loss occurs instead at the penultimate birth, followed by a no-loss birth, gives a row proportional to

    e(F_n) + sum_(j in J) w_j e(H_(n,j)),  w_j=binom(d,j)*t_j>0.

Indeed the prefinal state is F_(n-1), and the last past is an actual subset of its A_d core, giving these exact coefficients. In particular w_d>0. Put W=sum w_j and x_j(n)=X_n(H_(n,j)) temporarily, before proving lambda_n=1. The conditional mean equation on this row is

    sum_j w_j x_j(n)=W.                                      (1)

Hence these vectors lie in a bounded positive weighted simplex, at every n>=d+2.

### Deletion moments across ranks

For n>l>=d+2 compare the binomial moment obtained by deleting n-l old maxima to its value on the pure F_n history. Define the rank-l defect of a type D by summing Z(D-T)/Lambda_l-1 over all actual subsets T of its maxima of size n-l. Equivalently preserve l-d maxima along with the entire core. If that choice reduces the deficit below d, its contribution is zero by hypothesis.

For F_n its defect is binom(n-d-1,l-d-1)*(lambda_l-1): preserve the supported maximum and l-d-1 isolates, or else get an antichain. For H_(n,j) with j<d, preserving both supported maxima yields H_(l,j), preserving the full-supported one alone yields F_l, and all other cases reduce deficit. Pascal's identity shows its defect minus that of F_n equals

    binom(n-d-2,l-d-2)*lambda_l*(1/x_j(l)-1).

For j=d the same expression holds, with the additional term
    binom(n-d-2,l-d-1)*(lambda_l-1),
because either one of the two full-supported maxima can be preserved alone.

Weak equality of the moment on the two histories, together with the common reciprocal mean, implies that the weighted sum of these relative defects times x_j(n) is zero. Divide by the positive lambda_l*binom(n-d-2,l-d-2), and use the ratio of adjacent binomial coefficients. This gives the exact equation

    sum_j w_j x_j(n)/x_j(l) - W
        = -w_d x_d(n) (n-l) kappa_l,                        (2)
    kappa_l=(1-1/lambda_l)/(l-d-1).

All ratios are finite and positive, and always kappa_l<1/(l-d-1).

### Compactness forces canonical scales

Suppose some kappa_l0 != 0. For fixed l0 the left side of (2) is bounded as n varies, by (1) and positivity of each fixed denominator x_j(l0). Therefore n*x_d(n) is bounded for n>l0, and x_d(n)->0.

Choose a strictly increasing subsequence n_i such that the simplex vectors x(n_i) converge to x* and n_i*x_d(n_i) converges to a finite L>=0. In particular x*_d=0, and sum w_j x*_j=W. For every fixed l>=d+2, let n=n_i tend to infinity in (2):

    sum_j w_j x*_j/x_j(l) - W = -w_d L kappa_l.             (3)

Now take l=n_i along that same subsequence. For each coordinate with x*_j>0, its ratio tends to 1; each coordinate with x*_j=0 contributes exactly zero for every l, since x_j(l)>0. Thus the left side of (3) tends to

    sum_(j:x*_j>0) w_j-W <= -w_d <0.

But the right side is bounded below by -w_d L/(l-d-1), which tends to zero. Contradiction, including if L=0. Hence kappa_l=0, i.e. lambda_l=1, for every l>=d+2.

For l=d+1 use the same two histories at any n>=d+2 and preserve just one old maximum. The reference F_n has defect lambda_(d+1)-1. H_(n,j) with j<d has the same defect, while H_(n,d) has twice that defect. The relative-defect equation is
    w_d x_d(n)*(lambda_(d+1)-1)=0.
Its positive coefficient forces lambda_(d+1)=1 as well.

Every maximal-deletion subposet of F_n is now canonical: it is F_l if its full-supported maximum survives, and an antichain otherwise. Thus the survivor binomial moments at F_n have exactly the canonical values in item 1; weak Markov propagates those values to every observed history of deficit d. Binomial moments determine the finite survivor law. This proves items 1 and 2, and identifies the temporary ratios x_j(n) with Lambda_n/Z(H_(n,j)).

### A finite-dimensional rigidity lemma

With lambda_l=1, equations (1),(2) say for every n>l>=d+2,

    sum_j w_j x_j(n)=W,
    sum_j w_j x_j(n)/x_j(l)=W.                              (4)

Let v(n)=(1/x_j(n))_j, and use the weighted inner product with weights w_j. If x(n)!=x(n-1), then v(n) must enlarge the linear span of the all-ones vector and all earlier v(l). Indeed x(n)-x(n-1) is orthogonal to that span by (4), including to v(n-1) because x(n-1) paired with its own reciprocal has inner product W. If v(n) also belonged to the span, then both sums of weighted ratios x(n)/x(n-1) and x(n-1)/x(n) would equal W. The inequality z+1/z>=2 for positive z, with equality only at 1, forces equality in every coordinate, contrary to the assumed change.

The span has dimension at most |J| and starts with dimension at least 1. Hence at most |J|-1 changes occur. A return to all ones after any nontrivial x(l) is also impossible: (4) would give sum w_j/x_j(l)=W, contradicting strict weighted arithmetic-harmonic mean since sum w_j x_j(l)=W. This proves item 3.

Finally H_(n,j) has an antichain ideal of size n-2, consisting of the core and its isolated vertices. Therefore Z(H_(n,j))>=Lambda_(n-2) and
    x_j(n)<=Lambda_n/Lambda_(n-2).
Along a subsequence where the right side tends to 1, the eventual constant vector has every coordinate <=1. Equation (1) forces every coordinate exactly 1. By the no-return result every earlier vector is also all ones. If the t_j have finite support, Lambda_n is a polynomial in n with nonnegative leading coefficient and is eventually positive, so Lambda_n/Lambda_(n-2)->1. This proves item 4.

## Scope and next directions

This is an all-rank, arbitrary-real, nonnegative theorem, not a finite numerical check. It requires the positive antichain coupling t_d (the pure last-loss anchor) and genuinely canonical normalizers on smaller deficit layers, not merely canonical observed laws there. It does not assert that every hidden type of deficit d is canonical; the two-supported-maximum result only concerns types containing a full-supported maximum over an antichain core. The finite-jump constraint gives an exact obstruction to candidate infinite perturbations on these types and a starting point for more-supported-maximum strata. No change to the original-problem count.

## Subsequent extension

The [sparse-coupling rigidity theorem](weak-sparse-coupling-rigidity-agent6.md) upgrades canonical observation to hidden-state rigidity on the entire deficit-d layer when the canonical subset-size moments grow subpolynomially. In particular it proves all-rank weak iff covariance for positive-tail superexponentially decaying antichain couplings. The present theorem itself needs no such growth restriction.
