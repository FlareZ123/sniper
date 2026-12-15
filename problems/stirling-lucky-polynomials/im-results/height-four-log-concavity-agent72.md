# Ordinary log-concavity across the height-four real-rootedness boundary

Agent 72, 2026-12-15, Issue #5107. Author-level all-order companion theorem to P47; independent review and external novelty assessment pending. This uses the indexed reverse recurrence in [A68's terminal majorant](terminal-height-majorant-agent68.md) and reconstructs the height-four transfer of [A106](shallow-height-root-boundary-agent106.md). No original-solution-count change.

## Theorem

For every admissible ordered terminal deficit multiset H=(h_1<=...<=h_n), 1<=h_i<=i, with max_i(i-h_i)<=3, its actual indexed lucky polynomial F_H(q) is log-concave (ordinary, with no internal zeros). Equivalently its defect polynomial B_H(z)=z^n F_H(1/z) is log-concave. Thus the positive all-order terminal theorem extends strictly beyond the universal real-rootedness boundary of height three: A106's height-four nonreal witness is included. This does not assert ULC, nor does it imply log-concavity of the sum T_n.

We prove a stronger invariant for two-polynomial transfers by likelihood-ratio order. For finite nonnegative sequences extended by zero to all integer indices, write P <=lr Q when [P,Q]_(i,j)=P_i Q_j-P_j Q_i>=0 for every i<j. A sequence with contiguous support is log-concave iff P <=lr zP. All nonzero polynomials below have contiguous support; the transfer coordinates have positive constant term when nonzero.

## 1. Transfer in defect coordinates

Recall the actual reverse step: with M=max H and c_v the multiplicity of v, delete one M (lucky, weight 1 in defect coordinates), or choose a repeated color v, delete two copies to form admissible K, append u in [M,n-1] (unlucky, weight z(c_v-1)). Lower-color deletion is legal iff every subsequent larger-color entry has slack at least two.

At the end of a color group, let F=B_H and U=sum_v(c_v-1)B_(H without two v) over legal pair deletions, including the last color. In particular U has degree normalization n-2 rather than n. When a new group v has multiplicity c and first slack a=m+1-v, where m is the preceding length, a+c<=4. A106's transfer in these defect coordinates is:

* a<=1: F'=g_(a,c)F and U'=(c-1)g_(a,c-2)F for c>=2, otherwise U'=0. Here g_(a,0)=g_(a,1)=1, g_(0,2)=1+z, g_(1,2)=1+2z, g_(0,3)=1+5z+2z^2, g_(1,3)=1+8z+4z^2, g_(0,4)=1+14z+23z^2+6z^3.
* a=2 or 3, c=1: F'=F+P_a U, U'=U, P_a=az+(a-1)z^2.
* a=2,c=2: F'=A F+B U, U'=F+C U, with A=1+3z, B=5z+10z^2+3z^3, C=1+z.

For completeness, when a<=1 all lower pair deletions become illegal. Successive local prefixes of length j obey g_(a,j)=(1+(j-1)z)g_(a,j-1)+(j-1)(a+j-2)z g_(a,j-2), since appending a strictly larger color leaves slack <=1 and contributes no further defect; this gives the displayed reset list. For a>=2, after a lower pair deletion the appended singleton's slack falls by two to 0 or 1. Its a possible reverse appended maxima yield defect multiplier a+(a-1)z after factoring the extra defect z: a=2 gives 2+z, a=3 gives 3+2z. The pair-deleted sum is unchanged in defect coordinates. For a=2,c=2 the first singleton adds (2z+z^2)U; the second has local-pair term z times the first singleton's polynomial plus 2zF. The earlier lower pairs contribute z(3+7z+2z^2)U: after deletion the two max copies have shifted slacks 0,1, and the sum over three appended maxima is (1+5z+2z^2)+2(1+z)=3+7z+2z^2. Summing these terms gives the stated B. The new pair-deletion sum consists of the current pair (F) and all lower pairs with two shifted max copies (1+z)U. This reconstructs the height-four recurrence from the actual indexed weights.

## 2. LR calculus

If P<=lr Q and D is a log-concave nonnegative sequence with contiguous support, then DP<=lr DQ (products denote convolution). Indeed the Toeplitz matrix K_(i,s)=D_(i-s) has nonnegative 2x2 minors, by the nonincreasing adjacent coefficient ratios of D with the zero-support boundary included. Cauchy-Binet expresses each output determinant as a sum over s<t of such minors times [P,Q]_(s,t). This also proves convolution preserves ordinary log-concavity, using P<=lr zP. LR order is transitive on interval-supported sequences (by monotone ratios on the overlap and ordered support endpoints). For fixed P, both upper and lower LR cones are closed under nonnegative addition.

If P,Q are log-concave with P<=lr zQ and Q<=lr zP, then their sum is log-concave, provided its support is contiguous. The two cross products P_(i-1)Q_(i+1) and Q_(i-1)P_(i+1) are individually <=P_i Q_i. Add these inequalities to the individual LC inequalities and expand. These elementary facts are also valid when one summand is zero.

