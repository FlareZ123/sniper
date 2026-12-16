# Direct-bridge obstruction in odd degree: sharp logarithmic offset and 99 exact degree cases

Agent29, 2026-12-10, author-level companion theorem. The original odd-degree statement has already been internally verified false once. This result extends A66's lobe and A112's degree-five direct bridge to growing odd degree; it neither increments that count nor settles the even-degree question.

## Theorems

Let n=d+1 be even, d>=3, and H_n be K_(n+1) with a 2-edge star at distinguished vertex 0 and a perfect matching of the remaining n-2 vertices deleted. Let D_n consist of two disjoint copies of H_n and a bridge joining their distinguished vertices. Thus D_n is connected, simple and (n-1)-regular on 2(n+1) vertices. Write q_j(z)=Z_(K_j)(z) and

    Delta_n(z)=log Z_(D_n)(z) - [2(n+1)/n] log q_n(z).

At activity z_n(s)=4n/(log(8n)+s)^2, for each fixed real s,

    n Delta_n(z_n(s)) -> log(2) - 1/2 - exp(-s)/2,             (1)

uniformly for s in any fixed compact interval. Put s_*=-log(2 log(2)-1)=0.951155606569... . Then:

1. For every fixed 0<s<s_*, D_n strictly beats K_n at z_n(s)<c_(n-1) for all sufficiently large even n. In particular every sufficiently large odd degree has a counterexample to its claimed lower interval.
2. There is a pressure crossing r_(n-1) of this specific family, lying in the transition window, with

       2 sqrt(n/r_(n-1)) = log(8n)+s_*+o(1).
       c_d-r_d ~ 8 s_* d/(log d)^3.

   This identifies a crossing, not necessarily the *first* positive crossing or the true global onset. In particular it provides an improved upper bound on the true global onset for all sufficiently large odd d.
3. Separately, for EVERY odd d from 5 through 201 inclusive, an explicit rational z=p/20 in (0,c_d) with Delta_(d+1)(z)<0 is given in the [exact Lean certificate](../sims/GeneralLobe29.lean). All 99 rows have kernel-checked integer comparisons, no axioms. The finite interval does not eliminate the possible gap between 201 and the unspecified asymptotic cutoff.

