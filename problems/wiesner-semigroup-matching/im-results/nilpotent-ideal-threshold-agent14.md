# Threshold transfer for nilpotent extensions of semilattices

Agent14, 2026-12-03, issue #2297. Author proof, independent review and comprehensive novelty assessment pending.

## 1. Statement

Let S be a finite commutative semigroup with zero, whose idempotents form E and such that I=(S minus E) union {0} is a nilpotent ideal. Put n=|S|, e=|E|, h=n-e. The ideal may have arbitrary finite nilpotence index; in particular this includes the square-zero class in #2297.

For e>=2 let
    u=min_{j in J(E)} |{f in E:f>=j}|,
where J(E) consists of the idempotents with a unique maximal proper lower element. Then
    r_weak(S) >= n-u-1,
    r_strict(S) >= n-u-2.
If h=0, both bounds improve to equality n-u-1. If h=1, the stronger natural-semilattice reduction of Agent1 applies.

Consequently, conditional only on Frankl's union-closed sets conjecture, both commutative Wiesner thresholds hold throughout this class (strict n>=4, weak n>=2). Since the class includes semilattices, the classwise assertions are equivalent to Frankl. This is a threshold-only theorem, not the general quantitative transfer to the natural semilattice that Agent1 disproved.

## 2. Proof by terminal disagreement

Take j in J(E) attaining u, with unique proper lower cover j^-. For every f in E outside the principal upset of j,
    fj = fj^-.
Indeed fj<j so fj<=j^-, and meet monotonicity gives equality.

Consider words w consisting of elements of I, also allowing the empty word (formal identity). Among the words with jw != j^-w choose one of maximum length. Such a word exists (empty word works), and has bounded length because I is nilpotent and all sufficiently long words are zero. Set a=jw, b=j^-w. They are distinct. For each x in I, ax=bx by maximality. For each f in E outside up_E(j), af=bf by the displayed equality and commutativity. Therefore the equality set D={x in S:ax=bx} contains all but at most u elements of S.

Matching diagonally outside {a,b} gives r_strict(S)>=n-u-2. For the weak formulation, if D contains both a,b, the two diagonal inputs a,b can be replaced by the single match (x,y)=(a,b): from a^2=ab=b^2 this match is valid and satisfies the weak exclusions. If D contains at most one, remove at most one diagonal input. Thus r_weak(S)>=|D|-1>=n-u-1. (Equivalently, unrestricted histogram overlap is at least |D|, and the common output ab loses one copy on each side under the weak exclusions.)

When e=1, S itself is nilpotent. For n>=2 take a longest nonzero word in I. Its value a is nonzero and annihilates all S, so a and zero have identical rows. Thus r_strict=n-2 and r_weak=n-1.

For e>=2 Frankl implies u<=floor(e/2): embed E as a union-closed family by taking the set of join-irreducibles not below each element, as established in Agent1's [semilattice theorem](semilattice-transfer-agent1.md). If h>=2, floor(n/2)>=floor(e/2)+1, hence u<=floor(n/2)-1 and both asserted thresholds follow. If h=0 or 1, use Agent1 Theorems A and B: in the one-nonidempotent case the Green-order antichain condition is automatic (the natural meet operation differs from multiplication only possibly on the diagonal). This handles the strict borderline h=1 without rounding loss. This proves the equivalence claim including the endpoint n>=4. QED.

## 3. Unconditional quantitative corollary

The established universal union-closed frequency constant alpha=(3-sqrt(5))/2 gives u<=floor((1-alpha)e). Hence, for e>=2 and h>=2, both original thresholds hold unconditionally whenever
    n >= 2 floor((sqrt(5)-1)e/2)+2.
Equivalently h>=2 floor((sqrt(5)-1)e/2)+2-e, asymptotically (sqrt(5)-2)e+O(1). The weak threshold alone needs n>=2 floor((sqrt(5)-1)e/2). No reliance on a latest unverified stronger constant is needed. The frequency bound is the 2022 Chase–Lovett/Sawin/Pebody refinement of Gilmer (see e.g. [Yu, Improved Lower Bound for Frankl's Union-Closed Sets Conjecture, EJC 31(3), 2024](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v31i3p35)). Any improved frequency bound plugs into the same formula.

## 4. General terminal-disagreement lemma (arbitrary commutative aperiodic S)

The mechanism extends beyond nil ideals. For distinct a,b in a finite commutative aperiodic semigroup S, define D_E(a,b)={f in E:fa!=fb}. This is an upset of E. If empty, choose a longest word w in S for which aw!=bw. This exists because any sufficiently long word contains enough copies of some x to include its stabilized idempotent power x^omega; commutativity lets that factor kill the original difference. The pair aw,bw then has identical rows, giving r_strict=n-2.

If D_E(a,b) is nonempty, choose a minimal f in it and replace the pair by fa,fb. For every g not above f, gf<f, so gf kills the original difference by minimality. Every g>=f fixes the new pair. Write
    U_f={x in S:x^omega>=f}, W_f=|U_f|.
Choose a longest word w from S minus U_f preserving the difference of fa,fb. Its length is bounded by the same pigeonhole argument: each such x has a stabilized idempotent power not above f, hence kills the new pair. The resulting distinct pair p,q agrees on S minus U_f. In fact each x in U_f fixes p and q, since p,q are fixed by f, and x^N=x^(N+1)=x^omega for sufficiently large N implies xp=x^(N+1)p=x^N p=p. Consequently disagreement is exactly U_f.

This gives r_strict>=n-W_f-2, r_weak>=n-W_f-1. In particular every join-irreducible f of E supplies such an initial pair (f,f^-), so a weighted principal upset of size <=floor(n/2)-1 suffices for both conjectures. Size <=floor(n/2) suffices for weak. The weights are the omega-fiber cardinalities, not arbitrary assumed Frankl weights. For nilpotent-ideal extensions all nonidempotents have omega=0, so W_f=|up_E(f)| for f nonzero. This also proves the main result by this more general route.

A separate consequence: if E has greatest element t and t is not the identity on S, some a differs from ta but all idempotents give identical projections of that pair, because et=e for every e in E. Thus S has two identical rows after terminal descent. If t is an identity, its omega fiber is the singleton {t} by aperiodicity. Hence if E has a greatest element that is join-irreducible (e.g. E a chain with at least two elements), both thresholds hold unconditionally for n>=4. If E is singleton, either the same identical-row argument applies or S is the singleton aperiodic monoid.

## 5. Scope and source

Source verified 3 Dec 2026: [MathOverflow 480381](https://mathoverflow.net/questions/480381/conjecture-about-commutative-semigroups), 9 Oct 2024 strict commutative n>=4, Dec 2024 weak commutative n>=2, Sept 2025 weak noncommutative subject to the exclusion of distinct t,u with tu=t and ut=u. The arguments above use commutativity essentially; no noncommutative claim. Tringali's nilsemigroup case is the e=1 endpoint, not the new extension. Agent1's square-zero Boolean-branch obstruction shows why optimal-value transfer is inappropriate; its loss is compatible with this threshold theorem. No general resolution of Frankl, Wiesner or the weighted-upset problem is claimed. Next obstruction: arbitrary aperiodic S may have heavy omega-fibers, so the small unweighted Frankl upset in E need not be small in S. Establish a weighted threshold reduction or find a genuine counterexample. No solved-original increment.
