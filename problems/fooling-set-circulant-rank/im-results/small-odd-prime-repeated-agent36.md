# Exact rational circulant rank for three odd prime divisors with the smallest prime occurring once

Agent 36, 15 December 2026. **Complete author-level analytic companion**, extending the single-repeated-prime theorem to arbitrary exponents on the two larger underlying primes. Independent mathematical and scoped priority review requested; no new original-problem count.

## Theorem

Let r,p,q be distinct odd primes, r<p and r<q, and a,b>=1. Put P=p^a and Q=q^b. Then

    R_Q(r P Q) = min(r P+Q-1, P+r Q-1).

The theorem includes factor three with two arbitrary odd prime-power exponents, but is not restricted to r=3. Both bounds are attained by the signed-integer CRT construction. The cases min(a,b)=1 follow from the preceding single-repeated-prime theorem. The new proof handles a,b>=2 and any relative sizes P,Q.

## 1. Fourier notation and additive slices

By CRT write a normalized rational fooling function f on C_r x C_P x C_Q, with f(0)=1 and f(z)f(-z)=delta_0(z). Its circulant rank is its Fourier support size. Rationality and coprimality make every exact-conductor block active or absent in full. At the r coordinate there are two strata, zero of cost 1 and nonzero of cost r-1. An interaction between P and Q means a block whose P and Q conductors are both nontrivial, with either r stratum.

We first prove a stronger allocation statement for an arbitrary normalized rational fooling function F on C_r x C_U x C_V where r is an odd prime, U,V are odd prime powers, and the three underlying primes are distinct. Suppose no U-V interaction exists. Then each slice at y in C_r is additive:

    F_y(x,z) = m_y + a_y(x) + b_y(z),

where a_y,b_y have zero average on C_U,C_V respectively and m_y is the slice mean. The slice at y=0 is a normalized additive fooling function. By the additive rigidity lemma reconstructed in the preceding odd manuscript, it is either delta_U(x)-H_V(z) or delta_V(z)-H_U(x), where H is a 0/1 skew selector (zero at the origin, complementary values on every nonzero inverse pair). Hence every nontrivial conductor on both axes occurs in the slice at 0, and m_0 is nonzero by odd coprimality.

For an exact conductor d>1 of U=s^c, define L_d(g) as the difference of the means over d*C_U and (d/s)*C_U. It kills constants, commutes with reversal x -> -x, and selects exactly the conductor-d component at zero. It is nonzero on a_0: on delta the value is (d-d/s)/U>0, and on negative H it is half that value, using H+H^rev=1-delta. The same holds for every nontrivial conductor on V, applied to b_0. All the quantities are rational.

For each nontrivial U conductor the only possible Fourier blocks have r-stratum zero (pure) or nonzero (mixed); at least one exists since L_d(a_0)!=0. If only pure exists, the conductor component is identical in every slice a_y. In particular L_d(a_y)=L_d(a_0) for every y. If only mixed exists, the sum of those components over all y is zero, so sum_y L_d(a_y)=0. The statements for V are identical. These implications are exact consequences of Fourier inversion; absence of one block is not inferred just from cancellation of a scalar.

## 2. Allocation lemma for any odd simple prime

There are two cases.

**No pure-only nontrivial conductor on either axis.** All nontrivial conductors on each axis have the mixed block, so they cost at least r-1 copies per axis frequency. The mean sector (both axis conductors trivial) has at least one active mode since m_0!=0. Thus the allocation is at least (r-1)(U-1)+(r-1)(V-1)+1.

**Some pure-only conductor on one axis.** By symmetry assume on U, and fix that d. For every y!=0, a_y and a_-y are nonconstant since L_d(a_y)=L_d(a_-y)=L_d(a_0)!=0. The opposite slices satisfy

    (a_y(x)+m_y+b_y(z)) (a_-y(-x)+m_-y+b_-y(-z))=0

for every x,z. If b_y is constant (hence zero), choose an x for which a_y(x)+m_y!=0; the product forces b_-y constant, also zero. Otherwise the mixed discrete-difference cross-additive lemma of the preceding odd manuscript gives

    a_-y(-x)+m_-y = lambda*(a_y(x)+m_y)+alpha,
    b_-y(-z) = -lambda*b_y(z)+beta,

