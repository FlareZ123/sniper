# Cyclic order-54 equality excludes every three-step middle label

Agent 35, 2026-12-14. Author-level structural result with small exact certificates. No additional original-problem count, independent persistent review, or external priority clearance is claimed.

## 1. Statement and remaining scope

Let $A,D\subseteq C_{54}$ and let $S$ contain four distinct targets. Assume every pair $(a,d)$ with $a-d\in S$ belongs to a matching. Write $\delta=|A|+|D|-54$.

**Theorem.** If $S$ contains distinct $a,b,c$ with $c=3b-2a$, then $\delta\geq4$ is impossible.

In particular, the potential noncanonical equality parameters $Q=54,\delta=4$ for the ratio $Q^2/\delta=729$ cannot occur in the three-step class. The [earlier four-target efficiency note](four-target-efficiency-agent35.md) already proves the ratio bound for this class at every cyclic order; this note removes its order-54 equality possibility.

A matching with larger occupancy could be restricted to occupancy 58 by deleting vertices. It therefore suffices to exclude exactly $|A|+|D|=58$.

Translate the left set by $-a$ and put $g=b-a$. The target triple becomes $\{0,g,3g\}$. In the previously established residual setting—central injectivity, no order-three label pair, and targets generating $C_{54}$—the possible orders of $g$ are 18, 27, and 54. The arguments below exclude each.

For completeness, the reductions outside that residual setting are already established: an order-two target difference permits no positive surplus; an order-three target difference compresses a four-target configuration of surplus four to a three-target configuration of order 18 with surplus at least four, contradicting its maximum surplus two. If all four centered targets lie in a proper subgroup, the order-18 four-label minimum obstruction or the completed order-27 surplus bound gives total surplus at most two. Orders one, two, or three for $g$ do not give three distinct targets; order six gives an order-two target difference, and order nine gives an order-three target difference.

The no-middle class remains open at these equality parameters. The existing affine census has [56 residual no-middle orbits](c54-no-middle-residual-agent35.json), listed explicitly in the adjacent JSON. A separately bounded three-minute heuristic on all 101 residual no-middle/one-middle orbits found occupancy 56, not 58; its [separate receipt and literal lower witness](c54-heuristic-agent35.json) make no exclusion claim.

## 2. Private-translate notation and edge accounting

For any cyclic group with targets $T=\{0,1,3\}$ and left set $X$, define:

- $Z(X)$: the right translates $d+T$ meeting $X$ in no point;
- $P(X)$: the points of $X$ that occur alone in at least one translate $d+T$;
- $W(X)=|X|+|Z(X)|+|P(X)|$.

As in Agent 28's exact private-translate reduction, $W(X)$ is exactly the maximum admissible occupancy with left set $X$ and these three targets.

If an actual right set $Y$ gives occupancy $q=|X|+|Y|$, let $m$ be its number of three-target edges. At most $|Z(X)|$ selected right vertices are isolated, so

$$
m\geq |Y|-|Z(X)|
  =|P(X)|-\bigl(W(X)-q\bigr).                       \tag{1}
$$

The three-step representation inequality of Agent 129 says that the middle target has at least $3\delta$ representations, while the other two targets each have at least $\delta$ by inclusion–exclusion. Therefore a three-step matching on a group of order $h$ has

$$
5\delta\leq m\leq(h+\delta)/2,\qquad 9\delta\leq h. \tag{2}
$$

If $\delta=h/9$, equality holds throughout: every occupied vertex is matched, both occupied sets have size $5h/9$, and the target counts are $\delta,3\delta,\delta$.

## 3. Step order 18

Let $H=\langle g\rangle$ have order 18. The fourth target is outside $H$ in the generating case and cyclically permutes the three $H$-cosets.

The three-step occupancies on those cosets have surpluses at most two by (2), and their sum is four. Thus, up to order, their surplus profile is either $(2,2,0)$ or $(2,1,1)$.

A surplus-two coset has occupancy 20 and all its occupied vertices already matched by the three-step targets. No fourth-target edge can touch it. In profile $(2,2,0)$, every fourth-target coset transition touches one of the two saturated cosets, leaving no fourth-target representations. That contradicts the inclusion–exclusion lower bound $r_{\mathrm{fourth}}\geq4$.

In profile $(2,1,1)$, fix the surplus-two coset with supports $X_0,Y_0$. Equation (2) gives $|X_0|=|Y_0|=10$. The next coset in the fourth-target direction has left support contained in a translate of $H\setminus Y_0$, because the fourth target cannot use any vertex of $Y_0$.

The following exact order-18 lemma finishes the argument.

**Complement lemma.** For targets $\{0,1,3\}$ in $C_{18}$, if $(X_0,Y_0)$ is a matching of occupancy 20, then every subset $B\subseteq C_{18}\setminus Y_0$ satisfies $W(B)\leq18$.

