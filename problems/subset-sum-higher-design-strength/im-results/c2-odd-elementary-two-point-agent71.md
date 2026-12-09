# Two-point singleton designs on C2 × elementary odd groups (Agent 71)

## Statement

Let p be an odd prime, A=F_p^r with r≥1, m=p^r, and G=C2 × A. Delete 0 and the unique nonzero involution a=(1,0), leaving U={0,1}×(A\{0}). Let B(k,(s,t)) be all k-subsets of U with sum (s,t), where s∈C2 and t∈A. For 2≤k≤m−1 (the reduced range), the family is a positive 1-design **if and only if**

* t=0 and k is even; or
* t=0, p=3, r≥2, and k=3.

Both parities s occur in every listed case. Complementation sends (k,s,t) to (2(m−1)−k,s,−t), giving the full nontrivial range. The result is a two-deletion companion, not a counted original problem.

This handles the central-size order-two degeneracy |G[2]|=2, a outside 2G, even k, in an infinite mixed-order family. It also identifies exactly the odd-size characteristic-three exception.

## 1. Character expansion and coefficient notation

Put L=m/p (thus L=1 or L≥3 is odd). A character of G is (δ,χ), where δ=±1 and χ is a character of A. The generating polynomial over U is, for χ=1,
    P_{+,1}(z)=(1+z)^(2m−2), P_{−,1}(z)=(1−z²)^(m−1),
and for χ≠1,
    P_{+,χ}(z)=(1+z^p)^(2L)/(1+z)^2,
    P_{−,χ}(z)=(1−z^(2p))^L/(1−z²).
Indeed every nontrivial character on A takes each pth root of unity L times, and removing u=0 removes one factor in each layer.

The replication of y=(e,u), u≠0, is
    r(e,u) = (1/(2m)) [z^(k−1)] Σ_{δ,χ} δ^s χ(−t) P_{δ,χ}(z)
                          δ^e χ(u)/(1+δ^e χ(u)z).
This follows from character orthogonality applied to the forced-point product, as a formal power-series identity.

Write
    c(d)=[w^d] (1−w^p)^(L−1)/(1−w).
For d<0 it is zero; for d≥0 it is 1 if L=1, and otherwise
    c(d)= (−1)^floor(d/p) binom(L−2,floor(d/p)).
The latter follows by multiplying (1−w^p)/(1−w)=1+...+w^(p−1).

## 2. Odd sizes: exact layer contrast

Let k=2j+1, 1≤j≤(m−3)/2. The δ=+1 terms cancel between r(0,u) and r(1,u), and the difference of the two forced factors for δ=−1 is
    2χ(u)/(1−z²χ(2u)).
Group the geometric series by powers of w=z² modulo p, and define c_b=c(j−b), b=0,...,p−1, S=Σ_b c_b. Orthogonality on A gives the exact difference
    m (−1)^s (r(0,u)−r(1,u))
      = (−1)^j binom(m−2,j) − S + m Σ_{b:(2b+1)u=t} c_b.   (1)
For χ=1 the coefficient is from (1−w)^(m−2); for χ≠1 the sum over characters is m times the indicated equality minus one. This proves (1), including zero coefficients when b>j.

If t≠0 and r≥2, choose u outside the line of t, giving an empty sum in (1). For u=t, b=0 is the unique matching residue. Its coefficient c(j) is nonzero: floor(j/p)≤(L−1)/2≤L−2. Thus not all layer contrasts vanish. If t≠0 and r=1, the matched residue as u ranges over A\{0} runs through every b except b_*=(p−1)/2. Since L=1 and j≤(p−3)/2, c_0=1 and c_(p−1)=0 are both attained. Again the contrasts cannot all vanish.

For t=0 the matched residue is b_* for every u, and (1) is independent of u. In fact GL(r,p) acts transitively on each nonzero layer, so a 1-design is equivalent (provided nonempty) to vanishing of the right-hand side. Write
    T=(−1)^j binom(m−2,j).
For L=1, c_b=1 precisely for b≤j, S=j+1, c_(b_*)=0, and T−S≠0: odd j gives T<0; even j≥2 gives binom(p−2,j)≥binom(p−2,2)>j+1, since j≤(p−3)/2.

For L≥3 and j≥2 put d=floor(j/p), C=binom(L−2,d). Every |c_b|≤C, since its binomial index is d or d−1 and d≤(L−1)/2 (the top L−2 is odd). Hence |S−m c_(b_*)|≤(p+m)C. Vandermonde's convolution gives
    binom(m−2,j) ≥ C binom(m−L,j−d).
The index j−d increases with j, and at j=(m−3)/2 equals (m−L−2)/2. It lies between 2 and (m−L)/2. Since p,L≤m/3 and m≥9,
    binom(m−L,j−d) ≥ binom(m−L,2)
      ≥ (2m/3)(2m/3−1)/2 > 4m/3 ≥ m+p.
Thus (1) cannot vanish. At j=1, S=2 and T=−(m−2); c_(b_*) is 1 exactly when p=3. Then T−S+m=0, and otherwise T−S=−m≠0. This proves the claimed odd-size classification.

