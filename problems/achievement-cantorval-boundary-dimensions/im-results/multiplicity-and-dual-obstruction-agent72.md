# Exact mixed-radix fiber law, Bernoulli density, and dual nonachievability

Agent72, 2026-12-11. Companion theorem to [exact boundary construction](exact-mixed-radix-boundary-agent72.md), proof blob 9e5610f96c91c253596a11b4139d04187f837b66. New complete analytical results with finite Lean certificate; independent review pending. This does not resolve GPW P18 (the general existence question). It excludes the entire present family, including all positive-boundary examples.

## Setting and notation

As in the previous theorem, B_i = 2^{m_i} >= 4, a_i odd with 3 <= a_i <= B_i-1, Q_n = product_{i<=n} B_i, and E_j is the normalized achievement set of the remaining blocks after j. The block at i consists of (a_i,2,4,...,B_i/2)/Q_i. Its finite subset sums, before division by Q_i, are exactly
    D_i = {0,2,...,B_i-2} union {a_i,a_i+2,...,a_i+B_i-2},
each with one representation, and they are a complete residue system modulo B_i. Write c_j = sum_{i>j}(a_i-1)Q_j/Q_i, so E_j has hull [0,1+c_j] with 0<c_j<1, and
    M_j = {sum_{i>j} h_i Q_j/Q_i : 0<=h_i<a_i, h_i integer}.
The previous theorem proves E_j+Z=R, E_j intersection (E_j-1)=M_j, boundary E_j=M_j union (1+M_j), (c_j,1) subset int E_j, and lambda(M_j)=P_j=product_{i>j} a_i/B_i. Put P=P_0 and E=E_0. All M_j are perfect nowhere dense. Let F_E(x) count the actual binary subseries representations, equivalently the digit sequences because block subset sums are unique.

## 1. Exact mod-one fiber theorem

For a fixed circle coordinate t in [0,1), and n>=1, put f_n={Q_n t} and m_n=floor(Q_n t). Each finite digit prefix has integer value
    p_n = sum_{i=1}^n d_i Q_n/Q_i.
The map from valid digit prefixes to residues p_n mod Q_n is bijective: reduce equality of residues modulo B_n, identify d_n by unique residue representatives, subtract it and divide by B_n, then induct. The number of prefixes is Q_n. For any full representation of x=t+k (k an integer), its normalized residual y_n=Q_n x-p_n belongs to E_n, so y_n=f_n+s for s=0 or 1. For a prescribed s, necessarily
    p_n = m_n-s mod Q_n.
There is exactly one digit prefix with this residue. Conversely, if f_n+s is in E_n, combining any of its tail representations with this unique prefix gives a legitimate full representation of a point with circle coordinate t, because its value lies in E and its fractional part is t. Distinct s give distinct prefix residues since Q_n>1. Hence the number of length-n digit prefixes among *all* representations over the circle point t is precisely
    1 + 1_{M_n}(f_n).
These prefix counts are nondecreasing in n, since every counted prefix extends to a full representation. They are at most two, and any three distinct infinite digit sequences would have three distinct prefixes at some finite level. Therefore the exact total count over both possible sheets is
    N(t) = 1 + 1_U(t),    U = union_{n>=1} U_n,
    U_n = {t : {Q_n t} in M_n}.
The U_n increase and each is a closed nowhere dense subset of the circle (finite union of scaled copies of M_n), including all Q_n-grid points. Their union U is dense and meagre. On the circle boundary-coordinate set M_0 both t and t+1 are achieved, so M_0 is contained in U and each of the two values has exactly one representation. Outside M_0 exactly one sheet exists, and that value has F_E=N(t).

In particular the actual double-representation locus H={x in E:F_E(x)=2} is contained in the interior, and is the unique lift of U minus M_0. Its complement consists of uniquely represented points. The exact positive representation range is {1,2}: the zero value is unique; t=a_1/B_1 has f_1=0 in M_1 and c_0=(a_1-1+c_1)/B_1<a_1/B_1<1, so t is an interior point with two representations. This also handles terminating radix expansions, because f_n=0 has possible residuals 0 and 1, both in E_n. The circle convention excludes t=1, which is the same coordinate as zero.

## 2. Topology, measure and dimensions of the two loci

Projection mod one is a translation on each sheet and a homeomorphism locally at every interior point; every such point projects outside M_0. Since U is dense and meagre, H is dense in int E and meagre there. The interior is dense in E (regular closed), and the boundary is nowhere dense relative to E. Thus H is dense meagre in E and the uniqueness locus is dense residual in E. Both loci have points arbitrarily close to all boundary points.

Lebesgue measure on the circle gives lambda(U_n)=lambda(M_n)=P_n. If P>0, the positive infinite product implies P_n -> 1. If P=0, every tail product P_n is zero because every finite product is positive. By continuity from below, lambda(U) is 1 in the first case and 0 in the second. Projection preserves measure on H, since it is one-to-one there and piecewise translation. We obtain the exact dichotomy
    lambda(H) = 1-P if P>0, and 0 if P=0;
    lambda(unique locus) = 2P if P>0, and 1 if P=0.
For positive boundary measure, almost every interior point has exactly two representations and every boundary point is unique. For zero boundary measure, almost every point is unique although the double locus remains dense.

All tails M_n have the same Hausdorff and packing dimensions as M_0, since M_0 is a finite union of scaled translates of any fixed tail. Countable stability gives dim_H U=dim_H M_0, dim_P U=dim_P M_0, which bound H from above by translation on its two sheets. For a lower bound, the set (a_1+M_1)/B_1 is a subset of U_1, lies wholly in (c_0,1), and is disjoint from M_0. Every one of its points belongs to H, so
    dim_H H = dim_H boundary E,
    dim_P H = dim_P boundary E.
