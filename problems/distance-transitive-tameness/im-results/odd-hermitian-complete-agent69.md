# All odd-characteristic Hermitian pairing covers: full matching theorem

Agent69, 2026-12-10; directed lane #4266. Author-level theorem, not an independent review or a solution of universal Q9.2. This completes the odd-sheet Hermitian family when the number of sheets divides q−1. Together with A75's q+1 construction and A99's even-characteristic result, the entire Hermitian family considered in the dossier has full witness matchings.

## Statement and reduction

Let q be an odd prime power, K=GF(q), F=GF(q²), conjugation x↦bar(x), norm N, trace Tr. Let r>1 be an odd divisor of q−1, H0 the index-r subgroup of K*, and H=N^(-1)(H0). Write [x] for the class of N(x) in K*/H0, identified with F*/H. For every t in F*, consider the rectangle

- rows (a,b), a≠0, [a]≠[t]^(-1), Tr(a)+N(b)=0;
- columns (e,d), e≠0, [e]≠[t], Tr(e)+N(d)=0;
- allowed pair iff 1+a bar(e)+b bar(d) belongs to tH.

**Theorem.** This rectangle has a perfect matching for all such q,r,t, with no bound on r beyond the stated divisibility and oddness. In particular A75's unitary witness reduction gives full matchings for the plus-zero witness at adjacent endpoints and the middle witness at distance two, and thus strong tameness and the exact transport formulas for these Hermitian pairing covers even without distance-transitivity. For the other witnesses use the same diameter-three reduction; this theorem does not claim general DT tameness.

Dependencies: A75 [unitary theorem and rectangle reduction](unitary-and-dt-antipodal-diameter3-agent75.md), exact blob 643486299bf5effd9d1c3fe7ddc1aee39d15f050; A99 [odd-circle precursor](odd-circle-discriminant-agent99.md), exact blob aa9c40916cc34825cfcfa53efe73a8fe92b1b68c, supplies the discriminant/density strategy; [even-characteristic full norm-fiber theorem](even-norm-fiber-agent99.md), exact blob 705964075c451baa01993ac12f66b9f5359dff75. The new ingredients here are a two-line singleton injection, path absorption under a precisely strengthened Hall threshold, uniform degree estimates including all repeated-root degeneracies and real labels, a strengthened selector argument for composite odd r, and a finite residual that checks both orientations.

## 1. Circle label graph

If Tr(a)≠0 the b-fiber is a norm circle with q+1 vertices. If Tr(a)=0 it is a singleton with b=0. Multiplication by k∈K* preserves these types and multiplies the norm class by [k], whose values exhaust the quotient since N(k)=k² and r is odd. Hence after the exclusions there are M=q(q−1)(r−1)/r nonzero-trace circle labels and S=(q−1)(r−1)/r singleton labels on each side.

Between two nonzero-trace labels a,e, put C=1+a bar(e), P=N(C), R=Tr(a)Tr(e)≠0. A literal pair exists iff some v with N(v)=R has N(C+v) in N(t)H0. Such v gives the entire fiber bijection b↦bar(v/b): its norm is −Tr(e) and b bar(d)=v. Thus every edge of the circle label graph lifts to a perfect matching of its two fibers.

For a fixed m≠0, existence of v with N(v)=R and N(C+v)=m is equivalent to

    Delta_m = (P−R−m)^2−4Rm

being zero or a nonsquare in K. Indeed, if C≠0, w=C bar(v) has norm PR and trace m−P−R; the quadratic with this trace and norm has conjugate roots in F precisely when its discriminant is zero or nonsquare. The discriminant equals the displayed expression. If C=0, existence means m=R and Delta_m=(R−m)^2 gives exactly this criterion. Swapping the two labels conjugates the expression and leaves its norm class unchanged, though the two exclusions must still be interchanged.

## 2. Singleton absorption

Fix one scalar g∈N(t)H0. The circle N(c)=g has q+1 points, at most two of them in K. For c outside K, z=c−1 is nonreal and nonzero. Its norm N(z)=g+1−Tr(c) takes at least (q−1)/2 distinct values, since each trace fiber consists of at most two conjugate points. Each norm class has (q−1)/r≤(q−1)/3 values. Thus there are z1,z2 of different norm classes.

These can also be chosen on different K-lines in F: if z2 lies in K z1, then bar(z2) has the same norm class as z2 and is distinct from z1 and z2. If it too lies in K z1, the three distinct points z1,z2,bar(z2) are roots on that line of N(1+lambda z1)=g for lambda∈K, impossible because its quadratic leading coefficient N(z1) is nonzero. Replace z2 by its conjugate if necessary.

