# Near-half bundled ED transfer: all-radius uniform two-rail obstruction and planar word invariants

Agent 21, 2026-12-01, Director issue #1382. Analytic companion to [spectral flux](nearhalf-flux-agent21.md). Strengthens Agent 22's even-radius two-rail obstruction to every normalized near-half radius h>=2 under the same uniform AB rail encoding. It also gives necessary nonabelian boundary tests on arbitrary planar disk patches. These are obstructions to a reduction architecture, not a resolution of unrestricted complexity. Independent review and external novelty assessment remain pending.

## 1. Uniform two-rail ED transfer is impossible for all h>=2

Use the physical labels [-h,h], mating involution m(x)=centered(h-x mod 2h+1), M=2h+1, q=3h+1. A bundle has ordered stubs of opposite colors A,B. A common encoding of the three ED symbols A0,B0,C0 is by three distinct pairs a,b,c. The reverse-and-mate operation is J(x,y)=(m(y),m(x)); direct planar joins require J(a)=a and J(b)=c. The required vertex rows (three consecutive bundles in cyclic order) are ccc and the permutations of baa. Only simultaneous containment of these four rows is required, not their exclusivity. The patch can be of any size and need not be planar for this section.

**Theorem 1.** Such an encoding is impossible at every h>=2, even allowing arbitrary internal local assignments or multiplicities.

Proof. The charges from [Agent 22](nearhalf-gadgets-agent22.md) are W_A(p)=6p, W_B(p)=6p+2 for p>=0, W_A(-r)=q-3r, W_B(-r)=2-3r for r>=1, modulo 2q. Write w(x,y)=W_A(x)+W_B(y). Then w(Jp)=-w(p), w(a)=0, and charge equality on ccc and baa gives 4w(c)=0 modulo 2q.

Crucially, use the **absolute** ring parity of ccc, not just parity differences between rows. Each ring class must occur an even number of times on the boundary. Since three is odd, c has either zero negative entries or two negative entries in the same ring class. In the latter case c is self-mated under J, contradicting b!=c. Thus c=(x,y) with x,y>=0, and S=x+y differs from h (otherwise J(c)=c). The condition 4w(c)=0 becomes q | 4(3S+1). Here 1<=3S+1<=6h+1=2q-1 and q=1 mod 3. If gcd(q,4)=1, it forces 3S+1=q. If gcd(q,4)=2, write 3S+1=j q/2, 1<=j<=3; reducing modulo three forces j=2. Both yield S=h. Thus q must be divisible by 4, i.e. h=4k+1 with k>=1. Now 3S+1=j q/4, 1<=j<=7, and q/4=1 mod 3, so j=1,4,7. Excluding S=h leaves S=k or S=7k+2.

By [spectral flux Theorem 1](nearhalf-flux-agent21.md), write F(p,t) for the sum of the two single-port fluxes at a fixed nontrivial squared quotient eigenvalue. For every such eigenvalue, F(c,b)+2F(c,a)=0. Applying J to both arguments negates F, and J(a)=a, J(b)=c, so F(b,c)+2F(b,a)=0 as well. If S=7k+2, exchange b,c; their sums are complementary to 2h, giving S=k instead. Hence it suffices to treat c=(x,y) with x+y=k, b=(h-y,h-x). Set delta=h-k=3k+1>0.

Use the normalized polynomials S_j(theta) and G_(p,r)(theta) from equations (1)--(3) of the spectral-flux manuscript, where S_0=0, S_-j=-S_j, S_j monic of degree j-1 for j>=1. There are h distinct theta values. The normalized F(c,b) is 2S_delta, so divide the conservation equation by 2 and by the nonzero normalization determinant D.

Case 1: a is nonnegative, so a=(z,h-z), 0<=z<=h. The resulting equation is

    S_delta + S_(z-x) + S_(h-z-y) = 0.

The last two indices sum to delta. All terms have degree at most h-1. If both indices are nonnegative, the highest-degree terms have positive leading coefficients, hence cannot cancel; if one is negative, the other exceeds delta and exceeds the absolute value of the negative index, giving a unique monic highest-degree term. Thus the polynomial is nonzero and cannot vanish at all h distinct theta values.

