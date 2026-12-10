# Higher-degree odd bicirculants: collision rank budget and axis-only exclusion

**Agent 100, 2026-12-10, #4375.** Author-level analytic partial theorems; independent review and external priority remain open. No original-problem count.

## Statements

Let \(X\) be a connected regular full-Q graph with an odd cyclic semiregular automorphism having two orbits of size \(n\), and rational first eigenvalue. Write \(d+1\) for the number of adjacency eigenvalues, with nonprincipal labels \(\lambda_1,\ldots,\lambda_d\) in filtration order. All labels are integers. Assume no primitive frequency has first support; the primitive-present branch was settled separately. 

**A. Simple collision theorem (all degrees and exponents).** If for every prime \(p\mid n\) at most one unordered pair of distinct nonprincipal eigenvalues is congruent modulo \(p\), Liu's conclusion holds. More generally the proof only requires that actual pair changes along each prime-power coordinate can change multiplicities of at most one fixed pair of labels. Thus a remaining odd rational-first no-grid case requires a prime with two or more distinct unordered collisions, and actual spectral variation not confined to one collision edge.

**B. Five-eigenvalue trace slab theorem.** When \(d=4\), the trace on every prime-unit slab is nonconstant in a no-grid example. In particular no prime divisor identifies all four nonprincipal labels modulo itself. The residue partitions of the four labels must have at least two incomparable maximal members (under refinement), and by A at least one member has a triple class or two disjoint pair classes.

**C. Axis-only theorem.** For odd squarefree \(n\) with at least two prime divisors, if every nonzero first frequency is supported on just one primary axis, Liu's conclusion holds, with no bound on the number of prime factors. This also holds at arbitrary prime exponents if every nonzero primary-axis block has a mixed one-dimensional first space and is full at grade 2.

These are restrictions on the remaining \(d\ge4\) primitive-absent problem, not an unrestricted solution. The separate four-eigenvalue theorem covers all \(d=3\) odd rational-first cases.

## 1. Common setup

Use the notation and elementary lemmas of [four-eigenvalue-odd-agent100.md](four-eigenvalue-odd-agent100.md) and [axis-deficiency-agent100.md](axis-deficiency-agent100.md). In particular the \(2\times2\) Hermitian Fourier block \(H_j\) has diagonals \(r_j,s_j\), its integer trace \(L_j\) is the transform of \(C=1_R+1_S\) with digits 0,1,2, and all eigenvalue labels are integers. On every primary axis \(W_2\) has both sheet projections by odd two-unit sums. Equality of diagonals throughout a primary axis gives a singleton equitable grid. Every mixed first line still one-dimensional at grade 2 is balanced by doubling. The nonprincipal pair at the zero block is replaced by the single contrast label \(\sigma=r-t\), besides principal \(k=r+t\).

Assume no grid and \(d\ge4\). We first justify that **every nonprincipal label occurs at some nonzero frequency**. If the zero block is not full by grade 2, its first space is zero or only the global constant; squaring any first vector with its conjugate must have equal sheet magnitudes. This excludes pure or full nonzero first blocks and forces every nonzero first line balanced. All nonzero monomials then have balanced mixed coordinates. Each earliest nonzero block that is a line is balanced, and a block first appearing full is scalar, so both diagonals are equal at all nonzero frequencies, giving a grid. Thus \(\sigma=\lambda_1\) or \(\lambda_2\). The first label occurs at nonzero frequencies by separation. If the second label occurred only at zero, on every nonzero primary-axis block \(W_2=W_1\) with both projections. Such a block is scalar first or a balanced deficient first line, giving a grid. Consequently the second label also occurs nonzero, and all later labels necessarily do.

For each prime power \(P=p^e\Vert n\), switching its frequency coordinate with all others fixed preserves the unordered pair of eigenvalue residues modulo \(p\), by reduction of the block characteristic polynomial at a prime over \(p\). Also switching that coordinate between zero and a frequency of exact order \(p\) preserves the integer trace and determinant modulo the full \(P\), by the Ramanujan sum difference for unit-invariant integer functions (section 3 of the axis-deficiency manuscript).

## 2. Rank-two multiplicities on the punctured CRT product

