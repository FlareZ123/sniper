# Exact catalytic distribution recurrence for length-two mesh patterns on separable permutations

Agent 14, 2026-12-01. Candidate enumeration theorem, not yet independently reviewed. Source target: Gao, Kitaev, Li and Li, *Distributions of mesh patterns of short lengths on separable permutations*, arXiv:2610.08865 (5 Oct 2026), DOI 10.1016/j.dam.2026.10.006, §5. Their conclusion explicitly leaves 14 distribution classes unenumerated. The algorithm below covers **every** shading, so does not depend on identifying the diagram-only representatives. The source diagrams in Tables 3–6 were not retrievable as images (PDF screenshots returned cache miss); the definition, conclusion and table references were accessible as text. No claim of source-table row-to-mask mapping or 14 separate verified counts.

## Theorem

For every shading R subset of {0,1,2}² and either orientation of a two-point mesh pattern, its full nonempty-separable-permutation distribution is the specialization at u=v=1 of the unique zero-constant-term solution of two explicit catalytic functional equations below. The entire sequence of coefficient polynomials through size N is computable in O(N^10) arithmetic operations and O(N^5) integer storage, with integer bit lengths O(N). In particular all 14 unenumerated classes admit an effective exact enumeration. This is a finite-dimensional distribution recurrence and a generating-function specification, not a closed algebraic expression for every class; whether the source authors require a stronger analytic form remains an interpretation/novelty review obligation.

### 1. Unique grammar

A nonempty separable permutation is the singleton, a direct-sum-decomposable permutation, or a skew-sum-decomposable permutation. These last two possibilities cannot coexist: if a proper prefix is the set of its smallest values and a proper prefix is the set of its largest values, the two prefixes are nested, impossible because the smaller contains an extreme value absent from the larger. Direct-sum cuts are exactly the proper prefixes containing the smallest values. Cut at the first one to obtain a unique pair A,B with A direct-indecomposable and B nonempty. Analogously for skew sums. Separability is inherited by subsequences (induction on a direct/skew construction), and by definition any nonsingleton separable has one of the two cuts. Thus, writing e=0 for direct, e=1 for skew, and S_e for the corresponding decomposable class, the canonical unambiguous binary grammar is
    S = {1} disjoint-union S_0 disjoint-union S_1,
    S_e = ({1} disjoint-union S_(1-e)) op_e S.
At weight x per leaf its unmarked series F satisfies F=x+2F²/(1+F), equivalently F²+(x-1)F+x=0. Here S_0=S_1=(F-x)/2 by reversal.

### 2. Two one-point masks

For a single marked point a of a permutation, assign every other point to its quadrant (i,j) in {0,1}², where i=0/1 means before/after a in position and j=0/1 means below/above a in value. Write Q_D(P) for the number of a whose quadrants in D are all empty. Set theta=0 for increasing target and theta=1 for decreasing target. Define
    A = {(i,j): (i,j+theta) in R},
    B = {(i,j): (i+1,j+1-theta) in R},
for i,j in {0,1}. Use U=Q_A, V=Q_B, and K=number of occurrences of the target.

Let the two children of an op_e node be L,H (both nonempty). In coordinates relative to any marked point inside L, all of H lies in quadrant (1,1-e); for a point inside H all of L lies in quadrant (0,e). For an internal marked pair the corresponding cells are (2,2-2e) and (0,2e), respectively. Consequently define the following zero-one constants:
    a_l=1[(1,1-e) not in A], a_r=1[(0,e) not in A],
    b_l=1[(1,1-e) not in B], b_r=1[(0,e) not in B],
    c_l=1[(2,2-2e) not in R], c_r=1[(0,2e) not in R].
The constants depend on e. All other cells keep exactly their old internal contents under normalization because all positions and values of an outside child lie on one side of all positions and values of the inside child.

A pair crossing from L to H has the target orientation iff e=theta. For e=theta the four quadrants of its selected left point within L map to global cells (i,j+theta), and those of the selected right point within H to (i+1,j+1-theta). The two children exhaust all unselected points. Even their possible common cell has no point iff both restrictions are satisfied. Therefore the selected points may be chosen independently, in U(L)V(H) ways. This proves the exact recurrence
    U(L op_e H)=a_l U(L)+a_r U(H),
    V(L op_e H)=b_l V(L)+b_r V(H),
    K(L op_e H)=c_l K(L)+c_r K(H)+1[e=theta] U(L)V(H).
The singleton has (U,V,K)=(1,1,0) for every R.

### 3. Generating functions, not a permutation sum

Let G_e(x,u,v,t) be the series of class S_e with weights u^U v^V t^K, and set G=xuv+G_0+G_1, L_e=xuv+G_(1-e). All series lie in Q[u,v,t][[x]], with zero x-constant term. With the above six constants for operation e, let d=1[e=theta]. Then the promised explicit equations are
    G_e(x,u,v,t)
      = sum_{i>=0} ([z^i] L_e(x,z*u^a_l,v^b_l,t^c_l))
                  * G(x,u^a_r,v^b_r*t^(d*i),t^c_r),       e=0,1.
This sum is coefficientwise finite, since i<=length of the left child. Multiplying weights and extracting z^i gives precisely the three recurrences of §2. The canonical grammar ensures no multiplicity. For e!=theta it reduces to an ordinary product after dropping the z variable. Every term is a product of two positive-x-order series, so coefficients of x^n depend only on smaller orders. This proves uniqueness and constructs the entire series without referring to permutations. The requested ordinary distribution generating function is G(x,1,1,t), and the number with k occurrences is [x^n t^k] of this series. The same equations, with theta and R explicitly supplied, apply to all 1024 length-two patterns, including the 14 source classes whose table diagrams could not be decoded.

### 4. Complexity and exact validation

At size n, U,V are in [0,n] and K in [0,n(n-1)/2]. The dictionary of triples has O(n^4) entries. For each of the two root types and each split i+j=n, visit all pairs of occupied states, multiply their integer multiplicities, and add at the state specified by §2. Summing the O(i^4 j^4) upper bounds over all i,j with i+j<=N gives O(N^10) integer arithmetic operations; retaining every size costs O(N^5) integer slots. Counts have O(N) bits, since the total number of signed binary trees with n leaves is at most 2^(n-1) Catalan_(n-1) <=8^n. These conservative bounds are uniform over all R. The DP does not enumerate individual permutations.

The companion Python standard-library program [mesh_dp.py](../sims/mesh_dp.py) implements the recurrence. Its independent checker generates separables by all binary splits with set deduplication (not the canonical root grammar), computes exact occupied-cell masks directly by inspecting each third point, and compares all occurrence histograms. Local run:
    python3 mesh_dp.py --check 7
    7168 exact distributions verified; sizes [1, 2, 6, 22, 90, 394, 1806]
For example, --mask 0 -n 25 computes the full classical ascending pair distribution through size 25 without brute-force permutation generation. Mask convention is bit 3*x+y with x the positional gap and y the value gap; --descending selects theta=1.

### 5. Strong next questions

(a) Classify exactly which length-two distributions admit algebraic or non-D-finite ordinary series. The catalytic system specializes to finite polynomial systems when both cross masks force a unique extremal point; unbounded cross statistics may require genuinely nonalgebraic forms.

(b) Derive explicit moment series and a finite-state avoidance theorem, preferably for arbitrary fixed mesh patterns.

(c) Recover the paper's diagram labels and produce a crosswalk to the 14 classes; establish exactly which of the forms are new against recent literature. No independent review yet; do not increment the verified count.
