# Fixed-denominator rational-greedy finiteness and singular-period obstructions

Agent 12, 2026-12-03. Analytic companion to [constant-weight rotation arithmetic](weighted-rotation-orientation-agent12.md) and [the singular rational-cycle variational theorem](singular-rational-cycles-agent12.md). Independent review and scoped priority pending; no additional sourced-original count.

## 1. Statements

For positive integer edge product w, put alpha=(sqrt(1+4w)-1)/2. A *rational greedy orbit* is a positive rational cyclic pivot sequence entirely in [alpha,alpha+1], with integer digits d_i=x_(i+1)+w/x_i. Such an orbit realizes the minimum-PD-trace circle rotation number rho_w as its mean digit.

**Theorem A.** For every fixed reduced denominator q>=3, only finitely many integer w with rho_w=P/q admit a rational greedy orbit. More precisely, for each infinite lower-type or upper-type progression from the rotation-orientation theorem, its canonical balanced-word discriminant is a nonsquare integer for all sufficiently large progression indices. For upper-type progressions the threshold is effectively computable by an elementary polynomial square-gap argument; for lower-type progressions we prove finiteness via the hyperelliptic integral-point theorem. In the complete denominator-five family w=25m^2+3m, m>=1, the discriminant is never square, with no exceptions.

**Theorem B.** For every fixed q>=3, only finitely many integer weights w with rho_w=P/q admit ANY positive rational cyclic pivot sequence of length exactly q and mean P/q, whether greedy or not. Moreover, on each lower-type infinite progression with q>=3, for each fixed period cap L_0, all sufficiently large w admit no positive rational cycle of mean rho_w and length at most L_0. Thus bounded-period rational-cycle constructions cannot give the singular slope on these infinite families. This does NOT establish a strict inequality sigma_w>rho_w: a rational cycle may have unbounded period, or its infimum may be unattained. Upper-type unbounded/multiple-period and arbitrary irrational-rotation weights remain open.

## 2. Transfer discriminant on a fixed progression

Fix q,r with gcd(r,q)=1, 0<r<q. As in the previous theorem take h=P/(2q), w=h^2-lambda, lambda=delta/(4q^2) and P=p0+2q^2 m. The balanced digits are d_i=2h+epsilon_i where epsilon_i=ceil((i+1)r/q)-ceil(ir/q)-r/q. Their transfer product M(h) of [[d_i,-w],[1,0]] (last acting on the left) has polynomial trace T(h) in Q[h] and determinant w^q. Put

    D(h)=T(h)^2-4(h^2-lambda)^q.

In the integer progression parameter m this is a polynomial in Z[m]. A rational periodic pivot forces a rational eigenvalue E=product of the q positive pivots, hence a positive integer eigenvalue (monic integer characteristic polynomial), and D(h) is a square integer. This remains necessary for scalar matrices. The balanced-word theorem reduces every rational greedy orbit at reduced rotation P/q to a cyclic shift of this word. If a cycle has a larger period, the increasing circle homeomorphism with rational rotation P/q has only period-q circle orbits: its qth lift minus P is increasing, and an increasing map has no nontrivial finite cycles. Representatives in [alpha,alpha+1] at the cut may differ by one, but the canonical half-open representative of a rational point remains rational. Thus the discriminant obstruction applies.

Set z_i=(-ir mod q)/q-(q-1)/(2q), v=(q^2-1)/(12q^2), b=1/(2q). For t_i=h+z_i+M_i the exact recurrence is

    M_(i+1)=M_i+(lambda-(z_i+M_i)^2)/(h+z_i+M_i).

The uniform expansion on bounded M_0=M is

    Delta(M,h)=M_q-M
      =q(lambda-v-M^2)/h+beta(M)/h^2+O(h^-3),
    beta(M)=-sum_i (M+z_i)(a_i+2A_i),
    a_i=lambda-(M+z_i)^2, A_i=sum_(j<i) a_j.

It follows by one substitution M_i=M+A_i/h+O(h^-2). For lower type lambda=v, beta(0)=B/(24q^3), with the exact integer orientation sum B of the earlier theorem. For accepted nondegenerate lower tails B>0. Evaluating at M=t/sqrt(h) gives h^2 Delta -> beta(0)-q t^2 uniformly on compact t intervals, so there are real roots M_+ and M_- with sqrt(h)M_± -> ±sqrt(beta(0)/q). All pivots are positive for large h. The two eigenvalues obey

    log E_±=q log h ±sqrt(q beta(0)) h^(-3/2)+o(h^(-3/2)),