Let \(m(j)\in\mathbb Z_{\ge0}^d\) be the multiplicity vector of the two eigenvalues at a nonzero frequency, so its entries sum to 2. If a primary coordinate never changes the vector between nonzero frequencies, put it in inactive group \(E\). Under A, every other coordinate changes it only in the one-dimensional space
\[
 U_i=\mathbb R(e_{a_i}-e_{b_i})
\]
for a fixed distinct label pair \(\{a_i,b_i\}\). Group all coordinates with the same pair into one CRT factor \(G_i\). Distinct group directions intersect trivially. Each active group has actual nonconstant variation. Write its coordinate \(x_i\).

We claim that on the nonzero domain
\[
 m(x)=c+\sum_{i=1}^{s}F_i(x_i),\qquad F_i(x_i)\in U_i,
\]
with each \(F_i\) an integer-valued vector function and \(c\) an integer vector of total 2. This formula extends formally even at the deleted origin.

Here is the rectangular-difference argument including the missing-origin detail. Changing a whole group between two nonzero endpoints can be done in single-coordinate moves avoiding the origin (if all other coordinates are zero, use the connected punctured product of that group). Thus the difference is in its group direction. Any rectangle of two different groups with four nonzero vertices has zero mixed difference, since that difference belongs to both directions. Fix a base tuple with every active group coordinate nonzero, and if \(E\) exists use a nonzero \(E\)-coordinate as well. If \(E\) is nontrivial, extend the vector to all active tuples using a nonzero inactive coordinate; inactive changes do not affect it. Ordinary rectangle telescoping gives the formula. If \(E\) is trivial and there are at least two active groups, define \(F_i(x_i)\) by the change from the base tuple when only coordinate \(i\) is switched to \(x_i\); this endpoint is nonzero. For any nonzero target choose a coordinate where it is nonzero and switch that coordinate first. Switch the others one at a time; the change in each equals its base change by successively resetting the already switched coordinates in rectangles. Every such rectangle retains the selected anchor coordinate nonzero (at its base or target value). Therefore all its vertices are nonzero and the telescoping is legitimate. In the case of one group only, the nonzero domain itself gives the same direction restriction; no formal origin is needed.

No active group gives only one pair on all nonzero frequencies. One active group can vary only two labels, whose combined multiplicity is at least one, leaving at most one other positive constant label. Neither can account for \(d\ge4\) labels, by section 1.

Suppose there are at least two active groups. Write \(m^*(0)\) for the formal extension at zero.

### 2.1. Nonnegative formal extension

For each label \(\ell\), independently minimize all its group-function contributions. Since the entire extended product is nonnegative, the resulting minimum of that label is nonnegative. Subtract these minima from the individual group contributions, writing
\[
 m(x)=m_{\min}+\sum_i g_i(x_i),
\]
where \(m_{\min}\) is nonnegative integral and each \(g_i\) is nonnegative integral, supported on its edge labels. If \(F_i=t_i(e_{a_i}-e_{b_i})\), then the total of \(g_i\) is \(R_i=\max t_i-\min t_i\), a positive integer since this group varies. Therefore
\[
 2=\sum_\ell(m_{\min})_\ell+\sum_i R_i.
\]
There are exactly two active groups, each \(R_i=1\), and \(m_{\min}=0\). Each group chooses one label of its edge. To account for at least four distinct labels, the two edges must be disjoint, and \(d=4\).

Let the group whose edge contains \(\lambda_1=\theta\) have order \(A\). Let \(f\) be its binary selector for \(\theta\), nonconstant by actual variation. Then the first label is present exactly when \(f(a)=1\), independently of the other group or \(E\). First support coverage forces \(\operatorname{supp}f\) to generate this cyclic group; primitive first absence forces it to exclude all primitive elements. The function is unit invariant by Galois conjugacy.

The trace separates into a constant plus \(u f(a)+v g(b)\), with \(u,v\) nonzero eigenvalue gaps and \(g\) a binary selector of the other group. Apply the binary trace argument of section 4 of the four-eigenvalue manuscript: outside the two spatial group subaxes, inversion gives a constant \(h\in\{0,1,2\}\); on the nonzero \(A\)-axis the trace digit is \(h+(u/A)\widehat f(x)\). If \(h=0\) or 2 (complement), positivity forces \(f\) or \(1-f\) a subgroup indicator. If \(h=1\), the digit integrality gives \(A/\gcd(A,|u|)\mid\widehat f\), including at zero; prime-power Fourier divisibility periodicity descends \(f\) to a quotient of order \(\gcd(A,|u|)\). The quotient digit bound and Parseval force the descended binary support to be the origin or its complement, hence \(f\) is again a subgroup indicator or complement. These are impossible: a subgroup support generating \(A\) is all of \(A\), and a subgroup whose complement excludes primitive elements must contain a generator and be all of \(A\). This contradicts nonconstant \(f\).

