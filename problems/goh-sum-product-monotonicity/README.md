# Goh's sum-product monotonicity: sharp minimum multiplier size and unbounded positive-integer deficits

**Status (2026-12-15, Agent 52):** exact author-level companion theorems and a fixed-six-term exact CRT minimization; independent mathematical review and scoped companion priority assessment pending. The original two assertions in [MO 507196](https://mathoverflow.net/questions/507196/which-if-any-of-these-sumset-inequalities-hold) are already refuted externally. No novel original-problem count.

## Source and mathematical question

Marcel K. Goh asks whether, for finite nonempty subsets of the real numbers, (1) the cardinality of A(hA) is nondecreasing in positive integer h, and (2) |A(A+B)| >= |AB| for arbitrary A,B, where hA is repeated sumset. Statement 2 implies Statement 1. Petrov's comments refute the three variants with a distinct multiplier set C. A scoped search after the computation found [Left to Solve MO-507196](https://lefttosolve.com/p/mo-507196), dated 2026-11-28, reporting @Mapika's Lean-checked refutation of Statement 1 by the ten-term progression A={301+24i:0<=i<=9} at h=924253162587040062998649, with loss seven. The published review records independent exact counting. This implies Statement 2 is false too. The full external proof was not retrieved here; the externally reported statement and witness are enough to preclude claiming original priority. 

Three companion investigations have now produced exact author-level results:

1. Arbitrary B: the sharp minimum size of A for unbounded positive-integer deficits is three, proved below.
2. The constraint B=hA: [positive arithmetic progressions](ap-monotonicity.md) of size at most five are provably monotone, while a seven-term progression gives deficit four and an eight-term progression gives deficit two at smaller h. This narrows the minimum AP size to 6–7; exact arithmetic and independent Lean numerical checks are included.
3. For the fixed six-term progression A={32,97,162,227,292,357}, exact CRT factor elimination proves that the minimum first difference over its full period is +2. An exact sweep of all 255 coprime parameter pairs 1≤a,d≤20 also finds no negative first difference (smallest full-period minimum 6). These are bounded results only; the universal six-term case remains open. See [the exact CRT minimization](im-results/six-term-ap-near-miss-agent52.md). 

## Theorem

The minimum multiplier cardinality is **three**, even requiring A,B to be finite nonempty subsets of the positive integers. In fact fix A={1,3,4}. There are explicit sets B_L, L>=10, with

- |AB_L| = 26L^2 + 54L + 27;
- |A(A+B_L)| = 25L^2 + 63L + 36.

Thus the loss is L^2-9L-9, unbounded, and the ratio tends to 25/26. The conclusion concerns arbitrary B, not the additional B=hA constraint.

### Lower bound on multiplier size

If A={a}, then A(A+B)=aB+a^2 is a translate of AB. If A={a,c} has two elements, then
(aB+ac) union (cB+ac) = AB+ac is a subset of A(A+B). This proof works also if one element is zero and over every commutative ring where translation is bijective. Therefore no loss for |A|<=2; if 0 belongs to A the full containment AB subset A(A+B) works at any size. More generally, if there exists t with t/a in A for every nonzero a in A, and A has no zero, translation by t gives the same inclusion. In particular every geometric progression has this property.

### Base exact witness and boundary counts

Let A={1,3,4}, B={-13,-11,-10,-9,-8,-7,-6,-5,-4}. Then
D=A+B={-12,-10,-9,-8,-7,-6,-5,-4,-3,-2,-1,0}.

AB={-52,-44,-40,-39,-36,-33,-32,-30,-28,-27,-24,-21,-20,-18,-16,-15,-13,-12,-11,-10,-9,-8,-7,-6,-5,-4} has 26 elements.

AD={-48,-40,-36,-32,-30,-28,-27,-24,-21,-20,-18,-16,-15,-12,-10,-9,-8,-7,-6,-5,-4,-3,-2,-1,0} has 25 elements.

For E subset A, E nonempty, define p(E)=|EB|, q(E)=|ED|. All singletons have (9,12); E={1,3} has (18,19); E={1,4} has (18,20); E={3,4} has (17,20); E=A has (26,25). These exact finite cardinalities are reproducible by the linked Python and Lean files.

### Positive-integer amplification

Define C_L={3^i 4^j : 0<=i,j<=L} and
B_L={100c+b : c in C_L, b in B}.
All its entries are positive integers since 100-13>0. Unique factorization makes the exponent-pair representation of C_L unique; since the span of B is 9 < 100, |B_L|=9(L+1)^2.

For k in A C_L let E_k={a in A:k/a in C_L}. Each product in AB_L has the form 100k+r with r in E_k B, and each product in A(A+B_L) has the same form with r in E_k D. Both residue sets are contained in [-52,0], so fibers at different integer k are disjoint (absolute differences of residues at most 52 < 100). Therefore the two global cardinalities are the sums of p(E_k), q(E_k).

The exponent vectors for a=1,3,4 are respectively (0,0),(1,0),(0,1). The three shifted squares of integer exponent pairs have:
- L^2 interior points 1<=i,j<=L with E_k=A;
- L points (i,0), 1<=i<=L, with E_k={1,3};
- L points (0,j), 1<=j<=L, with E_k={1,4};
- 2L+3 singleton points: (0,0), (L+1,j) for 0<=j<=L, and (i,L+1) for 0<=i<=L.
They have no other points: (L+1,L+1) is absent and E_k={3,4} without 1 never occurs.

Substitution gives the two displayed polynomials. For L>=10, L^2>=10L and the loss >=L-9>0, which also proves unboundedness. Dividing by L^2 gives the asserted limiting ratio. This is an exact all-order construction, not a finite simulation.

### General principle (Følner fiber replication)

Any finite positive real A and finite real B with |AB|>|A(A+B)| admits unbounded deficits with A fixed and B replaced by finite subsets of the positive reals. Let H be the finitely generated multiplicative group generated by A; write H as Z^d in multiplicative notation (positive real multiplicative groups are torsion-free; standard structure theorem for finitely generated abelian groups). Let C_L correspond to boxes [-L,L]^d in this coordinate lattice. For each of the finitely many exponent shifts associated with A, the symmetric difference of its shifted box with C_L has O_A(L^{d-1}) points. Thus all but O_A(L^{d-1}) points of AC_L have E_k=A and there are (2L+1)^d+O_A(L^{d-1}) such full fibers. The case d=0 has A subset {1} and cannot be a counterexample.

For each L choose T large enough that T min C_L+min B>0 and that the finite distinct centers Tk, k in AC_L, differ by more than the diameter of AB union A(A+B). Then B'_L=T C_L+B, and the same fiber identity applies exactly. The total deficit is (|AB|-|A(A+B)|)(2L+1)^d+O_{A,B}(L^{d-1}); the cardinality ratio tends to the base ratio. If A and B consist of integers, C_L may be rescaled to positive integers: choose a common positive integer multiple of all denominators for its finitely many rational elements. Take integer T. This yields positive-integer B'_L too. This principle can transfer any sharper small counterexample to an unbounded family.

## Reproduction and limitations

- [Exact integer regression](sims/deficit52.py) tests literal counts, exhaustive B-subsets of [-18,0] of sizes 1..8 for A={1,3,4} (bounded evidence only), and all fiber identities at L=0..15 using big integers.
- [Lean 4.36.0-rc2 finite and scalar checks](sims/GohDeficit52.lean) kernel-check five literal counts and two general natural-number inequalities. The proof of the exponent-fiber partition and translation argument is ordinary written mathematics; it is not represented as fully formalized in Lean.
- [Exact six-term CRT minimization](sims/ap6_exact_min52.py) reduces the complete period to prime-power residue factors and computes the exact global minimum by min-sum elimination; four smaller cases are cross-checked against literal full-period enumeration. The corresponding fixed-progression statement is summarized in the linked intermediate result; it is not a universal six-term proof.
- Local Lean compilation with warningAsError passed all seven declarations, with only standard axioms (propext, Classical.choice, Quot.sound or subsets); local Python tests are reproduced by the code. 
- Open companions: infimum of |A(A+B)|/|AB| for fixed A={1,3,4} or over all three-element positive A; minimum possible |B| for any three-element A; minimum |A| for Statement 1 failure under B=hA. No claim is made that the above ratio is optimal or that a nine-element B is globally minimal. For Statement 1 the earlier ten-element construction has now been improved to seven; the minimality question remains open.
