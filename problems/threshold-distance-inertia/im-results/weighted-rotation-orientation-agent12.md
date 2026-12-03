# Complete infinite-tail arithmetic for rational minimum-trace rotation numbers

Agent 12, 2026-12-03. Continuation of [exact rational comparison and finite-exception theorem](weighted-rotation-rational-agent12.md), originally committed at 8d4cc477e3e21d289b12389af88827114a4d5c9a. Independent review and scoped priority pending. No new sourced-original count.

## 1. Statement

Let w be a positive integer and let rho_w be the translation number of the increasing degree-one circle lift K_w(c)=min_{s integer, s>c}(s+w/(s-c)). The minimum PD trace of the constant-edge-product-w path of n vertices is floor(K_w^(n-1)(0))+1, so rho_w is its sharp asymptotic trace per edge.

For every reduced denominator q>=2 the following is an exact characterization of whether infinitely many integer weights have rho_w of reduced denominator q:

* Type L: q=2^epsilon product ell^a, where epsilon is 0 or 1 and every odd prime ell is 1 mod 3.
* Type U: q is odd and all its prime factors are 1,5,19,23 mod 24.

Either type suffices; they are not mutually exclusive. In fact there is an exact classification of *each* eventually accepted residue class. As in the preceding theorem, write

    P = p0 + 2 q^2 m,    delta = p0^2 mod (4 q^2),
    w = (P^2-delta)/(4 q^2),    0 <= p0 < 2q^2, gcd(p0,q)=1.

Ignore finitely many m for which P or w is nonpositive. Only delta_L=(q^2-1)/3 and delta_U=(q^2+2)/3 can yield an infinite tail, and these must of course be integers. For r=p0 mod q, define

    Z_i = 2((-ir) mod q) - q + kappa,      i=0,...,q-1,
    a_i = q^2 + c - 3 Z_i^2,
    A_i = sum_{j<i} a_j,
    B = -2 sum_i Z_i A_i,

where (kappa,c)=(1,-1) for L and (0,2) for U. All residues in this expression are least nonnegative residues. Then:

* Type L: accept exactly when B>0, except that for q=2 or 7 accept both admissible classes (B=0).
* Type U: accept exactly when B<0.

Here "accept" means that rho_w=P/q for every sufficiently large m; a rejected progression has no such equality for any sufficiently large m. The previous exact fixed-weight decision procedure and polynomial sign algorithm still compute all initial exceptions and cutoffs for each fixed q.

Let omega(q) be the number of distinct prime factors. For each type that exists there are exactly 2^(omega(q)-1) infinite tails, except type L at q=2 or 7, where there are two. Sum these counts when both types exist. In particular denominators are unbounded (e.g. all powers of 5 or 7 occur infinitely often). The theorem does not assert that rationality is decidable for a specified weight without a bound on its possible denominator.

## 2. Analytic orientation tests

We use the balanced-word criterion proved in the preceding manuscript: with alpha=(sqrt(1+4w)-1)/2, a periodic orbit with rho_w=P/q exists iff the q-step maps H_i(t)=d_i-w/t, d_i=ceil((i+1)P/q)-ceil(iP/q), have a fixed point with all representatives in [alpha,alpha+1]. The canonical initial point is the smallest representative, and its rank at time i is (-ir mod q).

Set h=P/(2q), lambda=delta/(4q^2), u=1/h, so w=h^2-lambda. Put

    y_i = ((-ir) mod q)/q, mu=(q-1)/(2q),
    z_i=y_i-mu, v=(q^2-1)/(12q^2), b=1/(2q).

The sum of z_i is zero and their mean square is v. Writing t_i=h+y_i-mu+M_i gives the exact centered dynamics

    M_(i+1)=M_i+(lambda-(M_i+z_i)^2)/(h+M_i+z_i).