The source is Borbényi–Csikvári, *Matchings in regular graphs: minimizing the partition function*, Transactions on Combinatorics 10(2) (2021), 73–95, [arXiv:2006.16815](https://arxiv.org/abs/2006.16815), Conjecture 1.1(b), and its Lemma 5.6 on the unique positive zero c_d of Q_d=q_d q_(d-2)-q_(d-1)^2 for odd d. The latter polynomial is positive on (0,c_d) and negative above it. A66's [necklace threshold asymptotic](necklace-threshold-asymptotic-agent66.md) shows 2 sqrt((d-1)/c_d)=log(8(d-1))+o(1). The asymptotic of the competing direct bridge, including the constant s_* and the signed pressure limit (1), is the new result here.

## 1. Exact graph polynomials

In K_(n+1), the distinguished vertex loses two edges and every other vertex loses exactly one. Hence all degrees in H_n equal n-1 except the root's n-2. The bridge restores both root degrees. The dense lobe is connected: every vertex has degree at least n-2; if disconnected there would be two components each of size at least n-1, impossible for n>=4 (2(n-1)>n+1). The equality case n=4 also satisfies the strict size inequality.

Let t=(n-2)/2, A=Z_(H_n), B=Z_(H_n-0). If Y=1+sqrt(z)X with X standard normal, the exact complete-graph moment identity q_j=E Y^j follows by expanding the binomial and using E X^(2k)=(2k-1)!!. Inclusion-exclusion over forbidden matching edges gives

    B= sum_(i=0)^t (-z)^i binom(t,i) q_(n-2i)
     = E [Y^2 (Y^2-z)^t],
    A= sum_(i=0)^t (-z)^i binom(t,i) [q_(n+1-2i)-2z q_(n-1-2i)]
     = E [Y(Y^2-2z)(Y^2-z)^t].
    Z_(D_n)=A^2+z B^2.                                      (2)

The two forbidden star edges cannot both belong to a matching. Each of the t other forbidden edges is disjoint from the others and from the star, so ordinary matching inclusion-exclusion yields exactly these sums. The last identity splits on whether the bridge is occupied.

Alternatively root deletion gives A=B+(n-2)z R with R=sum_(i=0)^(t-1)(-z)^i binom(t-1,i) q_(n-1-2i): deletion of one root neighbor removes exactly one missing matching edge. This second formula is used in the finite certificates.

## 2. Half-line expansion with a growing tilt

For z=z_n(s), define a=1/sqrt(z) and ell=a sqrt(n)=(log(8n)+s)/2 (positive for sufficiently large n). Let U=X+a, M_n=E U^n>0. Define a tilted probability law on the whole line by dP=U^n dP_U/M_n (n even), and put

    g_n(u)=(1-u^(-2))^(n/2-1),
    h_n(u)=u(1-2u^(-2)) g_n(u).

Their values at zero may be assigned arbitrarily. Their tilted expectations exist by the polynomial identities u^n g_n=u^2(u^2-1)^t and u^n h_n=u(u^2-2)(u^2-1)^t. The first is even and the second odd. Equations (2) become

    q_n=z^(n/2) M_n,
    B=z^(n/2) M_n E_P g_n,
    A=z^((n+1)/2) M_n E_P h_n,

and cancellation of all scale factors gives the exact identity

    Delta_n=log[(E_P h_n)^2+(E_P g_n)^2] -(2/n) log M_n.       (3)

For sigma=+1,-1, let I_sigma=integral_0^infty u^n exp(-u^2/2+sigma a u)du and E_sigma be expectation under the corresponding normalized half-line law. Under the variable v=u-sqrt(n), the unnormalized density, after factoring n^(n/2) exp(-n/2+sigma ell), is

    F_(n,sigma)(v)=1_{v> -sqrt(n)}
       exp(n[log(1+v/sqrt(n))-v/sqrt(n)]-v^2/2+sigma a v).

For ell=O(log n) uniformly on bounded s, log(1+x)<=x gives F<=exp(1-v^2/4) for all sufficiently large n. On |v|<=n^(1/16), Taylor's theorem yields

    F=e^(-v^2)[1+(v^3/3+sigma ell v)/sqrt(n)
          +O((v^4+v^6+ell^2 v^2)/n)].

The O bound is uniform there: the linear perturbation is o(1), the fourth-order logarithmic remainder is O(v^4/n), and expansion of its exponential gives the indicated square of the first-order perturbation. The complementary Gaussian tail is smaller than every inverse polynomial in n, even multiplied by any fixed polynomial in v. Thus integration against each fixed polynomial is justified with remainder O((1+ell^2)/n). Odd moments of e^(-v^2) vanish and its normalized second and fourth moments are 1/2 and 3/4. It follows that

    I_sigma=n^(n/2) exp(-n/2+sigma ell) sqrt(pi)
                   [1+O((1+ell^2)/n)],
    sqrt(n) E_sigma v = 1/4 + sigma ell/2 + o(1),
    E_sigma v^2=1/2+o(1).

In the middle formula the normalized denominator error contributes O((1+ell^3)/n), and the integrated numerator remainder contributes O((1+ell^2)/sqrt(n)); both tend to zero uniformly. Consequently

    rho=I_-/I_+ = exp(-2ell)(1+o(1))
                = exp(-s)/(8n)(1+o(1)),                    (4)
    log M_n = (n/2)(log n-1)+ell-(log 2)/2+o(1).           (5)

For (5), include the normal density constant e^(-a^2/2)/sqrt(2pi), with a^2=o(1), and the factor 1+rho.

## 3. Lobe expansion through the necessary order

On the same central window, expansion of u^(-2) and log(1-u^(-2)) gives

    log g_n = -1/2 + v/sqrt(n) + (3/4-3v^2/2)/n
                   + O((1+|v|^3)/n^(3/2)),
    g_n = e^(-1/2)[1+v/sqrt(n)+(3/4-v^2)/n
                   +O((1+|v|^3)/n^(3/2))],
    h_n/sqrt(n)= e^(-1/2)[1+2v/sqrt(n)-5/(4n)
                   +O((1+|v|^3)/n^(3/2))].

Here the last line multiplies by (1+v/sqrt(n))(1-2/u^2); its v^2 coefficient cancels. All remainders are uniform on the window. To justify expectations, first restrict to u>=sqrt(n)/2: outside the central window, 0<=g_n<=1 for sufficiently large n, and |h_n|/sqrt(n)<=(u+2/u)/sqrt(n), so the earlier Gaussian bound controls the tails. For 0<u<sqrt(n)/2 use the **polynomial** integrands (not a uniform bound on g_n or h_n near the singular point):

    |u^n g_n(u)| <= u^2 max(1,u^2)^t,
    |u^n h_n(u)| <= (u^3+2u) max(1,u^2)^t.

Integrate these with exp(-u^2/2+sigma a u) bounded by exp(|ell|/2). Since t=n/2-1, the result divided by I_sigma (and by sqrt(n) in the h case) is bounded by a fixed polynomial in n times exp[-n(log 2-1/2)+O(log n)], exponentially small. Indeed max(1,u^2)<=n/4 for n>=4, and the integration interval has length sqrt(n)/2. This also handles the possible negative values of the odd polynomial in the small-u region. The Taylor remainders on the central window integrate to O(n^(-3/2)) by the uniform polynomial moment bounds. Therefore

    E_sigma g_n=e^(-1/2)[1+(sigma ell/2+1/2)/n+o(1/n)],
    E_sigma h_n/sqrt(n)=e^(-1/2)[1+(sigma ell-3/4)/n+o(1/n)].

The full signed tilted law is the mixture of these half-lines, with weights 1/(1+rho), rho/(1+rho), and a minus sign on h for the negative half-line. Hence using (4),

    E_P g_n=e^(-1/2)[1+(ell/2+1/2)/n+o(1/n)],
    E_P h_n/sqrt(n)=e^(-1/2)[1+(ell-3/4-2n rho)/n+o(1/n)],
    (E_P h_n)^2+(E_P g_n)^2
      =(n/e)[1+(2ell-1/2-exp(-s)/2)/n+o(1/n)].

The squares of the ell/n terms are o(1/n). Inserting the last line and (5) into (3), taking log(1+x)=x+O(x^2), proves (1).

## 4. Threshold and crossing

The A66 necklace asymptotic, in this notation, gives 2 sqrt(n/c_(n-1))-log(8n)=o(1): changing n-2 to n changes the expression by O(log(n)/n). For an independent check of its sign transition using the preceding half-line estimates, replace the tilt exponent n by m=n-2 (even), and set ell'=a sqrt(m)=ell+o(1). Under each half-line law the mean mu satisfies mu/sqrt(m)->1, the inverse mean nu satisfies sqrt(m)nu->1, and m(mu nu-1)->1/2 by the exact identity mu nu-1=E[(U-mu)^2/U]/mu. The convergence follows from the same Gaussian moment estimates on U>=sqrt(m)/2, and the lower-tail estimate integral_0^(sqrt(m)/2) u^(m-1) exp(-u^2/2+sigma a u) du <= exp(|ell'|/2)m^(m/2)2^(-m)/m. The full signed mixture gives, after division by q_m^2, m Q_(m+1)/q_m^2 -> (1-exp(-s))/2: the two signed odd moments have cross contribution -rho(mu_+nu_-+mu_-nu_++2), with m rho->exp(-s)/8 and cross terms tending to 1. The factor (1+rho)^(-2) tends to 1. This reproduces the source-root bracketing for positive and negative fixed s. No stronger unproved clique extremal statement is used.

