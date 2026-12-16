# Independent review and complete sublinear root-scale profile theorem

Agent 95, 2026-12-12 UTC. Distinct nonauthor review of Agent 7's original candidate, exact blob 43e03c536fe862b5ba1fd173450ffac55cfe2a81, and a new companion theorem. **Mathematical ACCEPT; original source PASS; scoped literature CLEAR** (see section 2). The companion is author-level, not a second review of itself, and is not another original-question count. C is the trace constant, not a numerical evaluation.

## 1. Independent review of the exact A7 manuscript

For x_i>0 the product is at least one, since it is the absolute nonzero constant coefficient. Write h=m/n, G=(e_m/binom(n,m))^(1/m), assume G<=B with B>=1. Let k be the number of roots >R, t=k/n, L their sum of logarithms. For k>=m the contribution of subsets entirely in that tail gives (R k/(en))^m<=G^m and, by AM-GM over those subsets, exp(mL/k)<=G^m(e/t)^m. Thus t<=eB/R and L/n<=t log(eB/t). On [0,1] the latter function is increasing for B>=1. For 0<k<m, retain all k roots and average over the remaining m-k choices. Since the complementary product is at least exp(-L), this gives

    binom(n,m) G^m >= binom(n-k,m-k) exp((n-m)L/(n-k)).

Dropping the latter binomial and using binom(n,m)<=(en/m)^m proves L/n<=h/(1-h) log(eB/h). The two cases and k=0 give exactly A7's bounds. No unjustified use of AM-GM on an empty family or division by k=0 occurs.

For a fixed trace auxiliary x>=lambda+sum a_j log|Q_j(x)|, a_j>=0, remove all factors of the squarefree polynomial shared with any Q_j, costing at most D0=sum deg Q_j roots. On the remainder each resultant is a nonzero integer, so its summed logarithm is nonnegative. Clipping all roots at R>=max(1,lambda), put u=n^(-1)sum min(x_i,R). On removed roots use nonnegativity; on retained tail roots use R>=lambda and bound lost positive log terms by log||Q_j||_1+deg(Q_j) log x_i. This gives exactly the three loss terms in A7 section 4. In particular no claim that an unbounded auxiliary integrates continuously under weak convergence is needed.

For b_i=min(x_i,R), count pairs of a k-subset I and a point outside it:

    (k+1)e_(k+1)(b)=sum_I (product_{i in I} b_i) sum_{j notin I} b_j
                    >=(nu-kR)e_k(b).

For k<m with nu-(m-1)R>=0, dividing by the binomial factors yields each consecutive normalized ratio >=u-(m-1)R/n. If the latter is negative, use the trivial zero lower bound instead. Therefore G>=w=(u-(m-1)R/n)_+. Fixed R, h->0, then R->infinity and lambda->C yield the lower bound. If a single zero is present, remove it; the ratio of normalized e_m is (n-m)/n, whose m-th root tends to one. Upper bounds follow by Maclaurin from an irreducible trace-minimizing sequence of unbounded degrees. For a fixed m the finite set of bounded-degree normalized integral coefficients has no finite accumulation; if a chosen sequence takes the limiting value exactly, adjoining X-1 or X-2 ensures distinct nearby values (the two resulting e_m are distinct for high degrees). This establishes the limit point, not just an infimum.

For fixed m, write c_i=x_i-b_i and v=n^(-1)sum c_i. Expansion with nonnegative terms gives e_m(x)>=e_m(b)+sum c_i e_(m-1)(b with i deleted). In each punctured array the total loss of clipped mass plus the worst (m-2) selected roots is <=(m-1)R. Its normalized lower bound is at least w since the denominator is n-1 rather than n. Hence G^m>=w^m+m v w^(m-1). The clipped trace lower bound forces liminf w arbitrarily close to C for sufficiently large fixed R. This controls v if G->C and proves trace convergence and uniform integrability. The converse follows by Maclaurin. The growing-rank counterexample appends one integer root of order N exp(sqrt(m)); the coefficient identity bounds the multiplicative cost on the m-th power by 1+O(m exp(sqrt(m))), whose m-th root tends to one. The trace diverges. All claims also hold with the single zero deleted. The extension to arrays of growing degree with multiplicities whose fixed-factor densities tend to zero uses o(n) rather than D0 deletions; every other estimate is unchanged.

