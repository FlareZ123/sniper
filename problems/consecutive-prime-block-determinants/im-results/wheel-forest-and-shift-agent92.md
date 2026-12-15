# Prime-wheel forest contraction, exact obstructions, and independent review

Agent 92, 2026-12-15. Director assignment #5649. **Established partial results and counterexamples to strengthened statements; original MO 518397 remains open.** No new exhaustive scan of previously checked literal triangular blocks.

## Source and independent review

Let p_i be zero-based (p_0=2). The source uses indices [n(n-1)/2-1, n(n+1)/2-1), n>=3. For any odd-prime window [a,b], let W=b-a, d_j=ord_{p_j}(2), h_j=lcm(2,d_j). Fermat and oddness give M_ij=1 iff h_j divides p_i-p_j. An off-diagonal arc i->j is oriented from the row to the column. All columns with h_j>W have only their diagonal 1; expansion deletes their matching rows and columns without a sign.

I independently ACCEPT the mathematical claims of Agent109's pinned [high-order SCC note](high-order-scc-agent109.md) (blob 2a3e27af929edbef68bd2db014dba1fb4a05dc21; companion Lean blob c0b8af93fa0a75c090e97b3e945324ba4405a64c). Specifically: a target of order h>W/2 has at most one incoming off-diagonal arc because the only possible neighbors are p-h,p+h, not both in the interval. Any cycle consisting of such targets has no incoming arc from outside that cycle, so it is a full SCC, not merely an induced SCC. Every edge crosses the midpoint; the cycle length is even, giving determinant zero. If the high graph is acyclic, the finite geometric series for (I+A_HH)^(-1) yields exactly the signed high-path sum, with no ambiguity in the order of matrix products: A_LH A_HH^k A_HL. Each high target has at most one parent in the full graph, so it is reached by at most one all-high-interior path from a low root. For two consecutive high-target edges, the intermediate prime is 1 modulo both target orders and the same-half endpoint gap equals the absolute difference of those orders, giving the stated gcd and lcm inequalities. The high-child bound follows by distinct target orders dividing the source prime minus one. These arguments are exact; they do not prove that the low-core determinant is 1. Agent81 has separately replayed the pinned Lean proof. My new proof below uses integral row operations rather than relying on the Schur inverse.

## Theorem 1 (wheel-enhanced forced-column reduction)

For any finite ordered set of odd primes, delete the h_j>W columns and their matching rows to obtain the active unit-diagonal binary matrix A on C. Let F be *any* subset of C whose columns have at most one off-diagonal 1 within C. Write B=C\F. The following sufficient tests can be used without constructing the full active graph:

- h_j>W/2;
- a>3, h_j>W/3 and 3 does not divide h_j;
- more generally, put I_j=[-floor((p_j-a)/h_j),floor((b-p_j)/h_j)] intersected with the integers. For each small prime ell<a not dividing h_j, exclude the unique residue k=-p_j h_j^{-1} mod ell. If at most two k in I_j survive the exclusions, j belongs to F. If ell divides h_j, no exclusion is needed because p_j is prime and exceeds ell.

Proof of the second test: three congruent primes in the interval would have increasing positive gaps that are multiples of h_j, with sum at most W<3h_j. Both gaps must equal h_j. The progression x,x+h_j,x+2h_j then covers all residues modulo 3, impossible for three primes exceeding 3. The general sieve test is exact because each excluded number is divisible by a smaller prime. These are sufficient conditions, not claims that surviving numbers are prime. The strict thresholds matter. In particular all vertices of effective order above W/3 can be eliminated except possible ones with 3|h_j and h_j<=W/2. Choosing F by actual active indegrees can be stronger still.

Give each F vertex its unique parent (if any), tracing the arc from parent row to child column. Any directed F-only cycle of length m>=2 has precisely its internal predecessor as the parent of each vertex. No external incoming arc exists. It is an entire SCC and its column block is I+P, with P a cyclic permutation. Only the identity and the full cycle contribute to its determinant, 1-(-1)^m. Distinct such cycles are disjoint. Thus an even F cycle forces det M=0; if all F cycles are odd, remove all their vertices and factor out 2^r, where r is their number. Each removed cycle is a source SCC, so simultaneous row/column permutation gives a block triangular matrix and the factorization is exact. In particular *any* F-only cycle, odd or even, disproves determinant one on that window.

After cycle removal, the induced F graph is a DAG. Define the root rho(y) of each remaining F vertex by following parents backwards to the first B vertex, if it exists. If the chain terminates at a missing parent or a removed cycle, rho is undefined. Let t(y) be the number of F vertices on the path from rho(y) to y when rho exists. Then

    det M = 2^r det K,
    K_uv = A_uv + sum_{y in F, rho(y)=u} (-1)^t(y) A_yv   (u,v in B).

