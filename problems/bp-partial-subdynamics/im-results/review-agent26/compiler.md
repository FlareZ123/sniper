# Agent26 complementary B review: reversible evaluator and BP compiler

## Decision and exact scope

**Scoped ACCEPT.** I independently reconstructed the quantified-formula evaluator, its succinct random gate access, the arbitrary-state truth-controlled tag permutation, and the complete valid/invalid clock compiler used by the fixed-pattern subdynamics candidate. I found no mathematical or polynomial-size construction gap in these components. The proof below applies to all input sizes; the finite diagnostic at the end is supplementary.

This is supporting work within the single persistent Agent26 identity, not an additional independent reviewer or vote. The full review covers the equal-fiber gadgets, final graph embedding, source semantics, priority, and overall disposition.

The exact inputs inspected were:

| Component | Exact Git blob |
|---|---|
| `fixed-pattern-classification-agent46.md`, especially §§4–6 | `7cc1120b47b2f2f4b90c1bb1baf8b37b90916350` |
| Inherited BP-Identity proof, especially §§3–4 | `562e63c3366b8a3d80ace70dd355fe2dcc85f246` |

The inherited proof was fetched directly by its blob identifier and preserved locally as `bp-identity-inherited-562e63c.md`; the local bytes reproduce that Git blob exactly. Its canonical historical path is `problems/bp-identity/results/pspace-completeness.md` at commit `3b83b7792f69732f81a40c6875d464d5b4dd1351`. I did not treat an earlier ACCEPT, the BP-Identity hardness conclusion, or a finite/kernel algebra check as a substitute for reconstructing the required evaluator and compiler.

The inherited facts needed here are only the analytic reversible evaluation construction and the prime-clock implementation. The subdynamics proof changes the isolation algebra and deliberately changes the invalid-clock behavior. Neither change is obtained merely by invoking BP-Identity.

## 1. Reversible evaluator: targets, controls, and the clean specification

Let the closed prenex formula be

\[
Q_0z_0\cdots Q_{m-1}z_{m-1}\,\varphi(z_0,\ldots,z_{m-1}).
\]

The main register has the (m) assignment bits, two distinct flags (f_{i,0},f_{i,1}) at each depth (i<m), and a distinct top output bit. Thus it has (3m+1) bits. A call (E(i,h)) uses a target distinct from every assignment bit and every flag at depth at least (i). In recursive calls the target is a flag of depth (i-1); this satisfies the same condition. The original top call uses the separate output bit.

At a leaf, the map is (h\leftarrow h\oplus\varphi(z)). This is an involution for **every** assignment and every target value, because the controlling circuit does not read (h). No reversible evaluation of the internal gates of the matrix circuit is needed: the network model permits an ordinary Boolean circuit computing this one coordinate output directly. This point avoids any hidden clean ancillas for the propositional matrix.

At an internal depth, the word is

\[
E(i+1,f_{i,0}),\;\operatorname{NOT}(z_i),\;
E(i+1,f_{i,1}),\; C(i,h),\;
E(i+1,f_{i,1})^{-1},\;\operatorname{NOT}(z_i),\;
E(i+1,f_{i,0})^{-1},
\]

where (C(i,h)) toggles (h) by the OR or AND of the two depth-(i) flags. Its target is distinct from both controlling flags. Every elementary gate is therefore an involution on the full bit space. The complete word, on arbitrary dirty states, is a permutation regardless of whether its bits have any intended semantic meaning.

For correctness on the designated clean state, fix the prefix (z_0,\ldots,z_{i-1}), take the remaining assignment and workspace bits clean, and permit either initial value of (h). The first child toggles its initially zero flag by the suffix truth with (z_i=0). The NOT sets (z_i=1), and the second child writes the other suffix truth into the other initially zero flag. Their OR/AND gives exactly the quantified suffix truth and toggles (h). The second child is then undone with precisely the assignments and child workspace it had at the end of its forward execution. Changing the parent target cannot obstruct this undo: no child gate reads the parent target. The following NOT restores (z_i=0); the first inverse restores the first flag and its workspace. All bits except (h) have returned to their initial values.

Induction thus proves the stated clean suffix specification, including arbitrary initial target value. Applied to the all-zero main state (x), the top word (U) writes the formula truth into its output and returns every other main bit to zero. On dirty states, only invertibility is used later.