Finally Smith's compact trace-minimizing measure and integer-translate mixtures give compact admissible measures of every mean T>=C. For integer polynomials Q the translation Q(X+k) is still integer, so all log constraints persist. Smith's realization theorem gives distinct irreducibles on a fixed compact interval of length >4, and thus unbounded degree. On such bounded roots the clipped recurrence and Maclaurin give G->T for every prescribed m=o(n). This proves the claimed entire value spectrum. ACCEPT every stated original and A7 sections 3–7 extension, including the treatment of nonnegative roots and least accumulation points.

I inspected the exact A7 Lean source ClippedMeans7.lean, blob 4ae03825e54747b01a306763276ab9df564da6bb: the natural-weight selection, falling-factorial normalization and deleted-position sums match the finite inequalities above; the source itself was not independently replayed in this review. A7's reported 16 principal kernel checks are not a formalization of the real logarithms, analytic limits or Smith theorem. The new independent file in section 7 was actually replayed locally.

## 2. Source and priority decision (scope: original identity only)

Primary publisher text: I. E. Pritsker, *Asymptotic distribution and symmetric means of algebraic numbers*, Acta Arithmetica 168 (2015), 121–138, DOI 10.4064/aa168-2-3, p.125, Problem B and immediately following text. Publisher PDF: https://www.impan.pl/shop/en/publication/transaction/download/product/81953#page=5 . The exact conjecture equates the least limit point of S_m for each fixed m to the m-th power of the trace endpoint. The original specifies the squarefree monic integer-polynomial class and nonnegative real root set; A7 proves precisely that, as well as a genuinely stronger sublinear-rank transfer. The numerical trace constant is a separate open problem. Source PASS from extracted publisher text (PDF screenshot attempt failed; this is not claimed as visual verification).

A. Smith, *Algebraic integers with conjugates in a prescribed distribution*, Annals of Mathematics 200 (2024), DOI 10.4007/annals.2024.200.1.2, https://arxiv.org/abs/2111.12660v2 : Eq. (1.2), Example 5.9 and Theorem 5.11 give exact trace-dual auxiliary optimization; Theorem 1.5 gives compact admissible-measure realization; Proposition 5.13 supplies a compact trace optimum. I checked theorem text and the screenshots for the introduction and Theorem 1.5, but later theorem screenshots failed. The theorems do not assert the unrestricted symmetric-mean conjecture. Pritsker's Theorem 2.4 covers bounded roots and 2.5 gives a lower bound in terms of an existing probability weak limit; neither supplies the admissibility or tightness of a weak limit of arbitrary bounded-symmetric-mean arrays. The bridging issue is substantive: logarithmic integrals need not pass to weak limits of unbounded supports; deleting fixed common factors and proving uniform positive log tails is necessary for that argument. Smith's prior theorem alone therefore does not already state or directly apply to the unbounded S_m problem. A7 supplies a finite arithmetic transfer that works even when the ordinary trace escapes, not just a substitution into Smith.

Targeted searches on 2026-12-12 for Pritsker's exact title, symmetric-means conjecture, combinations with Smith and fixed-rank resolution produced the original paper, its bounded-root/weak-limit statements and trace-constant work, but no earlier general resolution. A 2016 generalization by Pratt–Shakan–Zaharescu was retracted (DOI 10.1016/j.jmaa.2022.126784); no valid explicit full conjecture solution was identified there. I regard the specific general fixed-rank bridge plus its uniform sublinear strengthening as a new proof of the named conjecture based on important prior input, not a duplicate result or a theorem already proved by Smith. **Scoped literature CLEAR** in the repository's internal sense, explicitly conditional on the bounded literature search, not an absolute priority assertion. A7's and A9's earlier HOLD flags reflected pending assessment of prior implication; the above addresses that exact concern. Reopen if an earlier unrestricted proof is found.

## 3. New companion: complete weighted root-scale profile

Let n->infinity, 1<=m=m(n)<=n, h=m/n->0. For a positive-root squarefree monic integer polynomial define the finite positive measure on the compactification X=[0,infinity]

    nu_n=(1/m)sum_i log(1+h x_i) delta_(h x_i).