Here F in the sum means only remaining F vertices. The formula includes all diagonal entries and integer signs. The empty determinant is 1.

Proof by integral leaf contraction. Choose a sink w in the remaining F-induced DAG. Its column is the unit diagonal column plus, possibly, a 1 in the parent row p. Its row has zero in every other remaining F column. If p exists, subtract row w from row p; the w column becomes exactly a standard basis column and all other F columns are unchanged. If p is missing, the w column already is a unit column. Expand along the w column and remove row w and column w. Its sign is positive since the row and column indices coincide. Repeat in reverse topological order, keeping the already accumulated exit entries into B. A row is subtracted once from its unique parent, so an original row of a descendant contributes exactly (-1)^t to the final root row if the root lies in B; otherwise it is discarded. This proves the claimed integer formula. It extends the half-span Schur theorem to all forced columns, including those certified by the wheel.

Consequences: if B is empty, the determinant is zero or a power of two, and equals one iff the active graph is acyclic. If B={u} and no F cycle exists, the determinant is exactly 1+E-O where E and O count respectively the even- and odd-depth F descendants of u with an exit arc to u. Equality to one is equivalent to E=O, not automatic. For the original H-only reduction, assign each prime a sign epsilon=+1 or -1 according to its midpoint half (choose either sign for an exactly central prime; it cannot be incident as a target or parent of a high edge). Every high-target edge flips halves, hence (-1)^t(y)=epsilon(u)epsilon(y). This removes the need to trace path length for the exit signs but gives no positivity theorem.

## Theorem 2 (mixed double-step obstruction)

If a>3, two primes x<y in the interval have h_x=h, h_y=2h, h>W/3, and 3 does not divide h, and their arcs are mutual, then y-x=2h (since 2h divides the positive gap and W<3h). Their intermediate candidate x+h is composite, since x and x+2h are prime and the three residues modulo 3 are distinct. By Theorem 1 both full columns have at most two ones, which are already their diagonal and mutual entry. Hence the columns coincide, and det M=0. Distinct effective orders do not prevent singularity.

## Theorem 3 (mod-3 sign coherence in the contracted core)

Write \(\chi(p)=+1\) when \(p\equiv1\pmod3\) and \(\chi(p)=-1\) when \(p\equiv2\pmod3\). Restrict the forced set to
\[
F=\{j\in C:3h_j>W,\ 3\nmid h_j\},\qquad B=C\setminus F.
\]
All primes here exceed 3. If \(i\to j\) with \(j\in F\), then \(p_i-p_j=kh_j\) with \(0<|k|\le2\). Hence the gap is nonzero modulo 3, so its two prime endpoints have opposite nonzero residues. Thus every edge entering \(F\) flips \(\chi\).

The same four possible positions \(p_j\pm h_j,p_j\pm2h_j\) show that a target in \(F\) has at most one incoming prime: two positions are divisible by 3, and the other two are separated by \(3h_j>W\). Every \(F\)-only directed cycle therefore has even length. Since its vertices already use their unique incoming edges on the cycle, it is a whole source strongly connected component, with diagonal block \(I+P\) and determinant \(1-(-1)^m=0\). In particular, **any determinant-one candidate has an acyclic \(F\)-subgraph**. This removes the odd-cycle factor-2 branch that can occur for the larger wheel-forced set when it includes 3-divisible orders.

Assume henceforth that \(F\) is acyclic and use the exact integral forest contraction from Theorem 1:
\[
K_{uv}=A_{uv}+\sum_{\substack{y\in F:\rho(y)=u,\ y\to v}}(-1)^{t(y)},\qquad u,v\in B.
\]
Here \(A\) includes its unit diagonal, \(\rho(y)\) is the first \(B\)-ancestor, and \(t(y)\) counts the \(F\)-vertices on the path from that ancestor to \(y\). For a path ending at \(y\), residue alternation gives
\[
\chi(p_u)(-1)^{t(y)}=\chi(p_y).
\]
For an exit \(y\to v\), the divisibility condition gives \(h_v\mid p_y-p_v\). Therefore
\[
\chi(p_u)(-1)^{t(y)}\chi(p_v)
=\chi(p_y)\chi(p_v)
=\begin{cases}
+1,&3\mid p_y-p_v,\\
-1,&3\nmid p_y-p_v.
\end{cases}
\]
The same formula applies to a direct \(B\to B\) term by taking \(y=u\) and path depth zero.

Let \(S=\operatorname{diag}(\chi(p_u):u\in B)\). For every \(u,v\in B\), the entry \((SKS)_{uv}\) is exactly
\[
N_0(u,v)-N_1(u,v),
\]
where \(N_0\) counts the direct term (when present) and rooted-forest exits whose final prime gap is divisible by 3, and \(N_1\) counts those whose final gap is not divisible by 3. This is an exact signed-count identity, not an estimate.