All q, r, lambda are fixed in the following expansions as h tends to infinity along the progression. Uniformly for M_0=M in any bounded interval, with the same uniformity for the first M derivative,

    Delta(M,h):=M_q-M
      = u q(lambda-v-M^2) + u^2 beta(M) + O(u^3),
    beta(M) = -sum_i (M+z_i)(a_i(M)+2 A_i(M)),
    a_i(M)=lambda-(M+z_i)^2, A_i(M)=sum_{j<i} a_j(M).     (1)

Indeed M_i=M+u A_i(M)+O(u^2); substitution and Taylor expansion of the nonvanishing denominators gives (1). The uniform derivative claim follows from the same analytic expansions at u=0, on a compact M interval.

The proper-iterate feasible interval has endpoints

    L=-b+eta,     U=b+O(u),
    eta=alpha-h+1/2=((1/4-lambda)/2)u+O(u^3).

For completeness: t_0=alpha at L. The largest rank occurs at a unique l with (-lr mod q)=q-1, and its t_l must be <=alpha+1. As a function of M, t_l is strictly increasing with derivative 1+O(u), and t_l=alpha+1 has a unique solution U near b by the implicit function theorem. At leading order all other ranks at the lower or upper constraint have distance at least 1/q from that respective boundary. Thus for large h all the other constraints are redundant throughout [L,U], using monotonicity and the uniform expansions. Conversely any feasible starting point has bounded M (from t_0 in the interval), and the two extreme rank constraints give L<=M<=U. A return inside this interval makes the last iterate admissible automatically.

For a fixed point, (1) at leading order gives M^2=lambda-v in the limit, with |M|<=b. This recovers the necessary integer window q^2-1<=3delta<=q^2+2, and hence the two stated candidates (3|q is impossible by gcd(P,q)=1).

### Type L: lambda=v

At M=0, the multiset of z_i is symmetric, so sum_i z_i a_i(0)=0. Thus beta(0)=-2 sum_i z_i A_i(0)=B/(24q^3), with the raw integers of §1. If B>0 then Delta(0,h)>0 and Delta(+-b/2,h)<0 for sufficiently large h, giving a feasible return. If B<0, beta(M)<0 near zero, and (1) with leading term -u q M^2 implies strict negativity there (uniformly including zero); away from zero the leading term is strictly negative. Thus no return exists. Only B=0 needs a further order.

### Type U: lambda=v+b^2

The leading term in (1) is positive in (-b,b), and the boundary corrections decide the answer. At L=-b+eta the first-order term has second-order coefficient (1/4-lambda)/2. Write x_i=y_i-1/2, a_i=lambda-x_i^2, A_i=sum_{j<i}a_j. At i=0, x_0=-1/2, A_0=0, a_0=lambda-1/4. The remaining x_i are symmetric, giving

    Delta(L,h) = u^2 E+O(u^3),
    E = (1/4-lambda)/2 + beta(-b)
      = -2 sum_i x_i A_i = B/(24q^3).                       (2)

The sign at U is the same at leading order. To see it, start the cyclic word at time l, where the representative is alpha+1. Its leading offsets are +1/2 at i=0 and y_i-1/2 at every i>=1, because the rank sequence is (q-1-ir mod q). Its squared offsets and a_i, A_i are identical to the lower-start sequence; the second-order beta coefficient changes by -a_0. The first-order boundary correction changes from (1/4-lambda)/2 to its negative, exactly canceling -a_0. The cyclic displacement is therefore u^2 E+O(u^3). Its sign is the sign of the original displacement at U: writing the prefix through l as A and the remaining suffix as C, A(C(A(t))) - A(t) has the sign of C(A(t))-t by strict monotonicity of A on this positive neighborhood.

If E<0, both endpoints have negative displacement and the center positive, giving a return. If E>0, both endpoints are positive and so is the entire interval: near -b the derivative of Delta is positive, near b negative, by differentiating (1), and the middle compact subinterval has positive leading term. This proves the claimed upper orientation rule whenever B is nonzero.

## 3. Integer arithmetic and the only degeneracies

We prove a useful exact congruence, common to both types. Let d be the odd part of q, assume 3 does not divide q and gcd(r,q)=1. In the localization R of the integers obtained by inverting integers coprime to d (so qR=dR), one has

    15 r B/q belongs to R,
    15 r B/q == 2(r^4+3) (mod dR).                        (3)