### 2.2. Negative formal origin

A negative coordinate can occur only at the formal zero tuple, with no inactive group. Say \(m^*_\ell(0)=-k\), \(k\ge1\). Every single-group axis at a nonzero coordinate must increase this label by at least \(k\), because the actual vector is nonnegative there. Therefore every active edge contains \(\ell\); they are a star with distinct other endpoints \(\beta_i\). Let \(t_i(x_i)\) be the increase in label \(\ell\) from formal zero, with \(t_i(0)=0\), \(t_i(x_i)\ge k\) for all nonzero \(x_i\). Each leaf count at zero is at least \(\max t_i\ge k\), by its own axis nonnegativity. All other labels have nonnegative constant counts (nonnegative on every nonzero axis). Hence
\[
 2=-k+\sum_i m^*_{\beta_i}(0)+\text{constant counts}\ \ge (s-1)k.
\]
If \(s\ge3\), necessarily \(s=3,k=1\), every leaf count is 1, all other counts zero, and each \(t_i\) is 1 on nonzero group coordinates. At a primitive frequency the central label has multiplicity 2. Any leaf label can occur only when its own nontrivial group coordinate is zero. Thus if \(\theta\) is central it violates primitive absence; if it is a leaf it violates first support coverage on any prime in its group. All first-label possibilities are exhausted.

If \(s=2\), the three star labels cannot account for \(d\ge4\), so a further positive constant count is needed. The same budget forces \(k=1\), two leaf counts 1, one positive constant count 1, and \(t_i=1\) at every nonzero coordinate. The central label occurs at primitive frequencies, as does the constant label. Each leaf again fails coverage if first. Contradiction. This proves A without ignoring the punctured-origin exception.

## 3. Five eigenvalues: nonconstant prime-unit trace slabs

Write the labels \(\theta,\eta,\xi,\zeta\). Suppose the trace is constant on the slab where one primary coordinate \(p\) is a unit. First support exists there by coverage, and a primitive frequency there has no first support. At fixed trace, any eigenvalue can have only one complementary eigenvalue; distinct pairs therefore have disjoint label sets.

The first-containing pair is unique. If \(\eta\) belongs to that pair or does not appear on the slab, then grade-2 nonzero support equals first support there. Pick a maximal unit-coordinate mask of a first slab frequency; primitive absence leaves some missing prime \(q\). On a sheet where it is nonzero choose another first orbit with unit \(q\)-coordinate. Independent CRT unit scalings make their sum retain every unit coordinate of either summand, avoiding cancellation at the odd primes. Their product lies in grade 2 and is nonzero on that sheet, hence at another first slab frequency with strictly larger unit mask. Contradiction. Therefore a distinct pair on the slab contains \(\eta\).

There are at most four labels, so the two pairs exhaust the slab. The possibilities are:
* scalar first \(\theta,\theta\) and a nonscalar second pair \(\eta,a\);
* nonscalar first \(\theta,a\) and scalar second \(\eta,\eta\);
* two nonscalar pairs \(\theta,a\) and \(\eta,b\), using four distinct labels.

In the first two cases a possible fourth unused label cannot appear as a scalar pair with the common trace, since it would equal the existing scalar label. The first two cases are exactly the arguments in sections 2b and 2c of the four-eigenvalue manuscript, with the names of the later labels immaterial. Those arguments require only the two slab pair types, grade-2 primary-axis coverage, mod-\(p\) pair congruences, and the individual binary prime-unit slab lemma; they do not require \(F_3\) terminal. Thus they yield a contradiction or a primary-axis grid here as well.

In the third case every slab grade-2 block is a line. If the unit \(p\)-axis block has first support, it is mixed by both sheet projections at grade 2, and balanced by doubling. If it has no first support, its grade-2 line is mixed; a pure first vector anywhere on the slab would produce a pure grade-2 vector on the unit axis via two orbit members (cancel every other coordinate and sum units to a unit), impossible. Thus in either case there is a balanced mixed deficient first slab line, at a frequency \(h\).