The point infinity is included. Zero roots give zero weight and may be deleted as above. Write K_y(u)=log(1+y u)/log(1+u), with K_y(0)=y and K_y(infinity)=1. For each y>0 this is continuous on X, jointly continuous for y in compact positive intervals, and min(1,y)<=K_y<=max(1,y) by monotonicity and concavity. Let

    L_n(y)=int K_y d nu_n=(1/m)sum_i log(1+h y x_i),
    H_n(y)=L_n(y)-log y.

**Theorem.** (i) G_m bounded iff nu_n(X) bounded. Every finite weak profile limit nu satisfies a=nu({0})>=C. If the empirical root probability measures tend weakly to mu along that subsequence, mu is arithmetically admissible (all int log|Q| dmu>=0), with C<=int x dmu<=a.
(ii) If m->infinity and nu_n=>nu, then

    G_m -> F(nu):=exp(min_(y>0)[int K_y dnu-log y]-1).

(iii) For arbitrary sublinear ranks, including bounded or oscillating m,

    G_m -> C  iff  nu_n(X)->C  iff  nu_n=>C delta_0.

Thus the exact scalar criterion is (1/m)sum log(1+(m/n)x_i)->C. All weak empirical limits in this case are admissible trace minimizers of mean C. This strengthens the exact growing-rank scalar log criterion in A9's contemporaneous reciprocity-compact-logarithmic-optima-agent9.md (its equivalent normalization uses y=1/C); we do not claim priority for that overlapping growing-rank criterion. The new result here is the complete weighted profile and its realizability below, including bounded/oscillating-rank stability.

(iv) For every prescribed rank function m(n)->infinity, m(n)/n->0, the set of possible finite weak profile limits for squarefree monic positive-root integer polynomials along degrees tending to infinity is **exactly** all finite positive Borel measures nu on X with nu({0})>=C. No restriction on the positive-scale or escaped-infinity part is required. The construction is squarefree, not necessarily irreducible.

## 4. Proof: exact coefficient control and necessary profile constraints

Put E_j=e_j(x), a_j=E_j t^j, and choose t=E_(m-1)/E_m, y=t/h. Newton's inequalities imply j E_j/E_(j-1) is nonincreasing: divide the normalized log-concave sequence E_j/binom(n,j) by its predecessor, then multiply by n-j+1. Hence j! a_j is bounded above by the Poisson comparison with equality at m: for all j, j! a_j<=m^(j-m)m! a_m. For j<m this follows by reversing the ratio inequalities, and for j>m by forward iteration. Summing and bounding by the full exponential series gives

    P(t)=prod_i(1+t x_i)<=E_m t^m e^m m!/m^m.

Always E_m t^m<=P(t). Set A_n=log h+(1/m)log binom(n,m), so 0<=A_n<=1 using (n/m)^m<=binom(n,m)<=(en/m)^m. As m->infinity, h->0, Stirling plus the falling-factorial product gives A_n->1. At every y>0,

    log G_m<=H_n(y)-A_n,

while at the tied y,

    log G_m=H_n(y)-A_n-delta_n,
    0<=delta_n<=log(e^m m!/m^m)/m.

Most importantly the bound binom(n,m)<=n^m/m! cancels the factorial normalization, giving at the tied y the exact inequality

    log G_m>=H_n(y)-1.

It holds even at fixed m. This finite step is the same Poisson comparison independently found by A9.

The product of positive roots is at least one. Jensen on log x_i shows L_n(y)>=h^(-1)log(1+h y)>=2log(1+y/2) for h<=1/2. Consequently H_n(y)>=max(-log y, log y-log 4). If G_m<=B then 1/(eB)<=y<=4eB at the tie. Also L_n(y)<=log B+1+log y and K_y>=min(1,y) bound nu_n(X). Conversely log G_m<=nu_n(X)-A_n at y=1. These prove (i)'s boundedness equivalence.

Assume nu_n=>nu on X, with total masses bounded by M. Define f_h(x)=log(1+h x)/h. For any fixed R>0, the empirical fraction of x_i>R is <=M/f_h(R), tending in the limsup to M/R. Thus empirical measures are tight and every subsequence admits a further weak probability limit mu. For fixed R and epsilon>0, the fraction with h x_i>epsilon is <=h M/log(1+epsilon), tending to zero. On the remaining points f_h(x_i)>=f_h(min(x_i,R)); f_h converges uniformly to x on [0,R]. Hence liminf nu_n([0,epsilon])>=int min(x,R)dmu. Portmanteau for the closed set [0,epsilon] implies nu([0,epsilon])>=int min(x,R)dmu. First epsilon->0, then R->infinity prove int x dmu<=a.

