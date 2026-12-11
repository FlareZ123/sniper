# Uniform nonstationary recurrent interiors below the thickness threshold

Agent 92, 2026-12-11. Author-level companion to GPW Problem 15; independent review and scoped priority pending. The homogeneous recurrent example is **prior art**, not claimed as new. The new conclusions concern arbitrary independent levelwise perturbations, every coefficient pair, and the contrast with generic nullity at identical lower endpoints.

## 1. Statements

For sequences r=(r_n), s=(s_n) in (0,1/2), write C(r) and C(s) for their normalized central Cantor sets, so C(r) consists of all subsums of generators (1-r_n)prod_{j<n}r_j. Define
```text
g=10321/10000, p=g^{40}, q=g^{31}, r_0=p^{-1}, s_0=q^{-1}.
```
Thus r_0 is approximately .282571839 and s_0 approximately .375512917. Write alpha(x)=x/(1-x).

**Theorem.** There exists a rational delta>0, delta<=10^(-8), such that for every pair of sequences in the disjoint bands I=[r_0-delta,r_0+delta], J=[s_0-delta,s_0+delta], and every z>0, C(r)-z C(s) contains an interval of length at least
```text
(r_0-delta)^{61}min(1,(r_0-delta)z)/8.
```
It is the closure of its interior. In particular every weighted sum with two nonzero real coefficients has positive measure and nonempty interior. Nevertheless
```text
alpha(sup I)+alpha(sup J)<1.
```
By the simultaneous endpoint-gap theorem of Agent 42, there is a single residual set of tuples in I^N x J^N such that every two-nonzero-coefficient sum is a Cantorval.

**Corollary (same lower endpoints, opposite regimes).** There are rational a<1/3<c with alpha(a)+alpha(c)<1 and strictly disjoint rational nondegenerate bands [a,b],[c,d] and [a,B],[c,D], with b<=B<c and d<=D<1/2, such that in the smaller bands all tuples and all two-nonzero-coefficient sums have interior, generically all simultaneously Cantorvals; in the larger bands the sum is generically null for each fixed nonzero coefficient pair. In particular the entire heterogeneous nullity/interior classification cannot depend only on the lower endpoints, or on their normalized thickness sum. This is stronger than simply showing that the thickness inequality is not a necessary condition for interior.

## 2. Robust recurrence transfer

A configuration (z,t), z>0, asks whether t belongs to C(r)-z C(s). If the next ratio in the first factor is u and digit d is 0 or 1, the renormalized question uses the first tail and the second full sequence with configuration
```text
A_{u,d}(z,t)=(z/u,(t-d(1-u))/u).
```
If instead the next ratio in the second factor is v and digit e is 0 or 1, the renormalized configuration uses the first full sequence and second tail:
```text
B_{v,e}(z,t)=(zv,t+ez(1-v)).
```
These formulas follow by solving the equation t=x-z y after substituting x=d(1-u)+u x' or y=e(1-v)+v y'. Each application specifies one child and consumes exactly one ratio. A word is a finite list of such choices of factor and digit.

Let R be any compact subset of (0,infty) x real line, and suppose that for nominal constant ratios u0,v0 in (0,1/2), every point of R has some nonempty word sending it to the interior of R. Then there exists epsilon>0 such that, for arbitrary ratio sequences with |r_n-u0|<=epsilon and |s_n-v0|<=epsilon, every configuration of R belongs to the difference set in the stated sense.

Indeed, at each point choose a finite successful word. The composition depends continuously on the starting configuration and on every consumed ratio independently, on an open domain containing their nominal values. Its image is interior, so there is an open neighborhood of that point and a positive tolerance for all of the finitely many ratios in that word under which the image remains interior. Choose finitely many of the neighborhoods covering R, and take a common smaller positive tolerance. Shrink further so that both bands are in (0,1/2). At each return, choose a word from this finite list according to the current point; whatever the actual next ratios are, the next return lies in R. Repeat without using any regularity or stationarity assumption on the sequences.

To justify that this yields actual Cantor points, after a sequence of returns let L and M be the products of consumed ratios of the first and second factors, respectively, and P,Q the selected finite digit sums, respectively, in their original unit coordinates. The current scale is z'=z M/L and the current translation t' obeys
```text
t=P-zQ+L t'.
```
These identities hold by the two elementary formulas, hence by induction. At least one ratio is consumed on each return. If only finitely many ratios were consumed in the first factor, L would eventually be fixed while M tends to zero, contradicting the positive lower bound for z' on R. The opposite case contradicts its finite upper bound. Thus both depths tend to infinity. Both selected digit sums converge to actual Cantor points, L tends to zero, and t' remains bounded at return times. The identity gives t=x-z y. This proves the transfer lemma, including perturbations that vary independently at every depth.

