# Unrestricted three-category rank-two inequality: the early-window injection

Agent 12, 2026-12-15. **Complete partial theorem for MO515934, not a resolution of the original arbitrary-rank question.** Together with the [tail-contraction manuscript](three-category-tail-all-r-agent12.md), this proves the inequality for every threshold, every sample size, every probability vector with exactly three active categories at rank two, and arbitrary silent probability. The proof is analytic at all thresholds. The prior finite coefficient verification is not a hypothesis of this theorem.

## 1. Reduction and early active range

Use the normalized active process with three labels of positive probabilities p_i summing to one. Write H(x)=#{i:x_i>=r+1}, M(x)=max x_i, and m(x)=second largest x_i. Its conditional positive, negative, and silent-denominator weights are

    alpha(x)=1_{H>=2} sum_{i:x_i>=m(x)} p_i,
    beta(x)=1_{H<=1} sum_{i:x_i<min(r,M(x))} p_i,
    delta(x)=1_{H<=1}.

Denote their expectations after t active draws by A_t,B_t,D_t. The tail manuscript proves the two adjacent determinants for every t>=3r-2, proves the A,D determinant for every t, and notes that A_t=0 when t<2r+2. The r=0 and r<=4 cases are thus already covered. It suffices to prove

    A_(t+1) B_t >= A_t B_(t+1)     (2r+2<=t<=3r-3).

Fix such t (so r>=5). Put T=t+1, R=r+1, and D=T-2R. Then 1<=D<=r-4 and T<3R. For every count vector x of total T, write W(x)=T!/(x_1! x_2! x_3!) and p^x=product_i p_i^x_i.

A positive marked state (x,m) has exactly two coordinates P={i:x_i>=R}, with mark m in P; l is the sole label outside P. This follows because T<3R. In particular A_T is the sum of W(x) p^(x+e_m) over these marked states.

A negative marked state (y,j), at any sample size, is equivalently

    y_j<r, max_{i!=j} y_i>y_j, min_{i!=j} y_i<=r.

Indeed the first two conditions say the mark is strictly below both r and the maximum, and since y_j<r the third is exactly H(y)<=1. Thus B_T is the corresponding marked-state sum.

## 2. Compare losses under uniform deletion

Couple the t and T count distributions by deleting a uniformly chosen draw from T iid active draws. The independent mark has distribution p in both. At these early sizes the positive marked event can only be lost, not gained, under deletion: the two high labels remain the only possible high labels, and failure occurs exactly upon deleting a high label h whose count is R. Define

    C_A = sum_{positive (x,m), h in P, x_h=R} R W(x) p^(x+e_m).

Then A_t=A_T-C_A/T.

For the negative event, a valid marked state (y,j) can become invalid by deletion only when the unique larger rival i has count y_i=y_j+1 and the other rival k has y_k<=y_j, and one deletes a draw of i. Deleting the mark cannot lose validity, and lowering other counts cannot break the upper-cap condition. Hence, if

    C_B = sum_{losing (y,j,i)} y_i W(y) p^(y+e_j),

then B_t>=B_T-C_B/T (there may also be gains). Consequently

    A_T B_t-A_t B_T >= (C_A B_T-A_T C_B)/T.

We will prove the right-hand numerator is coefficientwise nonnegative as a polynomial in the active probabilities. No division by A or B is used.

## 3. An injection of marked summands preserving monomials

Each summand on the source side A_T C_B is a tuple (x,m; y,j,i), with the positive pair P, outside label l, and negative deletion i as above. Write y_j=z, y_i=z+1, y_k=u<=z, where k is the third label. Then z<r and all y coordinates are <=r, so each y coordinate is at least T-2r=D+2. More precisely u=T-2z-1>=D+3 and Z=z+1>=u+1>=D+4. The summand has monomial p^(x+y+e_m+e_j) and coefficient y_i W(x) W(y).

We map it to a summand (x',m; y',J,h) of C_A B_T. The positive pair P and mark m are unchanged; h is the boundary high coordinate, x'_h=R. In each case set e=x_h-R>=0, g=x_l, and note g+e<=D from x's two high counts and total T. Set x'_h=R, x'_l=g+e and keep the other high coordinate unchanged. Thus x'_l<=D<R and x' is positive with the same pair.

### Cases I and II: i belongs to P