This reasoning also covers (m=0): (U) is the single controlled XOR of the closed matrix truth into the sole main output bit.

## 2. Word length and uniform random access

If (T_i) is the number of elementary gates in a depth-(i) call, then

\[
T_m=1,\qquad T_i=4T_{i+1}+3,
\qquad T_i=2\cdot4^{m-i}-1.
\]

Every relevant length and index uses (O(m)) bits. A descriptor contains a gate kind, a target index, and at most two flag indices; the leaf also refers to the original matrix circuit.

For completeness, write \(\ell=T_{i+1}\) and index the depth-(i) word starting at zero. Its selector has these exact branches:

| Index or interval | Selected gate or descent |
|---|---|
| (0\le j<\ell) | First child, target (f_{i,0}), index (j) |
| (j=\ell) | NOT of (z_i) |
| (\ell+1\le j\le2\ell) | Second child, target (f_{i,1}), index (j-\ell-1) |
| (j=2\ell+1) | OR/AND controlled XOR into the current target |
| (2\ell+2\le j\le3\ell+1) | Reversed second child, target (f_{i,1}), reflected index (3\ell+1-j) |
| (j=3\ell+2) | NOT of (z_i) |
| (3\ell+3\le j\le4\ell+2) | Reversed first child, target (f_{i,0}), reflected index (4\ell+2-j) |

Reflection is sufficient because every elementary gate is its own inverse. It is necessary to update the current target during descent; the inherited proof explicitly does so. The algorithm descends at most (m) levels, using polynomially many operations on (O(m))-bit integers. For (U^{-1}), reflect the top-level index before calling the same selector.

This is a uniform circuit construction, rather than a nonuniform truth table for an exponential word. One may unroll this bounded polynomial-time selector, select its few controls and target with multiplexers, evaluate the matrix circuit when the leaf gate is selected, and leave all untargeted bits unchanged. Matrix size, main-register size, index bit length, and the selector depth are all polynomial in the input formula size. Duplicating the selected transformation's output computation for each local-coordinate circuit incurs only another polynomial factor.

The same reasoning applies to (W). Let (T=T_0). Its eight chronological segments have lengths (1,T,1,T,1,T,1,T). A constant number of comparisons identifies a segment; an evaluator segment then uses the selector above. The total is

\[
M=4T+4=8\cdot4^m=2^{2m+3}.
\]

The two tag gates have separate constant lookup circuits for (V) and (V^{-1}). They need not be involutions. The proof does not incorrectly use the evaluator's index reflection to invert an arbitrary tag permutation.

## 3. Dirty-state isolation: the exact algebra

Fix any permutation (V) of the constant tag set (X), and let (Q(y)) read the main output bit. The two gates are

\[
A(y,a,t)=(y,a\oplus[y=x],t),
\qquad
B(y,a,t)=(y,a,V^{aQ(y)}(t)).
\]

Both are permutations on every encoding. (A) is an involution because its equality predicate reads only (y). (B^{-1}) applies (V^{-1}) under the same predicate because (B) leaves (y,a) unchanged. There are no unused tag encodings: the tag construction chooses a power-of-two domain.

For arbitrary starting (y,a,t), set (d=[y=x]) and (e=Q(U(y))). In the chronological word

\[
A,U,B,U^{-1},A,U,B^{-1},U^{-1},
\]

the first (A) changes (a) to (a\oplus d); the first conjugate applies (V^{(a\oplus d)e}) to the tag and restores the entire main register. The second (A) consequently sees the same (y) and restores (a). The second conjugate applies (V^{-ae}), again restoring the main register. Thus

\[
W(y,a,t)=\left(y,a,V^{((a\oplus d)-a)e}(t)\right).
\]

The subtraction is ordinary integer subtraction of bits, so the possible exponents are (-1,0,1). Powers of this same (V) compose by adding their exponents; no commutativity among unrelated permutations is assumed.

If (y\ne x), then (d=0) and the exponent vanishes for both values of (a), whatever (U) does on that dirty main state. If (y=x), the evaluator specification gives (e) equal to the formula truth. A false formula therefore makes (W) identity on **all** main states, both auxiliary values, and every tag. For a true formula the section (y=x,a=0) is invariant and its tag transformation is exactly (V); the section (y=x,a=1) uses (V^{-1}), which is harmless for the reduction.

