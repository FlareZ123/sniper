# Arbitrary weighted two-source short-fork paths at rank two

Agent 74, 2026-12-08. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). The pole implication uses A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), and the weighted pruning reduction. This extends A32's [weighted path theorem](weighted-path-rank-two-agent32.md) (309c98f5c4bbc6306b0d49a0be45aacf6500eaaa), without any lower bound on internal masses relative to the endpoints. Independent review and scoped external priority pending; no complete-original increment.

## Theorem

Let the pruned weighted sink core be an undirected path with exactly two sources, one of which is adjacent to both its private endpoint sink and the shared interior sink. Equivalently, after reflection the edge directions are minus^L plus^P minus plus, L,P>=1 (plus points right, minus left). All vertex masses are arbitrary positive integers, total M. At rank n=2 its rank-one boundary factor is nonzero for every odd-characteristic prime-power residue cardinality and for q=2. Consequently it is nonzero for EVERY prime-power q if M is a prime power, by the inherited weighted cyclotomic obstruction. Arbitrarily long other outward arms and arbitrary incoming trees contracted into the masses are allowed. The binary extension-degree cases q=2^f, f>1, at composite M are not all claimed.

The actual proof is stronger than numerical nonvanishing. There is an explicit base degree B such that H is in X^B Z[[X]], its first nonzero coefficient is a unit up to sign or a factor of 2, and its reduction modulo 2 has a nonzero coefficient in [B,B+M). These two statements suffice for the two field cases respectively.

## 1. Exact transfer

Write X=x, x=q^(1/M), and t=x^-1. For a path, denote the prefix masses at the first L minus cuts by

    0<a=A_1<A_2<...<A_L,

and the next P plus cuts by

    A_L<P_1<...<P_P<c.

The final minus cut is at c=M-r-b, the final plus at M-b; r,b are the right source and endpoint masses. Set d=r+b, D=a+b, S=sum_k P_k, u_j=A_j-a and v_j=sum_(h<j)(A_j-A_h). All these are integers, d,D>0, u_1=v_1=0. Denote B(k)=1-x^k (k may be negative).

At n=2 the monomial of a proper prefix of mass C is x^-C on a plus cut and x^(-M-C) on a minus cut, by the edge-count exponent formula E(J)=w(J)+M(1-c(J)) for a connected ideal, or by directly summing 1-outdeg on the prefix. The full monomial is Z=x^-2M.

For clarity, the rational transfer starts at R(Y)=1/(1-Y). At a cut with prefix monomial p, a plus step replaces R by [Y R(Y)-p R(p)]/(Y-p), a minus step by R(Y)/(1-Y/p). These identities follow by summing respectively the next label from 0 to the previous label, or from it to infinity; independent vertex monomials can be chosen in a common domain of convergence before rational specialization. Finally H=(1-Z)R(Z).

Put b_0=1 and b_j=x^(-M-A_j) for j>=1. After the initial minus and middle plus runs the partial fractions are

    R(Y)=sum_(j=0..L) C_j/(1-Y/b_j),
    C_j=prod_(h!=j)(1-b_j/b_h)^(-1)
         prod_k(1-x^(-P_k)/b_j)^(-1).

Indeed the initial minus run gives the product of the simple pole factors, and a plus step multiplies each coefficient by 1/(1-p/b_j). The final minus inserts the pole C=x^(-2M+d) and the final plus has prefix p=x^(-M+b). For each j the divided difference of Y/[(1-Y/b_j)(1-Y/C)] gives exactly

    H_j=C_j (1-Z)(1-Z*p/(b_j*C)) /
            [(1-Z/b_j)(1-Z/C)(1-p/b_j)(1-p/C)].

All pole bases are distinct, and the specialized denominators here are nonzero. Put s0=(-1)^(P+1), define

    R_j=prod_(h!=j, 1<=h<=L) (1-x^(u_h-u_j))^(-1)
       =(-1)^(j+1) x^v_j / prod_(h!=j) B(|A_h-A_j|),