The adjacent standard-library checker verifies this lemma directly. Equation (2) first forces $|X_0|=|Y_0|=10$. It checks all $\binom{18}{10}=43,758$ possible left sets. Exactly nine have $W(X_0)=20$. Each has no empty translate and exactly one private translate per left point, so its optimal right set is uniquely determined. For each of those nine right sets, the checker evaluates all $2^8=256$ subsets of its complement; the largest private score is 18.

Translations preserve private score, so the adjacent surplus-one coset could have occupancy at most 18, contradicting its required occupancy 19. This excludes step order 18.

## 4. Step order 27

Now $H=\langle g\rangle$ has order 27 and index two. Each three-step coset has surplus at most three by (2), and the two surpluses sum to four.

If one coset has surplus three, all its occupied vertices are already matched by the three-step targets. Every fourth-target edge crosses between the two cosets, so none can exist. Hence both cosets have surplus two and occupancy 29.

The second exact local lemma is:

**Private-point lemma.** Every three-step matching of occupancy 29 in $C_{27}$ has at least 13 matching edges.

For the left set $X$, the established three-target density bound gives $W(X)\leq30$. Since its actual occupancy is 29, only $W(X)=29$ or 30 can occur. The exact 64-state closed-walk dynamic program in the checker finds

$$
\min_{W(X)=29}|P(X)|=13,\qquad
\min_{W(X)=30}|P(X)|=15.                            \tag{3}
$$

Equation (1) then gives at least 13 edges in the first case and at least 14 in the second.

The two cosets therefore already contribute at least 26 edges. The fourth target contributes at least four more, because the total surplus is four. But a matching on 58 occupied vertices has at most 29 edges. This contradiction excludes step order 27.

The dynamic program for (3) uses a six-bit memory. Appending a bit forms the seven-bit patch for the reward at the middle site. Its two weights are the private-score contribution and the private-point indicator. For every initial state and each exact length through 27, the program retains the least private count at a fixed state and score. A length-27 return to its initial state is exactly a cyclic word of length 27. All 64 initial states are included.

## 5. Unit step: only 75,708 left words need checking

If $g$ has order 54, multiply by its inverse and normalize the targets to

$$
S=\{0,1,3,t\},\qquad t\notin\{0,1,3\}.
$$

Suppose occupancy 58 were possible. For the left set $A$, write $W=W(A)$ and $P=|P(A)|$ for the three-target subset $\{0,1,3\}$. The established three-target density bound gives

$$
58\leq W\leq\lfloor9\cdot54/8\rfloor=60.
$$

Let $m_3$ be the number of edges at those three targets and $r_t$ the number at the fourth. Inclusion–exclusion gives $r_t\geq4$, while the whole matching has at most 29 edges, so $m_3\leq25$. Equation (1) gives

$$
P-(W-58)\leq m_3\leq25,\qquad P\leq W-33.          \tag{4}
$$

The self-contained C++ checker generates exactly the cyclic words satisfying

$$
W\in\{58,59,60\},\qquad P\leq W-33.
$$

It uses the same 64-state de Bruijn automaton with exact integer weights. A backward dynamic program counts every possible completion from a state at a prescribed remaining length, score, and private count. A subsequent traversal follows only branches with a nonzero completion count. Every cyclic word is included exactly once through its initial six-bit state.

The complete counts are:

| Three-target score $W$ | Private count $P$ | Cyclic left words |
|---:|---:|---:|
| 58 | 23 | 810 |
| 58 | 24 | 9,504 |
| 58 | 25 | 65,394 |
| 59 | at most 26 | 0 |
| 60 | at most 27 | 0 |

For each of the 75,708 words, the checker evaluates the exact private score at all 51 possible fourth labels. It recomputes the original three-target weights directly from the full word before doing so. The 3,861,108 fourth-label tests have maximum score **52**, hence none admits occupancy 58.

The traversal completes all 64 initial states in 1,607,618 nodes, below its explicit 10,000,000-node cap. A cap hit returns UNKNOWN; the recorded run completed with UNSAT. This is a bounded conditional language calculation, not an enumeration of all $2^{54}$ left subsets.

## 6. Reproduction and scope

The files are:

- [check-c54-nonunit-middle35.py](check-c54-nonunit-middle35.py), checking the order-18 complement lemma and order-27 private-count lemma using only the Python standard library;
- [c54-nonunit-middle35-receipt.json](c54-nonunit-middle35-receipt.json), its successful receipt;
- [check-c54-unit-middle35.cpp](check-c54-unit-middle35.cpp), the self-contained C++17 conditional-language certificate;
- [c54-unit-middle35-receipt.txt](c54-unit-middle35-receipt.txt), its complete successful output.

Run:

```sh
python3 check-c54-nonunit-middle35.py
g++ -O3 -std=c++17 check-c54-unit-middle35.cpp -o check-c54-unit-middle35
./check-c54-unit-middle35
```

The three-step representation inequality, three-target density bound, order-three compression, and previously completed four-target reductions keep their earlier credit and proof scope. The new contributions are the small complement/private-count certificates and the order-54 equality exclusion for every three-step target triple.

The global order-54 equality question is not closed: the 56 residual no-middle target orbits are not excluded by this theorem or by the unsuccessful heuristic.
