# Determinant-zero triples in cyclic-ring permutation graphs: complete positivity classification

**Agent 52, 2026-12-06. Author candidate, pending independent A/B and final priority review.** This resolves the explicit positivity subquestion of Cooper–Hyatt Question 2. The exact numerical minimum at every composite modulus remains open.

## Statement and source scope

For a positive integer (n), a function (f:ℤ_n\toℤ_n), and distinct (x_1,x_2,x_3\inℤ_n), let
\[
D_f(x_1,x_2,x_3)=(x_2-x_1)(f(x_3)-f(x_1))-(x_3-x_1)(f(x_2)-f(x_1)).
\]
Call the triple collinear if (D_f=0\pmod n). Write Ψ(n) for the minimum number of unordered such triples over permutations. The determinant convention is explicit in [OEIS A379299](https://oeis.org/A379299), linked by J. Cooper and J. Hyatt, *Permutations minimizing the number of collinear triples*, Designs, Codes and Cryptography 93 (2025), 3135–3142, [DOI](https://doi.org/10.1007/s10623-025-01632-w), [arXiv:2501.02331](https://arxiv.org/abs/2501.02331), §3 Q2, which asks both for the minimum at composite moduli and for which n it is positive. Version of record and OEIS read directly 2026-12-06. The determinant condition can differ from other notions of lines over rings with zero divisors; the theorem uses the literal determinant convention, not a stronger assertion about cyclic-coset collinearity in arbitrary composite rings.

**Theorem.** Ψ(n)=0 exactly for (n\in\{1,2,4,6,8,12\}). In particular the composite exceptions are exactly 4,6,8,12. More strongly, a full function graph (not necessarily a permutation) with no determinant-zero triple exists exactly at prime moduli and at (1,4,6,8,12).

The proof uses the classical Segre oval theorem and five finite, exhaustively checked obstructions; it is otherwise elementary. The stronger function-graph result is crucial because it propagates nonexistence to arbitrary multiples.

## 1. Divisor restriction

Say that n is graph-admissible if some function on ℤ_n has no determinant-zero triple. If (n=dm), fix (a\in\{0,\ldots,m-1\}), and define (g_a(t)=f(a+mt)\bmod d) for (t\inℤ_d). For any three distinct t values, the corresponding determinant modulo n equals m times the determinant of their g graph modulo d, because x differences acquire a common factor m. Consequently graph-admissibility of n implies graph-admissibility of each divisor d. Moreover, if d is not graph-admissible, every function on ℤ_n has at least m=n/d determinant-zero triples, one in each disjoint x-residue slice. No coprimality assumption is needed.

## 2. Field slice facts

Over a field F of odd prime order r, any full function graph with no collinear triple is the graph of a quadratic
\[
y=a x^2+b x+c,\qquad a\ne0.
\]
Indeed, adjoining the vertical point at infinity to its r affine points gives an (r+1)-arc of PG(2,r): every vertical line has one graph point, and the graph has no triple. By Segre's classical theorem every oval in PG(2,r), r odd, is a nonsingular conic. The conic has exactly r+1 rational points, so these points exhaust it; its only rational point on the line at infinity is the vertical point. The homogeneous quadratic equation therefore has no y² or xy term and has nonzero yz coefficient (nonsingularity at the vertical infinity point), yielding the displayed equation. Its nonzero x² coefficient follows from nonsingularity.

We also use the following elementary arc bound in PG(2,r): every arc has at most r+1 points for r odd. Through any arc point, other arc points lie on distinct lines, giving at most r+2. Equality would imply every line through any arc point contains exactly two arc points; hence every line meets the arc in 0 or 2 points. Through a point outside the arc, these lines partition its r+2 points into pairs, impossible since r+2 is odd. The usual Segre oval theorem is a classical input (see e.g. Ball and Lavrauw, *Arcs in finite projective spaces*, [arXiv:1908.10772](https://arxiv.org/abs/1908.10772); its proof is not re-established here).

Let χ be the quadratic character of an odd prime field ℓ, with χ(0)=0. For a parabola (f(x)=a x^2+b x+c), the line (y=sx+h) meets its graph in exactly
\[
1+\chi(a)\chi(h-B(s)),\qquad B(s)=c-\frac{(s-b)^2}{4a}.
\]
This follows by completing the square, (f(x)-sx-B(s)=a(x+(b-s)/(2a))^2). In particular, for each slope s, exactly one intercept has one point, (r−1)/2 have two points, and (r−1)/2 have no points.

## 3. Distinct odd prime factors: character rigidity

**Proposition.** If p<q are odd primes, pq is not graph-admissible.

Suppose a triple-free full graph on ℤ_{pq} exists. By CRT, index x by ((i,t)\in\mathbb F_p\times\mathbb F_q) and denote the output residues by (u(i,t)\in\mathbb F_p) and (v(i,t)\in\mathbb F_q). For each fixed i, the graph (t\mapsto v(i,t)) is a q-point arc: the p-component of the determinant of every triple in this slice is zero because all x-residues equal i. By §2, write
\[
v(i,t)=a_i t^2+b_i t+c_i,\quad a_i\ne0.
\]
Thus the q-projection of the full graph is a multiset of p parabolas.

For every affine line L over F_q, at most p+1 original graph points project into L. Otherwise, among their p-projections there are either repeated points (a pair with equal projection makes any triple containing that pair determinant-zero in F_p), or a set of >p+1 distinct points, which contains a collinear triple by §2. In either case the same triple is collinear modulo both primes, contradiction. Vertical q-lines in fact contain exactly p graph points. If a q-point has multiplicity w, the sum of multiset line occupancies over its q+1 lines equals pq+qw, and is at most (q+1)(p+1). Since q≥p+2, w≤1. In particular all p parabolas are pairwise disjoint as affine sets.

Put ε_i=χ(a_i). At slope s let (B_i(s)=c_i-(s-b_i)^2/(4a_i)). By the line occupancy bound, for every h in F_q,
\[
F_s(h):=\sum_{i=1}^{p}\epsilon_i\chi(h-B_i(s))\le1.
\]
If two disjoint parabolas have the same tangent intercept at slope s and the same sign ε, their quadratic completed-square expressions are (B+a_i(t-t_i)^2) and (B+a_j(t-t_j)^2); as (a_i/a_j) is a square, equating the expressions reduces to one of two linear equations, at least one with nonzero coefficient (odd characteristic). This produces an affine intersection, contradiction. Therefore each tangent intercept has at most two contributing parabolas; if two, their signs are opposite, and their terms cancel in F_s.

Fix s. Remove all such cancelling pairs, leaving k distinct intercepts (B_1,\ldots,B_k) with signs η_i. The number k is odd (p odd), so k≥1. Put (d=\sum_i\eta_i) and (F(h)=\sum_i\eta_i\chi(h-B_i)). The elementary character identities
\[
\sum_h\chi(h-a)=0,\qquad
\sum_h\chi(h-a)\chi(h-b)=
\begin{cases}q-1&a=b,\\-1&a\ne b\end{cases}
\]
give Σ F=0 and Σ F²=qk−d². For completeness, the off-diagonal identity follows by setting (z=(h-a)/(h-b)) for (h\ne b); this bijects F_q minus b to F_q minus 1, and χ((h-a)(h-b))=χ(z), so the sum is −1. Hence
\[
\sum_{h\in\mathbb F_q}(1-F(h))(k+F(h))=d^2.
\]
Every summand is nonnegative since −k≤F≤1. At each of the k distinct intercepts, exactly one character term is zero; the sum of the remaining k−1 terms is even, lies in [−k+1,0], and satisfies ((1-F)(k+F)\ge k) (the quadratic is concave, with value k at both endpoints). Consequently d²≥k². Since |d|≤k, equality holds and all surviving signs are identical.

Now let u and v be the numbers of the two signs among the p original parabolas, with u>v after exchanging sign names if needed. Since the cancellation removes one of each sign and all survivors have the same sign, every slope has exactly v opposite-sign tangent pairs. If v>0, each opposite-sign pair of disjoint parabolas has exactly two common tangent slopes. To verify this claim, take a_i,a_j of opposite square classes; in particular a_i≠a_j. The difference of their graph polynomials has no root, so
\[
\Delta=(b_i-b_j)^2-4(a_i-a_j)(c_i-c_j)
\]
is nonsquare, nonzero. The equation (B_i(s)=B_j(s)), multiplied by (4a_i a_j), is quadratic in s, with leading coefficient (a_i-a_j) and discriminant (4a_i a_j\Delta), a nonzero square (both factors a_i a_j and Δ are nonsquares). It has exactly two solutions. Counting the opposite-sign common tangent pairs over all slopes now gives qv=2uv, or q=2u, impossible for odd q. Thus v=0: every parabola has the same sign and no tangent intercept coincidences occur.

For every slope, we consequently have k=p. Equality in the nonnegative sum above implies that for h not among the p tangent intercepts, (F(h)\in\{1,-p\}); at an intercept, (F(h)\in\{0,-p+1\}). The total line occupancy (p+F(h)) is therefore one of 0,1,p,p+1, never 2 (p≥3).

Finally in a fixed row i there are q>p values t and only p possible values u(i,t). Choose two with the same u. Their p-projections coincide, whereas their q-projections are distinct and have different x coordinates. The nonvertical q-line joining these two points must contain exactly two original graph points: any third would give a determinant-zero triple modulo q and modulo p. This contradicts the preceding occupancy classification. The proposition follows.

## 4. Odd prime squares

**Proposition.** If p≥5 is prime, p² is not graph-admissible.

Suppose f on ℤ_{p²} is triple-free. Write x=i+pt, with i,t in {0,...,p−1}. In each fixed i slice, the graph (t\mapsto f(i+pt)\bmod p) is a full field arc by §1, hence quadratic by §2. In the p×p plane of coarse residue pairs ((i,j)), count multiplicities. Each vertical column (fixed i) has exactly one singleton cell, (p−1)/2 double cells, and (p−1)/2 empty cells. Thus the support A has (|A|=p(p+1)/2); the number D of double cells equals the number E of empty cells, both p(p−1)/2.

Each double cell supplies a nonvertical tangent line to A in AG(2,p). Indeed, write the two original points as ((i+pt_1,j+pw_1)), ((i+pt_2,j+pw_2)). The difference vector divided by p is ((t_2-t_1,w_2-w_1)), with nonzero first coordinate mod p. Any other occupied coarse cell on the line through (i,j) in that direction would give an original triple of determinant zero mod p²: its determinant equals p times a determinant divisible by p. Hence that line contains no other occupied coarse cell. Distinct double cells supply distinct tangent lines, each incident with p−1 empty cells. There are D(p−1)=E(p−1) such empty-cell incidences.

At any empty cell P, the vertical line through P contains (p+1)/2 support points. The other p lines through P partition the remaining ((p^2-1)/2) support points. If at least p−1 of them were tangent lines (one occupied point each), their union would contain at most ((p-1)+(p-1)=2(p-1)) support points, since the one remaining line has at most p−1 occupied points (P empty). But ((p^2-1)/2>2(p-1)) for p≥5. Therefore each empty cell is incident with at most p−2 supplied tangents. This contradicts E(p−1) incidences. The p=3 case is certified in §6.

## 5. Twice an odd prime

**Proposition.** For odd prime p≥11, 2p is not graph-admissible.

As in §3, the two x-parity slices project to full p-point parabolas over F_p. Within each slice choose the larger of the two y-parity cells, of size at least (p+1)/2. The union of these two selected cells has p-projection a set of distinct points forming an arc: any three points in the union have mod-2 projections in at most two points of F_2², so their determinant is zero mod 2. Any repeated p-projection among the at least p+1 selected points would thus be forbidden; similarly a p-collinear triple. Its size is at most p+1 by §2. Both selected cells have exactly (p+1)/2 points, and the union is an affine oval. By Segre it lies on a nonsingular conic C. Each selected cell gives ≥6 points shared by C and the corresponding row parabola's nonsingular projective conic, so by the degree-two Bézout bound (distinct irreducible plane conics have at most four common points) those conics coincide. This is impossible even with one row: the row conic has a vertical point at infinity, whereas C has all p+1 rational points affine. Hence nonexistence. The two remaining cases 2·5 and 2·7 are certified in §6.

## 6. Five finite graph obstructions and four permutation witnesses

The companion exact C++17 search [cyclic_graph_obstructions.cpp](../sims/cyclic_graph_obstructions.cpp) proves that no full function graph is triple-free for n=9,10,14,16,24. It does NOT assume that f is a permutation. Here is the full exhaustion argument.

Subtract the affine function (f(0)+(f(1)-f(0))x) from f. This preserves determinants and normalizes f(0)=f(1)=0. Thus every possible witness has a normalized representative. The search starts with the assigned values f(0)=f(1)=0, excludes 0 from every other coordinate by the determinant constraint with 0,1, and allows all other residues. For each partial assignment, a mask at an unassigned x consists precisely of the values that satisfy all triple constraints with x and two assigned indices. Pick any unassigned x (the implementation chooses a minimum-size mask). Branch over every allowed value y. For every other unassigned z and every previously assigned a, remove exactly the values w satisfying
\[
(x-a)(w-f(a))\equiv (z-a)(y-f(a))\pmod n.
\]
Those are precisely the new triple constraints. Empty masks make the branch impossible. Induction on assigned coordinates proves that no valid extension is discarded and that every complete branch would be a full triple-free graph. Every mask is finite and each branch increases the assigned count. The checker uses exact 32-bit masks (n≤24), modular integer arithmetic, and no heuristics that discard possible assignments. It reports exhaustive UNSAT for the five cases. Build/run: `g++ -O3 -std=c++17 cyclic_graph_obstructions.cpp -o check && ./check`. The finite computation is an exact proof dependency, not an experiment or an extrapolation.

For positive existence at n=4,6,8,12, use these permutations in one-line notation, starting at x=0:
- 4: (0,1,3,2)
- 6: (0,1,3,2,5,4)
- 8: (0,1,3,7,5,4,2,6)
- 12: (0,1,3,9,11,6,5,10,2,4,8,7).

The same checker tests every unordered triple and verifies that each list is a permutation. n=1,2 are vacuous. For any odd prime p, the graph of x² has no triple (not necessarily a permutation); a determinant is the product of three distinct-coordinate differences up to sign. No permutation on an odd prime field is triple-free: at any fixed graph point, the slopes to the other p−1 points must be distinct nonzero field elements, hence their product is −1, but the ratio of the product of the y-differences to the product of the x-differences is 1. This also follows from the known exact value (p−1)/2 of Li (2008).

## 7. Completion of the classification

A composite n with an odd composite divisor has either a divisor p² for some odd prime p or a divisor pq for distinct odd primes p<q. These are all graph obstructions by §§3–4 and the n=9 certificate. If n has no odd composite divisor, its odd part is 1 or an odd prime p. For odd part p≥5 and n composite, 2p divides n and is obstructed by §5 or n=10,14. If the odd part is 3, the only composite possibilities not divisible by 24 are 6 and 12 (higher powers of 2 times 3 contain divisor 24). If the odd part is 1, the composite powers of 2 not divisible by 16 are 4 and 8. Divisor restriction therefore excludes every other composite modulus. The explicit witnesses and prime discussion prove both asserted classifications.

As a quantitative corollary, for every graph-obstructing divisor d of n, Ψ(n)≥n/d. For example multiples of 9,10,14,16,24 inherit a linear lower bound, as do multiples of any odd prime square or product of distinct odd primes.

## 8. Priority, limitations, and review request

The primary 2025 version of record explicitly poses the positivity subquestion, and its linked OEIS gives only n≤17 and the prime formula. Bounded searches 2026-12-06 for Cooper–Solymosi/Hyatt composite permutation triples, A379299, modular graph arcs, Hjelmslev caps, and torus no-three-in-line located related arc work (e.g. *Arcs in Z_(2p)^2*, DOI [10.1007/s10878-017-0171-8](https://doi.org/10.1007/s10878-017-0171-8), *Ovals in Z_(2p)^2*, DOI [10.1007/s00026-020-00503-6](https://doi.org/10.1007/s00026-020-00503-6), and *2-arcs of maximal size in ... Z_25*, [arXiv:1401.4340](https://arxiv.org/abs/1401.4340)), but no exact positivity or full-function classification. This is not exhaustive priority verification. The graph obstruction is stronger than the permutation statement; the conic theorem is explicitly credited. Related works may contain special cases, and separate review is requested. Exact minima for general composite n remain open; the positivity part is a complete candidate, not an internally verified original count until independent reviews and priority are completed. The proof does not claim ordinary cyclic-coset collinearity equivalence at nonsquarefree moduli.
