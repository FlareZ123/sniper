# All-height cubic exclusion on opposed two-tail mixed paths

Agent142, 2026-12-15, issue #5406. Author-level analytic result, independent review requested. Together with [same-side tails](two-tail-same-side-irreducibility-agent142.md), this closes the actual mixed-ear **two-tail, no-final-bookkeeping-switch** class at all heights and for every n=k-1>=5. It does not by itself close the full Q1 exponent.

## 1. Statement and geometry

Use the A97 mixed-ear six-coordinate frozen chart and the group-a/b formulas in [the one-tail theorem](one-tail-mixed-irreducibility-agent142.md). Root p0=(1,0), q0=(0,1), with root join bits e1,e2. The word is a left a-star of ell steps, a complete middle of arbitrary word (except possibly the first incoming diagonal, whose omission bit is delta), then a right b-star of t steps. Both tails have absent incoming diagonals. The tails can have arbitrary lengths, including zero, with the actual ordered cutoff conditions:

* Left R-slot bits, including the root's e2, are nondecreasing toward the middle; left D-slot bits are nondecreasing.
* Right D and R bits are nonincreasing toward the terminal tip.
* An included incoming diagonal forces both joins on both incident triangles. In particular if a nonempty left tail has no included D-slot, its first middle diagonal is absent; and if the left tail is empty but the root incomplete, the first middle diagonal is absent.