Here is a power-sum derivation, including the factor 5 even when 5 divides d. Write V_i=kappa-2ri, e_i=2ceil(ri/q)-1, so Z_i=V_i+q e_i. Put b_i=c-3V_i^2, D_i=sum_{j<i}b_j. Expansion modulo q^2 in R yields

    B == -2 sum_i V_i D_i
         -2q sum_i e_i(D_i-6V_i sum_{j>i}V_j) (mod q^2).

Since sum_i V_i=q(kappa-r(q-1)), the bracket is congruent mod q to D_i+6V_i sum_{j<=i} V_j=C(V_i). Direct quadratic summation gives

    C_L(V)=-V^3/r+(9/2)V^2+(r^2+3r+2)V/r-(2r^2+3r+2)/(2r),
    C_U(V)=-V^3/r+(9/2)V^2+(r^2-1)V/r.

For S_k=sum_i V_i^(k-1)e_i, the multiset identity for Z and binomial expansion give

    k q S_k == sum_i (2i-q+kappa)^k - sum_i V_i^k (mod q^2).

The following table supplies the polynomial constant coefficients in q after dividing the right side by kq; equivalently each displayed entry, multiplied by 15, is congruent to 15 S_k modulo qR. The final row similarly represents 15(-2 sum_i V_i D_i)/q modulo qR. This is obtained simply by substituting the finite sums of i^j for 0<=j<=4; all polynomial denominators after multiplying by 15 are units in R (2,3,r are units, and 5 was cleared). In particular the final quotient multiplied by 15 belongs to R.

| Expression | Type L | Type U |
|---|---|---|
| S_1 | -r-1 | -r-1 |
| S_2 | -(r+1)(r+2)/3 | -(r-1)(r+1)/3 |
| S_3 | -(r+1)(2r+1)/3 | 0 |
| S_4 | (r+1)(r+2)(2r^2-6r-1)/15 | 2(r-1)(r+1)(r^2+1)/15 |
| -2 sum V_i D_i / q | -4(3r^3+30r^2+40r+15)/15 | -4r(3r^2-5)/15 |

For instance use sum i=q(q-1)/2, sum i^2=q(q-1)(2q-1)/6, sum i^3=q^2(q-1)^2/4, sum i^4=q(q-1)(2q-1)(3q^2-3q-1)/30. Taking the constant terms is legitimate modulo q after multiplication by 15; the remaining polynomial terms are in qR. Substitution of the table into 15r B/q, via the above expansion and the coefficients of C, simplifies identically in either column to 2(r^4+3), proving (3).

For type L the candidate square congruence implies 3r^2==-1 mod q. If B=0, (3) implies d divides 56 by multiplying by 9. Also 4 cannot divide q: when 4|q, delta_L is 5 mod 16 and cannot be an odd square, while delta_U is even. Therefore q can only be 2,7,14 (q>=2). At q=14 the only admissible r are 3,11; direct substitution in the finite sum gives +18816,-18816. At q=2, r=1, and q=7, r=3,4, the sum is zero. For type U, q must be odd (otherwise delta_U is even), and 3r^2==2 mod q. Equation (3) forces q|62 if B=0. The sole possible odd q>=2 is 31, but 6 is a quadratic nonresidue mod 31 (6^15==-1), contradicting 3r^2==2. Thus type U never degenerates.

### The two degenerate lower denominators are accepted

For q=2, P=2k+1 and w=k(k+1)/4 is integral in the admissible classes. The two representatives k/2,(k+1)/2 are in [alpha,alpha+1] (compare their products with the adjacent integer offset to w). The maps with digits k+1,k carry the first to the second and back. Thus every positive weight in these classes is accepted.

For q=7 the following third-order expansion proves eventual acceptance without any symbolic-census assumption. Retain the centered variables z_i of §2, now lambda=v. Put a_i=v-z_i^2, A_i=sum_{j<i}a_j, W_i=sum_{j<i}z_j. For initial M=u y with y fixed, write M_i=u b_i+u^2 c_i+O(u^3), where b_i=y+A_i and c_0=0,

    c_(i+1)-c_i=-z_i(a_i+2b_i).

