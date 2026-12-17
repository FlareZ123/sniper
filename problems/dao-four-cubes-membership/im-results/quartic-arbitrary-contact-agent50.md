# Septic cube syzygies: arbitrary pair contacts of smooth coefficients

**Author-level conditional theorem, 2026-12-15.** Let \(A_i\) be nonzero ternary septics, \(L_i\) smooth ternary quartics over C. If \(F_i=L_iA_i^3\) have no common projective zero, they cannot satisfy \(\sum_i F_i=0\). There is **no restriction on the contact order** of the coefficient curves. By descent this holds over algebraically closed characteristic-zero fields.

This strengthens the [ordinary-tangency result](quartic-ordinary-tangency-agent50.md); see also the [transverse Kummer theorem](quartic-transverse-kummer-agent50.md) and [singular coefficient results](quartic-singular-coeff-agent50.md). It still does not resolve arbitrary weighted-basepointed or singular-coefficient witnesses, or the full regular-triple residue implication of issue #6281. The proof uses the earlier geometry, a logarithmic BMY bound for arbitrary contacts, radial lifting, and an exact finite extension of the earlier conductor enumeration.

## 1. Logarithmic BMY for arbitrary contact

Keep the previous notation. The degree-27 normal Kummer cover \(X\) has maximal branch degree 16, \(K_X^2=1587\); its simple pair-sum lifts are (-25)-curves in the smooth locus, avoiding all singularities. For the three pair partitions set \(\sigma_s\) equal to the sum of degrees of their simple components. Choose the six skew Fermat lines as in the ordinary-tangency proof, giving
\[
 m=3(\sigma_{(1)}+\sigma_{(2)})\ge2\sum_s\sigma_s
\]
disjoint smooth rational (-25)-curves \(C_j\), with \(K_X.C_j=23\).

Let \(t_k\) count all pair intersections of contact order \(k\ge2\) (no triple intersection of coefficients). Their local Kummer equations are \(z^3-w^3=y^k\), three points in the fiber. For \(k=2\) these are \(D_4\); for \(k=3\) they are cones over smooth plane cubics. For the latter, blowing up the vertex resolves the cone with smooth elliptic exceptional divisor of discrepancy -1. Add that exceptional divisor with coefficient one: the log canonical square is unchanged and the point contributes zero to log Euler characteristic.

For \(k\ge4\), blow up the base \(\mathbb P^2\) at the contact point and the subsequent intersections of the two strict coefficient curves until the reduced total boundary is simple normal crossings. Exactly \(k\) successive blowups suffice: after the first the contact order drops by one, the common tangent is transverse to the last exceptional, and the final blowup separates the triple crossing. Let \(B\) denote the resulting base surface, with boundary coefficient \(2/3\) on the strict coefficient curves and 1 on all exceptional curves. Normalize \(B\) in the Kummer function field, obtaining \(Z\), finite over \(B\); on the inverse images of those exceptional curves put reduced boundary \(E\). The log ramification formula is
\[
 K_Z+E=\pi_B^*(K_B+(2/3)\sum_i L_i^{\rm str}+\sum E_B).
\]
The snc pairs on the modified loci are log canonical and log canonicity passes under this finite crepant pullback. Elsewhere the original cover is smooth, \(D_4\), or simple elliptic; resolve the simple elliptic points as above and include their exceptional elliptic curves in \(E\). The resulting pair remains log canonical. All the \(C_j\) are disjoint from these modifications, since they avoid the singular points and their images avoid the high-contact points.

The first blowup at a high contact changes the log canonical divisor by \(+2/3\) times the exceptional class relative to the pullback. Each later blowup changes it by \(-1/3\) (two strict coefficient coefficients \(2/3\), one previous exceptional coefficient 1). In the orthogonal total exceptional basis the square decreases by \((k+3)/9\) on the base, hence \(3(k+3)\) on the cover. Therefore the log canonical square before adding the \(C_j\) is
\[
 1587-\sum_{k\ge4}3(k+3)t_k.
\]
It is positive: \(\sum_{k\ge4} k t_k\le96\), \(\sum_{k\ge4}t_k\le24\), so the loss is at most 504. The base divisor has positive intersection with the pullback of a line; its positive square then implies bigness by Riemann--Roch on the surface. Its finite pullback is big, and the elliptic resolutions preserve bigness. Adding the effective \(C_j\) keeps it big.