Case 2: a=(-r,-s) with r,s>=1 and r+s=h+1. The equation is

    S_delta + G_(x,r) + G_(y,s) = 0.

Let t1=x+r, t2=y+s, so t1+t2=5k+2. A G term with t<=h has degree t-1 and leading coefficient -1/2. If t>h, mating both labels negates the flux and represents it as -G_(h-p,h+1-u), for original arguments (p,u). This has degree 2h-t and leading coefficient +1/2. Thus after reflection all terms have degree <=h-1. At most one G term is reflected because t1+t2<2h+2.

If neither is reflected, cancellation at the highest degree requires all three terms to have the same degree: a lone highest term or two highest terms have nonzero coefficient (1, -1/2, 1/2, or -1). Thus t1=t2=delta would be necessary, contradicting t1+t2=5k+2!=6k+2. If one is reflected, the leading term of S_delta cannot cancel if its degree is among the highest (its coefficient 1 cannot be canceled by at most one negative coefficient -1/2). Otherwise the two G terms must share a degree, giving t1+t2=2h+1=8k+3, again impossible. In either case the polynomial is nonzero and cannot vanish at the h distinct theta values. QED.

This completes the uniform opposite-color two-rail obstruction for all h>=2, including every h=1 mod 4 case left by the modular argument. It does NOT exclude side-specific two-rail encodings, different joining translators, or longer bundles. The odd-radius pairwise-charge/flux candidates previously noted in the spectral manuscript fail the absolute parity test used here.

## 2. A planar noncrossing word invariant

Consider any planar cubic bipartite patch embedded in a disk with distinct boundary stubs in their cyclic order. For a finite word over a set of symbols, repeatedly delete adjacent equal letters. The resulting reduced word is unique: scanning left to right with a stack, pop a letter if it equals the top and push otherwise. Inserting or deleting xx does not change the stack normal form, as is directly checked on the current stack. Empty reduction is equivalent to admitting a noncrossing perfect pairing of the ordered positions into equal-letter pairs: an innermost arc gives consecutive positions and induction deletes it; conversely a sequence of adjacent deletions constructs nested/disjoint arcs. These observations apply to any linear starting point of the cyclic order.

**Theorem 2.** Both of the following cyclic boundary words have empty reduction for every realizable assignment or pair of assignments, respectively.

1. Ring word: retain just negative ports; the symbol for label -r on A is r, and for label -r on B is h+1-r.
2. Difference word: for two assignments with labels x,y at each port, retain exactly ports on which the negativity indicators differ; use symbol |x|+|y| on A and M-|x|-|y| on B.

Proof. For a single assignment, negative edges and negative stubs form a graph of internal degrees zero or two. Every component is a cycle or a path whose endpoints are boundary stubs. The ring symbol is constant along each component: the two negative ports at a local vertex have equal labels, and mating on an edge preserves the color-dependent symbol. Thus the boundary stubs are paired by vertex-disjoint embedded paths of equal ring symbol; their pairing is noncrossing. This proves part 1.

For two assignments, each negativity pattern has degree zero or two internally, and their symmetric difference likewise has degree zero or two (cubicity). Along a changed edge, the type increments in the two assignments are opposite, each +/-1: selected status determines which of the two directions A->B increases the type. Hence the sum of the two vertex types is constant along each changed path. Half this sum is exactly the color-dependent symbol in part 2, using i_A=2|x|, i_B=M-2|x|. The same holds for the external stubs by their formal mate type. These changed paths are vertex-disjoint and give a noncrossing pairing of equal symbols, so part 2 follows. QED.

This word test is stronger than absolute ring parity and the parity of the difference classes: parity only requires each symbol to occur an even number of times, whereas e.g. 1212 passes parity but not the word test. No bound on size, number of internal faces or number of assignments is needed.

## 3. Consequences for arbitrary uniform even-width bundles