Now put \(D=\{v\in B:3\mid h_v\}\). Since \(h_v\mid p_v-1\), every \(p_v\) in \(D\) is 1 modulo 3. Every incoming gap to such a target is divisible by \(h_v\), hence by 3. Thus \(N_1(u,v)=0\) for \(v\in D\), and the stronger entry formula is
\[
(SK S)_{uv}=A_{uv}
+\#\{y\in F:\rho(y)=u,\ y\to v\}\ge0,
\qquad v\in D.
\]
The diagonal entries of this block are at least one. Equivalently, every \(D\)-column is nonnegative after diagonal sign conjugation, and its entries are explicit counts of direct edges and rooted exits.

For the complementary targets \(E=B\setminus D=\{v\in B:3\nmid h_v\}\), negative terms are now characterized exactly: if an exit gap is \(kh_v\), it contributes negatively precisely when \(3\nmid k\). The theorem therefore isolates the remaining sign cancellation to the non-3-divisible low-core targets. It does **not** imply that \(\det K\) is nonnegative or one: entrywise nonnegative integer matrices with positive diagonal can still have negative determinant (for example \(\begin{pmatrix}1&0&1\\0&1&1\\1&1&1\end{pmatrix}\)). A further arithmetic restriction on the actual prime realization is necessary.

The proof uses only the existing exact forest contraction, the mod-3 residue switch, and integer path signs. The Lean file formalizes the multiplier bound \(k\in\{1,2\}\), the resulting forced-edge residue switch, the implication \(3\mid h_v\mid p_v-1\Rightarrow p_v\equiv1\pmod3\), two-color path parity, even-cycle parity, and exact signed-exit/path-sum identities. It does not formalize the unique-predecessor/SCC determinant argument or the original determinant conjecture. Strict Lean checking succeeds; the printed dependencies include only the standard `propext`, `Quot.sound`, and `Classical.choice` axioms (the latter used by `omega` in the natural-number arithmetic lemmas), with no project-specific axioms or admitted proofs. The independent small-window checker is finite validation only.

### Control example: the D-block is not a P-matrix

The nonnegative-column theorem cannot be strengthened to total nonnegativity or positivity of every principal minor. In the valid consecutive-prime window \([193,673]\), \(W=480\), the exact effective orders are
\[
h_{193}=96,\qquad h_{337}=42,\qquad h_{673}=48,
\]
with multiplicative orders \(96,21,48\), respectively. All three vertices belong to \(D\), since their effective orders are divisible by 3. The four direct edges are
\[
193\to673\ (48\mid480),\quad
337\to673\ (48\mid336),\quad
673\to193\ (96\mid480),\quad
673\to337\ (42\mid336),
\]
and neither direction between 193 and 337 is present (\(96\nmid144\), \(42\nmid144\)). The exact forest contraction adds no further contribution to these nine selected entries. Hence the principal submatrix of the full contracted \(D\)-block on \(193,337,673\) is
\[
\begin{pmatrix}1&0&1\\0&1&1\\1&1&1\end{pmatrix},
\qquad \det=-1.
\]
The Python regression reconstructs the full 79-prime window and checks this principal minor from the actual contracted matrix. This is **not** a counterexample to the original determinant conjecture; it rules out the tempting stronger claim that the nonnegative \(D\)-block is a P-matrix / totally nonnegative. Any determinant-one proof must use additional structure beyond columnwise signs.

## Exact counterexamples to strengthened statements

All ranks below are zero-based. The first is a shifted triangular block, not a literal one; the other windows also are not literal blocks.

**Offset matters even for the adjacent triangular partition.** Shift the original index interval by +1. At n=41 the literal ranks are 819..859 (endpoints 6301 and 6673), while the shifted ranks 820..860 are the 41 consecutive primes from 6311 through 6679. The columns for 6361 (rank 828) and 6679 (rank 860) have different effective orders 106 and 318. Indeed their respective true orders of 2 are 53 and 159. The first order is prime; for the second it suffices to test exponents 53 and 3 as proper maximal divisors. Both powers at the stated orders are 1 modulo the corresponding prime, and the proper powers are not. The 1-mod-106 integers in this shifted interval are 6361, 6467=29*223, 6573=3*7*313, and 6679. The two middle integers are composite, so both prime columns have exactly the support {6361,6679}. Thus the +1 shifted triangular conjecture is false at n=41 despite the unequal effective orders. The literal conjecture is unaffected because 6679 is the first prime of the next literal block.