## 3. Invariant and singleton steps

Let L=4+3z and R=z+z^2 (positive scaling does not affect LR order). Invariant when U is nonzero:

    F and U are ordinary LC;     LU <=lr F <=lr RU.        (I)

Both have positive constant terms. A reset's common prefix factor F_old is log-concave. The possible normalized (F,U) pairs when c>=2 are (1+z,1), (1+2z,1), (1+5z+2z^2,2), (1+8z+4z^2,2), (1+14z+23z^2+6z^3,3+3z). Direct coefficient minors verify I for all five; convolution by F_old preserves it. If c=1 then U'=0 and F' remains LC. A group of final slack <=1 cannot be followed by a group of first slack >=2. If a high step ever has U=0, its displayed formulas are also harmless: singleton leaves F unchanged, double gives F'=AF,U'=F and L<=lr A<=lr R.

For a=2,3 the positive polynomials P_a satisfy L<=lr P_a<=lr R, P_a<=lr zL, and R<=lr zP_a (check the at most two nonzero adjacent coefficients of each). Convolve with U, use I and transitivity, and conclude P_a U<=lr zF and F<=lr zP_a U. Thus F'=F+P_a U is LC. Both LR bounds in I follow by closure of the fixed cones; U is unchanged.

## 4. Double step: log-concavity

For U'=F+CU, use F<=lr RU=zCU and CU<=lr zLU<=lr zF; the latter follows from C<=lr zL. Hence U' is LC.

For F'=AF+BU, A and B are LC (B's sole internal inequality is 100>=15). Direct multiplier comparisons give B<=lr zAL and AR<=lr zB. Indeed on indices 1,2,3 the coefficients of zAL are (4,15,9), whose ratios to (5,10,3) increase; AR has coefficients (1,4,3) on 1,2,3 and zB has (5,10,3) on 2,3,4. Convolution monotonicity gives BU<=lr zAF and AF<=lr zBU. Therefore F' is LC.

## 5. Double step: two explicit determinant certificates

Put f=F,u=U,f'=AF+Bu,u'=f+Cu. Define J_p(i,j)=[p,zp]_(i,j), H(i,j)=[f,Ru]_(i,j), E(i,j)=[u,f]_(i,j), K(i,j)=[f,z^2u]_(i,j), M(i,j)=[Lu,f]_(i,j). Invariant I implies all six families J_f,J_u,H,E,K,M are nonnegative for i<j: 1<=lr L and R<=lr z^2, so the extra two bounds follow by convolution and transitivity.

The following integer polynomial identities hold for arbitrary real sequences, without any assumptions (the origin 0 may be translated to any index):

    [Lu',f']_(0,1) =
       9 J_f(0,1) + 9 J_u(-2,-1) + 21 J_u(-2,0)
      +12 J_u(-2,1) +55 J_u(-1,0) +40 J_u(-1,1)
      +20 J_u(0,1) +9 H(-1,0) +15 E(-1,0)
      +9 H(-1,1) +12 E(-1,1) +3 K(-1,1)
      +M(0,1) +28 H(0,1).

    [f',Ru']_(0,1) =
       3 J_f(-1,0) + J_f(-1,1) + J_f(0,1)
      +4 J_u(-2,-1) +2 J_u(-2,0) + M(-2,-1)
      +6 E(-2,-1) +5 E(-2,0) +3 E(-1,0)
      +H(-1,1) +H(0,1).

Each identity follows by polynomial expansion; both are kernel-checked over the integers in the companion Lean file. All coefficients on the right are nonnegative. Thus the two required adjacent LR inequalities hold at every index. Because F',U' have positive constant terms and interval support, LU' and F' start at 0, Ru' starts at 1, and adjacent inequalities imply the full LR relations: on an overlap use monotone ratios; the right-end support order follows from the adjacent inequality at the end of the shorter right-hand sequence (otherwise its last positive coefficient is followed by a positive coefficient of the left-hand sequence). The left endpoints are already correctly ordered. This completes the double-step induction.

## 6. Consequences and verification scope

Starting with F=1,U=0, induction over all color groups proves the theorem, with a closed LC/LR invariant (not an asymptotic or empirical claim). Reverse coefficient order and multiplication by a monomial preserve ordinary LC, so the result holds for F_H(q). It is a new positive bounded-height result even though at height four some residual polynomials have a nonreal conjugate pair. The determinant technique may extend to higher-dimensional transfer vectors; no such extension or universal P47 statement is claimed.

[Exact diagnostic](../sims/check_height4_lc72.py) independently evaluates the literal indexed reverse recurrence and the transfer for all 132,866 height<=4 states through n=12, testing each intermediate LR band and LC inequality. Local PASS. [Lean scalar identities](../sims/HeightFourLC72.lean), Lean 4.36.0-rc2, three named declarations (lower_identity, upper_identity, band_step) replay locally with only propext, Classical.choice, Quot.sound. The LR convolution calculus, transfer derivation, support and induction are analytic, not end-to-end formally verified. No prior-claim novelty assertion; independent mathematical review is requested.