and the unit power series

    U0 = B(M+r) /
         [B(d)B(M-b)B(M-r) prod_h B(M+A_h) prod_k B(P_k)],
    Uj = B(2M) /
         [B(d)B(M-r)B(M-A_j)B(A_j+b)B(M+A_j)
          prod_k B(M+A_j-P_k)].

Converting negative powers to positive ones in the displayed H_j gives

    H=H0+sum_(j=1..L) Hj,
    H0=s0 x^S U0,
    Hj=x^d R_j B(A_j-r) Uj.                              (1)

Here every exponent in each U is strictly positive; all these series and all R_j are in Z[[x]], with leading coefficient of R_j equal to (-1)^(j+1). The factor B(A_j-r) may be Laurent but the total Hj has nonnegative degree, as seen explicitly below. In particular U0,Uj have constant 1.

We will use two elementary exact identities

    sum_j R_j=1,   sum_j R_j x^u_j=sum_j x^u_j.            (2)

They are the constant and linear coefficients of the partial fraction identity prod_j(1-x^u_j T)^(-1)=sum_j R_j/(1-x^u_j T); the poles are distinct since the A_j are distinct. Also v_(j+1)-v_j=j(A_(j+1)-A_j)>0.

We work in formal integer power series, retaining exact signs. If a normalized series has first coefficient +/-1 or +/-2 then it is nonzero at x=p^(f/M) for odd p by the p-adic valuation with v(x)=f/M. If it has an odd coefficient in degrees [0,M) then it is nonzero at x=2^(1/M): the first such coefficient has degree e<M, every earlier even coefficient has valuation at least 1, and every later term has strictly larger valuation than e/M. Equivalently compare degrees with v(x)=1,v(2)=M. All denominators B(k), k>0, converge as unit series in the p-adic embedding. Multiplication by a unit series of constant +/-1 does not change the first nonzero degree or the first odd degree. These observations apply to every normalization and ratio below.

## 2. Right source lighter than left endpoint (r<a)

Write delta=a-r>0. For every j, (1) has

    Hj=x^d R_j (1-x^(delta+u_j)) Uj.

The unique smallest degree among j>=1 is d at j=1, with coefficient +1. Unless S=d, the least-degree contribution among H0 and Hj is unique and unit. In the tie S=d, normalize by x^d. Every exponent in every U0,Uj is larger than delta: P_1>A_L>=a>delta; d=S>=P_1; M-A_j>d; A_j+b>d; M-b=c+r>P_P; M-r=c+b>P_P; M+A_j-P_k>d+A_j, and the remaining displayed exponents are still larger than delta. Thus (2) gives, through degree delta,

    x^-d H = s0+1 - x^delta + O(x^(delta+1)).

Its first nonzero coefficient is +/-1 or 2, and delta<M. This settles both field cases.

## 3. Equal right source and left endpoint (r=a)

Now H1 vanishes identically; if L=1 the single remaining H0 is nonzero. For L>=2, the least-degree nonzero Hj is H2, of degree D+u_2 and coefficient -1. Unless S=D+u_2, there is a unique unit leading contribution. Assume this tie, let v=u_2.

If L>=3 put g=A_3-A_2. Since S=D+v>=P_1>A_3=a+v+g, g<D and g<P_1. Every exponent of U0,U2 exceeds g: in particular M-A_2>D, A_2+b=S, M+A_2-P_k>D+A_2, and M-b,M-a>P_P. In H2 the factor B(v) cancels the sole earlier-gap factor in R2; the remaining factors have unique least gap g. H3 and all later terms have degree at least S+2g by the strict increment of v_j. Therefore

    x^-S H = s0-1 - x^g + O(x^(g+1)).

Again the first coefficient is +/-1 or -2, and g<M.

If L=2 there are only H0,H2. Cancel the common factors in (1), using S=A_2+b, to obtain

    H2/H0 = (-1)^P * B(2M) B(M-b) prod_k B(P_k) /
                       [B(M-A_2) B(S) prod_k B(M+A_2-P_k)].    (3)