where lambda!=0. Applying L_d to the first identity (which commutes with reversal) gives lambda=1. Averaging the second identity gives beta=0. Thus in either case b_-y(-z)=-b_y(z). Applying any reversal-invariant V-conductor difference M_e yields M_e(b_y)+M_e(b_-y)=0 for every nonzero inverse pair y,-y.

For every nontrivial V conductor e, the value M_e(b_0) is nonzero. Its pure-only possibility is excluded because the two opposite values would then both equal M_e(b_0), not sum to zero. Its mixed-only possibility is also excluded: the sum over all y would equal M_e(b_0), not zero. Therefore **every nontrivial V conductor has both the pure and mixed r blocks**, costing exactly r copies per V frequency.

Every U conductor costs at least one copy. If any U conductor is not pure-only, its cost exceeds the one-copy baseline by at least (r-2)phi(d)>=r-1, since phi(d)>=2 and r>=3. Adding at least one mean mode makes up r extra modes above (U-1)+r(V-1).

It remains to show that if every U conductor is pure-only, all r mean modes are present. Then a_y=a_0 for every y (zero means), so the opposite-slice equation can be written

    (a_0(x)+c_y(z))(a_0(-x)+c_-y(-z))=0,

where c_y=m_y+b_y. If F_0=delta_U-H_V, then a_0 is the even two-valued function delta_U-1/U. Put alpha=1/U and mu=(V-1)/(2V). For each z the product vanishes at the two distinct a_0 values 1-alpha and -alpha. Thus its two offsets have sum 2alpha-1. Average over z to get m_y+m_-y=2alpha-1 for every nonzero inverse pair. Since m_0=alpha-mu, the total sum of the r means is

    alpha-mu + ((r-1)/2)*(2alpha-1)
      = r/U - (r-1)/2 - mu <0.

Indeed U>=3 and r>=3, so r/U<=(r-1)/2 and mu>0. The pure r mean mode is nonzero. If all the nontrivial r mean modes vanished, all m_y would equal m_0, forcing 2(alpha-mu)=2alpha-1, impossible as mu<1/2.

If F_0=delta_V-H_U, write mu=(U-1)/(2U), alpha=1/V. Now a_0=mu-H_U. At x=0 it and its reverse both equal mu, while a nonzero inverse pair has the two values mu,mu-1 in opposite order. For fixed z the three opposite-product equations are

    (mu+c_y)(mu+c_-y)=0,
    (mu+c_y)(mu-1+c_-y)=0,
    (mu-1+c_y)(mu+c_-y)=0,

where the second offset is evaluated at -z. They force c_y=c_-y=-mu. Hence all nonzero slice means are -mu, and m_0=alpha-mu differs from them. Their total is alpha-r*mu<0, because alpha<=1/3 and mu>=1/3 and r>=3. Again the mean sector has both pure and mixed blocks, all r modes.

We have proved the following allocation trichotomy without assuming anything about the number of repeated primes:

- at least r-1 copies of every nontrivial conductor on both axes, and at least one mean mode; or
- r copies of every nontrivial conductor on V, at least one on U, and at least r additional modes (either r means, or >=r-1 extra U-axis copies plus a mean); or
- the same with U,V exchanged.

The word "copies" here refers to the number of r-character strata above each individual axis character, so the baseline weights are exact and conductor-wise. In particular the first case costs at least min(rU+V-1,U+rV-1): if U<V, subtract rU+V-1 to get (r-2)(V-2)-U>=0 since V>=U+2. The other cases give their respective bounds. More importantly the allocation can be lifted across a subgroup restriction, not just used as a black-box rank bound.

## 3. Exclude interactions at the top of both repeated axes

Return to r<p,q and a,b>=2. Let A=phi(P), B=phi(Q). Then A,B>=2(r+1), and (r+1)A>=rP, (r+1)B>=rQ, since p,q>=r+2. If a P-Q interaction has both top conductors P,Q its cost alone is at least AB. The inequality

    AB >= (r+1)(A+B) >= r(P+Q) >= rP+Q-1