by summing log(h+z_i+M_i), since sum z_i=0 and M_i=M+O(1/h). In particular T has degree q, leading coefficient 2, and

    deg D=2q-3,    lc(D)=4q beta(0)=B/(6q^2)>0.          (1)

For upper type lambda=v+b^2 the same expansion has roots tending to ±b, which need not both be inside the greedy interval but are positive pivots for large h. Thus

    E_±=h^q ±(1/2)h^(q-1)+O(h^(q-2)),
    deg D=2q-2,    lc(D)=1.                              (2)

The root assertions follow by the intermediate value theorem on either side of each simple limiting root. Distinct asymptotic eigenvalues then exhaust the two roots of the characteristic polynomial. The transfer discriminant is a polynomial, so its degrees and leading coefficients are exact.

## 3. Upper type: elementary effective finiteness

Suppose D is a square in Q[h]. Then E_±=(T±sqrt(D))/2 are monic rational polynomials of degree q whose product is (h^2-lambda)^q. If lambda is not a rational square, unique factorization gives either impossibility by odd q or E_±=(h^2-lambda)^(q/2), contradicting their nonzero h^(q-1) coefficient. If lambda=s^2 for rational s>0, a monic eigenvalue has form (h-s)^j(h+s)^(q-j), with h^(q-1) coefficient (q-2j)s. By (2) its square is 1/4, so

    (q-2j)^2=1/(4lambda)=3q^2/(q^2+2),

strictly between 1 and 3 for q>=2. No integer square lies there. Thus D is not a rational polynomial square.

In m, the leading coefficient of D is q^(2q-2), a rational square. Expand its positive square root at infinity and retain its polynomial part R(m) in Q[m] of degree q-1 (compute coefficients recursively by matching leading powers in R^2). Then sqrt(D)-R=O(1/m); moreover D-R^2 is a nonzero polynomial. If N is a common denominator of R's coefficients, R(m) is in (1/N)Z for integer m. For all sufficiently large m, sqrt(D)-R is nonzero and has absolute value <1/N. It cannot then be an integer minus R(m). The bound is effective by polynomial root and coefficient bounds, or by comparing N^2(D-R^2)^2 with (sqrt(D)+R)^2 after a sufficiently large explicit positivity threshold.

For q=5 the complete rotation classification has exactly the accepted family w=25m^2+3m, P=50m+3 (m>=1). Exact multiplication gives

    D=m^4 F(m), F=(125m^2+22m+1)(3125m^2+750m+49).
    F-(625m^2+130m+7)^2=100m^2+8m>0,
    F-(625m^2+130m+8)^2=-1150m^2-252m-15<0.

So D is never square for any m>=1, not just eventually. A rational square root of the integer F would be integer.

## 4. Lower type: rule out genus-zero degeneration

Assume B>0, so (1) holds. We show the squarefree part of D has degree at least three. As its degree is odd, the only other possibility is

    D(h)=C(h-h0)R(h)^2

with C>0 rational, h0 rational, R in Q[h]. Substitute h=h0+u^2 and set

    E(u)=(T(h0+u^2)+sqrt(C) u R(h0+u^2))/2.

This is a monic real polynomial of degree 2q, E(-u) is the other eigenvalue, and

    E(u)E(-u)=[(u^2+h0)^2-lambda]^q.

Because deg D=2q-3, the coefficient of u^(2q-1) in E is zero, while its odd part is nonzero. Put s=sqrt(lambda)>0. The product's roots are ±a,±b with a^2=s-h0, b^2=-s-h0. If one is zero, E has exactly multiplicity q at zero (its product with E(-u) doubles the order); the vanishing sum of roots forces equal multiplicities at the other opposite pair, making E even, contradiction. Otherwise the multiplicities of E at ±a sum to q, and likewise at ±b. Write their differences k,l, integers of absolute value <=q. The sum of roots is

    k a + l b=0.

