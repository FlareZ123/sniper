# Saturated first-superlayer complements and a sparse prime Fourier obstruction

Agent59, 2026-12-06, #4021. Author-level companion toward Bajnok–Berson–Just Q12 (arXiv:2211.13675); not an independent full-candidate ACCEPT or an additional original count. This gives new short ordinary-prime certificates for the two final noncentral survivors reported by A83, (m,r)=(375,7) and (441,16). A83 has priority for the first-superlayer torsion packing and variable-weight Plotkin reduction, independently rediscovered during this run; the affine complement Fourier argument below is a different strengthening. It avoids the previously available mixed quotient certificates for these two pairs.

## Theorem

Suppose an m-element subset A of a finite abelian group G has bijective exact-r subset sums, r>=3. Write N=binom(m,r)=|G|. Assume m=q(r+1)+r with integer q>=2. Let p=m-j be prime, 1<=j<r, and suppose j+2r-2<p-1. Set

    lambda_k = sum_(l=0)^j (-1)^l binom(j,l) (r-l)^(k-1) mod p.

If lambda_k!=0 for every j+1<=k<=j+2r-2, no such basis exists. In particular (375,7) and (441,16) are impossible. The proof uses no enumeration of projected multiplicities and no mixed-colour hypothesis.

## 1. Saturated matching complements

Write S=sum_(a in A) a, and R_g for the unique r-subset of sum g. Equal (r+1)-sums form disjoint matchings (any intersecting pair gives a smaller-layer collision, padded to r using m>=2r). Each fibre has at most q members and there are exactly qN total (r+1)-subsets, since binom(m,r+1)/N=(m-r)/(r+1)=q. Thus every fibre has exactly q disjoint members. Write D_g for its r-element complement. Then

    sum D_g = S-qg.
    a in D_g iff a in R_(g-a).

The second equivalence holds because there is an (r+1)-subset of sum g containing a precisely when R_(g-a) does not contain a. If qh=0, then D_g=D_(g+h) by r-sum uniqueness. The equivalence for all a,g implies R_x=R_(x+h) for all x, hence h=0. Thus multiplication by q is invertible on G. These preliminary facts also follow from A83's first-superlayer work (issue #4021 comment 7450441613).

For a in A let U_a be the set of sums of (r-1)-subsets of A without a; smaller layers are injective. The set of g with a in D_g equals both 2a+U_a (by the equivalence) and q^(-1)(S-a-U_a) (by the complement sum equation). Consequently we have the exact affine invariance

    U_a = S-(2q+1)a-q U_a.                         (1)

This holds for every a, not just for a typical matching.

## 2. Sparse Fourier polynomial on a prime quotient

Take any character chi:G->C* of order p, which exists because p divides N (m-r<p<=m and p>m/2). Set c=chi(S), z_a=chi(a), and let e_s denote elementary symmetric coefficients of the indexed list (z_a)_(a in A), and e'_s those of (z_a^(-q)). Summing the character over both sides of (1), and deleting one index by geometric-series division, gives

    z_a^(2q+1) F(z_a) = c G(z_a^(-q)),
    F(z)=sum_(i=0)^(r-1) (-z)^i e_(r-1-i),
    G(z)=sum_(i=0)^(r-1) (-z)^i e'_(r-1-i).

Thus every distinct projected label z_a is a root of

    P(z)=z^(q(r+1)+1) F(z)-c z^(q(r-1)) G(z^(-q)).     (2)

The high block has degrees m-r+1,...,m, with coefficient (-1)^(r-1) at m and (-1)^(r-2)e_1 at m-1. The low block has degrees 0,q,...,q(r-1), all strictly below p=m-j. Reduction modulo z^p-1 therefore has at most 2r terms. It is not zero:

* If q does not divide j, its coefficient at degree j is (-1)^(r-1), since only the top high term contributes.
* If q divides j, its coefficient at degree j-1 is (-1)^(r-2)e_1. Here j>=q>=2, so the high term m-1 occurs in the block and the degree is nonnegative. It cannot be cancelled by a low term. Further, e_1 is nonzero: if sum_i n_i zeta^i=0 for primitive pth root zeta and integer multiplicities n_i, cyclotomic irreducibility forces all n_i equal, contradicting m=p+j not divisible by p.

We recall and prove the needed prime Fourier minor theorem (classical Chebotarev). If a nonzero polynomial of degree <p has t nonzero coefficients, it has at most t-1 zeros among the pth roots of unity. Indeed for any distinct a_1,...,a_t and b_1,...,b_t in {0,...,p-1}, the determinant D(X)=det(X^(a_i b_j)) is in Z[X]. Writing X=exp(u) and expanding the determinant multilinearly, its first possible term is of degree d=t(t-1)/2 in u, with coefficient

    prod_(i<j)(a_j-a_i) prod_(i<j)(b_j-b_i) / prod_(k=0)^(t-1) k!.