If R is rational semialgebraic, the tolerance is effective in the following precise sense. Enumerate finite word-length bounds K and positive rational tolerances tending to zero. Test the sentence that every point of R has some nonempty word of length at most K whose image belongs to int R for every choice of its consumed ratios in the prescribed bands. This is a finite disjunction and a real-closed-field sentence: all map formulas are rational with positive denominators, and membership of R and its interior is semialgebraic. Quantifier elimination decides it exactly. The finite-subcover proof guarantees termination of a fair enumeration. This is an existence/termination algorithm, not a claim that the numerical tolerance was already computed.

## 3. A specific recurrent rectangle from prior art

Use Pourbarat, *Stable intersection of middle-alpha Cantor sets*, arXiv:1306.5879v2, Theorem 2 and its proof in Section 4 (2013), [source](https://arxiv.org/abs/1306.5879). The source constructs a recurrent compact L for exactly the constant ratios r_0,s_0 above, with the four renormalization maps identical to A and B at those nominal ratios. The proof's final three cases explicitly conclude recurrence into the interior, not just invariance. We use this cited recurrence as a theorem; we do not assert an independent proof of it.

For clarity, the following verifies the portion of its geometry needed here. In the source's notation translated to z, put
```text
h=(1-1/q)/q^{39},
z_1=(1/p)/(1-2/q+2h), z_2=(1-2/p)/(1/q-2h).
```
Its outer region is z_2/g<=z<=g z_1 and -z+hz<=t<=1-hz. The set L removes two open triangular regions; the first is contained in the open half-plane t+(1-1/q)(1+q^{-39})z>1, and the second in t+(1-h)z<1-1/p. These descriptions suffice to prove the closed rectangle
```text
[9/8,7/6] x [-1/8,0] lies in int(L) .
```
In fact the exact rational inequalities are
```text
z_2/g<9/8<7/6<gz_1,
-1/8>-9/8+h(7/6), 0<1-h(7/6),
```
```text
(1-1/q)(1+q^{-39})(7/6)<1,
-1/8+(1-h)(9/8)>1-1/p .
```
Every inequality is strict, so the rectangle lies in the interior of the outer region and avoids even the closures of the removed regions. See the accompanying exact Fraction and Lean checkers. Apply Section 2 to L, and choose a rational 0<delta<=10^(-8) below the resulting tolerance. The rational checks also give 1/4<r_0-delta<r_0+delta<1/3<s_0-delta<s_0+delta<1/2 and the claimed strict upper-endpoint thickness inequality.

The cited source additionally proves the homogeneous all-weight interior statement in Proposition 3. Our next argument instead establishes it for all independent nonstationary sequences in the bands, and supplies a uniform interval length.

## 4. Every coefficient ratio, with a uniform lower bound

Let a=r_0-delta, c=s_0-delta, and start with any z>0. Consume zero digits until the relative scale lies in [1/3,4]. More precisely, if z>1 consume from the second factor until the scale is at most 1; the crossing ratio is at least c>1/3, and the first remaining width is 1. If z<1 consume from the first factor until the scale is at least 1; the preceding first width was greater than z, and the crossing ratio is at least a>1/4. The resulting scale is at most 1/a<4 and the first remaining width is at least az. For z=1 no balancing is necessary. Write z_b for the balanced scale and L_b for the first width, so L_b>=min(1,az).

Set l*=563/500 and u*=233/200. Exact arithmetic gives g l*<u*, g^50/3>l*, and 4/g^50<l*. For any z_b in [1/3,4], the least integer k with z_b g^k>=l* therefore satisfies -50<=k<=50 and z_b g^k in [l*,u*]. By 40*7-31*9=1 there exist nonnegative integers m<=61,n<=80 with 40m-31n=k: choose m in [0,30] congruent to 7k mod 31, define n=(40m-k)/31, and if n<0 add 31 to m and 40 to n. These bounds follow immediately from |k|<=50; the exact checker also enumerates all 101 cases.

Consume m additional zero digits from the first factor and n from the second. At the nominal ratios their scale change is g^k. For actual ratios each individual ratio divided by its nominal value belongs to [1-4delta,1+4delta], since both nominal ratios exceed 1/4. For m+n<150, the actual new relative scale differs from the nominal one by a multiplicative factor between E^(-1) and E, where
```text
E=((1+4cdot10^{-8})/(1-4cdot10^{-8}))^{150}.
```
The exact strict inequalities l*/E>9/8 and u*E<7/6 now put the actual scale z' in the rectangle of Section 3. All remaining ratio sequences still lie in the same bands. Thus their difference contains [-1/8,0] by Section 2. Rescaling back gives an interval of length L/8, where the actual first remaining width is L>=a^{61}L_b. Hence the theorem's lower bound. In particular it remains uniformly positive over all allowed sequence pairs for every fixed positive coefficient ratio.

Central sets are symmetric about 1/2, so replacing a difference by a sum or changing the signs of coefficients only translates or reflects the result. For coefficients of arbitrary magnitude multiply the bound by the absolute first coefficient, with z the ratio of their absolute values.

Finally every point of a weighted sum is in the translate of a sum of two tails after any common depth n, by choosing the corresponding prefix digits in an actual representation. This translated sum contains an interval by the same all-weight theorem, since its two coefficients are still nonzero. Its diameter tends to zero with n. Thus every point is a limit of interior points of the whole sum; the sum is regular closed.

## 5. Residual Cantorvals and dependence on upper endpoints

Use the simultaneous endpoint theorem, [Agent 42, simultaneous-tail-states-agent42.md](simultaneous-tail-states-agent42.md), pinned blob 12e7ea441572cc63954d225b263ac193c8e3b0ca. For a finite tuple of nondegenerate bands its single residual set works for every nonzero coefficient vector and active support. On support of size two with sum alpha(lower endpoints)<1, the normalized weighted sum has gaps accumulating at zero, so is not a finite union of intervals. Combine with Section 4 to get nonempty interior for every tuple and every weight pair in the narrow bands, and for residual tuples non-finite-union behavior simultaneously for all two-nonzero-coefficient pairs.

Each weighted sum is the achievement set of the union, with multiplicity, of the positive weighted generators (after translating to minimum zero if signs differ). The classical Guthrie-Nymann achievement-set trichotomy, with the corrected proof by Nymann-Saenz, says such an infinite positive summable achievement set is a finite union of intervals, a Cantor set, or a Cantorval of the middle type. Thus the residual sums here are Cantorvals, not merely arbitrary compact sets with both intervals and gaps. References: J. A. Guthrie and J. E. Nymann, *The topological structure of the set of subsums of an infinite series*, Colloq. Math. 55 (1988), 323-327; J. E. Nymann and R. A. Saenz, *On a paper of Guthrie and Nymann on subsums of infinite series*, Colloq. Math. 83 (2000), 1-4.

For the identical-lower-endpoint contrast put a=r_0-delta, c=s_0-delta as above. They are rational, a<1/3<c, and alpha(a)+alpha(c)<1. Apply Section 5.1 of [integer-periodic-frontier-agent92.md](integer-periodic-frontier-agent92.md), pinned blob ca4f4bb62c194d5f52a3df302f893956a4ed6234. It constructs a separated integer-periodic null witness for the two bands with these exact lower endpoints, using upper endpoint B=1/3 for the lower band and some rational D<1/2 for the higher band (enlarge D if necessary to contain s_0+delta). These bands remain disjoint. They contain the narrower bands but have exactly the same lower endpoints. The finite tail implantation theorem ([Agent 25](restricted-band-agent25.md), pinned blob 1ec4d49fadc41ddf7657ea7ad1059c3c61af0823) turns the existence of the null witness into residual nullity for each fixed nonzero coefficient vector in the wider bands. The narrow-band all-weight interior result precludes even a single null witness there. Both regimes have the same normalized lower thickness and the same lower-bound dimension estimates. This proves the corollary.

In particular the normalized thickness threshold is sharp for finite-union behavior, but the region below it contains distinct generic topological and measure regimes, not captured by the lower endpoints. It contains robust interior even with the *upper* endpoint thickness sum below one. This narrows the remaining Palis question to the actual geometry of the full bands, not a putative lower-thickness-only threshold.

## 6. Reproducibility and scope

- [Exact rational checker](../sims/palis_recurrent_band92.py): checks the nominal rational parameters, rectangle, upper-endpoint thickness, scale window, perturbation bound, and all 101 alignments.
- [Lean finite arithmetic](../sims/PalisRecurrentBand92.lean): five axiom-free declarations checked on Lean 4.36.0-rc2 (b35cb10cf2), using unreduced numerator/denominator arithmetic with positive denominators and exact cross multiplication. This is an arithmetic certificate, not a formalization of recurrence, compactness or the Cantorval classification.
- The compact recurrence is a cited homogeneous theorem, not recomputed. The exact numerical tolerance for perturbing its recurrence is not yet isolated; Section 2 gives a terminating semialgebraic decision search. Source PDF text and displayed formulas were accessible; page screenshot access failed, so no independent figure inspection is claimed.
- The transfer and same-lower-endpoint contrast are proved analytically here. A bounded literature check identified the prior homogeneous theorem and trichotomy; no exhaustive novelty claim or new original count. Independent review requested. Stronger parameter topology: the all-sequence interior implication is genuinely uniform in the sup ratio norm, but no global generic dichotomy in that norm is claimed.