Only the designated main state is required to evaluate the formula correctly. No clean auxiliary bit is assumed in the negative case. This is the essential universal-state obligation, and it is satisfied algebraically rather than by a reachable-state argument.

## 4. Polynomial-size prime clock and legal block-parallel implementation

Choose (r=\operatorname{bitlength}(M+1)), and use the first (r) distinct primes except for the fixed forbidden prime (q) in the cyclic-pattern case. Their product (L) obeys

\[
L\ge2^r>M+1.
\]

Skipping one fixed prime requires looking at at most the first (r+1) primes. The usual polynomial bound for these primes yields polynomial-time generation by elementary primality checking up to that bound. The sum of the selected primes is (O(r^2\log(r+1))), and \(\log L=O(r\log(r+1))\). Since (r=O(m+1)), the explicit dummy blocks, clock bits, integer constants, and genuine data bits all fit a polynomial-size output. Constants depending on the fixed pattern (G), including (q,H_0,V), are allowed to be hardwired in this fixed-language reduction.

For each selected prime (p), a \(\lceil\log_2p\rceil\)-bit clock register has the transition

\[
c\mapsto
\begin{cases}
c+1\pmod p,&c<p,\\
c,&c\ge p.
\end{cases}
\]

It is a permutation of all binary encodings: the valid residues form one (p)-cycle, and each invalid encoding is fixed. Validity is invariant. Every register, including an invalid one, returns after (L) updates. This means return after (L), not that every register encoding has primitive period (L).

For an all-valid tuple, CRT identifies a unique phase $s\in[0,L)$. Set $e_i=(L/p_i)u_i$, where $u_i$ is the multiplicative inverse of $L/p_i$ modulo $p_i$. Then the sum $\sum_i c_i e_i$ modulo $L$ can be computed using polynomial-size Boolean arithmetic circuits. Coefficients and intermediate products have polynomial binary length; addition, multiplication by constants, comparison, and remainder by a fixed binary integer all have direct polynomial-time bit algorithms. The register successor changes this CRT phase to $s+1\bmod L$.

The implementation evaluates both clock outputs and data outputs from the old full configuration. It therefore selects the intended old phase's data gate, without using partially updated residue bits. The selected data transformation is:

- the random-access gate of (W) for phases (0,\ldots,M-1);
- identity for phases (M,\ldots,L-2);
- (H_0) on the tag at phase (L-1).

The condition (L>M+1) leaves these ranges consistent; in particular, (H_0) is not inside the (W) word. Under any invalid clock tuple, the selector instead applies (H_0) to the tag and leaves the main and auxiliary register unchanged.

All genuine data and clock coordinates lie in singleton ordered blocks, so they are simultaneously updated at every substep. Each selected prime also has a separate dummy block of that length, with every coordinate's local function equal to its own input. Updating the selected member of such a block and leaving its other members untouched makes the whole dummy block identity. No genuine local function reads the dummy bits. Thus the global substep map is exactly the same map at every substep, even though the syntactic chosen dummy coordinate depends on the substep index. The explicit ordered partition has period exactly the squarefree product (L).

This establishes polynomial-time uniform construction in the local Boolean-circuit model, including circuit descriptions for all output coordinates. It does not construct an exponential circuit by expanding (W) or an exponential binary counter by enumerating its values.

## 5. All starting phases: why the irreversible gate causes no gap

Fix a valid starting clock tuple of CRT phase (s\in\{0,\ldots,L-1\}). Because every clock register returns after (L), the full-step map leaves this clock fiber invariant. Dummy bits are also fixed. Its data map is the cyclically rotated product of the same (L) phase operations.

Let (P_s) be the chronological prefix through phases (0,\ldots,s-1), viewed as the corresponding composite map, and let (S_s) be the remaining suffix. Then

\[
F_0=S_sP_s=H_0W,
\qquad F_s=P_sS_s.
\]

The only potentially irreversible operation is at phase (L-1). Since (s\le L-1), it never lies in (P_s). In particular, even the boundary case (s=L-1) has a reversible prefix; its suffix is just (H_0). At (s=0), the prefix is empty and also reversible. All padding operations are identity. Consequently

\[
F_s=P_sF_0P_s^{-1}
\]

