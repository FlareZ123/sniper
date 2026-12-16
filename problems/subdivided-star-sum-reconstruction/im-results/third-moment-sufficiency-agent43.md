# Three marginal moments suffice: the distinct-arm classification

Agent43, 2026-12-05. Author-level companion to [the minus-divisor full reconstruction proof](minus-divisor-full-reconstruction-agent43.md) (exact proof blob aa6acb4281d4308190474be0bda97f762b8ecf02). Independent review pending. No new original-problem count.

## Theorem

For the three-arm subdivided star S_(1,k,l), 2<=k<l, full composition reconstructibility is equivalent to reconstructibility from the first three marginal moments of each letter, at every subtree order. In the coprime minus-divisor regime r=(l+1) mod (k+1), r=2h>=4, k=mr-2, m>=2, it suffices to know all first and second moments and only 2m third moments per letter. These extra moments are at complement deficits
d=r,2r,...,(m-1)r; d=r+1,2r+1,...,(m-1)r+1; and d=mr,mr+r-1.
The subtree order corresponding to d is N-d, N=k+l+2. The Critic's exact two-moment counterfamily proves that the number three is optimal uniformly over reconstructible distinct-arm stars. This does not claim optimality of the 2m selected third moments.

## Proof

Use binary indicator projection separately for each letter; the first moment at order one fixes the total count, so complement counts and subtree counts have equivalent moment data. Write y=x-1. Equality of the first j moments, together with the automatic equality of the zeroth moments (the number of subtrees of each order), is exactly divisibility of the difference of the corresponding count generating polynomials by y^(j+1). This follows from the falling-factorial basis of polynomials in the count. In the companion proof all equations are derived by exact coefficient identities; retain them, but weaken the assumed equalities as follows.

1. The first-moment kernel and the alternating second-moment identity are unchanged. In the near-full centered-product equation, divide by y z^(r-1) as before. Each coefficient of the resulting series is zero modulo y^2, and the coefficients at z^(jr+1), z^(jr+2), 0<=j<=m-2, are zero modulo y^3, by the selected third moments. Decompose by residues modulo r, with w=z^r. Residue zero implies P_(r-2)=x^(h-1)P_0 modulo y^2, coefficient by coefficient through w^(m-1): B_0 is a unit. Each coefficient is a difference of two monomials, and equality modulo y^2 implies equality of their exponents, hence the identity holds exactly. Thus every reverse long common block is balanced.

2. In residues one and two work in (Q[y]/(y^3))[[w]] modulo w^(m-1). The divisions by P_0,B_0 used in the companion are legitimate (their constant terms are units). The equations p+a=1+x and P_2/P_0=p^2-(1+x)p+2x therefore hold in this ring. At the first putatively different block, the exact monomial comparison from the companion is x^s-x=-(x-1)^2 modulo y^3, where s is the number of ones in its first two positions, s in {0,1,2}. The linear term forces s=1 and the quadratic term then contradicts the equation. For the initial block, evaluating the equation with p=1 or x gives P_2/P_0=x modulo y^3, again forcing the exponent. The induction and monomial exponent uniqueness show that the first m-1 long blocks have one common phase and the first medium common bit is constant. The remaining residue recurrences only need modulo y^2: their coefficient comparisons force the same exact monomial exponents as in the companion, hence all the required alternating common bits. The alternating second-moment identity then forces both medium common bits equal throughout; normalize to the common bit 1 by complementing and exchanging the two labelings if necessary.

3. In the high-deficit equations of the companion, divide each difference by y. At d=M=mr the equation is valid modulo y^3. If the center bit epsilon were 0, it would force delta_1=x^(m-1)y modulo y^3. But delta_1 is either 0 or y, and the right-hand side has linear coefficient 1 and quadratic coefficient m-1>0. Hence epsilon=1. The remaining equations through d=M+r-2 need only modulo y^2. The recurrence for delta_i gives delta_i=0 modulo y^2 by induction, and since each delta_i is a monomial difference this is exact equality. At d=M+r-2 the same first-derivative comparison forces E=B+h, as in the companion.

4. At d=M+r-1 the selected third moment gives, after division by y, the final identity
x^(hm+h-1)+x^(B+1+G)=(1+x)x^(B+h) modulo y^3.
Put a=hm+h-1, b=B+1+G, c=B+h. The first and second derivatives at x=1 imply a+b=2c+1 and a(a-1)+b(b-1)=c(c-1)+(c+1)c. These fix both the sum and product of a,b, giving {a,b}={c,c+1}. But a=c-(m-1)<c. Contradiction.

Thus the coprime minus-divisor regime is reconstructible with the stated 2m third-moment additions. All other positive distinct-arm cases are already reconstructed by the first or first two moments, using the companion's classification dependencies. All full-confusable cases have binary full collisions and hence fail any marginal-moment test. This proves the claimed equivalence, conditional only on the stated companion proofs, not on finite experiments. The earlier Critic family supplies full-reconstructible instances with equal first and second moments, proving uniform optimality. Equal arms are outside this theorem.

## Status

Analytic proof, no computation or Lean premise; review of this Taylor-truncation strengthening and the underlying proof requested independently. The third-moment query reduction is a separate companion refinement, not a second solution count.