Counting the same Euler strata as before gives
\[
 e(X)=1521-12\sum_{k\ge2}(k-1)t_k.
\]
Indeed the total distinct pair-intersection count drops by \(k-1\) at each order-\(k\) contact. Each \(D_4\) fiber reduces the orbifold Euler number further by \(21/8\) at order two. Removing the exceptional boundary over each \(k\ge3\) contact removes the three original singular points, so costs a further 3. On the modified pair the complement has the same weighted Euler number as these remaining strata; a reduced boundary of coefficient one contributes zero.

Apply logarithmic orbifold BMY to the log canonical projective pair \((Z,E+\sum_j C_j)\) (with the described elliptic resolutions understood). We use G. Megyesi, *Generalisation of the Bogomolov–Miyaoka–Yau inequality to singular surfaces*, Proc. LMS 78 (1999), 241–282, [DOI](https://doi.org/10.1112/S0024611599001719), or A. Langer, *Logarithmic orbifold Euler numbers of surfaces with applications*, Proc. LMS 86 (2003), 358–396, [DOI](https://doi.org/10.1112/S0024611502013874). Coefficients here are 1 and the log canonical divisor is big, so the nonnegative Kodaira dimension hypothesis holds. Adding each \(C_j\) increases the square by \(2\cdot23-25=21\) and decreases orbifold Euler by 2. Thus the necessary inequality is
\[
 \boxed{27m+\frac{351}{8}t_2+81t_3+\sum_{k\ge4}(33k-36)t_k\le2976.}\tag{1}
\]
The order-three penalty is \(3(12\cdot2+3)=81\); at higher orders the correction to the square subtracts \(3(k+3)\) from \(3(12(k-1)+3)\). This bound does not require contracting the simple curves.

## 2. Generalized slack and first exact reduction

As before \(d_s=\sum (r-1)\deg R\), \(h_s=\sum(r-2)\deg R\) over repeated components of \(P_s\), \(l_s\) counts simple lines, \(\sigma_s=25-2d_s+h_s\), and \(w_s=l_s+2d_s-16\). The Jacobian identity \(J=(\prod A_i^2)D E_0\) holds with \(\delta=\sum d_s\le16\) and \(\deg E_0=16-\delta\); \(D\) is the excess form of the three pair sums and \(E_0\) has no common prime with any pair sum. Here \(E_0\) is distinct from the surface boundary \(E\) of §1.

For one paired coefficient intersection set let \(p=(k_1,\ldots,k_t)\) be its multiset of nontransverse contact orders and \(b=\sum k_i\le16\); there are \(16-b\) transverse points. Simple lines avoid all higher contacts and cover \(l_s\) distinct transverse points. Hence \(l_s\le16-b\). The local minimum-order slack argument in the ordinary-tangency manuscript applies at uncovered transverse points (minimum contribution 2), nontransverse points (minimum 1), and covered points (zero). The same high-multiplicity bound with \(q_r=\max(1,r-3)\) applies, giving
\[
 2w_s+2b-t\ge4\lceil h_s/2\rceil.
\]
The genus estimate on the reduced degree-\((d_s-h_s)\) repeated support uses only uncovered transverse points: those where support is smooth require \(r\equiv1\bmod3,r\ge4\), and are at most \(4\lfloor h_s/2\rfloor\) in a paired group. For the two group profiles \((b_j,t_j)\) we have
\[
 \sum_{j=1}^2\max(0,16-b_j-l_s-4\lfloor h_s/2\rfloor)
 \le\binom{d_s-h_s}{2}.
\]
As before \(d_s=0\) implies \(l_s=16,b_j=t_j=0\), \(0\le h_s<d_s\) for \(d_s>0\), \(\sigma_s-l_s\in3\mathbb Z_{\ge0}\), and \(\sum l_s\le24\).

The exact [companion program](../sims/dao_arbitrary_contact50.py) generates every multiset of contact orders \(\ge2\) of sum \(\le16\). It retains minimum BMY penalty (units of 1/8) for each \((b,t)\), then for each \((d,l,h)\), a relaxation since the above conditions and \(\sigma_s\) depend only on those retained parameters. It combines three partitions ordered by degree, with global degree and line budgets and (1). The coarse enumeration has 65 compressed contact profiles, 437 compressed lanes, 26 surviving degree-15 triples and 262 degree-16 triples; no lower degree. All degree-15 triples have \(h_s=0\) for every \(s\). Thus \(\delta=15\) or16, and in degree15 all repeated factors are double.

## 3. Exclude degree 16 for arbitrary contact

Here \(E_0\) is constant; the \(A_i\) are reduced and have no common prime with their own coefficients. Apply the radial lifting lemma from the transverse manuscript. On each smooth coefficient \(L_i\), the local equality \(I(D,L_i)=2I(A_i,L_i)\) holds at transverse pair contacts and at points where no other coefficient vanishes, as previously proved. At a contact of order \(k\ge2\), the two invariant smooth curves have equations \(x=0\) and \(x-cy^k=0\) in positive weighted coordinates of weights \((k,1)\). Write \(u=x a^3,\ v=(x-cy^k)b_0^3\), absorbing units. Equal target weights give equal weighted degrees of \(a,b_0\), hence equal orders \(\alpha=\beta\) along \(x=0\). The restricted Jacobian gives
\[
 I_p(D,L_i)=2I_p(A_i,L_i)+k-1.
\]
Bezout forces total contact excess \(\sum_{p\in L_i\cap \bigcup_{j\ne i} L_j}(k_p-1)=8\) on each coefficient, hence \(\sum_{k\ge2}(k-1)t_k=16\).

We need an additional local restriction. Neither \(a\) nor \(b_0\) has \(x\) or \(x-cy^k\) as factor, by the exact Jacobian and disjoint weighted coordinate support. In weights \((k,1)\), the order of the \(y\)-factor of a weighted homogeneous polynomial is its degree modulo \(k\); reducedness makes this residue 0 or1. Equal degrees give the same residue for both, and coprimality forces residue0. Thus \(a,b_0\) are polynomials in \(x,y^k\) with no \(y\)-factor. The Jacobian of \(u,v\) is divisible by \(y^{k-1}\), which is not supplied by \(a^2b_0^2\); the exact Jacobian forces \(y=0\) to be a repeated component of the local pair sum. Its multiplicity \(r\) is a positive multiple of \(k\), as \(u+v\) is a polynomial in \(x,y^k\). Therefore a contact order \(k\ge3\) requires a global repeated component of multiplicity divisible by \(k\), contributing at least \(k-2\) to \(h=\sum_s h_s\).

Now \(\sum\sigma_s=43+h\), so \(m\ge2(43+h)\). All contact penalties in (1) are at least \(32(k-1)\), giving total at least512. If \(h\ge3\), \(27\cdot92+512>2976\). Hence \(h\le2\). If all contacts have order at most two, (1) gives at least \(27\cdot86+(351/8)16>2976\). If order-three contact occurs and no higher, \(h\ge1\) and the penalty is at least \(40.5\cdot16=648\); \(27\cdot88+648>2976\).

Only order-four contact can remain, since a higher order requires \(h\ge3\). It forces \(h=2\) and the sole high-multiplicity component to be one quadruple line in one partition. No order-three contact is possible (its local multiplicity must be divisible by 3). The order-four contacts are all in that partition, and each coefficient has total contact excess 8. Thus at most two order-four contacts in each of its two paired groups, at most four altogether. The penalty for the remaining excess is ordinary; the smallest possible combined penalty is \(4\cdot96+4\cdot351/8=559.5\). Then \(m\ge90\), and \(27\cdot90+559.5>2976\). All degree-16 cases are impossible.

## 4. Degree 15: local conductor model for arbitrary contact

All repeated components are double, the residual \(E_0\) is a line, and \(D_s\) is reduced of degree \(d\). The noncoefficient and transverse contact square-factorization lemmas of §5 of the ordinary-tangency manuscript apply verbatim, since they are local:
* at noncoefficient contacts \(I(D_s,L_i)=n\equiv0\bmod6\), and local genus cost at least \(n/2\);
* at uncovered transverse pair contacts \(n_i,n_j\equiv2\bmod6\), and local genus cost at least \((n_i+n_j)/2-1\).

At a higher contact of order \(k\ge2\), use the local equations \(u=x a^3,\ v=y b_0^3,\ u+v=d_0^2,\ J=\mathrm{unit}\,a^2b_0^2 d_0E_0\), where \(x,y\) are the smooth coefficient equations of contact \(k\), \(d_0\) defines \(D_s\). No other component of \(P_s\) passes there. Put \(\beta=I(b_0,L_i),\gamma=I(a,L_j)\); then
\[
 n_i=I(d_0,L_i)=(k+3\beta)/2,\quad n_j=(k+3\gamma)/2.
\]
Thus \(\beta,\gamma\equiv k\bmod2\). Off \(E_0\), radial lifting applies as in the preceding section, and gives \(\alpha=\beta\) for \(\alpha=I(a,L_i)\); the restricted Jacobian gives \(2\beta+k-1=(k+3\beta)/2\), i.e. \(\beta=2-k\). So off \(E_0\) only order two is possible, with \(\beta=\gamma=0,n_i=n_j=1\). Every higher contact is on the residual line.

At a bad contact on \(E_0\), set \(e=I(E_0,L_i),f=I(E_0,L_j)\). These lie in \([1,4]\), and either \(e=f\le k\), or \(\min(e,f)=k\), by the order-\(k\) contact of the two smooth curves. The restricted Jacobian gives
\[
 I(a,L_i)=e+(\beta-k+2)/2,\quad I(a,L_j)=\gamma,\quad
 I(b_0,L_i)=\beta,\quad I(b_0,L_j)=f+(\gamma-k+2)/2.
\]
If one of \(a,b_0\) is a unit, both must be units (otherwise the sum has order one and is not a square). Then \(\beta=\gamma=0\), \(k\) even, \(e=f=k/2-1\), and the genus cost can be relaxed to zero, multiplicity cost of \(D_s\) at least one. Otherwise \(\beta,\gamma\ge1\) and the same conductor calculation as before, now with arbitrary \(k\), gives
\[
 2\delta_p(d_0)=\tfrac32 I(a,b_0)-(\beta+\gamma+k)/2+r_p+I(d_0,E_0).
\]
For completeness, on each normalized branch the conductor exponent is \(\operatorname{ord}a-(\operatorname{ord}x+2\operatorname{ord}y)/3+1+\operatorname{ord}E_0\), by canceling the Jacobian as in the ordinary-tangency proof. Summing and using \(2I(d_0,a)=\gamma+3I(a,b_0)\), and the above values of \(n_i,n_j\), gives the formula.

For a germ with intersections \(U,V>0\) with two smooth coefficient curves of contact \(k\), its multiplicities along their \(k\) shared successive blowup centers form a nonincreasing sequence \(m_0\ge1,m_1\ge\cdots\ge m_{k-1}\ge0\), sum at most \(\min(U,V)\). The remaining sums \(x',y'\) on the two separated smooth-coefficient chains are \(U-\sum m_j,V-\sum m_j\). If the last multiplicity is zero, both extras vanish; the number of positive extras is at most the last multiplicity. For the sequences of \(a,b_0\), Noether's formula lower-bounds \(I(a,b_0)\) by the sum of products at shared centers plus the minimum of the two extra sums along each separate chain (positive initial segments). Denote this bound \(I_*\). Put
\[
 m_*=\left\lceil(1+3\min(m_0(a),m_0(b_0)))/2\right\rceil.
\]
The square equation forces \(\operatorname{mult}_p d_0\ge m_*\), so \(m_*\le\min(d,n_i,n_j)\) and \(I(d_0,E_0)\ge m_*\). The conductor identity with \(r_p\ge1\) gives
\[
 B_*=\max\left(\binom{m_*}{2},\left\lceil(3 I_*-\beta-\gamma-k+2+2m_*)/4\right\rceil\right)
 \le\delta_p(d_0).
\]
The doubled potential gain over the naive genus budget (baseline contact loss \(k/2\)) is at most \(G=3(\beta+\gamma)/2-2B_*\).

## 5. Exact fine enumeration

For a paired group with profile \(p\) of sum \(b\), there are \(16-b-l\) uncovered transverse points. The local intersection congruences and total \(I(D_s,L_i)=4d\) show that, with \(w=l+2d-16\),
\[
 S=4w/3+b,\qquad
 \sum\beta,\ \sum\gamma\le S,\quad
 \sum\beta\equiv\sum\gamma\equiv S\bmod4.
\]
Indeed doubling the intersection equation gives \(8d=4(16-b-l)+b+3\sum\beta+12z\) for an integer \(z\ge0\), and similarly for \(\gamma\). All higher contacts consume the residual line; only order two may have the zero-cost good model. For bad contacts \(\sum e,\sum f\le4\) per paired group, and across the two groups of one partition \(\sum m_*\le d\), by intersection with \(E_0\).

Summing genus costs over the four coefficient curves gives
\[
 2\binom d2\ge16d-64+b_1+b_2+4l-G_1-G_2,
\]
where \(G_j\) is the sum of allowed doubled gains. This follows from total contact degree \(16d\), loss 1 at each uncovered transverse point, and baseline loss \(k/2\) at each higher contact, with the additional gain estimates above. Other singularities only strengthen the bound.

The companion script enumerates all possible profiles and the exact local relaxed models (including both-unit cases). It computes the largest gain for each cost tuple, then a dynamic program over the specified multiset of contacts subject to the five additive budgets and two congruences. For each degree-15 lane \((d,l)\), the coarse triples yield an upper bound on its BMY penalty by subtracting the minimum penalties of the other lanes. All profiles under that bound are tested, retaining the minimum penalty of any lane satisfying the fine genus inequality. This is safe because it enlarges the global possibilities: it does not demand that local profiles arise from actual curves, nor impose global cross-lane compatibility. The 26 coarse degree-15 triples involve 13 distinct lanes. The fine test leaves **zero triples**. Local exploratory computation using these exact formulas returned:
    
    profiles 65
    lanes 437
    degrees Counter({16: 262, 15: 26})
    candidate lanes 13
    SURVIVORS 0 []

The standalone companion code reproduces the coarse and fine assertions; the arithmetic is integer-only. Together with §3, the restricted all-smooth theorem follows.

## Scope and next directions

This eliminates every weighted-basepoint-free full quartic septic-cube syzygy whose four coefficient curves are smooth, including arbitrary high tangencies. It is an author-level proof with independent geometry review and scoped novelty assessment pending. The exact enumeration certifies numerical necessary conditions, not the geometric premises. Combined with the separate singular-coefficient theorem, remaining witnesses must have weighted basepoints or singular coefficients with more complicated contact/singularity configurations. The full regular-triple quartic residue implication is open, and the externally refuted unrestricted Dao question is not counted as our solution.

## 6. Singular-coefficient extension with arbitrary pair contact

The same logarithmic argument also excludes any configuration with at least one singular coefficient, provided **all pairwise intersections occur at smooth points of both coefficients and every isolated cyclic triple-cover singularity over an individual coefficient is log canonical**. In particular this extends the nodal/cuspidal theorem to arbitrary pair contact orders (not only ordinary tangencies).

At an individual coefficient singularity with delta invariant \(\delta_p\) and \(r_p\) branches, its coefficient Euler characteristic exceeds the smooth-quartic baseline by \(2\delta_p-r_p+1\ge1\): this follows from normalization and \(\delta_p\ge r_p-1,\delta_p\ge1\). This formula remains valid for reducible reduced coefficients using the arithmetic genus formula. Each additional unit reduces \(e(X)\) by \(27-9=18\); these points are disjoint from pair intersections and the modifications of §1. The cover has the assumed log canonical singularities there. Their local orbifold Euler weights are at most one (finite quotient weights, or zero at non-log-terminal points). Thus the left side of (1) acquires an additional penalty of **at least 54** if even one coefficient is singular. The log square and bigness proof are unchanged. The simple curves avoid these singularities, so the same disjoint rational-curve boundary applies.

The singular-coefficient Wronskian bound from the companion singular-coefficient manuscript gives \(\sum l_s\le18\). All the coarse local conditions of §2 require smoothness only at paired intersection points, so they apply without alteration. With the line cap 18, the coarse search under unpenalized (1) has exactly one relaxed triple, \((d,l,h)=(0,16,0),(8,0,0),(8,0,0)\), with minimum penalty \(4(351/8)\) and \(m=102\). Its left side after the minimal own-singularity penalty is
\[
 27\cdot102+4(351/8)+54=2983.5>2976.
\]
No further conductor enumeration is needed. The companion program explicitly checks the cap-18 count and exclusion after penalty 54. This conclusion covers, for example, nodes and ordinary cusps (whose local triple covers are \(A_2,D_4\)). It does not assert log canonicity for arbitrary individual singularities, or treat contacts at singular coefficient points.

## 7. Additional individual multiplicity-two singularities

The individual log-canonicity hypothesis of §6 can be relaxed to permit every reduced individual coefficient singularity of multiplicity two, including non-log-canonical cyclic triple covers. At a reduced multiplicity-two plane germ, Weierstrass preparation, completing the square and absorbing a unit give the analytic form \(y^2=x^{n+1}\) for some \(n\ge1\). If \(n=2a-1\) there are two branches and delta invariant \(a\); if \(n=2a\) there is one branch and delta invariant \(a\). As in §1, resolve the base at this individual singularity, putting coefficient one on all exceptional divisors and \(2/3\) on the strict coefficient. Normalize the Kummer cover and take its reduced exceptional boundary. This gives a log canonical pair; simple curves are disjoint from the modification.

For \(n=2a-1\), the embedded resolution can be achieved by \(a\) successive blowups of multiplicity two, starting at the original point (even for an ordinary node one may choose that blowup). The first log correction is \(2-4/3=2/3\), and each later one is \(2-1-4/3=-1/3\), since the common strict tangent is transverse to the last exceptional until the final triple crossing is separated. The base log-square loss is \((a+3)/9\). For \(n=2a\), the same \(a\) blowups leave a smooth branch tangent to the last exceptional. Two further blowups (one at its tangency, one at the resulting triple crossing with two exceptional divisors) have corrections \(2-1-2/3=1/3\) and \(2-2-2/3=-2/3\). The log-square loss is \((a+8)/9\).

Each resolution removes the nine original points over that individual coefficient singularity from the orbifold Euler strata. Its Euler baseline loss from normalization is \(18(2a-1)\) for two branches, \(18(2a)\) for one branch. Multiplying Euler loss by three and subtracting the log-square loss on the degree-27 cover gives BMY penalties respectively
\[
 54(2a-1)+27-3(a+3)=105a-36,\qquad
 108a+27-3(a+8)=105a+3.
\]
Both are at least 54. The added square losses are bounded by \(3\sum(a+8)\le27\sum a\) for \(a\ge1\); the total delta invariants of reduced degree-four coefficients are at most \(4\binom42=24\). Hence these additional losses are at most648; with the previous high-contact losses at most504 the log canonical square remains positive, and the same bigness proof works. Thus the exact cap-18 exclusion in §6 applies unchanged to configurations whose individual coefficient singularities are either multiplicity two or have log-canonical cyclic triple covers, and whose pair intersections occur at smooth points with arbitrary contact. In particular this removes the log-canonicity restriction on individual high \(A_n\) singularities. Individual non-log-canonical singularities of multiplicity at least three, and intersections at singular coefficient points, still require separate analysis.