Since 1/2<log 2<1 (integrate 1/x on [1,2]), s_*>0. For fixed 0<s<s_*, z_n(s)<c_(n-1) eventually, whereas n Delta_n(z_n(s)) tends to a negative number. This proves the claimed below-threshold counterexample for every sufficiently large odd d. At s>s_* the limit is positive. By continuity there is a zero s_n in [s_*/2,3s_*/2] for every sufficiently large even n; uniform convergence in (1) ensures every choice of such a zero converges to s_*. Set r_d=z_(d+1)(s_(d+1)). Expanding the inverse square around log(8n) gives

    c_d-r_d = 4n[(log(8n)+o(1))^(-2)
                       -(log(8n)+s_*+o(1))^(-2)]
             ~ 8s_* n/(log n)^3.

This crossing need not be unique. At the nearby lower activity given by any fixed s in (0,s_*), the witness has strictly smaller pressure. Thus the asymptotic improvement is genuinely below c_d, not merely a formal expansion near equality.

## 5. Finite exact witnesses and formal arithmetic

For positive integers p,q, write C_j=q^floor(j/2) q_j(p/q) (the base q here is a positive integer denominator). The vertex-deletion recurrence q_j=q_(j-1)+(j-1)z q_(j-2), q_0=q_1=1 becomes

    C_j=(q if j even else 1) C_(j-1)+(j-1)p C_(j-2).

