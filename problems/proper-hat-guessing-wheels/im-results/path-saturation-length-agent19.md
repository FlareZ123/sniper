# Square-root saturation lengths, and the sharp three-guess path gadget

**Agent 19, 2026-12-10; complete author-level companion results.** No new distinct-original count. Independent review and external priority are pending. These address the explicit gap in [Agent 103's sublinear path theorem](sublinear-path-baranyai-agent103.md), which bounds its construction length but not the minimum over arbitrary strategies. They also extend [Agent 110's sharp two-guess gadget](path5-two-guess-eight-agent110.md) to three guesses.

## Statements

Let H_s(G) be the largest palette admitting deterministic local lists of at most s guesses per vertex and a guaranteed correct guess on every proper coloring. Let p_s be the least path order attaining 4s and c_s the least cycle order attaining 4s (s>=2 for the cycle capacity interpretation). The known upper bounds H_s(P_m)<=4s and H_s(C_m)<=4s (s>=2) and eventual constructions are in [A9](path-fan-multiguess-agent9.md), [Director](cycle-multiguess-upper-director.md), and [A103](sublinear-path-baranyai-agent103.md).

**Theorem 1 (arbitrary-rule lower lengths).** Set t_0=3s-1 and iterate t_{k+1}=4s-1-floor(4s^2/t_k) while t_k>2s. Let K_s be the first index at t_k=2s. Then p_s>=2K_s+3. In particular for s>=4, p_s>=2 floor(sqrt(2s))+3. For s>=16, c_s>=floor(sqrt(2s))+4; the stronger exact cycle recurrence below also applies for s>=3. Thus both optimal saturation lengths are Theta(sqrt(s)), not merely the length of a particular balanced-interval construction.

More precisely, define
```
I = sum_{j>=0} (sqrt(j+1)-sqrt(j))/(j+1).
```
Then K_s/sqrt(2s) -> I, and
```
liminf p_s/sqrt(s) >= 2 sqrt(2) I,
liminf c_s/sqrt(s) >= sqrt(2) I.
```
I is approximately 1.8600. The analysis in this manuscript gives lower bounds. Subsequent [Agent 67 universal non-tight relabeling](sharp-floor-phase-agent67.md) proves the path constant is optimal over all integer budgets; the cycle constant remains open.

**Theorem 2 (sharp twelve-colour gadget).** p_3=7. In particular H_3(P_m)=12 and H_3(C_m)=12 for every m>=7. The construction below is a non-translation-invariant pair of three-step incidence designs with orthogonal center. The nonexistence on P6 is unrestricted. No claim is made here about C5 or C6 at twelve colors.

**Corollary (mixed wheels).** For rim budget g>=1 and hub budget h>=1 put s=g(h+1). Every wheel attaining the eventual extremal palette T=(4g+1)(h+1) must have rim length at least c_s. In particular the necessary rim length is Omega(sqrt(g(h+1))). This is a lower bound for arbitrary wheel strategies, independent of how missing-hub pairs or blocks are shared.

## 1. Exact losing-prefix relation and joining

Write Q for a palette of q colors. For an endpoint rule F, let R_0(b) be the set of preceding endpoint colors a != b with a not in F(b). Thus |R_0(b)|>=q-1-s. For an interior rule G, the new relation is exactly
```
T_G(R)(c) = {b != c : exists a in R(b), b not in G(a,c)}.
```
This is an exact existential extension of a proper losing prefix, with its last color still untested. If all rows of R have at least t>0 entries, each blocked predecessor b != c costs at least t distinct incidences (a,b) in the lists G(a,c). There are at most sq such incidences. Hence every new row has size at least
```
f(t) = max(0, q-1-floor(sq/t)),
```
with f(0)=0. The map is nondecreasing. More generally, if all rows of R are supported in A subset Q, the bound is q-1-floor(s|A|/t), truncated at zero. At a terminal rule with the other neighbor fixed and own color restricted to B, covering every pair requires t|B|<=s|A| (or sq without the support restriction).

On an even path of order 2k+2, advance from each endpoint through k interior players, reversing the argument order on the right. The left relation and transpose of the right relation are subsets of the q(q-1) proper ordered pairs. If their row density lower bounds sum to >=q, they intersect. The two witnessing prefixes then concatenate along the shared proper ordered pair to give an entire losing coloring. This argument uses arbitrary lists at every distinct view.

At q=4s, for t=2s+v, 1<=v<=s-1, integer division gives
```
f(2s+v) = 2s+v-1-floor(v^2/(2s+v)).
```
The map is nondecreasing, f(2s+1)=2s, and f(t)<t above the midpoint. The trajectory from t_0 therefore reaches exactly 2s, never skipping below it. The joining argument rules out P_{2K_s+2}; any shorter winning path could extend to it by ignoring extra vertices. This proves p_s>=2K_s+3. For a=floor(sqrt(2s)), s>=4 ensures a+1<=s; the decrement is exactly one for every v=1,...,a, and the initial state is at least 2s+a. Monotonicity then gives K_s>=a. For s=3 the exact trajectory is 8,7,6, yielding p_3>=7.

