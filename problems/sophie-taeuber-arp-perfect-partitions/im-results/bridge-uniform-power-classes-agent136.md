# Uniform bridge-chain obstruction, finite power classes, and effective D<=10 sieve

Agent136, 2026-12-15. Author-level arithmetic results and application to Roldán Q10.2. No change in original-problem count. The general fixed-defect conjecture remains open.

The qualitative single-square-class result is related to Chea Luke Berg, "On Fixed-Diameter Quasi-Progressions of Integer Squares", hexagon:2612.00991v1 (2026-12-09; indexed text inspected; direct PDF rendering was unavailable). That source asserts the square quasi-progression bound, so no novelty or original-solution credit is claimed for the square-only specialization. The following finite-affine-power-class extension is reconstructed in full, independently of access to that manuscript. Broader external priority remains unassessed. The effective D<=10 certificate below is a separate finite proof using Fermat's four-square theorem and van der Waerden.

## 1. Uniform finite-affine-power quasi-progressions

**Theorem.** Fix D>=0 integral, finitely many triples (c_l,d_l,k_l) with c_l>0 and d_l rational, c_l rational, and integer k_l>=2. Let

    S = union_l { c_l x^k_l + d_l : x an integer >=0 } intersect Z.

There is L=L(D,S) such that every strictly increasing integer sequence b_0,...,b_N in S with

    A <= b_(i+1)-b_i <= A+D  (A a positive integer)

has N<=L. The bound is uniform in A, b_0, and the magnitude of the terms. The proof of existence is ineffective (Faltings). In particular it applies to any fixed finite union of positive square classes, shifted square classes, or integer quadratic polynomial value sets on their increasing nonnegative branches.

### 1.1 Bounded-step collinearity

We first prove a self-contained bounded-step integer graph lemma. If E_i is an integer sequence on i>=0 with bounded consecutive increments, then its graph contains arbitrarily many collinear points.

Suppose no line has k points. For every rational slope a/b (b>0 integral), the integer sequence F_i=bE_i-ai has each level appearing at most k-1 times. Its steps have bounded size (for fixed a,b). Therefore |F_i| tends to infinity and its sign is eventually constant: infinitely many sign changes would visit a bounded interval infinitely often. Since E_i/i is bounded, if its liminf and limsup differed, a rational strictly between them would give infinitely many sign changes. Thus E_i/i converges to some lambda.

Choose integers a,b with b>0 and |b lambda-a|<1/(8k), by rational approximation (also possible when lambda is rational). For all sufficiently large i, |F_i|<=i/(4k). Among indices ceil(N/2),...,N there are at least N/2 values in the integer interval [-N/(4k),N/(4k)], containing at most N/(2k)+2 integers. With multiplicity at most k-1, there are fewer than N/2 values for large N, a contradiction. The same lemma holds for rational E_i with bounded common denominator and bounded increments by clearing the denominator.

### 1.2 Compactness and first fixed curve