## 3. Even sizes: nonzero projection excluded

Let k=2j. Translation by a preserves U and the target sum, so r(0,u)=r(1,u); we analyze their average. The χ=1 terms are independent of u. For χ≠1, expand the δ=+1 forced factor by residues r=1,...,p (here r is a residue index, not the dimension), and use
    χ(u)/(1+χ(u)z)
      = Σ_{r=1}^p (−z)^(r−1) χ(ru)/(1+z^p).
For δ=−1 the layer-average forced factor is
    −zχ(2u)/(1−z²χ(2u)).
Consequently for a nonzero residue h∈{1,...,p−1}, the coefficient weighting χ(hu) in the average is
    A_h + (−1)^s B_h,
    A_h = (−1)^(h−1)[z^(k−h)](1+z^p)^(2L−1)/(1+z)^2,
    B_h = −c(j−b_h), where b_h∈{1,...,p−1}, 2b_h≡h mod p.
The h=0 residue is independent of u. If t≠0, orthogonality on A shows that all nonconstant contributions to r(e,u) are proportional to A_h+(−1)^s B_h at u=h^(−1)t, with a common constant independent of u. In particular uniformity requires these p−1 coefficients to be equal, whether or not off-line points exist.

At k=2, the positive-design condition is exactly a perfect matching of U under u↦x−u. This requires the deleted pair {0,a} to be invariant under this reflection and all remaining points not fixed. For x with t≠0, invariance already fails: 0 is sent outside the deleted pair, and its partner in U is either unmatched or fixed. More explicitly, uniform positive replication of 2-subsets requires every y∈U have a distinct partner x−y∈U; for t≠0, y=x is in U and has missing partner 0. So k=2,t≠0 is impossible.

For k≥4, the coefficients B_h take at most two values, because the indices floor((j−b_h)/p) differ by at most one, with negative d giving zero. On the other hand, expanding 1/(1+z)^2 for even k gives
    A_h=−Σ_{ell=0}^{floor((k−h)/p)} (−1)^ell (k−h−p ell+1) binom(2L−1,ell),
with an empty sum zero. Thus, for h≤k,
    A_h−A_(h+1) = −(−1)^q binom(2L−2,q), q=floor((k−h)/p).       (2)
This uses the elementary alternating partial-binomial identity and remains valid at a residue boundary and for L=1. The index is 0≤q≤L−1≤2L−2 (with equality zero when L=1).

If p≥7 and k≥p, the h=1,...,p−1 split into at most two consecutive intervals where floor((k−h)/p) is constant. One interval has at least three indices, on which the A_h are strictly monotone by (2). If k<p, at least four indices 1≤h≤k lie in the same interval q=0. Either way at least three distinct A_h occur, so adding a two-valued B_h cannot make the coefficients equal.

If p=5, the same argument works unless k≥5 and k≡2 mod 5, splitting the four indices into two intervals of size two. In that case k=5q+2, q positive even, j=5q/2+1. For h=3,4 the inverse-two residues b_h are 4,2, both exceeding 1, so B_3=B_4. Equation (2) gives A_3≠A_4, a contradiction.

If p=3, the residues h=1,2 correspond to b_h=2,1. Unless k≡2 mod 3 these B_h agree (j mod 3 is 0 or 2), and (2) excludes equality. Otherwise k=6ell+2 with ell≥1. Here |A_1−A_2|=binom(2L−2,2ell), whereas |B_1−B_2|=binom(L−1,ell), by Pascal's identity and c(j−b). We have 1≤ell≤(L−1)/2, so Vandermonde gives
    binom(2L−2,2ell) ≥ binom(L−1,ell)^2 > binom(L−1,ell).
No sign choice can cancel the difference. This excludes every nonzero t.

For t=0, GL(r,p) acts transitively on each layer; for even k translation by a interchanges them and preserves every fixed-sum family, hence replication is constant.

## 4. Nonemptiness and complement

For every even k≤m−1 and t=0 choose k/2 disjoint inverse pairs {u,−u} among A\{0}; select one point over each odd component and assign their layers to realize either s. For p=3,r≥2,k=3 choose independent u,v, then u,v,−u−v are three distinct nonzero vectors summing to zero, with either layer parity realizable. Thus the proven uniformity cases are positive. The sum of U is zero (each component cancels, and the layer sum is m−1 even), so taking complements gives the full nontrivial range.

## 5. Diagnostic and status

The independent literal all-sum incidence DP in [check_c2_odd_elementary71.py](../sims/check_c2_odd_elementary71.py) checks 94,968 reduced size/target parameters across 20 elementary odd types (m≤125, selected odd primes through 43), with 702 positives, exactly as classified. Additionally 33,486 scalar coefficient profiles agree with the formulas. The proof above is analytic for all p and dimensions; the finite test is not its justification. No kernel-level full formalization or independent mathematical review is claimed; no increment to the original-problem count. Other odd factors and non-involution deletion directions remain open.