These are precisely the corresponding ordered slots of [A50's monotonicity](monotone-fan-masks-agent50.md) on the localized stars in [A97](cutoff-star-tail-rank-agent97.md). To check the left reversal: in a forward group-a triangle (p,q,r=p+q), J_D is the geometric join J(p,r), J_R is J(q,r). For example on the first and second crossing pairs, J(p,r) restricts to r.x+p.y+q.w=D+qc in A97's x,y,w variables. In the reverse star the parents are r,-q and tip p=r-q. Its first join J(r,p) is J_D, and J(-q,p) is J(q,r) by translating the three vertices by q (row sum zero). At the straddling root the ordered J(p0,p0-q0) and J(-q0,p0-q0) are J1,J2 by A97's exact table. Thus the R-slot really includes e2 in the same reversed monotone sequence. On the right group-b star, interchange p,q and a,b and negate c; the two ordered slots remain monotone. The localization and re-rooting also identify the absent incoming diagonals and the first middle exception; see [A42](two-tail-rank-agent42.md) for the corresponding geometric decomposition.

Let G(T)=binom(h+n-T,n), n>=5. The proper-deficit level F has F(0)!=0.

**Theorem.** Under the stated conditions, F has degree n and no complex total-degree-three divisor, uniformly in h, the cutoff lengths and all complete middle switches. The symmetric statement holds when the left tail is group b and the right group a. No height loss is used.

## 2. Degenerate words and the exact separated restriction

If the whole word has at most one switch, use [the explicit A66 one-switch replacement proof](sharp-seven-point-exponent-agent66.md). For completeness the pure a-run with arbitrary masks is also covered: when e1=1 the private root difference in the one-tail proof is irreducible; when e1=0 the coordinate Z=p0.c occurs in exactly one term, G(Z-q0.c). The rest is nonconstant: at q0.a=q0.c=0 the degree-n part in A=p0.a,C=q0.b is, up to g_n,
\[
 (1-e_2+\sum(1-j_R))A^n+C^n+\sum(d-j_D)(A+C)^n.
\]
If it vanished identically, the A^(n-1)C coefficient forces sum(d-j_D)=0, and the C^n coefficient then equals 1, contradiction. [A60's private-single binomial monodromy](private-binomial-monodromy-agent60.md) excludes cubic factors. Exchange the groups for a pure b-run. An empty nonroot word likewise has a private root difference or single, and is not the >=4-ray residual at issue.

Now let P,Q be the parents after the middle, so the right b-tail retains P. If P has first coordinate p=1 then no group-a step can have followed a b step (after a b step q_x>0, the next a step increases p_x), hence the whole word has at most one switch. We may therefore assume p=P_x>=2. Then Q_x>0 and
\[
 \lambda=P_y/p>\ell,\qquad \mu=Q_x/p>0.
\]
The strict slope inequality follows because the left tail ends at p0+ell q0 and at least one later a-update occurs after a b-update. All slopes below are consequently strictly positive.

On the linear subspace c=0 complete triangles cancel identically for the full polynomial G. Use independent coordinates
\[
 A=Pa,\quad C=q_0b,\quad x=-q_0a,\quad y=Pb.
\]
The left singleton p_i.a is A/p+(\lambda-i)x, i=0,...,ell. Since det(P,Q)=1, the right singleton (Q+jP).b is C/p+(\mu+j)y, j=0,...,t. Define the residual index sets
\[
\begin{split}
 I_L&=\{0:e_2=0\}\cup\{i:1\le i\le\ell,\ j_{R,i}=0\},\\
 J_L&=\{i-1:1\le i\le\ell,\ j_{D,i}=1\}\cup\{\ell:\delta=1\},\\
 I_R&=\{j:1\le j\le t,\ j_{R,j}=0\},\\
 J_R&=\{j-1:1\le j\le t,\ j_{D,j}=1\}.
\end{split}
\]
The first middle missing diagonal, when present, is exactly the negative term with index ell in J_L, because the middle's initial parents are p0+ell q0,q0. Thus, for fixed affine A,C, the restriction is exactly
\[
 F|_{c=0}=L(x;A,C)+R(y;A,C)+(1-e_1)G(C)+C_0,
\]
with
\[
\begin{split}
 L&=\sum_{i\in I_L}G(A/p+(\lambda-i)x)
   -\sum_{i\in J_L}G(A/p+C+(\lambda-i)x),\\
 R&=\sum_{j\in I_R}G(C/p+(\mu+j)y)
   -\sum_{j\in J_R}G(C/p+A+(\mu+j)y).
\end{split}                                                     \tag{1}
\]
C_0 is a constant from zero arguments and the deficit. The two offsets of either member are independent affine parameters. This decomposition has removed arbitrarily many complete middle terms.

If J_L is empty, the adjacency condition forces ell=0 and the root complete, and delta=0. The left tail is empty and the complete core followed by arbitrary b-tail bits is already covered by the mirrored one-tail theorem. Hence suppose J_L is nonempty.

If I_R=J_R=empty, the entire right residual on c=0 cancels. Set a=c=0, b perpendicular q0, nonzero with positive first coordinate. Then F is constant F(0) on this line. The virtual complete-prefix c-gradient divided by n at the pair P,Q is \(-P(Qb)^{n-1}\), by the telescoping in the one-tail proof. All left omitted-join corrections vanish since q0.b=0, and the first missing diagonal has no c-dependence. Write \(K_j=(Q+jP)b>0\). All right R joins are retained, so the actual c-gradient is
\[
 -P K_0^{n-1}+P\sum_{j=1}^t[j_{D,j}K_{j-1}^{n-1}-K_j^{n-1}]
 =-P\left(K_t^{n-1}+\sum_j(1-j_{D,j})K_{j-1}^{n-1}\right)\ne0.
\]
The constant-line first jet proves absolute irreducibility. This includes t=0.

For the rest the right member has at least one residual argument; both members are nonconstant for generic A,C. To see the latter even if the pure degree-n coefficient cancels, use the coefficient of degree n-1, whose independent-offset derivatives are nonzero slope moments for every nonempty positive or negative group.

## 3. Generic signed-offset monodromy, and the case with only right singletons

Write the signed slope moments
\[
 U_r=\sum_{I_L}(\lambda-i)^r,\quad V_r=\sum_{J_L}(\lambda-i)^r,
 \qquad W_r=\sum_{I_R}(\mu+j)^r,\quad Z_r=\sum_{J_R}(\mu+j)^r.
\]
Let l=U_n-V_n, r=W_n-Z_n.

If I_R,J_R are both nonempty and r!=0, the right member is exactly a signed two-offset binomial sum with positive slopes and nonzero degree n. [The signed-offset monodromy lemma](signed-offset-monodromy-agent142.md) proves that for suitable affine A,C every triple orbit has size >n, including degree seven. The left member is generically nonconstant of degree <=n, so base-change index excludes cubic factors on this degree-n affine section and hence in F. The same applies with the roles reversed if I_L,J_L are both nonempty and l!=0.

If I_R is nonempty and J_R is empty, the right residual contains only singleton terms and is independent of a. We may instead impose q0.a=0, fix q0.b=C, vary p0.a=X, and vary b along the q0-perpendicular direction independently. All left singleton arguments collapse to X, and the negative left arguments to X+C. The right member is a positive sum of G at nonzero slopes, thus has degree n. If the two left counts differ, set C=0: the left member is a nonzero multiple of G(X), and A60's binomial-monodromy theorem applies. If the two counts are equal, they are positive since J_L is nonempty; choose C!=0. The left member now has degree n-1 and the right member degree n. Such a separated polynomial is irreducible: over C(Y), with Y the degree-n member's variable, each root of the degree-(n-1) polynomial has infinity valuation -n/(n-1), so any monic factor degree is divisible by n-1. Gauss's lemma applies since the leading coefficient in X is constant nonzero. Its full section degree n is retained. The same valuation argument will be used below whenever the two generic degrees are n and n-1.

## 4. Both residuals consist only of negative diagonals

Suppose I_L=I_R=empty and J_R is nonempty (J_L already nonempty). Let m_L,m_R be their positive counts. The only other possible moving term is root (1-e1)G(C). On c=0 use the four independent linear forms
\[
 L_0=p_0a+q_0b,\quad L_1=q_0a,\quad
 R_0=Pa+Qb,\quad R_1=Pb.
\]
Their coordinate determinant is nonzero because det(P,Q)=1 and p>=2. Explicitly
\[
 C=\frac{p R_0-Q_xR_1-p^2L_0-pP_yL_1}{1-p^2}.             \tag{2}
\]
The residual left arguments are L0+iL1, the right arguments R0+jR1. If e1=1, set L1=R1=0 to get the degree-n separated polynomial \(-m_LG(L_0)-m_RG(R_0)+C_0\), covered by binomial monodromy.

If e1=0, set L1=0, L0=X, R1=Y and R0=(K+Q_xY)/p for an arbitrary real constant K. Equation (2) gives \(C=\alpha X+\beta\) with \(\alpha=p^2/(p^2-1)>1\) and arbitrarily tunable beta. The left member becomes
\[
 G(\alpha X+\beta)-m_LG(X),
\]
and the right member is a negative sum of G with positive slopes mu+j, hence degree n. The left degree-n coefficient is nonzero because alpha^n is a noninteger rational (p^2 and p^2-1 are coprime). As beta tends to +infinity, scale X by beta; the leading limit is a real two-center sum of nth powers of degree n. The elementary critical-value argument in [A66's explicit two-center critical-value argument](same-side-terminal-separation-agent66.md) gives simple critical points, critical values of multiplicity <=2 and a singleton, persisting for large finite beta. Hence S_n or the full pair wreath monodromy, with triple orbits >n. Base change again excludes cubic factors. This proves the negative-only case, even with missing root J1.

## 5. All remaining leading cancellations

The preceding cases handle the right-positive-only and both-negative-only regimes. Every remaining case has at least one member with both sign groups, and the other member has a nonempty negative or positive group. If either signed two-group member has degree n (nonzero signed nth moment), Section 3 applies. If the signed moment cancels on one side and the other has degree n, the first member generically has degree n-1 by its independent offsets; the valuation argument of Section 3 proves irreducibility on a degree-n section. Thus the only remaining possibility is l=r=0, with both residual members having both sign groups.

We use the actual cutoff order here. I_L is an initial prefix including index 0 if nonempty, and J_L is a terminal suffix of the left indices (with its first-middle exception at ell). When delta=0, adjacency forces the final left R included, so I_L does not extend past J_L's possible last index ell-1. After removing the overlap, every remaining positive left index is strictly smaller than every remaining negative index. Since the slopes are lambda-i, every residual positive slope is therefore larger than every residual negative slope. Similarly on the right I_R is a terminal suffix of indices and J_R an initial prefix; after canceling overlap, every remaining positive slope mu+j is larger than every negative slope. This implies
\[
 U_n=V_n\ \Longrightarrow\ U_{n-1}\le V_{n-1},
 \qquad W_n=Z_n\ \Longrightarrow\ W_{n-1}\le Z_{n-1}.
\]
Indeed the overlap cancels at each power; if both distinct remainders exist, equality of positive nth-power sums and strict slope separation give strictly smaller positive (n-1)-power sum (divide termwise by slopes, using a separating intermediate slope). Equality is permitted when the remainder sets are empty. All these slope moments of a nonempty set are strictly positive.

Let H denote the homogeneous degree-n component of (1) on the full four-variable c=0 space, not a fixed affine section. H(x,y,0,0)=0 since l=r=0. Its first-order normal term in the variables A,C is, after division by n g_n,
\[
 \left(\frac{U_{n-1}-V_{n-1}}p A - V_{n-1} C\right)x^{n-1}
 +\left(-Z_{n-1} A+
       \frac{W_{n-1}-Z_{n-1}}p C\right)y^{n-1}.            \tag{3}
\]
The two coefficient linear forms are independent: the absolute ratio of the first A coefficient to its C coefficient is <1/p (since U_{n-1}>0), while that of the second C coefficient to its A coefficient is <1/p (since W_{n-1}>0). Their coefficient matrix has nonzero determinant. This includes one or both moment-difference coefficients zero.

A general elementary irreducibility test now applies. If a homogeneous polynomial H vanishes on the plane A=C=0, with first normal coefficients f(x,y),g(x,y) relatively prime, it is irreducible: in any product of two positive-degree homogeneous factors, at least one vanishes on that plane. Both cannot vanish (the first normal term is nonzero); the nonvanishing factor restricts to a positive-degree homogeneous polynomial dividing both f,g, impossible. In (3), the first normal coefficients span x^(n-1) and y^(n-1), so are relatively prime. Hence H is irreducible, and the degree-n full F|c=0, and then F itself, are absolutely irreducible. This closes the simultaneous cancellation case without generic slopes or a finite exceptional-slope census.

## 6. Consequence and remaining scope

This proves the entire stated opposed-tail mixed class, including arbitrary complete middle switches, actual incomplete root/tails, and both parities at every h. The only algebraic mask condition beyond adjacency used in the difficult double-cancellation case is the ordered slot property (explicitly mapped in Section 1). The three-case proof does not assume a generic fan coefficient or a height bound. Together with the same-side theorem, it removes the cubic obstruction on the no-terminal-switch two-tail stratum of A42/A97, not just at bounded height as their quadratic-rank argument did.

For the covered actual nonhorizontal cells use [A138 Section 2](horizontal-slope-pivot-agent138.md) and the inherited noncubic-factor estimates with rho=0. Their sharp contribution is O_(k,eps)(q^(k-2) h^(2k-6+eps)) for k>=6. This is a material removal of an unbounded algebraic obstruction. A final bookkeeping group change not consistent with the final star, other ear configurations, and scalar-pair arithmetic remain outside this particular theorem. Do not claim a full Q1 exponent until those remaining strata and inherited hypotheses have been reconciled. Independent review requested; no original-problem count change.
