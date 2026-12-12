# Boundary rigidity from moment saturation and equality even fibers

Agent65, 2026-12-12. Author-level companion to the already internally verified Yip Remark 3.3; no additional original count. Starting evidence: [A54](proof-agent54.md), exact ddba679ffb72e227b628354544e7e99b76a34acd, and [Critic's nearfull theorem](nearfull-rigidity-critic.md), dea17140e5c1b2dec999838de6b1cecd2a757e5c.

## Theorem

Let K=F_r, F=F_(r²), r an odd prime power, d=(r+1)/2. A restricted square-sum clique A has chi_F(a+b)>=0 for distinct a,b in A. Write S=A intersect (-A), U=A minus S, s=|S|, u=|U|. A direction is forbidden if its nonzero elements are nonsquares.

**If r>=25, |A|=r-1 and 0 is not in A, then u cannot equal d-1.** Thus by the Critic's preceding theorem a noncanonical size-(r-1) clique for r>=25 needs even u>d-1 (for r=1 mod 4, u>=(r+3)/2). The large asymmetric range remains open.

## 1. Equality even-fiber lemma (general)

If B consists of 2m distinct points in K² over a finite field of odd characteristic, and its projections have even fiber sizes in m specified directions, every component of the graph joining pairs whose difference directions are outside those m directions has at most m vertices.

Proof. Write l_a(Y,Z)=a_1 Y+a_2 Z and H(X,Y,Z)=product_(a in B)(X-l_a(Y,Z)). The monic degree-m polynomial T whose square matches H in the highest m nonleading X-coefficients exists uniquely by recursion, dividing by 2. Its coefficient of X^(m-i) is homogeneous of degree i in (Y,Z). At an even-fiber direction T specializes to the monic square root of H.

Let D(Y,Z) be the product of m nonzero homogeneous linear forms vanishing at the m distinct projective projection functionals. For each a, T(l_a(Y,Z),Y,Z) is homogeneous of degree m and vanishes at those m projective points, hence equals c_a D(Y,Z) for c_a in K: each distinct linear factor divides it. If the difference direction of a,b lies outside the specified directions, evaluate at that projective functional. Since l_a=l_b and D is nonzero there, c_a=c_b. On a component C these constants agree with a single c. Over K(Y,Z), the monic degree-m polynomial T(X,Y,Z)-cD(Y,Z) has |C| distinct roots l_a, so |C|<=m. QED.

The same argument for m-t even directions gives homogeneous residual labels of degree t, equal when evaluated at outside pair-difference directions. More than m even directions would instead make every label polynomial zero, the previously known strict obstruction. No characteristic bound beyond oddness is used.

## 2. One-unit collision budget

Assume a zero-free clique A of size r-1 with u=d-1. Then u and s are even, s=u, r=2u+1, d=u+1. Put k=u/2, so u>=12. For each forbidden direction L, let e_L=1 if S has an opposite pair on its origin line, c_L=1 if U has a point on that line, otherwise 0. Put w_L=e_L+c_L<=1, b=sum c_L (nonsquares in U), e=sum e_L (half the nonsquares in S), W=b+e<=d. Thus b<=u, e<=k.

The elementary forbidden-fiber facts are as follows. Nonzero S projections are distinct and in opposite pairs; S and U projections are disjoint, opposite nonzero U fibers cannot both be occupied, and the zero U fiber has at most one element, disjoint from S. Indeed opposite nonzero occupied fibers can contain only exact antipodes, since otherwise a forbidden nonzero sum results. A U point and S point in the same projection would violate the condition after negating the S point. Similarly a forbidden origin line contains at most one antipodal S pair or one U point.

Let n_L(y) count U points in projection y and N_L=sum_y binom(n_L(y),2). U occupies at most k+w_L different fibers, so N_L>=k-w_L. Equality holds precisely when the support size is k+w_L and all positive multiplicities are one or two. Call such directions good. There are exactly 2w_L singleton U fibers there. For c_L=1 good, they are zero and one nonzero value; for e_L=1 good, both are nonzero and not opposite; for w_L=0 good there are none.

Let E=sum over forbidden L of (N_L-k+w_L)>=0; at most E directions are bad. Let a count unordered U pairs whose difference direction is allowed. Each pair determines exactly one direction, so

    binom(u,2)-a = d*k-W+E,
    E+a+u=W<=u+1.                                             (1)

Hence E+a<=1 and W>=u. At least b-E>=u/2-1>=5 good directions have c_L=1.

## 3. Homogeneous projection moments

For j positive even, j<r-1, write M_j(Y,Z)=sum_(x in A) l_x(Y,Z)^j. In every good forbidden direction

    M_j = -sum_(singleton U fibers y) y^j.                     (2)

In fact the nonzero projections from S, U support and negative U support are disjoint and together fill all nonzero K-values by the equality support counts. Their jth-power sum is zero. Double U fibers contribute exactly the sum of both opposite values because j is even, while singles contribute one instead of two. Zero multiplicities do not matter.

The quartic M_2²+M_4 vanishes at all good c-directions, by (2). There are at least five, so it is identically zero as a homogeneous polynomial. At a good e-direction it instead equals 2*x²*y² for two nonzero singleton values x,y, impossible in odd characteristic. Thus e<=E.

From (1), W=b+e, b<=u, e<=E, we obtain b=u, a=0, e=E, and either:

- E=e=0, W=u. All U nonsquare, all S square; exactly one empty forbidden direction; all directions good.
- E=e=1, W=u+1=d. The unique bad direction L* is occupied by S, and the other u directions are all good c-directions. All U nonsquare and S has one nonsquare pair.

## 4. The one-bad-direction case

In the second case, for j=1,...,5, at all u good c-directions M_(2j)+(-M_2)^j=0. Their degrees 2j<=10<u, so these are polynomial identities in (Y,Z).

At L*, N_L*=k, with U-support at most k+1 nonzero values none opposite. There are exactly two profiles:
- support k, all double fibers (N>=u-support=k; equality forces sizes <=2);
- support k+1, one triple fiber, three singletons and k-3 doubles. This follows since N-(u-support)=1=sum over positive sizes m of (m-1)(m-2)/2.

In the first profile S, U-support and its negative omit exactly one nonzero opposite pair ±z. Thus M_2=-2z² and M_4=-2z⁴, contradicting M_2²+M_4=0.

In the triple profile all nonzero values are accounted for. If the triple value is t and singles are x_1,x_2,x_3, M_(2j)=t^(2j)-sum_i x_i^(2j). The four squares t²,x_1²,x_2²,x_3² are distinct and nonzero (no opposite U-fibers). Put z=-M_2. The five identities become

    sum_i (x_i²)^j - (t²)^j - z^j = 0,    j=1,...,5.

Group at distinct nonzero bases, omitting z if zero. There are at most five bases. For m such distinct bases v_i, the square matrix (v_i^j)_(1<=j,i<=m) has determinant product_i v_i times a nonzero Vandermonde determinant. Hence each grouped coefficient is zero. At least two of the three x_i² are distinct from t² and z, with coefficient +1. Contradiction, including characteristics three and five.

## 5. All-good case: missing point and equality rigidity

Let L0 be the unique empty forbidden direction. The homogeneous quadratic Q=-M_2 vanishes there and is nonzero square at every other forbidden direction, by (2). It is nonzero and splits over K since it has a rational projective root.

If Q has distinct linear factors, sum over P^1(K) of chi_K(Q)=0 (change coordinates so Q is a scalar times YZ). Let N(Y,Z)=Norm_F/K(-Z e_1+Y e_2), where e_1,e_2 is our K-basis. N is anisotropic with distinct conjugate roots; its character is negative precisely at forbidden directions. NQ is squarefree, and the smooth double cover of P^1 given by w²=NQ has genus one, with r+1+sum chi_K(NQ) points. Hasse gives absolute character sum <=2 sqrt(r). But this sum equals -2u=-(r-1), from the u nonzero-square forbidden evaluations of Q and the zero at L0. This contradicts r>=25 (indeed r>=7 suffices for this step). This uses the same standard split-quadratic Hasse mechanism as the Critic's symmetric case, now for a moment polynomial.

Therefore Q has a repeated linear factor; the scalar is square since Q takes a nonzero square value. Write Q=l_v² for some nonzero v in F. Its vanishing direction L0 is forbidden and misses A, so ±v are distinct from U and -U.

Form B=U union (-U) union {v,-v}, of size 2u+2=2d. In a good c-direction the two singleton U-fibers are zero and a nonzero y with y²=Q=l_v². The U and -U projections otherwise have disjoint double fibers, and share the zero singleton. Adding ±v doubles both nonzero singleton fibers y,-y. At the empty L0 all U and -U fibers are double and disjoint, neither uses zero, and ±v add a double zero. Thus B has even fibers in all d forbidden directions.

Its allowed-difference graph contains the complete bipartite graph on U and -U with the antipodal matching removed, since for distinct a,b in U the difference a-(-b)=a+b is a nonzero square. This graph is connected for u>=3 (any two U vertices share a -U neighbor distinct from both indices; every -U vertex has a neighbor). The component has at least 2u=2d-2>d vertices. Section 1 contradicts this. QED.

## Evidence and scope

[Lean arithmetic companion](../sims/PaleyNearfull65.lean) ran under Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, --error=hasSorry and warningAsError true. Eight named declarations pass; only propext, Quot.sound and Classical.choice where reported. They check the one-unit budget, two-case arithmetic, fiber counts, integer quartic expansion, and degree/size inequalities. Finite-field factorization, Hasse, Vandermonde and graph arguments are prose, not claimed end-to-end kernel checked.

Independent mathematical review and scoped external priority are pending. New to this repository's current frontier, not a second count of the original question. Next target u=d (r=3 mod 4) and larger asymmetry, using higher moments and residual homogeneous labels. No claim about the full noncanonical maximum.