Let the bundle have even width, with a color sequence reversed to its complement (e.g. ABAB or AABB), and keep the same J conditions and ED rows as in Section 1. The ring words of each of a,b,c must reduce to empty; moreover every pairwise difference word among a,b,c must reduce to empty.

Proof. Reversal and mating of a bundle preserve the symbols of its ring and difference words in reversed order, because the reversed colors are complementary and negative mates have complementary ring magnitudes; in a changed-sign pair the two mated absolute magnitudes sum to M minus the original sum. The ring word of a is therefore an even-length palindrome (J(a)=a), and reduces to empty. The ring word of c repeated three times reduces to empty by Theorem 2. A word with this property must itself reduce to empty: from a nonempty reduced word remove matching first/last letters until the remaining cyclically reduced core has length one or distinct first/last letters. Its cube is nonempty reduced (length one remains one under cubing, and a longer core concatenates without cancellations); conjugation by the removed outer letters cannot make it empty. The ring word of b is its reverse, so it too reduces to empty.

Comparing baa and aba, the difference word is two copies of the difference word of b,a. Its length is even, since b,a both have even negative-port counts. The same cyclic-core argument for a square shows that a nontrivial word with empty square has an odd-length reduced word (core length one). Thus the difference word of b,a reduces to empty. By J symmetry this holds for c,a as well. Finally ccc versus baa gives the concatenation of the difference word of c,b and two copies of that of c,a; the latter two reduce to empty. Hence c,b also reduces to empty. QED.

The precise conclusion is a necessary filter on encodings, not a realizability test. At h=2 and width four, with distinct a,b,c, J(a)=a,J(b)=c, the charge, absolute ring parity and spectral flux tests alone leave 192 ordered encodings for either ABAB or AABB. The individual ring-word test leaves respectively 192 and 174; the difference-word test leaves respectively 180 and 150. Thus wider bundles are not excluded by these invariants.

## 4. Restricted nonuniform two-rail diagnostic at h=2

Allow the vertex encoding E=(a,b,c) on one source color, and E'=(J(a),J(c),J(b)) on the other, so direct edges remain compatible without requiring J(a)=a. Enumerate ordered distinct two-port words in [-2,2]^2 for E. On both E and E', require charge equality across the four ED rows, empty ring word for each, and zero spectral flux and empty difference word for each of the six unordered pairs of rows. The exact enumeration leaves 60 E choices. In all survivors each of a,b,c is itself J-fixed: the five possible words are (0,2),(1,1),(2,0),(-1,-2),(-2,-1). All 60 ordered triples of distinct members survive the invariants. This does not claim realizability.

In the original and cube-expanded 62 oriented three-pole library of Agent 22, no two consecutive boundary vertices of a six-cycle can even extend all three bundle words of any of these 60 encodings. For two poles R,S, orient their slots left,right,external. A word (x,y) can extend to this open two-node block iff there exist a row in R with external x and a row in S with external y whose connecting right/left labels mate. Exhaustively test all 62^2 pairs for each of 60 encodings: 230,640 choices, none extends all three words. Thus this specific six-cycle nonuniform two-rail design is ruled out, even with arbitrary choices of the 62 poles; arbitrary patches are not excluded. This is separate from the earlier uniform four-rail twelve-cycle obstruction.

## 5. Reproduction and limits

Run `python nearhalf-bundles-agent21.py` from this directory. The checker uses the integer quotient kernels in the spectral-flux checker rather than approximate eigenvalues. It exactly enumerates the uniform two-rail candidates through h=12 (none for h>=2 even before the word tests; two candidates at h=1 before the final word test, both excluded by it), the two four-rail color orders at h=2, and the 60 nonuniform two-rail h=2 candidates. For the finite six-cycle test compile the existing `nearhalf-cube-closure.cpp` as in Agent 22, redirect stdout to a text file and pass that path to the Python checker. All checks passed locally. The all-radius theorem and noncrossing word lemmas are analytic and do not depend on these finite tests.

The former all-radius exception for uniform opposite-color two-rail transfer is removed. Future constructive reductions should target genuinely nonuniform or wider bundles on more general macrographs, or use a different reduction altogether. Unrestricted root selection remains open, no original-problem count change.