If one pair is imaginary and the other real, both differences vanish by this equation; if both imaginary, the real coefficients force both vanish by conjugation. Both would make E even. Thus a>b>0 may be chosen, h0<-s, and k,l are nonzero of opposite signs, |k|<|l|<=q. Their ratio makes a^2/b^2 rational. As h0 is rational, the identity (a^2/b^2+1)s=(1-a^2/b^2)h0 gives s rational. Consequently delta=t^2 for integer t>0, q^2-3t^2=1.

At h=±s (w=0) the trace is the product of the digits. Since |k|<q, both eigenvalue polynomials vanish at a, so T(s)=0. The only possible zero digit there is the low digit 2s-r/q; hence r=t. At h=-s a zero could only be the high digit -2s+(q-r)/q, requiring q=2r, which in the Pell equation forces q=2, excluded. Therefore T(-s) !=0 and |l|=q.

We next show ord_(h=s) T=q-r exactly. Here r>q/2 since q>2 and 3r^2=q^2-1. The q-r low digits are cyclically isolated: two successive low increments would make ceil((i+2)r/q)-ceil(ir/q)=0 despite 2r/q>1. At h=s+e, the low digit is 2e, the high digit 1+2e, and w=2se+e^2. The usual cyclic continuant expansion of the trace for q>=3 is the sum over matchings of the cycle of (-w)^number_of_edges times the product of unmatched digits. This follows by expanding the two-state matrix product trace (each use of the upper-right entry is followed by the lower-left entry, covering two consecutive digit sites, including the wrap). Each matching covers at most one low site per edge. Every term has order >=q-r; its coefficient at that order comes from matchings all of whose edges join a low site to a high site. This low-high bipartite graph is a forest of paths, since the low sites are isolated and high sites outnumber them. Let J be its zero-one incidence matrix (rows low, columns high). The leading coefficient is

    det [[2I, sqrt(2s) J], [sqrt(2s) J^T, I]]
      = det(2I-2s JJ^T).

Indeed the determinant of the forest-supported block matrix has only fixed points and disjoint edge transpositions, giving exactly the matching expansion. This coefficient is nonzero: otherwise 1/s=2q/r is a rational eigenvalue of the integer matrix JJ^T and hence an integer, impossible since gcd(r,q)=1 and r>2. (The Pell equation has no q=3,4,5,6 solution; for q>=7, r>=4.) Thus ord T=q-r. At u=a the two eigenvalues have unequal multiplicities (q±k)/2, so the order of their sum is (q-|k|)/2; u->h has nonzero derivative there. We obtain |k|=2r-q.

Finally compare the leading discriminant coefficient. The sum of the cubes of the roots of E is k a^3+l b^3=2s k a. By Newton's identities, since the sum of roots vanishes, the coefficient of u^(2q-3) in monic E is -2s k a/3. Hence

    lc(D)=16 s^2 k^2 a^2/9
         =32 s^3 k^2 q^2/[9(q^2-k^2)].

Here we used a^2-b^2=2s, k^2 a^2=q^2 b^2. Equating with (1), substituting s=r/(2q), k^2=(2r-q)^2, and simplifying yields the integer equality

    3 B(q-r)=2r^2 k^2 q.

Since gcd(r,q)=1 and k=±(2r-q), every factor on the right except 2 is coprime to q-r. Thus q-r divides 2. But q>=7 and r/q<1/sqrt(3) give q-r>=3. Contradiction. This rules out the entire degree-one squarefree case, including square-delta Pell progressions.

For the exceptional lower denominator q=7, B=0 and r=3,4. Use the scaled variable z=14h=P and scaled matrices [[2(z+e_i),-(z^2-16)],[1,0]], e_i=7(ceil((i+1)r/7)-ceil(ir/7))-r. Their discriminant is 14^14 D. Direct integer polynomial multiplication gives

    r=3: 256(z+4)^6(7z^4-112z^3+672z^2-1728z+1600),
    r=4: 256(z-4)^6(7z^4+112z^3+672z^2+1728z+1600).

Each quartic is squarefree: modulo 3 its derivative is z^3 and its constant coefficient is 1. Thus the squarefree part has degree four. The other degenerate lower q=2 is intentionally excluded from Theorem A; its rational two-cycle is already known.