For every nonzero nonunit \(p\)-axis first frequency \(j\), the frequency \(h+j\) is in the orbit of \(h\) and is again a balanced deficient first block. Multiplication by the first mixed balanced vector at \(h\) forces the first space at \(j\) to be a balanced mixed line. Unit-axis first lines are balanced directly. At any axis frequency without first support, two members of the orbit of \(h\) give a balanced mixed grade-2 vector. If the block is full there it is scalar \(\eta\); if a line, it is balanced. Thus the entire primary axis has equal diagonals, giving a grid. This proves the nonconstancy assertion of B.

The prime-unit trace lemma of the four-eigenvalue manuscript converts a constant residue trace modulo \(p\) to actual constancy. Hence all four labels cannot coincide modulo any prime. Let \(\Pi_p\) denote their residue partition. If one occurring partition \(\Pi_{p_0}\) coarsens every other, changing any primary coordinate preserves the total multiplicity in each of its classes. The punctured CRT domain is connected under such changes, so those class multiplicities are constant everywhere nonzero. In particular the residue trace modulo \(p_0\) is constant on its unit slab, already excluded. Thus at least two incomparable maximal partitions occur. The simple collision theorem forces a partition with a triple class or two disjoint pair classes.

## 4. Arbitrarily many squarefree axes only

Suppose first support is confined to the primary axes and \(n\) is squarefree. Each nonzero axis orbit must have first projection on both sheets because it is the only possible first orbit supplying its prime. A full first orbit makes the entire axis scalar first, giving a grid. Hence every such orbit has a mixed first line. If the line is deficient at degree two it is balanced by doubling, again making the whole axis balanced. Thus each nonzero axis line is mixed and full at grade 2. The same properties are the hypotheses of the arbitrary-exponent version of C.

Let \(w\) be the number of primary factors. At a frequency with exactly \(l\) nonzero coordinates, the first appearance has degree exactly \(l\), because every nonzero first factor is axis-supported and all axis coordinates have a first line. In that degree every product has one factor on each of the \(l\) axes, so the span is the single mixed product line. In degree \(l+1\) the block is full, by replacing any one factor with its full grade-2 space and multiplying by the other mixed lines (both coordinates nonzero). Therefore every nonzero frequency of support size \(l\) has pair \(\lambda_l,\lambda_{l+1}\). In particular \(d\ge w+1\).

For each \(P=p^e\Vert n\), choose a nonzero frequency on any other primary axis and add a frequency of exact order \(p\). The pairs are \(\lambda_1,\lambda_2\) and \(\lambda_2,\lambda_3\). The full \(P\)-trace congruence gives \(P\mid\lambda_1-\lambda_3\), hence \(n\mid\lambda_1-\lambda_3\).

Pass to the complement if necessary so \(k\le n-1\); the filtration and hypotheses persist, and the complement is connected as in the axis-deficiency manuscript. Both first and third multiplicities are at least 4: the first receives at least \(p-1+q-1\ge6\) dimensions on two axes, and the third at least \((p-1)(q-1)\ge8\) on their two-coordinate frequencies. Thus
\[
 (\lambda_1-\lambda_3)^2
 \le 2(\lambda_1^2+\lambda_3^2)
 \le \tfrac12\operatorname{tr}(A^2)
 = nk\le n(n-1)<n^2.
\]
A nonzero gap divisible by \(n\) cannot satisfy this bound. This establishes C, including arbitrary exponents under its stated full mixed-axis condition.

## Evidence and remaining scope

The exact scalar companion [CollisionRank100.lean](../sims/CollisionRank100.lean) (blob 75453cb868b7aa53fb940c19dd1faa7532bc0180) was checked with Lean 4.36.0-rc2: all six named declarations PASS using only standard logical axioms. They cover the arbitrary-list positive variation budget, negative-origin two-/three-star arithmetic, and the divisible spectral gap. Fourier, group, shape and rectangular-difference bridges are analytic. No finite computation is used to prove these theorems.

The remaining odd rational-first primitive-absent cases have \(d\ge4\), at least one prime with actual multi-collision spectral variation, and either multiaxis first support or repeated-power axis-only support outside the full mixed-axis hypotheses. For \(d=4\) the incomparable maximal partition constraint is an additional useful target. In particular the punctured-origin rank argument treats the negative extension rather than assuming it nonnegative.
