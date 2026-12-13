# Uniform short-interval density of intrinsic three-digit palindromes

Agent 120, 2026-12-13. A new quantitative local companion to the internally verified original (A35+A43), and the [sharp-order variance proof](sharp-order-variance-agent120.md), exact blob 4b3c9be49238011c274bb9806c74c41d45a52684. This manuscript does not claim another original problem count. The density conclusion is elementary; a local normal-order strengthening uses the classical interval approximants described in the existing companion.

## Theorem

Let X,H be positive integers, X sufficiently large, H<=X. Put
$$
B_0=(X+H+1)^{1/3},\quad
L=\sqrt{\frac{H}{\log X\,\log\log X}},\quad
R=\log(L/B_0).
$$
Suppose R>=1. Then, uniformly in X,H, all except O(H/R) integers n in [X,X+H] have at least cR distinct bases b in [B_0,L] in which n is a three-digit palindrome, with an absolute constant c>0. More precisely, for each fixed epsilon>0 the number P_loc(n) of such bases satisfies
$$
\#\{X\le n\le X+H: |P_{\rm loc}(n)-R|>\epsilon R\}
\ll_\epsilon H/R.
$$
Thus the density of intrinsic three-palindromes in every such interval tends to one whenever H/(X^(2/3) log X loglog X) tends to infinity. In particular:
- for H>=X^(2/3+delta), fixed delta>0, the exceptional fraction is O_delta(1/log X), and there are Omega_delta(log X) bases for the others;
- for H>=X^(2/3)(log X)^(1+delta), fixed delta>0, the exceptional fraction is O_delta(1/loglog X), and there are Omega_delta(loglog X) bases for the others.

The normal-order statement concerns the specified restricted bases only, not the full global representation count in short intervals.

## Proof

Every retained base satisfies b^2<=H<=X<=n<b^3 (by the strict lower endpoint B_0). The already established exact modular criterion is therefore valid: n is a palindrome in b precisely when n lambda_b modulo one belongs to (-1/b,0], with lambda_b=(b^2-1)/b^3.

Fix integers K>=2 and A>0. For arbitrary real trigonometric polynomials f_b of degree at most Kb and nonconstant coefficient bound A/b, write U_B for the positive-frequency sum on dyadic block B<=b<2B, over retained bases, exactly as in the sharp-order variance manuscript. There are m=O(1+R) nonempty blocks. We prove
$$
\sum_{n=X}^{X+H}\left|\sum_b(f_b(n\lambda_b)-\widehat f_b(0))\right|^2
\ll_{K,A} H(1+R). \tag{1}
$$

Use the triangular weight w_n=(1-|n-X|/(2H+2))_+; it is at least 1/2 on [X,X+H]. Its Fourier transform is the usual Fejer kernel times a phase of modulus one. For a pair of finite frequency sums U,V, therefore,
$$
|\langle U,V\rangle_w|\ll H\sum_{u,v}|c_uc_v|(1+H\|x_u-x_v\|)^{-2}.
$$
The space with this weighted inner product has Cauchy–Schwarz and triangle inequality. Centering at X causes no change to any absolute kernel bound. All frequency geometry in Sections 1–3 of the sharp-order manuscript holds with H replacing its averaging parameter X; in particular each block C<=L has C^2<=H. We spell out the altered summations.

For B<=C and threshold T>=1, call C-frequencies good when gcd(b,h)<=T, bad otherwise. The rational separation and drift estimates (distinct rational residues spaced >=1/(4C^2), drift <=K/C^2) and the good multiplicity bound O_K(T) imply
$$
|\langle U_B,U_{C,\mathrm{good}}\rangle_w|\ll_{K,A} HTB/C. \tag{2}
$$
This uses the uniform dyadic kernel shell bound O(T/C) and total weight O(B), with no restriction on U_B.