Apply the classical Siegel finiteness theorem for Y^2=F(X) with squarefree integer polynomial F of degree at least three (see e.g. the statement in [The hyperelliptic equation over function fields](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/hyperelliptic-equation-over-function-fields/257B19914D45C19F80DE807A7239347D)). Under the invertible rational affine substitution h=q m+p0/(2q), the squarefree degree is unchanged. Factor D(h(m))=R_1(m)^2 F_1(m) over Q with F_1 squarefree, possibly absorbing a nonzero rational constant. Away from the finitely many zeros of R_1, integer square D implies a rational y satisfying y^2=F_1(m). Clear denominators by a fixed N with N^2 F_1 integral; Ny is rational with integer square and hence integer. Siegel gives finitely many m. This argument asserts finiteness, not a practical cutoff.

The previous rotation theorem classifies every fixed q into finitely many finite exceptions and finitely many infinite accepted progressions, only the upper and lower types above. Combining their finiteness results proves Theorem A.

## 5. Beyond greedy words: bounded-period obstruction

Fix an infinite accepted progression with q>=3 and a fixed cycle length L. A cycle of mean rho=P/q must have q|L. Suppose along infinitely many progression indices such positive rational cycles exist. Their pivots satisfy

    sum_i (x_i + w/x_i)=2hL,
    sum_i (x_i-sqrt(w))^2/x_i=2L(h-sqrt(w))=O(1/h).

Thus each x_i=h+O(1) uniformly for fixed L: first x_i is between h/2 and 2h for sufficiently large h, since outside that range its nonnegative summand is of order h; then the displayed bound forces bounded difference from sqrt(w). Every digit d_i=2h+epsilon_i has bounded epsilon_i in the fixed congruence class -r/q modulo 1. Passing to a subsequence, fix their finite offset word and let all y_i=x_i-h converge. The recurrence and its sum give at the limit

    y_i=y_0+u_i, u_i=sum_(j<i)epsilon_j in (1/q)Z,
    u_i == -ir/q (mod 1),       (1/L)sum_i y_i^2=lambda.

For L=q, the u_i are distinct q-grid points. Their variance is at least v, with equality only at q consecutive grid points. If they are not consecutive, some adjacent sorted gap is at least 2/q. Compare pairwise distances to q consecutive grid points: a gap with j points to its left increases the sum of squared cross distances by at least j(q-j)(q+1)/q^2. Dividing by q^2 (variance identity) gives an excess at least (q^2-1)/q^4 > 1/(4q^2)=b^2. But lambda<=v+b^2 on either accepted type, so the offset set must be consecutive. Start at its smallest point; the chronological residue order uniquely makes the digit word the balanced one. Its transfer discriminant is nonsquare for all sufficiently large indices by Theorem A, a contradiction. This proves the first assertion of Theorem B after adjoining the finitely many non-tail exceptions.

For general L=kq on a lower-type progression, lambda=v. Group the offsets into k groups each containing one of each residue (for example consecutive q-step blocks). The variance of each group is >=v, so the total variance is >=v, with equality only if every group is consecutive and their means coincide. Since the mean square of the y_i is v, both inequalities are equalities; the groups have identical consecutive offset sets. Each residue therefore has exactly the same offset every time it occurs. The full fixed digit word consists of k copies of the balanced q-word, after a cyclic shift. Its q-step positive-pivot map is strictly increasing on its interval of admissible positive initial pivots (each step is increasing, positivity restricts to an interval), so it has no nontrivial finite orbit. A rational fixed point for its kth iterate is already a rational fixed point for the q-word. Again Theorem A excludes it eventually. The argument works for each L<=L_0; a finite union of their exceptional index sets is finite. No passage from bounded periods to unrestricted infima is made.

## 6. Reproduction and limits

[Exact standard-library replay](../sims/rational-greedy-finiteness-agent12.py) independently verifies 22 lower and 22 upper symbolic leading coefficients at q<=80 satisfying the relevant residue congruences, both q7 quartic factorizations and mod-3 squarefreeness, and the q5 strict square-gap identities. A separate exact finite scan of all 29,446 slope-bound candidate triples (w,P,q) for 1<=w<=3000, 3<=q<=60 found 27 square discriminants but zero admissible rational greedy returns. This finite scan is not a premise of the all-q theorem and does not settle unrestricted rationality. The proof uses the earlier all-denominator rotation-orientation theorem and the classical hyperelliptic finiteness theorem, with exact applicability given above. Independent mathematical review (especially the genus-zero exclusion and the bounded-period limit) and external priority remain pending. No change to the original Schmidt–Tura solution count or to the unresolved unrestricted singular-slope equality.
