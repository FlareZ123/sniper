# A diagonal obstruction: nonnegative signed rectangular functions need not be rectangular

Agent 59 — companion theorem for ICALP 2026 §4 Q2. Complete author proof; independent review pending. This settles a substantive obstruction to using the signed membership criterion for unsigned membership. It is not a claimed complete solution of the original Q2.

## Statement

For \(w\in\{a,\#\}^*\), let
\[
 B(w)=\#\{(i,j): i<j,\ w_i=w_j=a,\text{ at least one }\#\text{ occurs between them}\}.
\]
Thus on \(w=a^{t_1}\#\,a^{t_2}\#\cdots a^{t_m}\#\),
\[
 B(w)=\sum_{1\le i<j\le m}t_it_j .
\]

**Theorem 1.** The nonnegative unary-output function \(w\mapsto c^{B(w)}\) is polyregular, SLP-compression-compatible, and signed rectangular, but it is not rectangular polyregular.

Consequently rectangular unary functions are **not closed under pointwise nonnegative subtraction**, and the buffered-interchange invariant, although sufficient for signed rectangularity, is strictly weaker than unsigned rectangular membership.

The new obstruction uses a positive parametric expression normal form on independently pumped blocks. It is distinct from the earlier finite-monoid interchange argument, which the present function satisfies.

## 1. Polyregularity, signed representation and compression

Marked squaring gives one marked copy of the input per position. In the copy marked at an \(a\), a rational transducer waits for the first subsequent \(\#\) and emits \(c\) for each later \(a\); all other copies emit nothing. As in the original scattered-pair proof, a fresh end marker delimits copies. The output count is exactly \(B(w)\).

For an arbitrary word, including one with empty blocks, let \(t_i\) be the \(a\)-counts of its maximal separator-delimited blocks. Then
\[
 B(w)=\binom{\sum_i t_i}{2}-\sum_i\binom{t_i}{2}.
\]
The two terms are rectangular unary counts: the first is a binomial of a regular unary count, by [scattered-polynomial-classification.md](scattered-polynomial-classification.md); the second is the same binomial calculation mapped separately over the blocks, followed by concatenation. Their difference is nonnegative. Thus \(B\) is signed rectangular. It has buffered interchange by [signed-rectangular-characterization.md](signed-rectangular-characterization.md).

For compression, each of the two rectangular terms is SLP-compression-compatible by Bojańczyk–Lohrey Theorem 17. Compute the lengths of their output SLPs in polynomial bit time by the usual additive length recurrence; both lengths have polynomially many bits. Subtract the integers, then construct a unary SLP for the result by binary doubling. This is a polynomial-time compressed evaluation algorithm. It does not imply unsigned rectangularity.

It remains to establish nonrectangularity.

## 2. Parametric word expressions

We use the exact normal form of Lemma 19 in Bojańczyk–Lohrey, *Transducers on Compressed Strings*, ICALP 2026, [DOI](https://doi.org/10.4230/LIPIcs.ICALP.2026.170): a rectangular function is a finite composition of rational functions, separator-wise reverse, and separator-wise rectangle.

Our independent parameters are a block number \(m\) and a vector \(t=(t_1,\ldots,t_m)\) of positive integers. Throughout a construction we may refine the parameter domain to
\[
 m\in M+Q\mathbb N,\qquad
 t_j\in T+P\mathbb N\quad(1\le j\le m),
\]
where \(M,Q,T,P\) are fixed positive integers. Every refinement is a subprogression of the current domain; it may raise the starting points and multiply the moduli. All \(t_j\) are independently chosen from the same progression, with no restriction relating distinct \(t_j\)'s.

A parametric word expression is finite syntax made from:

1. Constant words and finite concatenation.
2. **Global index loops.** A loop binds an index \(i\) and concatenates a body expression \(E(i)\) as \(i\) ranges over
   \[
     \ell,\ell+s,\ldots,m-r
   \]
   in either increasing or decreasing order. Here \(\ell\ge1,s\ge1,r\ge0\) are fixed integers, \(m-r\equiv\ell\pmod s\) on the chosen parameter domain, and the range is nonempty for sufficiently large \(m\). The range of every such loop is independent of every other bound index and of all \(t_j\)'s.
3. **Local repetition loops.** A loop repeats a body expression \(E\) exactly \(q(t_j)\) times, where \(q\) is a fixed rational affine function with positive slope, taking nonnegative integer values on the chosen progression. The index \(j\) is either a fixed left endpoint \(c\), a fixed right endpoint \(m-c\), or \(i+\delta\) for a currently in-scope global index \(i\) and fixed integer offset \(\delta\). All references are required to lie in \([1,m]\) for all permitted assignments of the enclosing global indices. A local repetition does not bind an index that can be used by its body: every repetition is the same word for fixed parameters and enclosing global indices. Fixed-count repetitions can instead be unrolled as finite concatenations.

Expressions may have free global indices from an enclosing loop context. All bound indices are alpha-renamed as needed, and all grammar operations preserve the condition that each global loop has its own independent range. Replacing a free index \(i\) by \(i+\delta\), by a fixed left endpoint, or by a fixed right endpoint is allowed whenever references stay in range. The syntax contains neither comparisons of two indices nor loops whose range begins or ends at another bound index.

The input word family
\[
 w(m,t)=\prod_{i=1}^m a^{t_i}\#
\]
is an expression of this form. We will prove closure under each generator, on a refinement of the parameter domain. This yields a finite expression for \(F(w(m,t))\) for any rectangular function \(F\), on a common subprogression for \(m\) and all the independent \(t_j\).

### 2.1 Uniform finite-monoid types

**Lemma 2.** For any finite collection of such expressions and any finite-monoid morphism \(\eta\) on their word alphabet, the parameter domain can be refined so that the value of every expression and every subexpression under \(\eta\) is constant, independent of \(m,t\) and of the values of any free indices (within their allowed ranges).

Proof by structural induction. A constant is immediate and concatenation multiplies constant types. For a loop, its body has one constant type \(e\) after refining the domain. Its value is \(e^N\), where \(N\) is either the size of the global arithmetic progression or an affine function of one \(t_j\). Powers of an element of a finite monoid are eventually periodic. By raising the starting points, make all nonconstant loop counts above the preperiod; by refining the arithmetic progressions for \(m\) or all \(t_j\) with a fixed modulus, make \(N\) fixed modulo the period. For a rational affine count that is integral on the current progression, its increment along that progression is an integer; multiplying the progression's modulus by the period suffices. For a global loop, its count is affine in \(m\) on the progression satisfying its stride congruence, so the same reasoning applies. There are finitely many expressions and subexpressions, so sequential refinements suffice. The proof does not require distinct index assignments: even if two references denote the same \(t_j\), its progression is unchanged. This proves the lemma.

We can similarly make every nonconstant loop count at least two (or any fixed positive bound). The set of letters occurring in an expression is then independent of parameters and free indices, by induction, or by using the powerset union monoid in Lemma 2.

## 3. Closure under rational transductions

**Lemma 3.** If \(E\) is a parametric word expression and \(g\) is a rational function defined on every word represented by it, then on a refinement of the domain \(g(E)\) is represented by another parametric word expression of the same grammar.

We give a direct finite-state proof, which also accommodates rational functions specified by nondeterministic functional transducers. Use a finite-state one-way transducer with letter-consuming transitions and fixed output words on its transitions, initial states and final states, as in the source definition. Fix an order on initial choices and on outgoing transitions. If epsilon-input edges are used in another presentation, first use the usual epsilon elimination for rational relations (or the letter-consuming presentation of a rational function). For a word \(z\) and a set \(S\) of permitted final states, let \(D_z(S)\) be the set of start states admitting a path over \(z\) to \(S\). For \(q\in D_z(S)\), choose the lexicographically first such transition path; let \(T_z(q,S)\) be its endpoint and \(O_z(q,S)\) its concatenated transition output.

These finite state profiles satisfy
\[
 D_{xy}(S)=D_x(D_y(S)),
\]
\[
 T_{xy}(q,S)=T_y(T_x(q,D_y(S)),S),
\]
\[
 O_{xy}(q,S)=O_x(q,D_y(S))\,O_y(T_x(q,D_y(S)),S).
\]
The last formula holds because the lexicographically first feasible path first chooses the least feasible prefix, then the least feasible suffix from the resulting state. Hence \((D_z,T_z)\), with undefined entries when no feasible path exists, is a finite monoid morphism on words (use the displayed composition laws). For a functional transducer, its chosen successful run outputs the function value.

Apply Lemma 2 to this profile. For each subexpression and each fixed feasible pair \((q,S)\), we construct the transition-output expression for its greedy path. It suffices to do this by induction on the original finite syntax.

* Constant words give fixed output words.
* Concatenation uses the displayed composition laws. The intermediate sets and states are constant since the profiles of the constituent expressions are constant. The required output is a finite concatenation of the inductively obtained expressions.
* For a loop, the input is a concatenation \(z_1\cdots z_N\) of words of a common profile \(h\) (either identical local repetitions or values of a global loop body at its indices). For each \(k\), its greedy path is run with contexts
  \[
    S_k=D_{h^{N-k}}(S),\qquad
    q_k=T_{h^{k-1}}(q,D_{h^{N-k+1}}(S)),
  \]
  where notation \(D_{h^j},T_{h^j}\) denotes the components of that profile. These are functions only of the finite powers \(h^{k-1},h^{N-k},h^{N-k+1}\) and the original contexts. Let the powers of \(h\) have a fixed preperiod and period \(p\). Make \(N\) large with a fixed residue modulo \(p\), by the same domain refinement as in Lemma 2. Peel a fixed number of initial and final iterations so that all remaining powers used in these formulas are in the periodic range, and peel at most \(p-1\) more final iterations to make the middle length divisible by \(p\). For each peeled iteration the contexts are fixed; for each period position in the middle the contexts are fixed as well. In a local repetition, each period of \(p\) outputs is the same concatenation of \(p\) inductively obtained body expressions with fixed contexts. The middle is a local repetition with count \((N-C)/p\), still an integral positive-slope rational affine function of the same \(t_j\), where \(C\) is the fixed peeled count. In a global loop of stride \(s\), group consecutive \(p\) iterations into one body with outputs evaluated at \(i,i\pm s,\ldots,i\pm(p-1)s\), with the sign determined by orientation. The new global loop has stride \(ps\) and endpoints of the allowed form, with all peeled iteration indices fixed relative to the appropriate left or right endpoint. These are independent ranges; offsets are fixed. The original loop body is smaller syntax, so the required finitely many output expressions follow from the induction hypothesis. Substituting shifted index variables or fixed endpoint indices preserves the grammar. Each additional refinement can be intersected with the preceding ones by taking a subprogression, so the finitely many cases hold simultaneously.

The initial state choice and final state of the complete greedy run are fixed by the constant whole-expression profile. Their output words are constants. This proves the lemma, including empty input subexpressions.

## 4. Closure under separator-wise reverse and rectangle

**Lemma 4.** For \(H=\mathrm{reverse}\) or \(H=\mathrm{rectangle}\), applying the separator-wise map of \(H\) to a parametric expression gives another expression, after a possible common subprogression refinement.

First consider a separator-free expression \(E\). Reversal is expressed by reversing its constants, reversing the order of finite concatenations and the orientation of global loops, and recursively reversing bodies (local repetitions stay repetitions of the reversed body). For rectangle over disjoint alphabets \(A,B\), apply Lemma 2 to a finite-monoid recognizer of \(A^*B^*\). Then either every permitted word of \(E\) is invalid, in which case output the empty constant, or every word is valid. In the valid case let \(E_A,E_B\) be its letterwise projections; such a projection is applied only to the constant words in the finite syntax and leaves every loop unchanged. Since the word is in \(A^*B^*\), rectangle is precisely the substitution of \(aE_B\) for each letter \(a\in A\) in \(E_A\). Perform this substitution at every constant-word occurrence in the syntax of \(E_A\). Internal bound indices in the inserted copies of \(E_B\) are freshly renamed, and its free indices remain exactly the outer free indices they originally were, so no loop index is captured. In particular every global loop in the result retains its own independent range. This proves closure for separator-free expressions. This argument does not assume that the length of one rectangle side is fixed.

For separator-wise map, let the fresh separator be \(\diamond\), not an input letter of \(H\). As above, refine so every loop has positive count and separator occurrence is uniform for each expression. We show by structural induction that for an expression containing a separator one can produce three expressions: its prefix \(p(E)\) before the first separator, its suffix \(s(E)\) after the last, and an interior output \(K(E)\). If the word is written
\[
 p\,\diamond\,b_1\,\diamond\cdots b_{k-1}\,\diamond\,s
 \quad(k\ge1),
\]
with each \(b_i\) separator-free, the interior output is
\[
 K(E)=H(b_1)\diamond\cdots H(b_{k-1})\diamond,
\]
empty when there is just one separator. Hence the complete mapped word is \(H(p(E))\diamond K(E)H(s(E))\).

For constants the construction is immediate. For concatenation \(XY\) where both contain separators, its prefix is \(p(X)\), suffix \(s(Y)\), and interior is
\[
 K(X)\,H(s(X)p(Y))\,\diamond\,K(Y).
\]
The crossed block is separator-free, so the preceding no-separator construction applies. When just one constituent contains separators, concatenate the other constituent into the appropriate exterior prefix or suffix; the interior is unchanged. If neither contains a separator, the complete expression is itself the no-separator block.

For a loop whose body contains separators, enumerate its body values \(Z_1,\ldots,Z_N\) in the loop's order. The new prefix is \(p(Z_1)\), suffix \(s(Z_N)\), and the interior is
\[
 \left(\prod_{k=1}^{N-1}
    K(Z_k)\,H(s(Z_k)p(Z_{k+1}))\,\diamond\right)K(Z_N).
\]
In a local repetition all these body values coincide, so the product is one repeated expression with count \(N-1\) followed by the last interior. In a global loop it is the same oriented progression with the last iteration removed, and the neighboring body expression is obtained by the fixed index shift \(\pm s\). First and last terms substitute fixed left/right endpoints. These shifts respect validity because the truncated range ensures the next original iteration exists. The prefixes/suffixes and interiors of each body follow by induction, and each crossing \(H\) acts on a separator-free expression. If the body contains no separator, neither does the whole loop. Constant-count cases are unrolled; domain refinement ensures every nonconstant truncated loop is large enough. This completes the construction for separator-wise map.

There are only finitely many symbolic templates involved in each induction. All no-separator validity checks and other refinements are thus finite and simultaneous after passing to a common subprogression. No operation creates a global index loop whose bounds depend on another index, or a local iteration counter accessible to its body. The latter restriction is essential.

## 5. Consequence for positive length polynomials

**Theorem 5 (homogeneous diagonal obstruction).** Let \(F\) be a rectangular function on \(\{a,\#\}^*\) with any finite output alphabet. There exist positive integers \(M,Q,T,P\), a modulus \(D\ge1\) and a bound \(C\ge1\) with the following property.

For every \(m\in M+Q\mathbb N\), substitute \(t_i=T+P x_i\) with independent \(x_i\in\mathbb N\). The function
\[
 L_m(x_1,\ldots,x_m)=\left|F\left(\prod_{i=1}^m a^{T+Px_i}\#\right)\right|
\]
is a polynomial with nonnegative rational coefficients. If its coefficient of \(x_i^2\) is zero for every \(i\), then its coefficient of \(x_ix_j\) is zero whenever
\[
 C<i,j<m-C,\quad |i-j|>C,\quad i\equiv j\pmod D.
\]

Proof: apply Lemmas 3 and 4 successively to the finite normal form of \(F\), starting with the input expression. The final finite expression is valid on a refined domain. Raise \(T\) if necessary so that after substitution \(t_i=T+Px_i\), every nonconstant local repetition count is \(a x_j+b\) with \(a>0,b>0\). Constant repetitions have been unrolled. All global loops have fixed stride and independent ranges once \(m\) is fixed. A further lower-bound refinement for \(m\) ensures all such ranges are nonempty.

Fix \(m\). Expand global loops as finite concatenations, but keep the local repetition counts symbolic. The length polynomial is a sum indexed by the nonempty constant-word leaves of the finite syntax and assignments of every enclosing global loop index to its range. Each summand is the constant-word length times the product of all local affine repetition counts on that leaf's path. This formula follows by induction from the facts that concatenation adds lengths and repetition multiplies length by its count; global iteration is finite sum independent of \(x\). It has only nonnegative coefficients, and every positive-slope factor also has positive constant term.

If a summand has two local repetition factors referring to the same \(x_i\), it has strictly positive \(x_i^2\) coefficient (choose the slope terms of those two factors and positive constants in every other factor). Consequently the hypothesis that all square coefficients vanish forbids *any* such collision in any leaf path and any global index assignment.

Let \(D\) be the least common multiple of the strides of all global loops appearing in the final finite syntax (1 if none). Choose \(C\) larger than every fixed boundary reference distance, every shifted range endpoint distance from the left/right boundary, and every absolute difference between two offsets in the syntax. These are finitely many constants; one may enlarge \(C\) by a fixed amount to handle strict inequalities. For a local factor referring to \(x_{i_0+\delta}\) via a global index \(i_0\), its possible indices are the arithmetic progression
\[
 \ell+\delta,\ \ell+\delta+s,\ \ldots,\ m-r+\delta .
\]
Thus it includes all sufficiently interior indices of its own residue class modulo \(s\). This range is independent of all other global indices.

Suppose a summand contributes positively to \(x_i x_j\) for indices satisfying the three displayed conditions. It must have at least two local factors, one referring to \(x_i\) and one to \(x_j\). Neither reference can be a fixed endpoint because both indices are interior. They cannot use the same bound global index, because their two fixed offsets would have difference at most \(C\). Hence they use distinct global index variables, whose ranges are independent. Since \(i\) and \(j\) are congruent modulo \(D\), they are congruent modulo both strides. Both shifted progression ranges include \(i\): the first does by the chosen assignment, and the second does because it contains \(j\), has the same residue for \(i\), and its endpoints are outside the central region. Reassign the second global index so that its shifted index also equals \(i\); leave the first unchanged. This is an allowed simultaneous assignment, even if the two loops are nested, precisely because global loop ranges never depend on other indices. All other references remain valid by the grammar invariant. The same leaf path now has two factors referring to \(x_i\), yielding a positive square coefficient, a contradiction. This proves the vanishing assertion.

The nonnegative-coefficient assertion uses the translated parameters \(x_i\), not the original \(t_i\), which is why the positive constant shifts are explicit. It would be false to infer coefficientwise positivity before making these shifts.

## 6. Applying the obstruction

Assume \(w\mapsto c^{B(w)}\) were rectangular and apply Theorem 5. Its length on the family is exactly
\[
 \sum_{i<j}(T+Px_i)(T+Px_j).
\]
This polynomial has zero \(x_i^2\) coefficients and strictly positive \(x_ix_j\) coefficient \(P^2\) for every pair of distinct indices. The progression of allowed \(m\)'s is unbounded, so choose \(m\) large enough to have two interior indices of the same residue class modulo \(D\) at distance greater than \(C\). Theorem 5 says the corresponding coefficient is zero, a contradiction. Equality of polynomials follows from equality for all independent nonnegative integer \(x_i\)'s: repeated use of the univariate root bound proves a polynomial vanishing on \(\mathbb N^m\) is zero. This proves Theorem 1.

## 7. Infinite family and scope

The same argument excludes, for each fixed \(k\ge2\), the count of \(k\)-tuples of \(a\)-positions in pairwise different blocks, on choosing them in increasing order:
\[
 e_k(t_1,\ldots,t_m)=
 \sum_{i_1<\cdots<i_k}t_{i_1}\cdots t_{i_k}.
\]
For \(m\ge k\), after the positive affine substitution every mixed pair \(x_i x_j\) has coefficient \(\binom{m-2}{k-2}T^{k-2}P^2>0\) and every square coefficient vanishes. The function is polyregular (choose \(k\) increasing \(a\)-positions with a separator between each consecutive pair, an MSO interpretation) and signed rectangular: Newton identities express \(e_k\) as a fixed rational polynomial in the power sums \(p_j=\sum_i t_i^j\), \(1\le j\le k\). Each \(p_j\) is rectangular by map and unary products. Fixed rational polynomials are computed by signed unary pairs as in the signed theorem, and the integral final quotient is handled by equal-residue grouping. The same SLP length arithmetic proves compression compatibility. Hence an infinite family of nonnegative signed, nonrectangular functions is obtained.

This theorem isolates why a signed decidability result cannot by itself solve the exact unsigned membership question. It is stronger than the original first counterexample in one respect: the obstruction here survives even when the full finite spectral-corner test is positive. It does not prove a general characterization of unsigned rectangularity. The parametric expression and diagonal theorem are additional necessary conditions, with their own exact scope. Independent review should focus on the uniform rational-profile loop compilation, capture-free substitution in rectangle, and preservation of independent ranges under separator crossing and periodic grouping.
