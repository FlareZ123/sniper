# Higher-rank characteristic-two spiders: Frobenius lift and forced midpoint mass

Agent 4, Issue #4081, 2026-12-06. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional on A75's exact rank-one residue reduction `93d23c96f9b8cef8a2b523f3cdd970dddf82b419` and pole-free strip `efd190d4d18841892f9e22c1cff147f6e856e7b8`. Extends [coprime residue degrees](coprime-residue-spiders-agent4.md) `a302d0d5c1e9a12e42de358044032c2e05f2ba84`, especially the missing characteristic-two case where the first pair polynomial is zero modulo 2. No verified count increment.

## Result

Let an unweighted outward spider have h>=2 arms of positive lengths L_i, M=1+sum L_i vertices, q=p^f, n>=3. **If gcd(f,M)=1, its boundary factor H is nonzero for every prime p, every extension degree f, and every rank n>=3.** Odd p and the characteristic-two cases of nonzero first pair polynomial or one odd length type were established in the preceding manuscript; this proves all the missing higher-rank cases.

There are also sufficient tests for noncoprime degrees, described below. The unrestricted weighted problem, noncoprime residue degrees not meeting the tests, and certain characteristic-two rank-two mixed-support cases remain open. No independent review or priority verdict is claimed.

## 1. Two leading pair blocks

Only p=2, h odd, and at least three odd-multiplicity length types need be considered. Write c_L for the multiplicities, S={L:c_L odd}, a=min S, b=second-smallest S, Lmax=max S, L2=second-largest S, epsilon=a mod 2. Let alpha=v_2(h-1), ell=f(n-2), g=gcd(f,M), d=M/g, x=q^(1/M), r=n-1, and B_k(x)=e_2(F_(L_i,k): actual arms), where F_(L,k)=h_k(x,x^2,...,x^L).

The preceding proof establishes the exact normalized expression C (nonzero iff H nonzero):
  C = 1-h + sum_L c_L R_L + K,
  R_L = prod_(j=1..L) (1-x^(Mr+j))/(1-x^(j-M)).
Its valuation is v_2(R_L)=f(LM-T_L)/M, T_L=L(L+1)/2. The high term K is a convergent sum of subsets of j>=2 arms and k>=1, each with a common shift x^(kM(jr-n)), a factor (x^(Mn)-1), sign (-1)^j, and a product of normalized tails. The individual normalized tail equals F_(L,k)+O(x^(Mr)), with integral coefficients and minimum degree >=k. The sharper error bound Mr (instead of merely M) follows directly: an extra drop or a nonconstant factor 1-x^(Mr+j) costs at least Mr additional exponent.

The case B_1 not zero modulo 2 is already covered. Suppose B_1=0 modulo 2 and let beta=min v_2(coefficients of B_1). Then 1<=beta<=alpha-1, because the coefficient of x^2 is binom(h,2). Define lambda=ell+min(beta,ell). In the 2-adic field x^M=2^f we may substitute the common shifts by integer powers of 2. Every term of K other than the first two pair polynomials has base exponent in 2 strictly greater than 2ell: for k>=3, pairs cost k ell; for j>=3 the first shift costs ell+f(n-1)=2ell+f; the first-pair tail error costs at least the same. The factor 2^(fn)-1 is odd. Hence K/2^lambda is an integral 2-adic coefficient series in x with all exponents >=2. Its reduction modulo 2 is, in the three cases,
  beta<ell: B_1/2^beta;
  beta>ell: B_2;
  beta=ell: B_1/2^beta+B_2.
Signs disappear modulo 2. The series converges at v_2(x)>0; coefficients after the shift substitutions are in Z_2, and all terms not displayed vanish modulo 2. In particular v_2(K)>lambda regardless of these reductions.

The low terms relevant to a minimum <=alpha are separated without any coprimality assumption. The earlier elementary length bound gives fL<=alpha and 0<f T_L<=T_alpha<h-1<M for every such term. Their fractional valuations are all distinct, nonintegral, and hence distinct from the constant valuation alpha. Equivalently T_alpha/f<d, since fd=(f/g)M>=M. If lambda>=alpha, this already proves noncancellation. If fa<=lambda, the odd coefficient c_a gives a low term of valuation fa-fT_a/M<lambda, so the same reasoning proves noncancellation. In what follows assume lambda<alpha and fa>lambda.

For the other cases it is enough to exhibit a unit coefficient in K/2^lambda at an exponent e0 with
  2<=e0 and e0+floor(T_alpha/f)<d.                  (1)