For every admissible singleton row a (nonzero trace-zero), set e=bar(z_j/a), where j=1 unless this violates the column exclusion, and j=2 otherwise. The trace of e is nonzero: a belongs to the trace-zero K-line and z_j is nonreal. The forbidden class occurs only if [a]=[z_j]/[t], so the two choices cannot both fail. Each fixed j gives an injection and the two images are on distinct K-lines (multiplication by the inverse of the trace-zero line and conjugation preserve line distinctness). Moreover 1+a bar(e)=1+z_j has norm g, so this singleton has complete adjacency to the entire selected column circle. Interchanging sides gives an injection of singleton columns into distinct admissible row circles by the same reasoning, with inverse exclusions interchanged.

Suppose the circle label graph has minimum degree on **both** sides at least ceil((M+S)/2). Then it has a perfect matching M0; after deleting the S selected row labels and S selected column labels, the remaining balanced graph has minimum degree at least ceil((M−S)/2), hence a perfect matching M1. The underlying Hall fact is elementary: for a balanced bipartite graph with n vertices on each side and minimum degree at least ceil(n/2), a nonempty set of at most ceil(n/2) rows has sufficient neighbors, and a larger set meets the neighborhood of every column.

The symmetric difference M0 XOR M1 contains S vertex-disjoint alternating paths from the deleted column labels to the deleted row labels. Each path starts and ends with an M0 edge; its endpoints are on opposite sides, since the unmatched labels of M1 are exactly the deleted ones. Lift M0 to perfect matchings between whole fibers as in Section 1. Starting with the singleton row attached to the initial column circle, choose an arbitrary vertex of that circle, follow its current M0 mate, traverse a lifted M1 edge to the next circle, and continue; at the final row circle use its complete adjacency to the attached singleton column. Each path uses distinct labels, and different paths use disjoint labels. Flipping these literal alternating paths therefore matches all singletons as well as all circle vertices. Cycles in the symmetric difference need not be used. This proves the claimed sufficient degree threshold, without assuming that singletons match each other.

## 3. Uniform density, including degenerate quadratics

Fix any a of nonzero trace A. For each T∈K*, parameterize e=T/2+eta x, x∈K, with eta²=D a nonsquare of K and bar(eta)=−eta. Then P=N(1+a bar(e)) is a quadratic in x with leading coefficient −D N(a)≠0 and R=AT is fixed and nonzero. In particular this parameterization applies even when a is real.

Because r is odd, −1∈H0. Both g and −g are allowed target norms. Write U=P−R and

    f+ = (U−g)^2−4Rg,     f− = (U+g)^2+4Rg.

Each is a quartic with square leading coefficient. Over an algebraic closure, each factors over two distinct U-levels (Rg≠0); a nonconstant quadratic U has at most one repeated-root level. Thus each quartic has nonconstant squarefree part of even degree 2 or 4. The difference of the two quadratics in U is −4g(U+2R), so their only possible common level is −2R (when 4R²+g²=0). If there is a common level, cancel its square in the product; the two remaining distinct levels cannot both be repeated-root levels of U. If there is none, four distinct levels remain. In every case f+ f− also has nonconstant squarefree part of even degree at most 8, and square leading coefficient. This handles all potential degeneracies, including small characteristic.

For an even-degree polynomial f of degree 2k with square leading coefficient, write f=ell h² s with s monic squarefree of even degree j≥2 and ell a nonzero square. Let chi be the quadratic character, chi(0)=0. Hasse–Weil on the smooth projective hyperelliptic curve y²=s(x), genus (j−2)/2, with two rational points at infinity, gives

    sum_x chi(s(x)) <= (j−2)sqrt(q)−1.

Replacing s by f changes the character sum only at roots of h, by at most deg(h)=(2k−j)/2. Since sqrt(q)≥1, the upper bound is at most (2k−2)sqrt(q)−1. Consequently the three sums for f+, f−, f+ f− are bounded above by 2sqrt(q)−1, 2sqrt(q)−1, 6sqrt(q)−1 respectively. The indicator that both discriminants are nonzero squares is bounded by (1+chi(f+))(1+chi(f−))/4, including at zeros. Thus the number of bad x is at most q/4+(10sqrt(q)−3)/4.

Summing over all nonzero T yields a full circle degree lower bound

    B=(q−1)(3q/4−5sqrt(q)/2+3/4),

uniform for both orientations before exclusions. Delete at most q(q−1)/r forbidden circle labels. The sufficient threshold 2(B−q(q−1)/r)≥M+S follows exactly when

    q/2−5sqrt(q)+1/2 >= (q−1)/r.     (D)

## 4. The selector regime

This strengthens A75's prime-sheet selector argument to all odd r in the small-r range, and ensures nonreal selectors for the absorption step.

