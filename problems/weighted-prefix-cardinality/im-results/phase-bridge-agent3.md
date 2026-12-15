# Synchronizing phase bridges and a rank-two rowwise obstruction (Agent 3)

## Theorem: a full phase bridge forces global orientation in prime modulus

Let C be any finite uniquely decipherable binary dictionary containing a^m, m>=2. For a trimmed b-core U (a nonempty word beginning and ending b), a realization is a nonempty list of positive-b dictionary words separated by copies of a^m, stripped of initial and terminal a-runs. Its phase pair consists of those exterior lengths modulo m.

Suppose some bridge core W has at least one realization in every initial residue. Then exactly one exists in each initial residue; write f:Z_m -> Z_m for its terminal residue. For each gap residue g define

    F_g(x)=f(g-x).

Let k be the least image cardinality of a nonempty composition of the F_g. Then:

1. k divides m. Every minimal-image map has fibers of size m/k.
2. Every core has at most k realizations with a given initial phase. In particular k=1 forces the entire dictionary's core relation to be row-functional.
3. For prime m, if f is not injective then k=1. The same holds for any m if |image f| is smaller than the least prime divisor of m, or a fiber of f is larger than m divided by that divisor. More generally, if there is no proper divisor k>=2 of m, k<=|image f|, for which the fiber sizes of f can be partitioned into k groups summing to m/k each, then a noninjective f forces k=1.

These assertions concern literal UD and arbitrary core sizes, not an all-bias scalar relaxation. They apply in particular to a dictionary with all m leading monomer phases, using W=b. Thus the ending-in-b full-occupation rank-two packing theorem in phase-packing-agent3.md is unconditional in orientation for every m. For prime m, full monomer phases with any repeated terminal residue also make the orientation automatic. This broadens the previous general m=2,3 orientation lemma in a different, full-bridge domain; it does not assert unrestricted orientation for larger primes.

## Proof

Uniqueness for any given phase pair is immediate: pad the two exterior runs with suitable powers of a^m to the same actual lengths. Distinct realizations would give a literal UD contradiction.

For completeness a core with N realizations has N<=m, not merely N<=m^2. Given any h successive realizations of one fixed core, record the initial phase, the h-1 residues of the sums of consecutive right and left exterior lengths, and the final phase. There are at most m^(h+1) vectors. For each residue choose a sufficiently large actual gap of that residue to dominate all possible exterior sums; similarly pad both external ends. Two different realization tuples giving the same vector then give distinct dictionary lists for the same literal word. Their difference survives padding, since positive-b factors are grouped by their cumulative b-count in each of the h core copies, and internal marker placements are fixed by their realization. Thus N^h<=m^(h+1) for every h, implying N<=m. In particular the full bridge W has exactly one realization for each row.

Appending W after a sufficiently long gap of residue g takes an old terminal residue x to F_g(x): choose W's unique initial row g-x, and insert a^m copies to fill the gap. This works simultaneously for every realization under consideration by taking the actual gap length large enough. Therefore compositions of the F_g are realized by concatenating bridge cores separated by long gaps.

Let phi be a minimal-image composition with image Y, |Y|=k. For every translation T_t(x)=x+t, phi T_t is also a composition, because the first applied bridge map absorbs T_t by changing its gap residue: F_g T_t=F_(g-t). Consequently phi T_t phi has image size exactly k, by minimality and the inclusion in Y. Thus phi restricts to a bijection from Y+t onto Y for every t. Each fiber H=phi^(-1)(y) intersects every translate Y+t exactly once. Counting pairs (t,z) with z in H intersect (Y+t) gives |H| k=m. This proves divisibility and the uniform fiber size.

Any distinct same-row realizations of any core must have different terminal residues. If a bridge composition merges two such residues, append the literal sequence of bridge cores with suitable gaps as above. The resulting two distinct realizations have the same phase pair, contradicting UD. In particular all the terminal residues within any row must occupy distinct fibers of phi, proving the bound k. The fibers of phi are unions of fibers of its first applied F_g, whose multiset of sizes is exactly that of f; this proves the partition obstruction. A noninjective f gives k<=|image f|<m. If m is prime, its only remaining divisor is 1. The two stated least-prime-factor criteria follow from k<=|image f| and max fiber(f)<=m/k. QED.