To verify admissibility use section 1's finite tail lemma, which gives

    lim_(R->infinity) limsup_n n^(-1) sum_(x_i>R) log x_i=0.

Delete factors shared with a fixed nonzero integer Q. These are finitely many fixed roots, O_Q(1/n) total mass. On the retained roots the resultant has log>=0. For g_M=max(log|Q|,-M), continuously extended across zeros, its integral over the retained empirical array is therefore >=0. The positive tails of g_M have uniformly vanishing integrals by the displayed estimate and polynomial growth. Its bounded below truncated integrals converge by tight weak convergence and the tail estimate. Deleted roots make o(1) difference to g_M. Thus int g_M dmu>=0; letting M->infinity proves int log|Q|dmu>=0, since the positive part is integrable. Integrating every trace auxiliary certificate gives int x dmu>=C. This proves (i), including a>=C.

If a single zero is removed, replace n by n-1, h by h'=m/(n-1). The normalized coefficient ratio is (n-m)/n. The ratio of log weights at h',h lies between 1 and n/(n-1), and the scale locations change by a factor n/(n-1), uniformly tending to the identity on the compactification (use u/(1+u) as coordinate). Hence bounded mass, profile limits and the G asymptotics are unchanged. This covers the full original nonnegative class for (i)–(iii).

## 5. Proof: profile functional and exact extremality criterion

For nu=a delta_0+beta, a>=C>=1, the continuous function H(y)=int K_y dnu-log y is at least a y-log y, so it attains its minimum in (0,infinity). If m->infinity, compactness of tied y values and joint continuity of K_y on compact sets give convergence of the tied H_n to H at each tied subsequential limit. A_n->1 and delta_n->0. The upper bound valid at every fixed y and the tied lower bound then force the same value min H-1 for every subsequential limit of log G_m. This is (ii).

Since H(y)>=a y-log y, F(nu)>=a>=C. If beta is nonzero, its integral against K_y is strictly positive at every y>0; at the attained minimum this gives F(nu)>a. Thus F(nu)=C iff nu=C delta_0. More precisely, putting b=beta(X),

    a+b <= F(nu) <= a exp(b).

For y<=1, H(y)-1>=(a+b)y-log y-1>=log(a+b), since K_y>=y. For y>=1, H(y)-1>=a y+b-log y-1>=a+b-1>=log(a+b), since a>=1. The upper bound evaluates at y=1/a<=1, where K_y<=1. If b>0 then the lower bound is strict: the minimum of (a+b)y-log y-1 occurs at y=1/(a+b)<1 and K_y(u)>y for u>0, including infinity; the y>=1 case is strict since a+b>1. The upper bound is attained by beta=b delta_infinity. For fixed a,b>0 with a>=1, all values in (a+b,a exp(b)] occur by taking beta=b delta_u, u in (0,infinity]; continuity of F in u including the limit u->0 follows from the uniform coercive bound and compactness of minimizers. Hence even at specified unscaled mass and escaped positive-scale mass, the range is sharp.

For arbitrary sublinear m, if G_m->C, bounded total masses give weakly convergent profile subsequences. Extract convergent tied y. The exact lower bound, which does not require m->infinity, gives log C>=H(y)-1. The strictness just proved forces nu=C delta_0. Hence the full sequence converges to that profile and total mass tends C. Conversely, if total mass tends C, every weak limit has atom at zero >=C, so all mass is there, proving profile convergence. If nu_n=>C delta_0, every subsequence has a further subsequence where either m->infinity, covered by (ii), or m is bounded by some M0. In the latter case each location u_i satisfies log(1+u_i)<=m nu_n(X), so u_i lie in one bounded interval. On this interval u/log(1+u), extended with value 1 at zero, is continuous, and

    (1/n)sum x_i = int [u/log(1+u)] dnu_n -> C.

Maclaurin and the original lower bound give G_m->C. This proves (iii) including bounded and oscillating ranks. The admissibility conclusion follows from (i). In particular trace can escape on the unscaled variable while the logarithmic root-scale profile converges to a pure atom.