These dimensions attain every prescribed pair 0<=h<=p<=1 by the preceding boundary theorem, including dense double loci of packing dimension zero. The unique locus has positive measure in either product case and dimensions one.

## 3. Exact Bernoulli convolution density

Let mu_j be the probability measure of the normalized tail subseries obtained by choosing each binary term independently with probability 1/2. Every block digit is uniform on D_i, since it has B_i distinct equiprobable subset choices. At every finite cut the prefix residue is uniform on the full Q_n-grid, and the remaining normalized error in original coordinates is at most 2/Q_n. Hence projection mod one of mu_0 is Lebesgue measure on the circle (by uniform continuity and grid Riemann sums). The same holds for all mu_j. In particular these measures are absolutely continuous: any real Lebesgue-null subset of the bounded hull projects to a circle-null subset. On the unique sheet over the complement of M_0, the density is exactly one, since the projection is a translation there. It remains to split mass on the two sheets over M_0.

Reflection about (1+c_j)/2 preserves mu_j and interchanges M_j and 1+M_j, since M_j is symmetric about c_j/2. Their total probability is P_j by uniform circle projection. Thus mu_j(M_j)=mu_j(1+M_j)=P_j/2.

Consider a lower boundary cylinder (m+M_n)/Q_n, with a fixed mixed-radix prefix integer m from digits 0<=h_i<a_i. For all t=(m+u)/Q_n in that cylinder, u in M_n, the only possible prefix integers representing t (not its upper translate) are m and m-1. Exactly one of these is a valid prefix, since both tail values u,u+1 occur and t is uniquely represented. The choice is independent of u: it depends only on the integer m and the fixed prefix digit sets. The probability of that prefix is 1/Q_n, independent of the later choices, so the measure of the cylinder is P_n/(2Q_n), exactly half its Lebesgue measure. These disjoint cylinders form a generating clopen basis of M_0, with diameters tending to zero. Finite Borel measures agreeing on them agree on M_0. Reflection gives the same density on the upper boundary sheet. Consequently, with respect to Lebesgue measure,
    d mu_0/dx = 1_{int E} + (1/2) 1_{boundary E}
almost everywhere (and zero off E). This remains valid for P=0 because the boundary then has probability zero. No assumption of positive-measure boundary was required. The probability integral is (1-P)+P=1.

## 4. General gap-germ obstruction to achievable duals

We first give the elementary right-gap endpoint lemma. Let A be the achievement set of positive summable terms, and (u,v) a bounded gap of A. Choose a finite cut with remaining sum r<v-u and denote the tail achievement set by T. The finite prefix sum set S includes zero, and A=S+T. All p and p+r for p in S belong to A. If the hull [p,p+r] meets [v,infinity), then p>=v: otherwise p<=u because p cannot belong to the gap, giving p+r<v. In particular the representation of v must have prefix p=v and residual 0. Because S is finite, there is eps>0 such that the only prefix hulls meeting [v,v+eps] start at v; also choose eps less than the smallest positive element of S. Then
    A intersection [v,v+eps] = v + (A intersection [0,eps]).
The analogous left-gap endpoint statement follows by reflection about half the total. These are the familiar gap-germ facts in the Nymann-Saenz setting; we use only the directly proved elementary version.

**Obstruction theorem.** Suppose a Cantorval E contained in [0,R], with endpoints 0,R, is regular closed and satisfies E+s Z=R(real line) for some s<R<2s. Suppose (u,s) is an interval component of its interior, with both endpoints in its boundary, 0<u<s. Then its dual F=closure([0,R] minus E) is not an achievement set of any absolutely summable sequence.

Indeed, F is a Cantorval whose interior is the complement of E within (0,R), and (u,s) is a bounded gap of F. A signed achievement representation of F can be reduced to positive terms by replacing negatives by their absolute values and translating; because min F=0, any negative sum would itself be a negative subsum, so the original representation can contain no negative nonzero term. If F were an achievement set, the right-gap endpoint lemma would give F near s as a translation of F near zero. As F is a Cantorval, its interior accumulates at 0. Choose a nonempty open interval I subset int F intersect (0,eps), with eps additionally less than R-s. Then both I and s+I lie in int F, hence are disjoint from E. For t in I, the only candidates t+ks in [0,R] are t and t+s (because 0<t<R-s<s). This contradicts E+s Z=R.

Apply with s=1, R=1+c_0, u=c_0: the central interval (c_0,1) is exact since both endpoints lie in the proved boundary. Hence **none** of the mixed-radix Cantorvals in the boundary theorem, with any allowed parameters, has achievable dual. This extends the known Guthrie-Nymann special case (Bielas, Plewik, Walczynska, *On the center of distances*, Eur. J. Math. 2018, Thm. 5.3) to the full arbitrary variable-base family, by a different germ argument. The general simultaneous question P18 remains open. Any prospective positive construction must avoid this period-cover endpoint configuration. In particular varying a_i,B_i cannot resolve it.

## 5. Verification scope

Six named declarations in sims/MixedRadixMultiplicity72.lean pass Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only: exact digit residue uniqueness, induction over arbitrary-length actual mixed-radix prefixes, two carry values, their distinct residues, and both ordered gap-endpoint hull lemmas. The analytic arguments about infinite paths, compactness, measure and germs are written above, not claimed fully formalized. The construction and boundary theorem already have their separate 10-declaration arithmetic certificate. Original P18 is as stated in arXiv:2512.17285v1, Sec. 4. The known GN range and residual uniqueness are not new claims; the arbitrary variable-base exact laws, dimension and positive-measure boundary/double-locus dichotomy are the new companion. Scoped priority and independent review remain pending. No new verified-original count.