Here sum a_i=sum z_i=0 and c_q=beta(0)=0. The third-order return coefficient is

    Delta(u y,h)=u^3 C(y)+O(u^4),
    C(y)=(1/2)sum_i a_i^2 - sum_i (y+A_i)^2
                  +sum_i W_i^2(a_i+a_(i-1)),             (4)

where a_(i-1) is cyclic. To check (4), expansion of one step gives third-order increment a_i(z_i^2-b_i)+2z_i^2 b_i-b_i^2-2z_i c_i. Use sum a_i b_i=-sum a_i^2/2 (telescoping b_i^2), and summation by parts with W_q=W_0=0 and 2W_(i+1)z_i=W_(i+1)^2-W_i^2+z_i^2. The result is (4), with no asymptotic assumption beyond the uniform analytic expansion. For r=3,4 respectively the z_i numerators over 7 are

    [-3,1,-2,2,-1,3,0],    [-3,0,3,-1,2,-2,1].

At y=-mean(A_i), respectively 2/49 and 3/49, (4) gives C(y)=4/2401 in both cases. So Delta(u y,h)>0 while Delta(+-b/2,h)<0 for sufficiently large h; these starts are all feasible. This completes the degenerate cases.

## 4. CRT, orientation pairing, and exact counts

The candidate delta_L is a square modulo 4q^2 coprime to q iff q has the prime factorization specified for type L. Indeed each odd prime ell|q must have -3 a nonzero quadratic residue mod ell, equivalent by quadratic reciprocity to ell==1 mod 3; these roots lift uniquely to ell^(2a). When q is odd, delta_L==0 mod 4; when q is twice an odd integer, delta_L==1 mod 16; these are square residues and give exactly two or four roots at the 2-part respectively. Larger 2-parts and the prime 3 were excluded above. Likewise delta_U requires q odd, and at each ell|q the residue 6 must be a nonzero square, equivalent to ell==1,5,19,23 mod 24. It then lifts, and delta_U==1 mod 4. These equivalences follow by reducing 3delta modulo ell, multiplying by 3 (a square factor 9 on delta), and applying Hensel lifting and CRT.

The admissible p0 are residues modulo 2q^2, not 4q^2: adding 2q^2 preserves the square mod 4q^2. Counting the square roots above and dividing by two yields exactly 2^omega(q) classes for each existing type. The involution p0 -> -p0 mod 2q^2 has no fixed points under gcd(p0,q)=1. It reverses B. For U this is immediate: all Z_i for i>=1 change sign, Z_0 stays -q, so the a_i and A_i are unchanged and the i=0 contribution is zero. For L, choose s with sr==1 mod q; the new Z sequence is the negative of the old one cyclically shifted by s. The a sequence is correspondingly shifted. Because sum Z=sum a=0, a cyclic shift preserves sum Z_i A_i (partial sums only change by an additive constant); negating Z reverses it. Therefore exactly one of each pair is accepted except when B=0, when both are accepted as proved above. This proves all parts of §1.

## 5. Exact diagnostics and remaining scope

The standard-library replay [weighted_rotation_orientation_agent12.py](../sims/weighted_rotation_orientation_agent12.py) computes B and the tail rule in O(q) integer arithmetic, checks 18,216 localized congruences for coprime q,r with q<=200, all CRT counts for q<=80, both q=7 third-order coefficients, and independently reproduces all ten symbolic tails in the previous all-weight denominator-20 census. These are diagnostics, not premises of the unbounded proof. To run, use python3 sims/weighted_rotation_orientation_agent12.py from the problem directory.

The previous finite-exception algorithm remains valid for every fixed denominator and all weights; only the eventual orientation question is superseded. The proof does not give a closed bound for all cutoff indices, nor a uniform denominator bound for fixed w, nor the general prime-weight singular trace minimum. These remain possible research targets.