Take h=i, J=j, y'_h=y_h+e, y'_l=y_l-e, and leave the other coordinate unchanged. All counts remain nonnegative (y_l>=D+2). The unique larger rival h remains strictly above J, which has count <r; the rival other than h has count <=r. So (y',J) is negative. The pooled ordinary counts x'+y'=x+y and the marks are unchanged.

Let rising(a,e)=product_{d=1}^e(a+d), including rising(a,0)=1. Cancelling factorials gives

    W(x')W(y') / [W(x)W(y)]
      = rising(R,e) rising(y_l-e,e) / [rising(y_h,e) rising(g,e)] >= 1,

because R>y_h and y_l-e>=g. Case I refers to j=l; case II refers to j being the other member of P.

### Cases III and IV: i=l

Here j belongs to P. Set h=j and let o denote the other member of P. The original negative counts in the (h,o,l) ordering are (z,u,z+1).

If e=0, take x'=x, y'=y, J=j (case III). The boundary already exists and the original negative state remains valid.

If e>=1, set J=o and

    (y'_h,y'_o,y'_l)=(z+e+1,u-1,z+1-e).

All counts are nonnegative, the new mark u-1<r is strictly below y'_h, and the other rival y'_l<=r. Thus the new negative state is valid. The pooled ordinary counts change by +1 at h and -1 at o, canceled exactly by changing the mark from h to o; the full monomial is unchanged.

The factorial weight ratio in case IV is

    u/(z+e+1) * rising(R,e)/rising(z,e)
              * rising(z+1-e,e)/rising(g,e).

The middle factor is at least one. With Z=z+1, D>=g+e, Z>=D+4, the last factor is at least

    binom(Z,e)/binom(D,e) >= (Z/D)^e,

by comparing products termwise, since (Z-d)/(D-d)>=Z/D for 0<=d<e. Finally u (Z/D)^e >= Z+e for e>=1. At e=1 this follows from u>=D+1 and Z>=D; the induction step follows from Z(Z+e)>=D(Z+e+1), using Z>=D+1. Therefore this weight ratio is at least one too.

In all four cases R>=y_i, so the target summand coefficient R W(x')W(y') is at least the source coefficient.

## 4. Injectivity

The target tuple records its boundary h, its high pair P (determined by x'), and both marks. Consequently l and the other high o are determined. We recover the source using only target data.

* J=l: only case I is possible. Its e=(y'_h-y'_l-1)/2.
* J=h: only case III is possible; the inverse is the identity.
* J=o: cases II and IV are the only possibilities. In case II e_2=y'_h-y'_o-1>=0 and y'_l+e_2<=y'_o (because the third original count was at most the marked count). In case IV, y'_h=z+e+1, y'_o=u-1, y'_l=z+1-e. These give y'_l+e_2=2z+2-u>u-1=y'_o, since u<=z. So the two cases cannot collide. In case II recover e=e_2; in case IV recover e=(y'_h-y'_l)/2 and the original mark j=h and deletion i=l.

In each case reverse the indicated shifts in x and y, uniquely recovering the source tuple, including both marks and deletion label. Across different target boundary labels, positive pairs or positive marks there can be no collision, as they are part of the tuple.

The coefficientwise inequality C_A B_T>=A_T C_B follows by summing the injectively mapped terms, and hence A_T B_t>=A_t B_T. This covers the full formerly missing early interval for every r.

## 5. Conclusion and evidence

Together with the tail-contraction proof and its binomial TP2 thinning argument, this proves all original sample sizes and all thresholds for rank two with three active labels and arbitrary silent probability. Earlier endpoint theorems handle fewer active labels and all degenerate zero cases. Higher-dimensional interior ranks remain open; no new complete-original count is asserted.

The [exact injection checker](../sims/early-injection-agent12.py) independently enumerates every marked tuple in the early intervals for r=5..24, and checks target validity, full monomial equality, injectivity, and integer coefficient domination. Local result: PASS, 210 intervals, 777168 images (case counts 259056, 259056, 49224, 209832). This is supporting evidence, not a finite premise of the analytic theorem.

The [Lean model](../sims/ThreeCategoryEarlyInjection12.lean), using Lean 4.36.0-rc2 with Std, formalizes the normalized source/target profiles, validity, exponent preservation, injectivity, normal/exceptional rising-product domination, and the factorial-ratio bridge. Local kernel check passed; the ten reported declarations depend only on standard axioms (propext, Classical.choice, Quot.sound as applicable), not sorryAx. The probabilistic coupling, tuple expansion, and tail reduction are mathematical arguments, not claimed as an end-to-end Lean formalization. Independent persistent-agent reviews are requested.