For P=1, P_1=S and M+A_2-P_1=M-b, so the ratio is -B(2M)/B(M-A_2); the difference after adding 1 is nonzero with first unit correction at M-A_2<M. For P>=2, P_1<P_2 and S>=P_1+P_2 imply D=S-v>P_1 since v<A_2<P_1. Hence M-A_2>D>P_1 and M+A_2-P_k>D+A_2>P_1; also M-b=c+a>P_P, S>P_1, 2M>P_1. The unique smallest exponent in the two products of (3) is P_1 in the numerator. The sum with 1 has constant 0 or 2, and a unit correction at P_1<M, with no preceding nonconstant terms. This proves the claimed coefficient assertions.

## 4. Right source heavier than left endpoint (r>a): general interpolation

Put delta=r-a>0. Rewriting (1),

    Hj=x^D R_j (x^delta-x^u_j) Uj.

H1 has degree D and coefficient -1. Every later nonzero Hj has degree D+v_j+min(delta,u_j)>D. Thus only S=D can tie H0 and H1. Assume S=D. Every exponent in every U is greater than u_L: P_1>A_L, d>D=S>=P_1, M-A_j>d, A_j+b>=D, M-b=c+r and M-r=c+b are both >P_P, and M+A_j-P_k>d+A_j. Formula (2) gives through degree u_L

    x^-D H = s0-1+x^delta-sum_(j>=2) x^u_j + O(x^(u_L+1)).  (4)

For L>=2, if delta differs from u_2 the earliest correction is the smaller of these, with coefficient +/-1. If delta=u_2 and L>=3 the next correction is -x^u_3. In all these cases the constant is 0 or -2 and the correction occurs before M, proving both assertions. It remains to examine L=2, delta=u_2, and L=1.

## 5. Heavier source, two initial cuts, exact gap tie

If L=2 and delta=u_2, A_2=r and H2=0. In H1/H0 the factor 1-x^delta cancels the future-gap factor in R1 and B(M+r) cancels the A_2 factor of U0. Directly from (1),

    H1/H0 = -s0 * B(2M) B(M-b) prod_k B(P_k) /
                       [B(M-a) B(D) prod_k B(M+a-P_k)].       (5)

For P=1 the ratio is -B(2M)/B(M-a), as in (3). For P>=2, D=S>P_P, M-a>d>D, M+a-P_k>d+a, and M-b=c+r>P_P. The unique least exponent in the products is P_1 in the numerator. The normalized sum has constant 0 or 2 and a unit correction at P_1<M. This completes the exact gap tie.

## 6. Heavier source, one initial cut: the binary carry

For L=1, (1) gives H1/H0=-s0 N/Q with

    N=B(delta) B(2M) B(M-b) prod_k B(P_k),
    Q=B(M+r) B(M-a) B(D) prod_k B(M+a-P_k).

The sum is nonzero exactly when Q-s0 N is nonzero. For P=1, D=P_1 and M+a-P_1=M-b cancel, so the comparison is B(M+r)B(M-a) against B(delta)B(2M); the smallest exponent delta=r-a is unique and <M. Assume P>=2. All Q exponents are >P_P since D=sum P_k>P_P, M-a>d>D, M+a-P_k>d+a and M+r>D. The extra N exponent M-b=c+r>P_P and 2M>P_P. Thus for odd characteristic, if s0=-1 the constant 2 is a unit; if s0=1 the first mismatch occurs at min(delta,P_1) with coefficient 1 or 2, both units.

In characteristic two with f=1, compare N,Q modulo 2. If delta!=P_1, the least exponent is unique and <M. Otherwise the two copies of B(delta) multiply to 1+x^(2 delta) over F_2. To avoid a mismatch through degree P_P, the next middle exponent must equal this carry, P_2=2 delta: if not, the smaller of the carry and P_2 is a unique least remaining exponent and is <=P_P. Repeating forces either an earlier mismatch or

    P_k=2^(k-1) delta for every k, and D=(2^P-1)delta.

In the latter case the complete product B(delta) prod_k B(P_k) reduces modulo 2 to 1+x^C, C=2^P delta=D+delta. This is the formal all-length Frobenius identity, not a finite numerical check. The least remaining exponent of Q is D, and of N is min(C,M-b), ignoring the always larger 2M factor. Since C>D, if M-b!=D there is a mismatch at min(D,M-b)<M. The only possible remaining coincidence is M-b=D.