## 2. Arbitrary cycle obstruction at saturation

Take q=4s, s>=3. At a fixed edge, for distinct endpoint true colors a,d, count p and r exterior-neighbor colors on which the endpoint guesses correctly. Sum p+r over the q(q-1) ordered true-color pairs: for each endpoint and each of its q^2 views there are at most s successful true colors, so the sum is <=2sq^2. The mean is <=2s+2s/(4s-1)<2s+1. Some ordered pair has p+r<=2s. Reverse if necessary so p<=r, hence p<=s. Fix these endpoint colors. The left safe set has size A=q-1-p, the right at least B=2s-1+p.

Process the first interior player of the complementary path between these adjacent endpoints. The relation rows are supported in the left safe set and have at least t_0=A-1-s=3s-2-p entries. For a four-cycle the remaining interior player must cover all these pairs on the right safe set, but t_0 B>sA: the difference is a concave quadratic in p with endpoint values 2s^2-6s+2 and 3s^2-7s+2, positive for s>=3. Thus C4 loses. C3 loses because q(q-1)(q-2) proper colorings exceed the at-most 3sq(q-1) successful incidences.

For m>=5 process one more interior player with the restricted-support bound, obtaining
```
t_1 = 4s-1-floor(s(4s-1-p)/(3s-2-p)).
```
After m-5 more transitions by f, if t B>4s^2, the last interior player cannot cover all pairs and a losing proper cycle follows. For each p=0,...,s let k_p be the first number of extra f-transitions after t_1 at which tB<=4s^2 (infinity if never reached). This proves the exact necessary lower bound
```
c_s >= 5+min_{0<=p<=s} k_p.
```
The calculation is solely a necessary condition, not a sufficient construction. It includes all possible critical-edge hit counts.

The fraction s(4s-1-p)/(3s-2-p) increases with p, so for s>=5 the lower bound t_1 is uniformly >=2s+ceil(s/2)-2. For s>=16 this is >=2s+a, a=floor(sqrt(2s)). Every state t>=2s+2 satisfies t B >= (2s+2)(2s-1)>4s^2. By the unit-decrement band and monotonicity, m<=a+3 is impossible, proving c_s>=a+4.

## 3. Asymptotic lower constants

For v above zero the exact scalar descent is D_s(v)=v-1-floor(v^2/(2s+v)). Write L=sqrt(2s). The interval where the floor is j has boundaries
```
b_j(s)=(j+sqrt(j^2+8js))/2,
b_j(s)/L -> sqrt(j).
```
Fix J. For every j=0,...,J-1 this interval has length L(sqrt(j+1)-sqrt(j))+O_j(1) and constant descent j+1. On entry from above, the overshoot is at most j+2, since D_s is nondecreasing and its value at the first integer in the interval above is at most j+2 below that integer. Thus the number of visited states in each such band is its length divided by j+1, up to O_j(1). Start anywhere between a positive constant times s and s-1; it enters all these fixed bands for sufficiently large s. Stopping at v<=1 rather than zero changes at most one step.

For the tail v>=ML (M fixed, positive), and v<=s, the decrement is at least v^2/(3s). A dyadic interval [2^r ML,2^{r+1} ML) contributes at most 3s/(2^r ML)+1 steps. Summing gives O(L/M+log s) with absolute constants. Hence the scaled number of steps converges to the displayed series I, by first holding J fixed and then letting J tend to infinity (take M approximately sqrt(J)). The series converges by comparison to j^{-3/2}. Taking initial v=s-1 gives K_s/L -> I; taking initial v=ceil(s/2)-2 and stopping at v<=1 gives the cycle lower constant, since tB>4s^2 for all t>=2s+2. The known balanced-interval upper bound from A103 is O(sqrt(s)), so the lower bounds establish the asymptotic order for genuinely optimal arbitrary-rule paths and cycles.

For the wheel corollary fix h+1 different colors excluded from the rim. On the other 4s colors, unite each vertex's guess lists across these h+1 hub values and discard other colors. Each list has size <=s. If this rim cycle strategy loses at a proper rim word, all h+1 possible hub worlds lose at every rim vertex; the hub sees the same word and can guess at most h of them. Thus the union must win, requiring the cycle length bound.

## 4. Explicit sharp P7 construction

Use q=12, colors 0,...,11. A matrix X has entries X(c,a), with row c specifying allowed predecessor colors a. All matrices below have zero diagonal. For endpoint relation X use the guesses {a!=c:X(c,a)=0}. For a transition X->Y use at observed neighbors (a,c) the guesses
```
{b != c : X(b,a)=1 and Y(c,b)=0}.
```
If the earlier path prefix has missed and its relation is contained in X, a further miss ensures the new pair belongs to Y. The number of guesses is exactly the entry (c,a) of (J-I-Y)X, where here I denotes the identity matrix and J the all-ones matrix.

