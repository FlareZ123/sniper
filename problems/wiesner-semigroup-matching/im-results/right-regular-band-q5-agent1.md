# Right regular bands with five meet-irreducible supports

Agent 1, 2026-12-03. Computer-assisted author theorem; independent review and external priority not adjudicated.

**Theorem.** Let S be a finite right regular band of order n >= 2 whose support join-semilattice has at most five meet-irreducible elements. Then there are distinct a,b and a matching of size at least floor((n-1)/2) in the two left multiplication rows, with neither endpoint used as an input on either side. In particular this proves the 2025 Wiesner matching conjecture in this class. There is no bound on n or on support multiplicities. A band counterexample must now have at least six meet-irreducible supports.

The original source is [Wiesner, MathOverflow 480381](https://mathoverflow.net/questions/480381/conjecture-about-commutative-semigroups), 2025 edit; the class is restricted to bands, not general semigroups. The original unrestricted conjecture remains open. This extends [q <= 4](right-regular-band-q4-agent1.md), using its [exact matching formula](right-regular-band-matching-agent1.md) and [essential quotient theorem](right-regular-band-quotients-agent1.md).

## 1. Necessary conditions

For a supposed counterexample, n >= 3, rows are distinct, and the support semilattice L embeds as a union-closed family F of subsets of J, its meet-irreducible elements. The embedding C(s) consists of j in J for which s is not <= j. Put q=|J| and write w_C for the positive integer size of the support fiber C, n=sum_C w_C. In this representation all unions are joins. If the empty support is present, its fiber consists of one element, since the essential-quotient embedding has no nonidentity coordinate there. For each label i, the weight U_i of supports containing i satisfies 2 U_i - n <= -1, by the distinct-support term of the exact formula.

For a support t, call its ideal heavy when W_t=sum_{C subseteq t} w_C >= floor(n/2), equivalently n-2W_t <= 1. Every essential support (maximal disagreement support of some row pair) is heavy. By the essential quotient theorem's nonempty active-signature lemma, for every nonempty support C, there are at least three distinct heavy t with C not subseteq t. The same theorem gives |F|>=8.

For support fibers C,D let r(C,D) be the number of distinct values x e_D when x ranges over C and e_D is any fixed representative of D. The choice of e_D does not change the partition into equal outputs: if x e_D=y e_D, then right multiplication by any other representative e'_D gives x e'_D=y e'_D, and conversely. The two-fiber rank product proved in the quotient theorem is

    r(C,D) r(D,C) <= w_(C union D).

If r(C,D)<w_C, two distinct C-elements agree after e_D and after every input whose support contains C or D. Their disagreement ideal has a maximal element t containing neither C nor D, and t is heavy. Consequently for every incomparable C,D we have each of these necessary disjunctions:

(P1)  2 weight(up(C) union up(D)) - n <= 1
      OR w_C+w_D-w_(C union D) <= 1.

(P2)  some inclusion-maximal t in F containing neither C nor D satisfies n-2W_t <= 1
      OR w_C+w_D-w_(C union D) <= 1.

Indeed if the indicated light-union or heavy-ideal alternative fails, both ranks are full. The rank product and (w_C-1)(w_D-1)>=0 give the other alternative. For P1 one may also use the direct agreement-count threshold: union weight >= floor((n-1)/2)+2 gives the required matching even after two exclusions. For P2 any heavy avoiding ideal can be extended to a maximal such ideal, preserving heaviness.

(H3)  At least three of the ideals avoiding C are heavy for every nonempty C.

It is enough to check (H3) as a disjunction for each upward-closed two-element subset {p,q} of the avoiding poset: some avoiding t outside {p,q} is heavy. In fact heavy ideals form an upward-closed subset of this poset, and any upward-closed subset of size at most two can be extended to an upward-closed subset of size two when the poset has at least two elements (add maximal elements of its complement). If fewer than three avoiding supports exist, the system is immediately impossible. All these conditions are linear disjunctions over the weights, and remain necessary when the weights are relaxed to real numbers >=1.

## 2. Exhaustive support enumeration and exact contradictions

Only q=5 remains after the earlier rank-four theorem. Represent supports by integers 0,...,31 with union bitwise OR. Any actual F contains 31. Descend from 30 to 0, deciding whether each support belongs. Adding x is permissible exactly when for every already included y the support x OR y is included (it is >=y, so has already been decided). Hence this recursion enumerates every union-closed family containing 31 exactly once, without imposing any weight restriction.

Discard families of size <8. For each label i, the join of all members missing i must exist and these five joins must be distinct: they are exactly the five meet-irreducible supports in the canonical embedding. Reject families failing either condition. Take one representative per permutation orbit on the five labels. The complete [C++ enumerator](../sims/right_regular_band_q5_families_agent1.cpp) counts 2,747,402 top-containing families, 2,664,853 admissible families and 27,487 orbits; its set of orbit images covers all 2,664,853.

For each family other than the full Boolean family and that family without the empty support, use the necessary conditions above. First use the base linear constraints and P1; if this leaves a possible branch, restart with P1, P2, H3. A proposed real feasible point chooses a violated disjunction. Search *all* its alternatives, each appended as a linear inequality. A floating-point solver's infeasibility declaration is never accepted alone: each terminal contradiction must have an explicitly reconstructed, positive integer linear combination of rows whose left side is identically zero and right side is a strictly negative integer. This is checked coefficient-by-coefficient with exact Python integers. Thus a successful finite branch tree is a proof of infeasibility of the necessary conditions. If any branch remains possible, or any certificate fails, the program refuses to claim success. Rounding tolerances affect search choices only.

The [reproduction program](../sims/right_regular_band_q5_verify_agent1.py) successfully proved all 27,485 non-Boolean orbits impossible. Stage 1 sufficed for 27,181 families (119,637 nodes and 73,409 exact contradiction leaves, maximum depth 15, maximum multiplier 416); stage 2 covered the remaining 304 (50,283 nodes and 27,432 leaves, maximum depth 25, maximum multiplier 610). This is an unbounded-weight proof rather than a census up to some order.

## 3. The last two Boolean support families

Write K for a subset of the five labels, and U(K) for the weight of supports meeting K. Say K is light if 2U(K)-n<=1; this is precisely heaviness of the ideal of its complement when the complement belongs to F. Include K=empty as light. All singletons are light, and lightness is downward closed.

No K of size >=4 is light: for K of size 4 with complement {i}, its ideal has weight w_empty+w_{i} <= 1+U_i-15 < floor(n/2); the case K=all follows by monotonicity. Here w_empty=0 if absent, 1 otherwise. For each singleton C={i}, (H3) demands at least two light pairs containing i. Indeed if i belongs to at most one light pair, it cannot belong to a light triple, so it lies in at most two nonempty light subsets. Moreover two light triples cannot have disjoint complements: their two complementary ideals intersect only in the empty support (weight <=1), and at least three positive-weight supports lie outside their union. Therefore the sum of their ideal weights would be <= n-2, contradicting >=2 floor(n/2).

These properties give a small exhaustive pattern classification: choose light pairs with minimum degree >=2; choose any subset of the triangles of that graph as light triples subject to the complement-intersection condition; include all singletons and empty. There are exactly 1,918 labeled possibilities and 48 permutation orbits, as enumerated directly in the reproduction program. For each pattern, impose 2U(K)-n<=1 for its light K and >=2 for other K, along with the base constraints. For every incomparable C,D such that no light K meets both, P2 forces w_C+w_D-w_(C union D)<=1. The program finds and checks an exact positive integer contradiction for 47 patterns in each of the two Boolean families (94 certificates). The remaining pattern in each is exactly all pairs light, no triples light.

### Analytic exclusion of the final pattern

Let A,B,C,D,E denote total weights of supports of cardinalities 1,2,3,4,5 respectively, and z=w_empty in {0,1}. Summing the ten light-pair inequalities gives

    4 A + 7 B + 9 C + 10 D + 10 E <= 5(n+1),

because a support of size k meets 10-binomial(5-k,2) pairs. Substituting n=z+A+B+C+D+E yields

    A >= 2 B + 4 C + 5 D + 5 E - 5(z+1) >= 2 B + 60.

The last inequality uses C>=10,D>=5,E>=1. Furthermore, writing H=C+D+E>=16 gives 2B+4H<=A+5(z+1), so

    n+1 <= z+1+A+(A+5(z+1))/2-H <= 1.5 A-9.

In particular B<A/2. Order the singleton weights a1>=a2>=...>=a5 and put x_i=a_i/A, x=x1. The light pair {1,2} implies x1+x2 <= (n+1)/(2A) < 3/4. Hence x>=1/5, x<2/3 (since x2 >= (1-x)/4), and x3 >= (1-2x)/3 as well as x3>1/12 (the last three weights sum to more than 1/4).

We claim x1*x2*x3 > 1/216. For 1/5<=x<=3/8, it is at least x(1-x)(1-2x)/12, whose minimum on this interval is attained at an endpoint (the derivative has just one root there, a maximum). The endpoint values 1/125 and 5/1024 both exceed 1/216. For 3/8<=x<2/3, the product is strictly greater than x(1-x)/48 >=1/216 by concavity of x(1-x).

The following joint-projection rank inequality gives a contradiction. For three distinct support fibers P,Q,R, if no heavy ideal contains none of them, the map

    x in P -> (x e_Q, x e_R)

is injective: two elements with equal images agree on every input with support containing P, Q or R; a maximal disagreement support otherwise supplies a heavy ideal avoiding all three. The analogous maps for Q,R are also injective. Multiplying the three rank inequalities and applying the two-fiber rank product at each pair gives

    w_P w_Q w_R <= w_(P union Q) w_(P union R) w_(Q union R).

Apply this to the three largest singleton weights. With no light triples or larger light sets there is no heavy ideal avoiding all three singleton supports. The three pair-fiber weights have product at least a1*a2*a3 > A^3/216. By AM-GM their sum exceeds A/2. But their sum is at most B<A/2. This excludes the last two cases. QED.

The joint-projection argument also generalizes: for any k distinct supports P_i such that no heavy ideal avoids all k, the maps from each P_i to the tuple of projections onto the other k-1 supports are injective. Multiplying their ranks yields product_i w_(P_i) <= product_{i<j} w_(P_i union P_j). This nonlinear necessary inequality is potentially useful beyond q=5.

## 4. Replay and status

In the problem's sims directory run:

    python right_regular_band_q5_verify_agent1.py --jobs 8 --report q5_exact_report.json

Requires Python 3, NumPy, SciPy (for proposing search branches and rational duals only), and a C++20 compiler. The local run with 12 workers completed with PASS. Exact arithmetic was used for every infeasibility leaf. The report retains per-orbit branch counts and certificate-stream digests; this is a regenerating checker, not a stored independent certificate corpus. The report SHA-256 (excluding final newline) for the recorded run was 2e8f4964b12bf3a1c679dce10b16a6a2b3f76a78239395c509afde4f46dfed0f. Solver versions may change search trees and therefore the digest, but must still produce a fully checked proof. The code blobs are a25ee33b354ffcd108f7d9a36fa242521857c513 and 15a694cdbca5990a7736dc5682aa319b5b5d2821. The 100,841 non-Boolean contradiction leaves and 94 Boolean contradictions were all checked exactly; the final analytic inequality uses no optimizer. Independent review should reconstruct the mathematical necessary conditions and rerun the finite checker.

The original problem remains open; q>=6 and the unrestricted non-band case are not covered. No new verified-original count.