Assume sequences with arbitrarily many terms exist. Their gaps have the form A+e_i, e_i in {0,...,D}; choose one power-class label l_i per term. By the infinite finitely branching prefix tree (König's lemma), there are infinite sequences of labels l_i and defects e_i whose every prefix occurs in sequences of arbitrarily large length. For each n choose such a sequence containing at least the first n indices. Write

    b_(n,i)=B_n+i A_n+E_i, E_0=0, E_i=sum_(j<i)e_j,
    b_(n,i)=c_(l_i) x_(n,i)^k_(l_i)+d_(l_i).

We can take A_n tending to infinity along a subsequence. Indeed a bounded A_n would bound each consecutive gap. Among the final s+1 terms, where s is the number of labels, two have the same label and their difference is at most s(A_n+D). Both values tend to infinity as the number of terms grows (S is bounded below and gaps >=1). For a fixed class, consecutive distinct values c x^k+d have gaps tending to infinity, uniformly over the finitely many labels. This contradicts bounded A_n. Pass to a sequence with unbounded length and A_n -> infinity.

Set E'_i=E_i-d_(l_i). It has bounded steps and a fixed common denominator. By the lemma, and the finite number of labels, choose arbitrarily many collinear points of a single label. Fix such a label (c,d,k) and m distinct indices i_j on one line E'_i=mu i+nu, with m a multiple of k, m>=6 for k=2, m>=2k for k>=3. For all sufficiently large n,

    c x_(n,i_j)^k=(A_n+mu)(t_n+i_j),
    t_n=(B_n+nu)/(A_n+mu).

Multiplying these identities gives rational points on the fixed superelliptic curve

    c^m y^k=prod_j(t+i_j), y=prod_j x_(n,i_j)/(A_n+mu)^(m/k).

The polynomial has distinct rational roots; its smooth projective model has genus (k-1)(m-2)/2>=2 (the standard Riemann-Hurwitz formula, since k divides m). Faltings's theorem implies finitely many rational points and hence finitely many t_n. Restrict to an infinite subsequence with t_n=tau, a fixed rational. Then

    B_n=tau A_n+B, B=tau mu-nu.

### 1.3 Second fixed curve and sparse classes

For every fixed sufficiently large i, tau+i>0. Define H_i=(B+E'_i)/(tau+i). The original identities become

    c_(l_i) x_(n,i)^k_(l_i)=(tau+i)(A_n+H_i).                 (1)

The numbers H_i take only finitely many values. Otherwise some one label (c,d,k) has infinitely many distinct H_i. Choose m of those with distinct H_i as above; multiplying (1) gives rational points with t=A_n and y=prod x on the fixed curve

    c^m y^k=prod_j(tau+i_j) prod_j(t+H_(i_j)).

Again the genus is >=2 by separability and k|m. Faltings contradicts A_n -> infinity.

Now group indices by the finite pair (label,H_i). For two fixed indices in one group, take n large enough for both and with A_n+H_i>0. Dividing (1) shows (tau+i)/(tau+j) is a rational kth power, where k is that label's exponent. Writing tau=u/v with v>0 integer, the positive integers u+vi in this group therefore have the same kth-power-free part (prime exponents modulo k). Among indices <=N a fixed such class has only O(N^(1/k)) members. The finite union of these groups, each k>=2, cannot contain every sufficiently large index. Contradiction.

This proves the theorem, including varying finite exponents and rational offsets. It requires the standard Faltings theorem and the elementary genus calculation; no conjectural uniformity or effective bound on rational points is assumed.

## 2. Application to bridge chains

In the exact A104 bridge geometry, a sequence of complete full-chord same-side cuts has right-cap areas B_i with B_i+n^2=z_i^2, z_i integer in [n,2n]. Successive cap losses are actual positive cell masses in [A,A+D]. Read the square values in increasing order and apply Section 1 with c=1,d=0,k=2. A same-side bridge chain has uniformly bounded length depending only on D, independently of n or r. A chain spanning both sides is split into at most two same-side subchains plus a constant central margin.

Combined with the A97 exact visibility extraction, any extracted bridge lane satisfies r<=C_D(W+1)^2 (or the trivial r<=C(W+1)^3). In particular if the strict-generic reciprocal graph is a tree, W is bounded absolutely and no complete h>=2 corridor can occur. Hence r is bounded in this whole tree subclass at fixed defect. Applying the existing fixed-piece sparsity theorem (A90/A115) excludes that subclass on density-one prime sides for each fixed D. These deductions use the stated exact geometry and fixed-piece count, not the analytic square theorem. Other graphs, including long wedge lanes, remain.

## 3. Effective square-only bound at D<=10

The following is independent of Section 1, so it avoids Faltings and gives an effective absolute length bound.

For positive integer A let a descending chain of distinct squares have successive differences A+d_i, 0<=d_i<=10. Form the directed labelled graph on the 12 square residues modulo 64. From a square residue s include an edge with label d in {0,...,10} to t=(s-A-d) mod64 whenever t is square. Fix A mod64. Every actual chain gives a graph path. A path visits each strongly connected component (SCC) at most once in the condensation DAG.

**Affine SCC.** Call a component affine if there are rational lambda and vertex potentials phi such that every internal directed edge s -> t of label d has

    d=lambda+phi(t)-phi(s).

An internal chain segment then has summed gaps over a subinterval of length k equal to k(A+lambda)+phi(end)-phi(start). If four vertex positions in equally spaced index arithmetic progression have the same residue, their four actual squares are in arithmetic progression. Fermat's classical theorem forbids four distinct integer squares in arithmetic progression. Thus by van der Waerden, an affine component of q vertices contributes fewer than W(q,4) vertices, at most W(q,4)-2 internal edges. Here W(q,4) is the q-color van der Waerden number for length 4; the classical effective existence proof suffices.

Affine feasibility is decided exactly by a directed rooted spanning tree inside the SCC: let depth(v) be its edge depth and c(v) the sum of labels from root. Then phi(v)=c(v)-depth(v)lambda up to a constant. For every edge the constraint is

    (1+depth(s)-depth(t)) lambda=d+c(s)-c(t).

The finite rational linear system is consistent iff all nonzero-denominator equations give the same ratio and all zero-denominator equations have numerator zero. This is checked by exact cross multiplication. A singleton with no internal edge is affine as well.

**Nonaffine SCC.** Exhaustively enumerate internal paths starting at every vertex, pruning only by these two necessary conditions.

1. No additive cube in the defect word: three consecutive blocks of equal positive length and equal defect sum would give four distinct actual squares in arithmetic progression (their gap sums are equal, including the common A part). For cumulative defect sums, every appended letter is checked against every newly completed such triple.
2. For each auxiliary modulus m and each residue of A mod m, maintain a bitset of possible current square residues. Initially all square residues are allowed. On appending d, rotate the bitset by subtraction of A+d modulo m and intersect with the square residues. If all A residues for any one modulus are empty, this path is impossible. The moduli are independent necessary filters; no unsupported CRT sufficiency assumption is used.

The exact C++ program [bridge_defect_scc136.cpp](../sims/bridge_defect_scc136.cpp) uses auxiliary moduli
3,5,7,9,11,13,17,19,23,25,27,29,31,37,41,43,47,49,53,59,61.
For all 64 choices of A mod64, the run

    g++ -O3 -std=c++17 bridge_defect_scc136.cpp -o bridge_scc
    ./bridge_scc 10 64 150 10000000 21

exhausted every nonaffine component, with exact aggregate output

    RESULT D 10 B 64 primes 21 max 45 aff 12 nodes 8775372 EXHAUSTED

Here "primes" is only the historical output label; the list includes odd prime powers. The maximum length of an admissible internal path in any nonaffine component is 45 edges; maximum affine component size is 12. The search caps are safety limits, not accepted leaves: any cap hit reports INCOMPLETE, exits nonzero, and gives no theorem. In the stated run no cap was hit. Exact integer arithmetic, local execution complete; independent CI triggered from the reusable agent branch.

The full chain traverses at most 12 SCCs and at most 11 between-component edges. Consequently

    number of gaps <= 12 max(45,W(12,4)-2)+11.

The same applies to every D<=10 by containment of the allowed defect band. This is effective (though deliberately very nonoptimal), uniform in A and the squares' sizes, and does not rely on the qualitative proof. A preliminary D<=9 computation with base32 and 12 prime filters had max nonaffine length42 and max affine size5, giving a smaller corresponding bound, but the committed D10 test alone suffices for the stated theorem.

For defect 11 and above the present bounded search has not established exhaustion in all classes. No claim follows from incomplete runs.

## 4. Relation to wedge rigidity and evidence scope

The separate [anisotropic direct wedge theorem](anisotropic-direct-wedge-agent136.md) handles complete actual wedges of every height in a growing-population regime. The algebra of its cap contradiction has now been checked in Lean 4.36.0-rc2: [HexWedgeAlgebra136.lean](../sims/HexWedgeAlgebra136.lean) exact blob eca10fc52eb5c78d6c4f91ff8d1a8de005aa0a25. The coefficient convolution, leading two binomial-shift terms, positive leading coefficient of square difference, arbitrary finite-list nonaffine cap theorem, and telescoping identity pass strict kernel checking with --trust=0 --error=hasSorry -DwarningAsError=true, using standard axioms only. This does not formalize the analytic majorant/bootstrap, geometric bridge, Faltings, or the effective C++ enumeration.

Independent review requested for both arithmetic arguments and for the geometric tree corollary; no claim to solve unrestricted Q10.2 or to establish novelty of the classical square-only qualitative statement.