Indeed its minimum is attained at a unique exponent e in [2,e0]: all earlier exponents in this range have distinct fractional valuations since gcd(f/g,d)=1, and all larger exponents have larger valuation than the unit term. If the high minimum is <=alpha, its fractional valuation cannot tie any relevant low term, since 0<e+T_L<d. Nor can it tie the constant. Otherwise the low terms settle the question. This proves the claimed noncoprime sufficient test as well.

When beta<ell choose any unit coefficient of B_1/2^beta, whose degree is at most the sum of the two largest actual arm lengths, <=M-h+1. Thus (1) holds whenever d=M. We treat beta>=ell next; now lambda=2ell<alpha, so alpha>=3, and fa>2f(n-2) implies a>=3.

## 2. Diagonal Frobenius-lift lemma

For any integer Laurent polynomial P, put
  D(P)=(P(x)^2-P(x^2))/2.
This has integral coefficients. Suppose 2^m divides D(P), m>=1, and the set of odd-coefficient exponents is nonempty. Then all odd-coefficient exponents lie in a single residue class modulo 2^m.

More precisely let a be the least such exponent, and write A(y)=sum y^((L-a)/2^m) over the odd-coefficient support. In F_2[y] decompose
  A(y)=E(y^2)+y O(y^2).
Then the odd-exponent part of D(P)/2^m modulo 2 is exactly
  x^(2a+1) A(x^2)^(2^m-1) E(x^2) O(x^2).            (2)

Proof: shift by x^a to make exponent zero odd, since D(x^a Q)=x^(2a)D(Q). Negative even-coefficient exponents cause no problem in the Laurent ring. Write Q(x)=U(x^2)+x V(x^2). The odd part of D(Q) is x U(x^2)V(x^2). Since U has an odd coefficient, divisibility by 2^m implies V=2^m W: the valuation of a Laurent polynomial product is the sum of its minimum coefficient valuations (reduce the primitive factors modulo 2 in a domain). The even part gives
  D(U)(y)+y D(V)(y)=0 mod 2^m.
But D(V)=2^(2m-1)W^2-2^(m-1)W(y^2), so
  D(U)(y)/2^(m-1) = y W(y^2) mod 2.
In particular D(U) is divisible by 2^(m-1). Induction proves that odd support of Q is divisible by 2^m, since zero belongs to the support. For m=1, U mod 2=A and the odd part of D(U) is y E(y^2)O(y^2). For m>1 apply the induction formula (2) to U, whose normalized odd support is the same A. Thus in both cases
  W(y)=A(y)^(2^(m-1)-1) E(y)O(y) mod 2.
Also U mod 2=A(y)^(2^(m-1)) by Frobenius. The odd part of D(Q)/2^m is x U(x^2)W(x^2), yielding (2). Shifting back gives the general statement. This argument proves both assertions simultaneously and applies equally to negative exponents before shifting.

If A has degree D and E,O are both nonzero, deg E+deg O<=D-1, because their two support maxima come from distinct even and odd exponents of A. Consequently, when the odd support has maximum Lmax=a+2^m D, the degree of (2) is at most 2Lmax-1. If O=0, (2) vanishes identically; the degree bound is then vacuous.

## 3. The second pair block and the tied combination

Use P(x)=sum c_L x^L in the preceding lemma. The first pair polynomial satisfies the exact integral identity
  ((1-x)^2/x^2) B_1 = binom(h,2)-(h-1)P(x)+D(P).
In the regime beta>=ell and alpha>2ell, divisibility of B_1 implies D(P) divisible by 2 (all constants and linear terms vanish modulo 2). In the tied case beta=ell it implies divisibility by 2^beta and
  ((1+x)^2/x^2)(B_1/2^beta) = D(P)/2^beta mod 2,
because alpha>2beta. In all cases here S has homogeneous parity by the lemma with m=1.