When M-b=D, cancel that common factor. Then M=2D-a, r=a+delta, c=D-a-delta>P_P, and delta=P_1>a. Also D+delta=2 P_P. These strict inequalities imply

    C<M, C<M-a, C<M+r, C<2D-P_P, C<2M.

For instance c>P_P gives P_P>2 delta+a; substituting D=2P_P-delta establishes the displayed inequalities. Since M+a-P_k=2D-P_k, every remaining Q factor has exponent >C. The remaining N factor at C is therefore a unique mismatch, again below M. In every case the difference Q-s0N has an odd coefficient of degree <M. For (3), (5), and this comparison, division by a unit and multiplication by H0/x^S preserve the first odd degree; the same reasoning preserves the first nonzero coefficient up to sign. This completes the proof at q=2 as well as all odd-characteristic fields.

The base degree B used in the theorem is min(S,d) for r<a, min(S,D) for r>a, S for r=a,L=1, and min(S,D+u_2) for r=a,L>=2. Formula (1) shows directly that no term has smaller degree. Sections 2–6 prove both stated coefficient assertions at that base (the odd-characteristic assertion is the literal first nonzero integer coefficient, with absolute value 1 or 2).

## 7. Prime-power total mass corollary

Use A32's [weighted arithmetic obstruction](weighted-arithmetic-and-centroid-certificate-agent32.md) (4b7c5f0a674a9b81f2c48f32d73b1a66f923ea40): if H(p^(f/M))=0, for g=gcd(M,f), Q=p^(f/g), every prime factor of Phi_g(Q) and Phi_(2g)(Q) divides M. This applies to arbitrary positive masses and rank two. Suppose M=l^u, l prime. If g=l^h with h>=1 and l odd, Phi_(l^h)(Q)=sum_(i=0..l-1) Q^(i*l^(h-1))>l. Its l-adic valuation is at most 1 (if l divides Q it is a unit; if Q is prime to l and not 1 mod l the sum is a unit by Fermat; if Q=1 mod l, the elementary binomial lifting identity gives valuation 1). Thus it has a prime factor other than l, contradiction. If l=2,h>=1, Phi_(2g)(Q)=Q^g+1>2; it is odd for Q even and 2 mod 8 for Q odd, again with a prime other than l. Hence g=1. Now all prime divisors of (q-1)(q+1) equal l. For l odd, q must be even; q-1 and q+1 are coprime odd integers, so q-1=1 and q=2, l=3. For l=2, q must be odd (otherwise q+1 is an odd integer >1); q-1 and q+1 are positive powers of 2 differing by 2, which forces q=3. Thus the only possible cancellation fields at any prime-power total mass are q=2 or q=3, both already excluded for this topology by the theorem. No assumptions on f beyond prime-power q were made in this corollary.

## 8. Evidence and limits

[Lean arithmetic and all-length formal-series carry](../sims/ForestShortFork74.lean) kernel-checks the coefficientwise F_2 Frobenius binomial and arbitrary-length doubling chain, higher-factor coefficient invariance, and the strict final-carry and other cut/valuation inequalities. Local Lean 4.36.0-rc2 b35cb10, only propext, Quot.sound, Classical.choice. The rational transfer and p-adic bridge are analytic, not fully Lean formalized.

[Independent exact diagnostic](../sims/forest_short_fork74.py) passes 467 literal ordinary-ideal-chain rational identities against (1), 45,618 exhaustive small compositions, 2,352 targeted profiles (125 additionally tested in odd prime characteristics), and 882 full-doubling profiles, including the M-b=D collision. It computes the binary series independently via normalized prefix transfer, checks a nonzero odd coefficient before B+M, and never uses floating point. No finite computation is a proof premise.

The unrestricted rank-two weighted path and arbitrary composite mass Conjecture 5.3 remain open. Next analytic targets are the two-source paths with both sources having at least one subdivided arm, and the remaining binary extension-degree ties for the short-fork topology. This result is independent of the order-27 enumeration and covers unbounded topology sizes and weights.