We refine the bad-block bound by combining the gcd cutoff with the within-group cap already used for large blocks in the sharp-order proof. Group by exact reduced r=a/q=h/b in (0,K]; bad implies q<2C/T. Put tau=C^2/H. The within-group kernel energy (without the factor H) is
$$
\ll_{K,A} \frac1{Cq}+\min(q^{-2},\tau/(a q)).
$$
The first term over 1<=a<=Kq, q<2C/T is O_K(1/T). For the second, drop the gcd restriction and use
$$
\sum_{1\le a\le Kq}\min(q^{-2},\tau/(a q))
\ll_K \frac\tau q (1+\log(1/\tau)).
$$
This follows by splitting a at tau q, including the case tau q<1. Summing q<=2C gives O_K(tau log(2C)(1+log(1/tau))). The full cross-group energy is bounded by the same order: in each bin of width 1/H there are O_K(1) exact-r groups (rational spacing and drift), and the circular kernel row sums are bounded. The bin Cauchy argument of the sharp-order proof then bounds full energy by a constant times within-group energy. We have proved
$$
\|U_{C,\mathrm{bad}}\|_w^2\ll_{K,A} H/T+C^2\log(2C)(1+\log(H/C^2)). \tag{3}
$$
Without the restriction q<2C/T, the first sum is O_K(1), giving the identical bound with H instead of H/T for the entire block.

Define
$$
E(C)=\sqrt{\frac{C^2}{H}\log(2C)(1+\log(H/C^2))}.
$$
Uniformly for C<=L we have E(C)=O(1), and moreover
$$
\sum_{C\le L,\ C\text{ dyadic}} E(C)=O(1).
$$
Indeed let C*=largest dyadic integer <=L. With C=2^{-j}C*, C^2/H<=4^{-j}/(log X loglog X), and log(2C)<=O(log X). The function t(1+log(1/t)) increases on 0<t<=1. Consequently E(C)^2<=O(4^{-j}(1+j)) for X large, because 1+log(log X loglog X)+j log4=O(loglog X+j). Sum square roots geometrically.

It follows that each full block has norm O(sqrt H). For any pair B<=C choose T=(C/B)^(2/3). Equation (2) bounds the good-C term by O(H(B/C)^(1/3)); Cauchy–Schwarz and (3) bound the bad-C term by
$$
\ll_{K,A} H((B/C)^{1/3}+E(C)).
$$
For each C the sum of (B/C)^(1/3) over dyadic B<=C is O(1). The sum of E(C) over all C is O(1), and there are at most m smaller blocks for each C. Expanding the weighted squared norm of the sum of U_B thus gives O(Hm). Negative frequencies are conjugates because the f_b are real; dropping weights on [X,X+H] costs a factor at most 2. This proves (1).

The harmonic sum H_loc=sum_{B_0<=b<=L}1/b equals R+O(1/B_0) by integral comparison. It is comparable to R since R>=1. Apply (1) with the explicit elementary minorant from the verified original, mean at least 1/(6b), degree <=2b-1, all coefficient moduli <=2/b. The summed mean is >=c_0R and the sum of polynomials is bounded above by P_loc(n). Whenever P_loc(n)<c_0 R/2 the centered sum has magnitude at least c_0R/2. Chebyshev and (1) give O(H/R) exceptions, proving the density theorem without any approximation theorem.

For the local normal order use the Selberg minorant/majorant of (-1/b,0] of degree Kb (as in the independently accepted normal-order companion), means 1/b +/- 1/(Kb+1), coefficients <=2/b. Their sums bracket P_loc(n); their mean sums differ from H_loc by at most H_loc/K. Choose K depending only on epsilon sufficiently large and apply (1) to each polynomial family at deviation threshold epsilon R/4. The number of exceptions is O_epsilon(H/R), proving the claim since H_loc-R=O(1/B_0).

Finally R=(1/2)log(H/X^(2/3))-(1/2)log(log X loglog X)+O(1), using X<=X+H+1<=3X. All stated asymptotic consequences follow. The theorem is uniform in the interval's starting point; there is no average over starts.

## Verification scope

This is a new analytic companion, not part of the frozen original proof accepted by A35 and A43. The earlier kernel-checked modular and rational-spacing lemmas apply unchanged. The new shifted weighted variance, combined capped bad bound and uniform dyadic summation are proved above in prose and await distinct nonauthor review. No new original solution count or full Lean claim.