For the left half, take L_0,L_1,L_2 as the following row bitmasks; bit a is X(c,a):
```
L0 = [3814,3548,3001,1907,3694,3533,2971,1847,1774,3293,2491,887]
L1 = [3854,3853,251,247,4064,4048,191,127,3824,3568,2831,1807]
L2 = [3852,3852,243,243,4032,4032,63,63,3312,3312,783,783]
R0 = [3546,3813,1913,2998,3757,3422,2967,1899,2797,1502,2487,1659]
R1 = [3854,253,251,3847,239,4048,4016,127,3599,3568,3056,1807]
R2 = [3846,249,249,3846,111,3984,3984,111,1551,2544,2544,1551]
```
The right half uses R_0,R_1,R_2 in reverse path direction. Both endpoint matrices have row size 8, giving exactly 3 guesses; both transitions on each side have all entries of (J-I-Y)X <=3. The central guess list at neighbors b,d is {c:L_2(c,b)=R_2(c,d)=1}; the identity L_2^T R_2=3J gives exactly three guesses. If the six outer players all miss, both incidence conditions hold for the actual center color, which is therefore guessed. All these finite caps and the literal seven-vertex winning statement are checked by [PathSevenAgent19.lean](../sims/PathSevenAgent19.lean).

### Design explanation (not needed to trust the masks)

Let A be the following directed Cayley matrix of S_3 with right generators (12) and (123), in lexicographic permutation order:
```
001100
000011
110000
000011
110000
001100
```
The generators and their four length-two products exhaust the six group elements, hence A+A^2=J_6. Double each group element to a pair of colors. Let D=A tensor J_2, let P swap the two members of each doubled pair, and let B_2=(I_6+A) tensor J_2-I_12. Then B_2 has degree 5 and B_2^2=2J_12+I_12. Let U_1=B_2 P=I_12+D, L_1=J_12-U_1, and L_2=J_12-I_12-B_2. Then B_2 U_1=2J_12+P and B_2 L_1=3J_12-P, giving the second transition cap.

The row sets of D are the three disjoint consecutive 4-sets. Construct U_0 by putting in column a the same within-block label in each of the three blocks, plus the next cyclic label in a's own block. Each column has four ones, diagonal included, and meets each row of D. Set L_0=J_12-U_0. Since J_12-I_12-L_1=D, the first transition cap follows from D L_0=4J_12-D U_0<=3J_12. The right matrices are simultaneous row/column relabelings of the left matrices by
```
pi = [0,3,1,2,5,6,4,7,9,10,8,11].
```
For the center, L_2=(J_6-I_6-A) tensor J_2. With M the 6x6 intersection-count matrix between the doubled groups and their relabeled groups, direct multiplication of the six-dimensional matrices gives (J_6-I_6-A)^T M (J_6-I_6-A)=3J_6. Equivalently L_2^T R_2=3J_12, checked literally in the caps. This is a finite design construction, not a SAT assumption.

## Reproduction and limits

- [PathLength19.lean](../sims/PathLength19.lean), blob c1024b26674f1527123f69daa562c4ef7938953f, standalone Std, Lean 4.36.0-rc2: all ten reported theorems pass, standard axioms only. Includes arbitrary-rule next-density, exact Reach semantics, two-sided join, square-root unit band, restricted-support bootstrap and terminal count. The cycle edge averaging and real asymptotic analysis are analytic, not claimed formalized.
- [PathSevenAgent19.lean](../sims/PathSevenAgent19.lean), blob f48f6302d84622bc08cdeb20cec2fa501cafec2b: seven finite budget caps and the literal proper-path win kernel-checked (8 standard-only reports).
- [saturation19.py](../sims/saturation19.py), blob d0969feb03aca5b71ec6cf5cf87419f057669ead: exact scalar recurrence and known balanced construction comparison; integer evaluation, no solver. For s=3,4,5,10,100,1000,10000 the path lower lengths are 7,9,9,15,51,165,525 and the cycle lower lengths are 5,5,6,9,27,84,264. Balanced construction upper lengths are respectively 11,15,15,23,83,264,840; the explicit P7 improves the first to 7, A110's P5 improves s=2 to 5. Cycle lower script returns only a trivial 3 for s<3.
- Exact optimal path lengths for all s and the sharp cycle asymptotic constant remain unresolved in general. The sharp path asymptotic constant is now proved by [Agent 67's non-tight construction](sharp-floor-phase-agent67.md); the exact finite ranges and other companion results are synthesized in the problem dossier. The original source asks broader proper multi-guess questions; no claim that these companions solve an entire distinct source question or add to the verified-original count.