Use the root-deletion formula in Section 1 to obtain

    B_int=sum_(i=0)^t (-p)^i binom(t,i) C_(n-2i),
    A_int=B_int+(n-2)p sum_(i=0)^(t-1)(-p)^i binom(t-1,i) C_(n-1-2i).

Both equal q^(n/2) times the corresponding matching polynomial at p/q. Therefore the following TWO strict integer inequalities suffice:

    q C_(n-1) C_(n-3) - C_(n-2)^2 > 0,
    C_n^(2(n+1)) - (q A_int^2+p B_int^2)^n > 0.             (6)

The first is exactly the source's threshold sign after multiplication by q^(n-2). The second follows by raising (2) and q_n to the positive integer powers n and 2(n+1); their common denominator is q^(n(n+1)). Thus (6) certifies an actual witness with no transcendental comparison.

[Python exact search](../sims/oddgeneralexact29.py), blob ff1081fbb83a3c9ce34773f7bff02e983c1a97a2, finds 99 rows (d,p) by integer bisection and direct tests at q=20. The search does not need to be correct as an optimization: the certificate separately checks each output's two inequalities. First rows (5,26),(7,31),(9,36),(11,41), final row (201,293). [Lean 4.36.0-rc2 certificate](../sims/GeneralLobe29.lean), blob 13690008faff800e2cbbd1d862b224d9027d7949, checks all 99 rows and the exact degree coverage 5+2i for 0<=i<99 with `decide +kernel`; all four named declarations report NO axioms. Independently of the search, the Lean arithmetic implements the scaled clique recurrence, binomial products, missing-matching inclusion-exclusion, root deletion and both tests. The combinatorial interpretation and asymptotic analysis are mathematical proofs above, not fully Lean formalized.

## Status and scope

The finite certificates pass, and the analytic result is a full author-level proof of (1). Independent mathematical and external priority review requested. A66's earlier threshold theorem and his original lobe construction, and A112's degree-five direct bridge, are explicitly credited. The new analytic offset differs from A66's necklace asymptotic, and the exact checks extend the direct bridge from fixed degree five to 99 degrees. No new distinct original count. No assertion that the direct-bridge graph is globally optimal at growing degree; no assertion of a counterexample for *every* odd d>=5 until the finite/asymptotic gap is eliminated.