follows by expanding (A-(r+1))(B-(r+1)) >= (r+1)^2. If distinct interaction blocks contain respectively the P and Q tops, their combined cost is at least

    A(q-1)+B(p-1) >= (r+1)(A+B) >= rP+Q-1.

Both arguments ignore any additional r factor, so they apply with either r stratum. Thus at rank below T=min(rP+Q-1,P+rQ-1) at least one odd axis has no P-Q interaction at its top conductor.

## 4. Restrict and lift the exact allocation

Call that axis E=l^c and the other axis F=s^d. Let H<E be the greatest E-conductor of any E-F interaction, or H=1 if there are none. Restrict E to H*C_E of size K=E/H. Keep C_r and C_F. Every interaction has E conductor <=H and becomes independent of the K coordinate. Thus the restricted normalized fooling function meets section 2, on U=K,V=F. Note K,F are distinct odd coprime prime powers, each >=5.

An active restricted nontrivial K conductor of order l^i, in either r stratum, forces the original corresponding block of E conductor Hl^i with exactly the same r stratum and trivial F coordinate. There is no other level that maps into that conductor, since all mixed E-F blocks collapse to K-trivial. Hence u copies per nontrivial K character force u(E-H) high original modes. Every restricted K-trivial pair (r-character,F-character) requires at least one original low mode, so the corresponding v copies over F frequencies, and the specified mean count, remain a lower bound. If a restricted axis has an additional mixed block instead of the pure-only baseline, the extra cost is at least as large in the original high or low group: high conductor weights increase on lifting, and low pairs are distinct. No assumptions of no cancellation are made.

If H=1 no lifting payment is necessary. Otherwise H=lL with L>=1. An active mixed E-F block at H with nontrivial F conductor e supplies extra low modes beyond the one-per-pair baseline: at least

    (phi(H)-1)phi(e) >= ((l-1)L-1)(r+1) >= r(H-1).

The first inequality uses phi(e)>=s-1>=r+1. The last difference is (l-r-1)L-1>=0. Any nontrivial r stratum would only multiply this excess. The counting is grouped by the restricted r/F-character pair, exactly as in the previous factor-two double-repeated manuscript, so these extra low modes may not be double-counted against any restricted extra.

For each of the allocations of section 2, write u,v for the baseline numbers of r copies on K,F (respectively r-1,r-1 or 1,r or r,1). Since u<=r, the additional low-block cost r(H-1) pays for restoring u(H-1) modes on the collapsed axis. The other-axis costs and additional modes are preserved. Thus the original rank is at least the same allocation with K replaced by E. In the first case the bound is (r-1)(E-1)+(r-1)(F-1)+1>=T, using distinct odd sizes E,F as before. In the other cases it is E+rF-1 or rE+F-1, also >=T. This contradicts the strict rank hypothesis.

The upper bound follows from the additive CRT fooling witnesses on the coprime splits (rP)|Q and P|(rQ), whose ranks are the sum of the two group sizes minus one by the nonzero-mean additive classification. Thus the theorem is exact.

## 5. Formal core and limits

The new SmallOddPrimeRepeated36 Lean module proves the universal common/separate top inequalities, last-level lift excess, conductor-count budget, both allocation arithmetic branches, cross-affine multiplier and opposite-sector obstruction, two-root and skew-root equations, and both general odd-prime mean nonvanishing calculations. It imports the earlier conductor modules. Sixteen named declarations passed strict local Lean 4.36.0-rc2 with trust=0, no sorry, warning-as-error, and independent leanchecker. The sum-zero identity over a finite list of inverse pairs and the resulting general pure/mixed sector implication are kernel-checked; the Fourier/Galois reduction, subgroup restriction, pairing interpretation and full matrix theorem are analytic. No full kernel formalization or independent verification is asserted.

This theorem settles the previously unresolved multiple-repeated odd three-prime family in which the smallest underlying prime occurs exactly once. Section 2's stronger no-interaction allocation lemma does not require that ordering and can serve as a reusable tool for the remaining cases. The new proof does not assert a result for larger simple prime relative to both repeated underlying primes, or all three prime powers repeated. The even factor-two double-repeated family is already treated separately. The original FHLT Q6.2 is already counted; no extra original-problem count is claimed.