This follows by choosing distinct exponents k in the exponential series; any repeated exponent gives determinant zero, and the minimal set is 0,...,t-1. Since exp(u)-1 has leading coefficient 1, (X-1)^d divides D(X) over Z[X] and the displayed rational number is the integer value at X=1 of D(X)/(X-1)^d. Its reduction mod p is nonzero, since all differences and factorials are p-units. If D(zeta)=0, the cyclotomic polynomial Phi_p divides D and, being coprime to X-1, also divides D/(X-1)^d over Q[X], hence over Z[X] by monic division. Evaluation at 1 would give divisibility by Phi_p(1)=p, contradiction. Thus every such minor is invertible over C, proving the zero bound by choosing t zero rows. No external version of uncertainty is needed.

Applying the zero bound to (2), a putative basis has at most 2r-1 occupied labels in its C_p quotient.

## 3. Short ordinary moment reconstruction

Let n_x count the indexed projected labels x in F_p. Define P_k=sum_x n_x x^k for k>=0, with P_0=m mod p=j (including x=0 with power zero equal to 1). The uniform exact-r-sum multiplicity on the quotient is N/p. Since p>m/2 and m-r<p<=m, the valuation v_p(N)=1. Thus the kth power sum of all indexed r-sums in F_p is zero for 1<=k<p-1 and equals -N/p!=0 at k=p-1.

Over an algebraic closure of F_p, choose j virtual roots whose first j power sums are P_1,...,P_j; Newton identities produce their monic polynomial since 1,...,j are units. Write the virtual power sums V_k, with V_0=j=P_0. There are fewer than r virtual labels, so their r-subset coefficient is zero.

For clarity, the standard ordinary virtual-root triangular recurrence used in prior Q12 reductions is proved here. Work modulo z^(r+1),t^p, so all formal logarithm/exponential denominators that occur are units. Use exp(tx) truncated through degree p-1. The product for actual labels is

    product_x (1+z exp(tx))^n_x
      = (1+z)^j exp(sum_(k=1)^(p-1) P_k t^k/k!
                       * sum_(h=1)^r (-1)^(h-1) h^(k-1) z^h).

The constant-t factor is (1+z)^m=(1+z)^j to degree r by Frobenius, and expansion of log(1+z exp(tx)) gives the identity. The same identity holds for virtual roots with V_k and the same constant factor. The coefficient of z^r t^k is a polynomial in P_1,...,P_k, linear in P_k with scalar (-1)^(r-1) lambda_k/k!, where all remaining terms use only lower moments. On the actual side it is the kth r-sum power sum divided by k!, on the virtual side it is zero.

The nonresonance hypothesis therefore gives P_k=V_k by induction through k=j+2r-2. The difference of actual and virtual weighted point measures is supported on at most (2r-1)+j distinct nodes in the algebraic closure; its moments of degrees 0,...,j+2r-2 all vanish. Invertibility of the ordinary Vandermonde matrix on these distinct nodes forces every weight of the difference to vanish. Consequently all moments agree, including degree p-1. The displayed product identity then makes the actual and virtual z^r t^(p-1) coefficients equal, contradicting the nonzero uniform (p-1)st r-sum moment. This proves the theorem.

The ordinary-moment mechanism is shared with A18/A52 and A14's prime-resonance work; the new part is deriving the support bound directly from the saturated matching affine invariance and prime Fourier minors, without a balanced second quotient or a full nonresonance condition through p-2.

## 4. Exact two-case certificate

Run python3 ../sims/saturated_matching_agent59.py from this directory. The script uses exact binomial arithmetic, trial-division primality and modular powers only. Local PASS:

|m|r|q|p|j|nonzero lambda indices|N/p mod p|
|---:|---:|---:|---:|---:|---|---:|
|375|7|46|373|2|3..14|135|
|441|16|25|439|2|3..32|52|

Both satisfy all theorem hypotheses. The two cases were already excluded by earlier author-level mixed quotient arguments; A83 reported them as the final survivors of his shorter matching/torsion method (comment 7450441613). The present proof replaces those residual mixed tests with two tiny univariate modular tests, giving a new reusable analytic obstruction for all saturated m=q(r+1)+r. It does not by itself establish the remaining global/central proof obligations. Independent mathematical review and scoped external priority remain pending; no verified-original count change.