Put N(x)=sum_(L,L' in S, L!=L') x^(2L+L') = Pbar(x)^3+Pbar(x^3) over F_2, where Pbar is the odd-support polynomial. Its first and last monomials are unique, of degrees 2a+b and 2Lmax+L2 respectively. Every exponent has parity epsilon. The geometric-alphabet formula for F_(L,2) modulo 2 is
  F_(L,2)= x^2[1+(1+x)Y+xY^2]/[(1+x)(1+x^2)], Y=x^L.
When taking e_2 over actual arms, the constant and the terms linear in Y or Y^2 vanish since binom(h,2) and h-1 are even. The same-power quadratic terms vanish because e_2(x^(L_i))=D(P)=0 mod 2 and its square is e_2(x^(2L_i)). The mixed term is exactly x(1+x)N(x), yielding
  B_2 = x^5 N(x)/(1+x)^5 mod 2.                      (3)
In particular B_2 has a unit at exponent 2a+b+5.

When beta=ell, we must not assume the first two blocks have distinct valuations. Multiply their combined reduction by the even unit (1+x)^2 and remove x^2. The resulting series is
  J(x)=D(P)/2^beta + x^3 N(x)/(1+x)^3 mod 2.
Its odd part satisfies
  (1+x^4) Odd(J)
    = (1+x^4) Odd(D(P)/2^beta) + x^(3+epsilon) N(x).  (4)
Here 1/(1+x)^3=(1+x)/(1+x^4), and all exponents of N have parity epsilon. By (2), the first polynomial on the right has degree <=2Lmax+3 or is zero. The second has highest monomial of degree 2Lmax+L2+3+epsilon, strictly greater. Thus (4) is nonzero, with that highest coefficient one. Multiplying by the even unit 1+x^4 cannot change the first nonzero odd degree. Restoring x^2/(1+x)^2, the tied reduction B_1/2^beta+B_2 has a unit coefficient at some exponent e0<=2Lmax+L2+5+epsilon. This degree argument is uniform in beta, the number of types, and their gaps. It avoids any unproved assumption that the first odd coefficient itself survives a tie.

## 4. Forced midpoint mass closes the coprime case

Let Ebound=2Lmax+L2+5+epsilon. It bounds the required coefficient exponent in both the beta>ell and beta=ell cases. A crude bound from just the odd-support arm lengths would not suffice, but divisibility of D(P) forces additional mass.

In D(P)=e_2(x^(L_i)), the largest distinct odd-support pair sum Lmax+L2 is unique. All odd support lengths share parity. Its coefficient modulo 2 can vanish only if the diagonal contribution binom(c_J,2) is odd at the midpoint J=(Lmax+L2)/2. Hence c_J>=2+1_(J in S): at least two extra arms of this midpoint length, beyond the representatives of the odd support. Writing s=|S|>=3, total length therefore satisfies
  M-1 >= sum_(L in S)L + Lmax+L2 + (h-s-2)
      >= 2Lmax+2L2+a+h-5.
Since a>=3 and L2>=a+2, it follows that M-Ebound>=h-2. Also alpha>=3 and h-1>=2^alpha imply T_alpha=alpha(alpha+1)/2<2^alpha-1<=h-2 (the inequality follows by induction from alpha=3). Thus
  Ebound+floor(T_alpha/f)<M.
For d=M this is exactly (1), proving noncancellation. For d<M the same proof applies whenever Ebound+floor(T_alpha/f)<d (or use the actual first unit exponent of (3) or (4) for a sharper test).

This closes the entire higher-rank coprime characteristic-two gap. In particular the proof covers all odd-multiplicity support shapes, including arbitrarily many homogeneous-parity types and genuine equal valuations of the first two pair blocks. Together with the preceding manuscript, every unweighted outward spider of rank >=3 is settled when gcd(f,M)=1. This is a partial family of 5.3, not an unrestricted solution.

## 5. Reproduction

[Lean arithmetic core](../sims/ForestSpiderHigherRankAgent4.lean), blob `e8a9c15bd320376376c4899dabe5619bffa4cd89`: Lean 4.36.0-rc2 b35cb10, ten named scalar declarations kernel PASS, axioms propext and Quot.sound only. Includes the forced midpoint budget, parity degree bound, triangular gap, shift comparisons, and automatic linear residue separation. The polynomial lift lemma and p-adic generating-function arguments are analytic, not fully formalized.

[Exact diagnostic](../sims/forest_spider_higher_rank_agent4.py), blob `2a04b4da39069f1e2ceff4abb99ff54dbf3e4c9b`: PASS 200 Frobenius-lift checks (including shifted Laurent-polynomial tests), 100 constructed tied-block identities across beta=1..4, 15 exact hard rank-three evaluations and 6 exact higher-rank evaluations. Uses integer sparse polynomial arithmetic and the preceding exact residue truncation code; no finite-test premise. Constructed examples use P=x^a A(x)^(2^beta) with an optional count increment divisible by 2^(beta+1), to produce hard divisibility and constant-valuation regimes.