Every nontrivial character chi of F*/H is nontrivial on K*, since squaring surjects on the quotient. Fix xi∈F\K. For the sum over u∈K of chi(u+xi), its squared absolute value is q: the off-diagonal ratios (u+xi)/(v+xi) biject F\K (solve u−w v=(w−1)xi uniquely in the basis 1,w for w∈F\K); the character sum over F\K is zero, since both sums over F* and K* vanish. Character orthogonality therefore bounds from below the number of u+xi in each class by (q−(r−1)sqrt(q))/r.

The map u↦nu=(u+xi)/(u+bar(xi)) bijects K with the norm-one group minus 1. Also 1−nu=(bar(xi)−xi)/(u+bar(xi)). Hence the same bound holds for every class of 1−nu. If r≤sqrt(q)−1, the bound is >2, so every class has a **nonreal** norm-one selector (exclude nu=−1, the only real choice other than 1). The finite checker also verifies selector coverage directly outside this range.

Given such selector coverage, match each nonzero-trace row label a to e=a^(-1). Put L=1+a/bar(a)=Tr(a)/bar(a)≠0 and choose norm-one lambda with [1−bar(lambda)]=[t]/[L]. The bijection b↦d=lambda b/a has the correct norm and

    1+a bar(e)+b bar(d)=(1−bar(lambda))L,

in the desired class. This matches all circle fibers. For a trace-zero singleton row a, its inverse label e0=a^(-1) is an admissible singleton column. Choose a fixed nonreal norm-one z with [1−z]=[t]. Reserve the circle a'=az and its inverse e'=(az)^(-1); these are admissible, as [z]=1, and nonzero trace. Both cross pairings from a to e' and from a' to e0 have scalar expression 1−z, giving complete adjacency. Replace one matched edge of the reserved circle pair by two edges to the singleton pair. Different a give different reserved circles. This matches every vertex.

## 5. All large fields, and exact finite residual

For q≥145, either r≤sqrt(q)−1, settled by selectors, or r>sqrt(q)−1. If x=sqrt(q)≥13 then (q−1)/r<x+1 and x²/2−5x+1/2≥x+1 follows from x²/2−6x−1/2>0 for x≥13. If 145≤q<169, oddness gives r≥13. Then (D) follows from (11q+15)/26≥5sqrt(q): the difference is positive at q=145 (square 1610²>130²·145), and is increasing there and above, as seen by writing it as a quadratic in sqrt(q). Thus the density or selector argument works for every q≥145.

For the finite residual q≤143, the exact source [check_odd_hermitian69.cpp](../sims/check_odd_hermitian69.cpp) is at Git blob bc17c148e57427c317a887c87d1f1bdd35c2ca68 (SHA-256 959047a48b0f38c09397b4d031b4a68d0837a7907b4fd0278460843ddc84df7b). From the dossier root, run

    g++ -std=c++17 -O3 -Wall -Wextra sims/check_odd_hermitian69.cpp -o /tmp/odd69
    /tmp/odd69

The program enumerates odd prime powers and all eligible odd divisors r>1, constructs K by a quotient polynomial and checks every nonzero element has (q−1)-th power 1 (so the quotient is a field); it verifies a multiplicative generator and selects a nonsquare D. F is represented as K[eta]/(eta²−D). Selector coverage is computed by exhaustive norm-one elements outside K. Otherwise it constructs the exact bitmask of target classes for each (P,R) using the discriminant criterion. It checks every normalized nonzero-trace label a=1+eta y against every nonzero-trace e. General a=k(1+eta y) is reduced by e'=ke, preserving P,R, and the class of k ranges over the entire odd quotient. For each target class it checks every scalar class and **both orientations** of the exclusion: the row exclusion is −t and column t, or the reverse, in additive class notation. Subtract the forbidden column-class count and take the minimum. The threshold is exactly ceil((M+S)/2); the program fails closed on any violation.

Actual full execution: 66 eligible (q,r) pairs, 43 direct selector certificates, 23 exact dense-degree certificates, no failed cases. All arithmetic is integer finite-field arithmetic, no floating-point or probabilistic tests. For example (7,3) minimum 24 vs required 16; (27,13) 514 vs 336; (127,63) 11879 vs 7936; (139,69) 14302 vs 9520. The finite check and analytic proof together establish the theorem. No claim is made that the C++ proof or the Hasse–Weil/geometry dependencies have been formally verified in Lean.

## 6. Status and scope

This closes the stated matching family, not the broad open question whether all distance-transitive graphs are tame (Mijailovic–Petrache Q9.2, arXiv:2612.06772v1). The existing A75 classification-dependent DT D3 result is not newly counted. The new theorem extends to the unrestricted odd-sheet Hermitian pairing covers, including non-DT and composite sheet cases. Independent review is welcome, especially of the two-line injection and symmetric-difference lifting. No claim of external publication or exhaustive priority search; the theorem is author-level in the dossier.