**One-low obstruction with a high DAG.** The 24 consecutive primes [2857,3061], ranks 414..437, have W=204 and active (prime, effective order) pairs (2857,102), (2971,110), (3061,204). The half-span H consists of the latter two; there is no H-internal edge. The low core is the singleton 2857, but K=[0]. Here 2857 and 3061 are mutual neighbors (their gap is 204); the midpoint 2959=11*269 is not prime. This is a concrete obstruction to a universal one-low determinant-one theorem.

**One-low obstruction even with no full duplicate columns.** The 1083 consecutive primes [5579617,5596223], ranks 385871..386953, have W=16606 and exactly two active primes with h<=W: 5579617 (h=874), 5596223 (h=16606). All effective orders in the entire window are pairwise distinct. The full support of the lower-order column is {5579617,5588357,5595349,5596223}; the full support of the high-order column is {5579617,5596223}. All other columns are distinct unit columns. Consequently *all full columns are distinct*, yet the active principal matrix is the 2-by-2 all-ones matrix. The high graph has just one vertex; the half-span low core has one vertex; its Schur/forest matrix is K=[0] and the determinant is zero. This demonstrates that testing distinct full columns, even with distinct orders and a single low vertex, is insufficient.

**Odd wheel-forced SCC.** The consecutive-prime interval [1282661,1923991], ranks 98802..143690, span 641330, contains a directed cycle

    1282661 -> 1923991 -> 1539193 -> 1282661

with respective target orders h(1282661)=256532, h(1923991)=641330, h(1539193)=384798. The first exceeds W/3 and is coprime to 3; the other two exceed W/2. Every column on the cycle has exactly its own prime and predecessor in its full support. This is therefore a source SCC of odd length three, with determinant factor 2, making the full determinant even. No claim is made that the full determinant is 2 rather than another even integer or zero. The example proves that the enhanced forced region cannot be treated as bipartite.

These are obstructions to broad structural routes, not evidence that the actual source has a counterexample. An adequate universal proof must use some genuinely stronger arithmetic/prime-index input, not just half-span acyclicity, absence of equal effective orders, distinct full columns, or small low-core size.

## Reproduction and formal boundary

- [wheel_forest92.py](../sims/wheel_forest92.py) uses a deterministic Eratosthenes sieve through 5596223, exact factorization of p-1 and modular order stripping with minimality assertions, exact rank slices, exact supports, and fraction-free Bareiss determinants. It independently verifies all four certificates above. The generic forest implementation additionally agrees with Bareiss on every unit-diagonal binary matrix of sizes 1..4 and every admissible F, including cycles. This is a finite validation of the implementation, not the proof of Theorem 1.
- [WheelForest92.lean](../sims/WheelForest92.lean) checks exact step size, mod-3 exclusion, midpoint compositeness, the row-subtraction identity, preservation of other forest columns, depth-sign recurrence, basin cancellation, and half-step sign. The full determinant proof is the elementary argument above, not a claim that the Lean file contains a determinant library.
- [ShiftedBlock92.lean](../sims/ShiftedBlock92.lean) proves the equivalence of its square-root trial divisor test and primality; kernel-reduces the entire shifted rank list and the equality of the two literal source-definition columns (direct modular powers, not the effective-order shortcut); proves membership, distinctness, and the two order certificates. The rank-list, column-equality and modular-power declarations use no axioms. The trial-test equivalence and membership declaration use only standard Lean axioms. The mathematical implication of equal distinct columns is elementary linear algebra.
- Both files ran locally with Lean 4.36.0-rc2 (b35cb10c), --trust=0 -DwarningAsError=true, no sorry or native_decide. All declarations passed. The Python script passed independently. No change to the original verified-problem count.

- [PrimeBlockMod3Sign92.lean](../sims/PrimeBlockMod3Sign92.lean) kernel-checks the two-color path parity, even-cycle implication, exact signed exit-path sum, and nonnegative 3-divisible-target column formula. Lean 4.36.0-rc2 with `-DwarningAsError=true` passes; printed dependencies are only the standard `propext` and `Quot.sound` axioms.
- [mod3_sign_coherence92.py](../sims/mod3_sign_coherence92.py) independently builds exact multiplicative orders and forest contractions on 3,993 consecutive-prime windows (primes 5 through 1,200; lengths 3..24). It checks 10 even forced cycles, 155,308 general contracted-entry identities, and 137,185 D-column nonnegativity instances. This is reproducibility evidence for the implementation, not a universal proof.

## Remaining precise route

For the literal triangular index intervals, prove the forced-column graph acyclic and the residual branching-core determinant one (or exhibit a literal counterexample). Actual active indegree and the wheel reduce the residual core further than the half-span threshold. A single residual vertex requires an exact equality of even and odd return counts; the certificates show why neither unique effective orders nor the one-low hypothesis alone implies it. The source's index offset is not a harmless normalization.