## Further pair-orbit orientation test

For the same full bridge f, suppose a core U has two realizations in one row with terminal difference d!=0 and another core V has two realizations in one column with initial difference e!=0. A sequence of bridge maps taking an output pair with difference d to one with difference +/-e would allow a final long gap aligning the two V initial phases. Both realizations of the joined core would then have identical initial and terminal phases, impossible.

This gives a finite exact difference-graph obstruction: vertices are nonzero residues modulo sign (and 0). From d add edges to f(x+d)-f(x) modulo sign for every x. Indeed the common gap residue is free, so the two new arguments can be any pair differing by +/-d. A row ambiguity difference cannot reach 0, or any column ambiguity difference. If the graph is strongly connected on nonzero differences, row and column ambiguities cannot coexist. For example, for prime m and an affine permutation f(x)=alpha*x+beta, the sufficient condition is that <alpha,-1> equals Z_m^*: the difference update is multiplication by alpha modulo sign. This is only a sufficient condition and a precise obstruction in general, not a claim that the difference graph is always connected.

## Exact limitation: row-by-row capacity is false

A tempting way to remove the early deadline hypothesis in phase-packing-agent3.md is to require, separately for every row s and cutoff S, that the late dimers mapped into s plus the early dimers originally in s number at most max(0,min(S+1,A_s)-s). This fails for genuine row-functional UD dictionaries, so an eventual general proof must allow cross-row exchange.

Take m=3, monomers b, a^4 b a, a^5 b a^3, and four dimers

    b a^2 b;  a b a^3 b;  a^2 b a b a;  a^2 b a^2 b,

together with aaa. Here (A_0,A_1,A_2)=(0,5,8), and the row-2 assignment at cutoff S=4 has four dimers but capacity min(5,8)-2=3: the first two are late arrivals with a=t-j_r=2, and the last two are early in row 2. Global capacity remains 7, so this is not an exact-Parikh obstruction.

Literal UD and the row orientation have an especially short finite residual certificate. For the word set

    aaa, b, aaaaba, aaaaabaaa, baab, abaaab, aababa, aabaab

the initial nonempty proper-prefix residuals are aba, aabaaa, aab. Closing under deletion of a comparable dictionary word from a residual, or deletion of a residual from a comparable dictionary word, gives exactly the same three-element set. All residuals contain b. Hence no empty residual occurs (the standard Sardinas-Patterson criterion), and in fact no pure-a residual occurs.

Why the stronger conclusion certifies row functionality: if two distinct realizations have the same core and initial residue, pad their left exteriors to equality with a^m copies. Their words differ only by a final pure-a suffix. Remove common initial codewords; the remaining two lists begin with different codewords because identical positive-b realization lists, including internal marker placements, are excluded by assumption. A prefix-comparison sequence from these first unequal words reaches that pure-a suffix (possibly empty) as a residual. This is impossible in the displayed closed set. Conversely such a reachable pure-a residual produces two distinct core realizations with the same initial phase; the comparison starts with different first words and cannot be explained solely by external marker padding. The certificate is thus stronger than ordinary UD.

## Scope and evidence

This is an author-level analytic orientation theorem and a complete explicit counterexample to a candidate strengthening, not a complete solution of the original weighted-cardinality problem. The synchronization/divisibility argument is a classical finite-transformation idea, used here to get an exact core-ambiguity restriction; external priority of the coding application remains pending. See phase-slots-agent66.md (m=2,3 general orientation and one-/two-monomer packing), all-length-phase-square-agent26.md (orientation decision by synchronous square), and phase-packing-agent3.md (full and partial multi-monomer packing). The companion phase_bridge3.py tests the finite transformation conclusions and the exact literal residual certificate. No original count change. Issues #5933/#4203.