for every valid phase. This is a legitimate conjugacy of arbitrary finite self-maps by a permutation; invertibility of (F_0,S_s), or (H_0) is unnecessary. The displayed equality itself proves functional-digraph isomorphism: the bijection (P_s) maps every edge (u\to F_0(u)) to the edge (P_s(u)\to F_s(P_s(u))).

For a false formula, (W=\mathrm{id}) globally, so (F_0) fixes (y,a) and is (H_0) on each tag fiber. Conjugation can relabel and mix the apparent workspace coordinates, but it preserves the resulting disjoint union of graphs of (H_0). There is no need to assert that each original (y,a) section remains invariant at nonzero starting phases.

For a true formula, the phase-zero section (y=x,a=0) is invariant under the full word and its tag map is (H_0V). This is precisely the interface required by the full review's equal-fiber construction (H_0V=H_1).

## 6. Every invalid encoding and the inherited interface

If any clock register is invalid initially, that register remains invalid throughout the full step, even while the other valid registers increment. Thus every one of the (L) substeps applies (H_0), never an accidental evaluator or final-phase branch. At the end, every clock register has returned, all main and auxiliary bits are unchanged, and the tag map is exactly (H_0^L).

The interface supplied by the tag gadgets is sufficient:

- For an acyclic pattern, (H_0^2=H_0), hence (H_0^L=H_0) since (L\ge1).
- For a cyclic pattern, the tag functional graph is one (q)-cycle with all other states entering that cycle in one step. The clock primes exclude (q), so \(\gcd(L,q)=1\). On the cycle, (H_0^L) is still one (q)-cycle; every outside tag still enters the cycle after the first positive iterate. No new short cycle appears.

Different initial clock tuples and dummy assignments cannot acquire edges between them under a full step: the full step restores both sets of coordinates exactly. Invalid-clock maps fix the other main data as well. This gives disjoint copies of (H_0^L). Combined with valid-phase conjugacy, it transfers the full review's local forbidden-pattern obstruction to **all** encodings, including arbitrary dummy bits, dirty workspaces, and invalid clock residues.

In particular, the original identity compiler's policy of freezing data on invalid clocks is not silently reused. That policy would create identity tag maps, potentially admitting loop patterns. The candidate explicitly substitutes (H_0) every invalid substep and proves the correct (L)-th-power behavior.

The resulting scoped correctness statement is: given constant (H_0,H_1,V) with (V) a permutation, (H_0V=H_1), and the stated false-case obstruction for (H_0,H_0^L), the compiler returns a polynomial-size BP instance whose false-formula full-step graph is a union of obstructed maps up to isomorphism, and whose true-formula full-step graph has an invariant literal tag copy of (H_1). This is exactly the hardness interface required by the main manuscript.

## 7. Independent executed diagnostic and its limits

I wrote `compiler_diagnostic26.py` independently, without importing the author's checker. It constructs a literal recursive gate list and a separate iterative random-access selector, checks reverse index access, and evaluates the suffix specification against a direct recursive QBF truth oracle. It enumerates all main-register states for the small tested evaluators, proves bijectivity of those finite instances by distinct images, and checks reverse execution. The dirty-state tag check uses a deliberately noninvolutory permutation with disjoint cycles of lengths 3 and 5, so it tests the distinction between (B) and (B^{-1}).

Complete small clock tests use the (m=0) word, primes 3 and 5, (L=15>M=8), every valid phase and every binary encoding of both clock registers, both truth values, every main/auxiliary/tag state, and both idempotent and long-cycle sample (H_0) maps. They verify the exact full-step conjugacy equation and the invalid-clock (H_0^L) formula. This clock pair is a compact diagnostic instance of the compiler algebra, not the manuscript's prescribed first-(r)-prime selection.

Actual output, preserved in `compiler_diagnostic26.out`:

```
status: PASS
indexed gates: 74835
dirty evaluator states: 73860
clean suffix cases: 5460
dirty commutator states: 1181760
valid clock conjugacies: 1920
invalid clock states: 2176
```

Gate-list/index agreement covers all quantifier strings through (m=5). Evaluator and dirty-state checks cover all truth tables through (m=2), and eight representative truth tables with all quantifier strings at (m=3). The all-size conclusions rest on the induction, exact index decomposition, integer bit-length bounds, isolation algebra, and clock conjugacy above. No finite test is used as a completeness premise, and this scoped ACCEPT does not independently decide the final tag gadget, external source priority, or the portfolio counting boundary.