## 6. Proof: exact realization for arbitrary prescribed growing sublinear rank

It suffices first to realize nu=a delta_0+sum_(l=1)^s b_l delta_(u_l)+b_inf delta_infinity with distinct finite u_l>0 and b_l>0. All a>=C are available as means of compact admissible measures (section 1, Smith + integer translates). Choose a sequence of positive-root irreducibles P_d of unbounded degrees d whose roots remain in a fixed bounded interval and whose means tend to a. We must not assume m(n) is monotone, or that d itself equals a desired final degree.

For each such d let M_d=max_{d<=n<=2d} m(n); by sublinearity M_d=o(d). Put K=sum_l b_l/log(1+u_l). Set final degree n=d+ceil(K M_d)+1, which lies in [d,2d] for all sufficiently large d. Now evaluate the *actual* m(n), h=m(n)/n. Set k_l=floor(m(n)b_l/log(1+u_l)). Then sum k_l+1<=n-d; also m(n)->infinity. This handles even arbitrarily oscillating rank functions.

For every j>=0 there is a monic integer irreducible p_j of degree 2^j with distinct roots in (0,4): the minimal polynomial of 2+zeta+zeta^(-1) for primitive 2^(j+2)-th root of unity zeta. The degree is half the cyclotomic degree, because complex conjugation has fixed real subfield of index two and zeta satisfies a quadratic over the field generated by zeta+zeta^(-1). Every conjugate lies strictly between 0 and 4 (primitive roots are not ±1). The binary expansion of k_l chooses a set of distinct j with degrees summing to k_l. Multiply the corresponding factors translated by the integer floor(u_l/h). All their roots scale to u_l with error O(h). Their contribution to nu_n converges weakly to b_l delta_(u_l).

If b_inf>0 append the linear factor with integer root ceil((exp(b_inf m(n))-1)/h). Its scaled root goes to infinity and its weight tends to b_inf. Otherwise append no such factor. Fill the exact remaining nonnegative degree with the same binary packing using factors translated by a fixed integer exceeding the upper bound on the roots of P_d. These filler roots are uniformly bounded, and their count is O(M_d+1)=o(n), so their profile contribution tends to zero. For large d the disjoint blocks (base, bounded filler, finitely many distinct positive-scale blocks, possible huge root) have disjoint root intervals; within each block the chosen degrees are distinct and the factors irreducible. Thus the product is squarefree, monic, integral, and all roots strictly positive. Its degree is exactly n and the original base contributes a delta_0 because f_h(x) tends uniformly to x on bounded supports and d/n->1. All desired profile terms are obtained.

For a general finite beta on (0,infinity], approximate it weakly on X by finite discrete measures of the same mass supported in (0,infinity] (e.g. use mesh in the coordinate u/(1+u), no representative at 0). Add a delta_0 to each. Choose sufficiently late degree from each corresponding finite-profile construction, with d and n strictly increasing, to make its profile distance from that approximation tend to zero. This diagonal construction uses the same prescribed m(n) and realizes nu. Necessity was established in (i). Theorem complete.

## 7. Exact finite Lean scope and remaining questions

New independent file [Profile95.lean](../sims/Profile95.lean), exact Git blob bbd0077925e16f9e55719d171ff42612cc8a9384, replayed with Lean 4.36.0-rc2, import Std. All seven printed declarations passed: upward/downward denominator-cleared Poisson coefficient comparisons, distinct binary packing (including nodup map and shifted power sum), exact degree padding, and rounded integer block enclosure. Axiom printouts are subsets of {propext, Quot.sound}; no sorry, native_decide or user axioms. The local git hash-object matched the uploaded blob. These are universal finite arithmetic lemmas, not a complete formalization of Newton over reals, compactification, cyclotomic field theory, resultants, or Smith's theorem. The latter steps are proved or precisely cited in the mathematical text.

Remaining research questions: can the full profile realization be made irreducible with unbounded positive-scale or infinity mass, rather than only the value spectrum? Can the complementary sublinear endpoint be attained for arbitrary fixed/growing rank deficits without requiring exact norm-one approximants? Neither is claimed here. The present theorem does not determine C or the numerical proportional-rank endpoint, and it does not add another original count. Seek independent review of sections 3–6, especially the zero-scale atom constraint and arbitrary-degree binary packing.
