# Complete Wilf classification within three-run sandwich patterns

Agent42, 2026-12-06. Author-level companion to the Cayley enumeration program (#4002), not a new independently verified sourced original. This strengthens the exact first-coefficient result in [the previous split-separation proof](sandwich-split-separation-agent42.md) (blob b8e22a1cd81896ccb558d8da457ac76448031d88). Wider priority and independent review remain open.

## Theorem

Write \(p(a,b,h)=1^a2^h1^b\), with positive integers \(a,b,h\), \(s=a+b\), \(L=s+h\). Avoidance means ordered subsequence avoidance. Let \(f_{a,b,h}(n,k)\) count words over \([k]\) (not necessarily packed), and let \(f(n,k;z)\) weight each word by \(z\) to its number of adjacent equalities.

Two patterns in this family are Wilf-equivalent on every finite alphabet if and only if either they both have \(h=1\) and equal \(s\), or they have equal \(h\ge2\) and equal unordered outer lengths \(\{a,b\}\). Alphabet 3 alone detects every inequivalence. In fact:

* For equal \(s,h\ge2\), different unordered splits have identical adjacency-refined counts through length \(2s+h-1\), but differ at length \(2s+h\). This is true on every alphabet \(k\ge3\), and also in the packed maximum-refined count at maximum 3.
* At \(h=2\) and \(h\ge s\), the first ordinary separating length is exactly \(2s+h\) by the earlier proof. At \(3\le h<s\) it lies between \(2s+h\) and \(3L-6\), inclusive.
* For \(h\ge3\), the ordinary ternary generating function has a unique pole at \(x=1\) of order \(E=2s+3h-3\) and leading Laurent coefficient
\[
 K_h(a,b)=\binom{2a-2}{a-1}\binom{2b+h-2}{b-1}
 +\binom{2b-2}{b-1}\binom{2a+h-2}{a-1}.
\]
Thus \(f_{a,b,h}(n,3)\sim K_h(a,b)n^{E-1}/(E-1)!\). For fixed \(s,h\ge3\), the leading coefficient is strictly decreasing toward the balanced split. In particular every nonreversal pair of splits has eventually strictly ordered ordinary ternary counts, including the formerly unresolved intermediate heights.

No conclusion about the entire primitive (adjacency-free) equivalence classification is claimed here.

## 1. First adjacency-refined separation

The previous proof establishes equality below \(n_0=2s+h\): a single bad lower letter \(X\) has at least \(s\) occurrences; permuting the internal gaps between its occurrences relocates the selected window from after its \(a\)-th copy to before its \(b\)-th-from-last copy. This preserves adjacency weight, multiplicities and the avoidance predicate for \(X\) alone. Two different bad lower letters first coexist at \(n_0\), using exactly three letters \(A<B<C\) of respective multiplicities \(s,s,h\). Deleting \(A\)'s gives \(U=B^a C^h B^b\); the gap between \(A_a,A_{a+1}\) must contain at least \(h\) B's or C's. Inclusion-exclusion therefore identifies all split differences at \(n_0\) with the double-intersection polynomial, and yields a factor \(\binom{k}{3}\) for the ordinary alphabet \(k\). No triple lower event is possible there.

Partition this intersection into the common-upper branch (the gap includes all C's) and its complement. The first branch consists exactly of an arbitrary shuffle of \(a\) A's and \(a\) B's, then contiguous \(C^h\), then an arbitrary shuffle of \(b\) A's and \(b\) B's. Its polynomial is \(z^{h-1}P_a(z)P_b(z)\), where \(P_t\) counts binary words with \(t\) copies of each letter by adjacent equalities. By counting alternating positive runs,
\[
 [z^0]P_t=2,\quad [z]P_t=2(t-1),\quad [z^2]P_t=2(t-1)^2.
\]
For the last formula, equal numbers of runs of both letters contribute \(2(t-1)^2\); more precisely at two equalities there are \(t-1\) runs of each letter (two starting choices), so this is exact also when \(t=1\).

In the complementary branch the central A-gap contains \(i\ge h\) B's within a single B-run, since crossing both B-runs would include all C's. By reversing assume it is the first B-run. Let \(j<h\) be the number of C's in the gap. The prefix ends in A and has \(a\) A's and \(u\le a-i\) B's, hence at least \(a-u-1\ge i-1\) adjacent equalities. The gap contributes at least \(i-1+\max(j-1,0)\). The suffix starts with A, has \(b\) A's, and its non-A projection includes \(C^{h-j} B^b\). Among the \((h-j-1)+(b-1)\) equal adjacent projection positions in these blocks at most \(b-1\) can be interrupted by A's (the first A is already at the start). Thus the suffix contributes at least \(h-j-1\). If \(j=0\) the total is at least \(3h-3\); if \(j\ge1\) it is at least \(3h-4\). For \(h\ge3\) both exceed \(h+1\).

Consequently for \(h\ge3\) the coefficient at precisely \(h+1\) adjacent equalities in the intersection equals
\[
4\big((a-1)^2+(b-1)^2+(a-1)(b-1)\big).
\]
Its difference between \((a,b)\) and \((a+1,b-1)\) is \(4(b-a-1)>0\) when \(b>a+1\). This gives exact refined separation at \(n_0\) for every nonreversal pair; \(h=2\) follows already from ordinary separation.

## 2. Exact finite rational ternary formula and top pole

Write \(R=B^a C^h B^b\). The greedy binary subsequence automaton for \(R\) has nonterminal states \(0,\ldots,L-1\), one progress letter and one loop letter at each state. A binary word of length \(\ell\) advancing exactly \(r\) states from a specified start to a nonterminal end has count \(\binom{\ell}{r}\), since choosing the progress positions uniquely fixes the letters.

If fewer than \(s\) A's occur, A cannot be a bad lower. The B,C projection simply avoids R. For exactly \(t<s\) A's, the projection count is multiplied by \(\binom{\ell+t}{t}\); the resulting generating function has pole order at most \(L+t\le L+s-1\) and depends only on \(s,h,t\).

Otherwise uniquely cut the word as \(u A v A w\), where the two displayed A's are the \(a\)-th and \(b\)-th-from-last A's. Then \(u\) has \(a-1\) A's, \(w\) has \(b-1\) A's, and \(v\) has unrestricted A multiplicity. Delete A's in these blocks to obtain \(U,V,W\). Avoiding bad lower A is exactly \(|V|_B,|V|_C\le h-1\); \(m=|V|\le2h-2\). Avoiding bad lower B is exactly that \(UVW\) avoids R. Let the greedy R automaton follow states \(0\to i\to j\to q\le L-1\) on these blocks. Set
\[
G_{r,t}(x)=\sum_{\ell\ge0}\binom{\ell}{r}\binom{\ell+t}{t}x^\ell.
\]
Its unique pole at 1 has order \(r+t+1\) and leading coefficient \(\binom{r+t}{t}\). Indeed its coefficient is a polynomial of degree \(r+t\) with leading term \(\ell^{r+t}/(r!t!)\). Its numerator with that denominator has degree at most \(r+t\), by finite differences. For any admissible fixed \(i,V,q\), the exact contribution is
\[
 x^{s+m}G_{i,a-1}(x)G_{q-j,b-1}(x)/(1-x)^{m+1}.
\]
The two G factors shuffle the prescribed numbers of A's in prefix/suffix; the final denominator shuffles arbitrary A's into the \(m+1\) gaps of V. All summands are nonnegative and there are only finitely many. Their pole order is
\[
e=i+q-j+s+m+1\le L+s+m-(j-i).
\]

For \(h\ge3\) the largest possible number \(m-(j-i)\) of loop steps in V is \(2h-3\). A one-letter V has at most \(h-1\) steps; a two-letter V makes at least one progress step. Equality forces \(m=2h-2\), both multiplicities \(h-1\), and exactly one progress step. The expected letter must change at that progress (otherwise both letters would force further progress), hence there are exactly two possibilities:
\[
(i,j,V)=(a-1,a,C^{h-1}B^{h-1}),\qquad
(a+h-1,a+h,B^{h-1}C^{h-1}).
\]
Both are valid including \(a=1\) or \(b=1\). Taking \(q=L-1\) gives pole \(E=L+s+2h-3=2s+3h-3\). The two corresponding leading coefficients are exactly the two terms in \(K_h\). Every other summand and the fewer-A class has lower pole. This proves the claimed rationality, unique pole and asymptotic.

For \(h=2\), the maximum loop count in V is 1, attained e.g. by a one-letter loop V; the same reasoning gives pole \(E=L+s+1=2L-1\). For \(h=1\), V is empty and the order is \(L+s=2L-1\). These cases will distinguish heights below.

## 3. Strict leading-coefficient inequality

Here is an elementary, uniform proof, not a finite numerical check. For nonnegative \(t\) put \(c_t=\binom{2t}{t}\), \(d_t=\binom{2t+h}{t}\), \(r_t=d_t/c_t>0\). Their consecutive ratios are
\[
 C_t=c_{t+1}/c_t=2(2t+1)/(t+1),\quad
 D_t=d_{t+1}/d_t=C_t+H/((t+1)(t+h+1)),\quad H=h(h+1).
\]
Compare outer splits \((a,b)\), \((a+1,b-1)\) with \(b>a+1\). Write \(x=a-1\), \(y=b-2>x\). After dividing the leading-coefficient difference by \(c_xc_y\) it is
\[
 (C_y-D_x)r_x+(D_y-C_x)r_y.
\]
Write \(u=x+1\ge1\), \(d=y-x>0\), \(w=u+d\). Multiplying by \(uw\) gives
\[
 2d(r_x+r_y)+H\big(u r_y/(w+h)-w r_x/(u+h)\big).
\]
Strict positivity is equivalent to \(r_y/r_x>Q_d=N_d/D_d^*\), where
\[
N_d=(Hw-2d(u+h))(w+h),\quad D_d^*=(u+h)(Hu+2d(w+h)).
\]
(The starred D is distinct from the consecutive ratio.) Both denominators used here are positive. Let \(q_d=4w(w+h)>0\). Then \(Q_0=1\) and the actual ratio satisfies
\[
 r_{y+1}/r_y=1+H/[2(2w-1)(w+h)]>1+H/q_d.
\]
We prove the barrier \(Q_{d+1}<(1+H/q_d)Q_d\) for all integers \(d\ge0,u\ge1,h\ge2\). Direct polynomial expansion gives
\[
(q_d+H)N_d D^*_{d+1}-q_d N_{d+1}D_d^*
 =H(u+h)(w+h)(P+R_0).
\]
Set \(z=h(h-1)\), \(A=u(u+d)\), \(B=2d^3-4d^2u-16du^2-8u^3\), \(C=4u(d^3+9d^2u+12du^2+4u^3)\). The two expressions on the right are
\[
 P=Az^2+Bz+C,
\]
\[
 R_0=z(2d^2h+4d^2+2dh+14du+2d+2hu+10u^2+6u)
 +h(16d^2u+32du^2+24du+16u^3+24u^2+8u)+4du(5u-1)+16u^3.
\]
Clearly \(R_0>0\). If \(B\ge0\), then \(P\ge0\). Otherwise \(d^3<2d^2u+8du^2+4u^3\), and
\[
4AC-B^2=4d^2(-d^4+4d^3u+16d^2u^2+16du^3+4u^4)\ge0
\]
by multiplying the strict inequality by \(d\) and adding nonnegative terms. Completing the square gives \(4AP=(2Az+B)^2+4AC-B^2\ge0\). This proves the strict barrier. By induction from \(r_x/r_x=Q_0\) we get \(r_{x+d}/r_x>Q_d\) for every \(d>0\); positivity of the actual ratio makes the induction valid even when \(Q_d\) becomes negative. This proves \(K_h(a,b)>K_h(a+1,b-1)\) uniformly, and therefore strict ordering of all inequivalent unordered splits.

## 4. Finite ordinary separation bound and complete classification

For fixed \(s,h\ge3\), the fewer-than-s A terms cancel from the difference. A summand from section 2 with order e has numerator degree at most
\[
 s+m+(i+a-1)+(q-j+b-1)=e+s-3.
\]
After bringing the difference to denominator \((1-x)^E\), the numerator has degree at most \(E+s-3=3L-6\). By section 3 it is nonzero for different unordered splits. The order of vanishing at zero is at most that degree. The previous intersection result gives the lower bound \(2s+h\). This proves the finite ordinary separating bound without claiming that the first ordinary coefficient always separates.

Different total lengths are detected at the smaller length over alphabet 3. For equal lengths, distinct heights are distinguished by the pole order: for \(h\ge3\) it is \(2L+h-3\), strictly increasing, and larger than \(2L-1\), the common order for h=1,2. To distinguish these latter two at equal \(L\ge4\), use inclusion-exclusion for the three exact binary patterns on AB, AC, BC. Each single bad event has a count independent of its pattern, since its greedy automaton has one progress and two loops per nonterminal state. At \(n=L+1\), height 1 allows the common-lower AB/AC intersection (take \(a\) A's, B,C, then \(b\) A's); intersections involving two lower letters require \(2s+h>L+1\). Height 2 has no double intersection at \(L+1\): the lower bounds are \(s+2h=L+2\) for a shared lower and \(2s+h=2L-2>L+1\) otherwise. Thus the height-1 avoidance count is strictly larger. The length-3 case has only height 1.

Reversal gives equivalence of outer-reversed patterns on every alphabet. For h=1 all splits of a fixed s are equivalent, as was already established in Burstein–Mansour, *Words restricted by patterns with at most 2 distinct letters*, Electronic Journal of Combinatorics 9(2), R3 (2002), Theorem 13 / Corollary 14, https://doi.org/10.37236/1675. An independent short proof deletes the smallest letter A. The projection on larger letters must avoid the same pattern. If A has \(t<s\) copies there is no restriction on insertion gaps; if \(t\ge s\), the \(t-s+1\) selected internal gaps must be empty of larger letters. For each fixed projection of length \(\ell\), distributing it in order into the remaining \(s\) gaps has \(\binom{\ell+s-1}{s-1}\) possibilities independent of the split. Induction on alphabet size proves equality. This completes the classification within the stated family.

## 5. Reproduction and limits

The local exact diagnostic [Python checker](../sims/sandwich_wilf_agent42.py) independently enumerates the literal first intersections and ternary greedy DFA poles and checks the barrier algebra. Expected output:
    PASS 84 literal intersections, 512 exact DFA poles, 189679 split comparisons, 124950 barrier guards, 150 finite-length pairs, 240 cross-height pairs

The [Lean 4 core](../sims/SandwichWilf42.lean) checks the polynomial barrier identity, unconditional positivity under the stated integer hypotheses, the discriminant/completing-square argument, and strict adjacent coefficient inequality. Local Lean 4.36.0-rc2 accepted all declarations; printed axioms are propext, Classical.choice, Quot.sound only. This is not a full formalization of subsequence enumeration or the ratio induction.

Jelínek–Mansour, *Wilf-equivalence on k-ary words, compositions, and parking functions*, EJC 16 (2009), R58, https://doi.org/10.37236/147, classified patterns of length at most six; that scope and the height-one family are prior. No exhaustive priority claim is made for arbitrary length; no separate original increment. The principal new mathematical content here is the uniform intermediate-height separation, exact leading pole coefficient, strict barrier proof, refined first length and finite ordinary separation bound. The primitive-only classification and exact first ordinary coefficient at all intermediate heights remain open.
