# Sharp universal deficit exponent 2/3 for p=5 and every d>=5

Agent 51, 2026-11-30. Companion theorem; independent review and scoped novelty pending. No new distinct original-problem count.

## Theorem

Fix \(p=5,d\ge5,Q=d-1\). With \(F(n)=\max_{|V(T)|=n}\gamma_d^5(T)\) and \(\delta(n)=n-QF(n)\), we have
\[
\boxed{\delta(n)=\Theta_d(n^{2/3}).}
\]
In fact every tree of order \(n\ge Q\), writing \(\delta_T=n-Q\gamma_d^5(T)\), contains a nonempty connected core of order \(O_d(\delta_T+1)\) outside which every component is an endpoint-attached private Q-vertex path. The odd packing radius introduces new exact equality shapes, but their short legs can all be absorbed into the core at linear cost in the deficit.

The proof extends [the p=4 core stability and arbitrary-depth hit theorem](p4-universal-two-thirds-agent51.md). It uses the admissible phase induction of [Agent 37](p4-p5-leading-bound-agent37.md). Unlike p=4, the state H3 alone is not admissible and its normalized deficit can be negative. The paired H3/H4 deficit and a short-leg packing argument resolve this obstruction.

## 1. Costs and exact transitions

Use the constructive costs \(c_R,c_P,c_1,\ldots,c_Q\) for the R,P,H states of the cited phase theorem. At height zero the cost is R=1, H=0 and P unavailable; at height one R=P=1,H=0. At a nonleaf with child subtrees \(U_i\), write \(S_r=\sum_i c_r(U_i)\). Then
\[
 c_R=1+S_1,\quad c_P=S_2+\min_j(c_R-c_2)(U_j).
\]
At height at least two,
\[
 Z=S_3+\min_{j:\,U_j\ {\rm nonleaf}}(c_P-c_3)(U_j),\qquad
 c_1=S_2,\ c_2=S_3,\ c_3=S_4,\quad
 c_r=\min(S_{r+1},Z)\ (4\le r<Q),\quad c_Q=Z.
\]
Only H4 and later may reset at p=5. The advance equations for H1,H2,H3 also hold at height at most one. These are attainable costs by the same packing-compatible reset/advance operations; in particular \(c_4\le\cdots\le c_Q\) by induction. Put \(x_i=N-Qc_i\) for a subtree of order N. All defined normalized costs are congruent to N mod Q. Thus \(x_4\ge\cdots\ge x_Q\), and \(x_3=1+\sum_i x_{4,i}\) on nonleaves. For a phase \(m=(R,P,m_1,\ldots,m_Q)\) of Q colors, define
\[
 A_h=\sum_{r=d-h+1}^{Q}m_r,\quad
 M=\max(0,P-1,\max_{2\le h\le d}(P+A_h-h)),\quad \Phi=R-1+M.
\]
The admissibility conditions are those of Agent 37: for d=5 positive mass in both \(\{R,H_2,H_4\}\) and \(\{P,H_1,H_3\}\); for d>=6 exclude support contained in any of \(\{H_2,H_Q\},\{P,H_1\},\{R,H_Q\},\{H_3\}\). The phase lemma implies
\[
s_m=N+\Phi-m\cdot c\ge0,\qquad \sum_i m_ix_i\ge-Q\Phi .
\]
At a singleton require P=0. The ordinary reset count is \(t_0=\max(0,\max_{2\le h\le d-3}(A_h-h+2))\). If it is zero, use t=1 when \(R+P+m_1+m_2=0\), or (d>=6) when \(P+m_1=Q-1,m_{d-2}=1\); otherwise t=t0. Reset the t oldest eligible colors (largest r), with multiplicities \(s_r\). Choose any distinguished nonleaf child; it receives
\[
 a=(P,t,R,m_1,m_2,m_3-s_3,\ldots,m_{Q-1}-s_{Q-1}),
\]
and other children receive \(b=(0,0,R,m_1+P,m_2+t,m_3-s_3,\ldots)\). These vectors are admissible, b never requires P at a leaf, and \(\Phi(a)\le M,\Phi(b)\le0\), as proved by Agent 37.

Keeping the attained deadline-0 and deadline-1 terms and the exact exceptional deadline-d-3 terms in that proof gives the useful identities
\[
\begin{split}
M&=\max(0,P-1,P+t-2,1-R-m_1-m_2),\\
\Phi(a)&=\max(P-1,P+t-2,1-R-m_1-m_2,-R-m_1),\\
\Phi(b)&=\max(-1,-R-P-m_1,1-R-P-m_1-m_2-t).
\end{split}\tag{1}
\]
The early H-prefixes after resets satisfy \(A'_h\le h-2\) for \(2\le h\le d-3\); the early new H-prefixes through \(d-4\) are therefore at most \(h-1\) in both a and b. The two optional changes t0=0 to t=1 do not change the maximum defining M, since the term \(P+t-2\) is then bounded by P−1. This proves (1) including d=5. Set \(\sigma=M-\Phi(a)\), \(c=-\Phi(b)\), both in \(\{0,1\}\). Exactly
\[
\sigma=1\ \Longleftrightarrow\ P=0,\quad t\le1,\quad R+m_1>0,\quad R+m_1+m_2\ge2.
\tag{2}
\]
For every distinguished nonleaf j at a height-at-least-two node with k children, optimizing the constructive costs can only improve upon this phase transition, so
\[
s_m(U)\ge \sigma+(k-1)c+s_a(U_j)+\sum_{i\ne j}s_b(U_i).
\tag{3}
\]

## 2. Two fundamental equality classifications

Write \(P_j\) for an endpoint-rooted path of j vertices in this proof (not a phase count).

First, the phase \(q=(P=1,H_4=Q-1)\) has potential 1 and is admissible for every d>=5. Its zero-slack tree is exactly \(P_{Q-1}\). At d=5 its distinguished trajectory is
\[
(P=1,H_4=3)\to(R=1,P=3)\to(R=3,H_1=1).
\]
The three b-potentials are −1, the sigma values 0,0,1, and terminal tight sizes \(R+P-\Phi\) are 0,2,1. Hence (3) forces a unary path of at most three vertices. For d>=6 use the age notation P=0,R=1,H_r=r+1. After j steps, \(1\le j\le Q-3\), the q-trajectory has one color at each age 0,...,j−2, three at age j−1, one at age j, and the remaining \(Q-j-3\) at H_(4+j) (omit if zero). The initial reset has size 3; until the high pile vanishes the next reset has size 1 (the high pile is one below its deadline, and the low colors do not trigger any larger prefix). At j=Q−3 and Q−2 the reset count is 0: at either step the maximum occupied age is at most Q−2 and direct prefix counts are at most h−2. Neither odd exception applies: the low colors include P or R, and the high pile, when present before its last step, accompanies a positive reset count. Throughout, the b-potential is −1, sigma=0 through j=Q−3 and sigma=1 at j=Q−2. The terminal sizes are 0 initially, 2 at \(1\le j\le Q-3\), and 1 at j=Q−2. These values follow by (1), including Q=5. In particular every tight q tree is a unary path of order at most Q−1. On a shorter path with P defined, H4 costs zero (advance until height at most one) and P costs one, so slack is positive. At \(P_{Q-1}\) both P and H4 cost one, giving slack zero. This proves the classification.

Next set \(E=x_3+x_4\). The admissible phases \(H_3=1,H_4=Q-1\) and \(H_3=Q-1,H_4=1\) both have potential zero. Adding their inequalities yields E>=0, with equality forcing x3=x4=0. For d>=6 the all-H4 phase is admissible and has potential 1, giving \(x_4\ge-1\).

We prove \(E(U)=0\) iff \(U=P_Q\); for d>=6 we also prove that \(x_3(U)=x_r(U)=0\) for *any* r>=4 forces \(U=P_Q\). The tree has height at least two since x3=N at smaller height. The reset bound for r>=4 and the exact H3 advance equation give, for every nonleaf child j,
\[
x_3(U)+x_r(U)\ge2+(x_P+x_4)(U_j)+\sum_{i\ne j}E(U_i). \tag{4}
\]
At d=5 the admissible phases \(P=1,H_4=3\) and \(P=3,H_4=1\), both potential 1, imply \(x_P+x_4\ge-2\), with equality only \(x_P=x_4=-1\). Thus (4) forces xP=x4=−1 at every distinguished nonleaf and E=0 on the others. A leaf has E=2; a second nonleaf would have x4 both 0 and −1. There is only one child, tight for q, hence \(U=P_Q\).

For d>=6, \(x_3=0=1+\sum_i x_{4,i}\) provides a child j with x4=−1, because x4>=−1. This child is nonleaf, and the q-phase inequality implies xP>=−1 there. Equality in (4) forces xP=−1 at j and E=0 at every other child. Thus x3>=1 at j (by E>=0). At another child i, E=0 forces x3=x4=0; it is nonleaf and the admissible \(P=Q-1,H_3=1\) phase of potential Q−3 implies \(x_P\ge-Q(Q-3)/(Q-1)>-Q\). Congruence mod Q then gives xP>=0. Resetting to i would give \(x_r(U)\ge1+x_P(U_i)+\sum_{h\ne i}x_3(U_h)>0\), a contradiction. So j is the sole child, tight for q, and U is \(P_Q\). Conversely, on \(P_Q\), H3 and all later H states cost one: the external vertex misses the terminal, while a legal advance/reset or direct reset uses one center. Hence x3=...=xQ=0.

## 3. Tight nondistinguished phases at d>=6

Suppose b is the nondistinguished child phase of an admissible transition, \(\Phi(b)=0\), and \(s_b(U)=0\). Denote its multiplicities by \(b_r\). Its R,P counts vanish. The early H-prefix bound through deadline \(d-4\) is at most h−1. Formula (1) shows one of precisely two types:
- no H1 or H2, with \(1\le b_3\le Q-1\) (all H3 is excluded, and all H4+ would have positive potential);
- exactly one low color in H1 or H2, no H3, and Q−1 higher colors (the parent has R+P+m1=1 and m2+t=0).
In both types the tail H5+ has at most Q−4 colors (take h=d−4); hence if there are Q−1 higher colors then H4 has at least three. In the following transfers we preserve admissibility and potential zero: early prefixes increase by at most one, and the remaining deadlines are checked by the displayed counts. Since b is tight, moving one color from i to j yields \(x_j\ge x_i\) whenever the modified phase remains admissible with potential zero.

**Intermediate H3 mass:** if \(2\le b_3\le Q-2\), we may transfer an H3 color to any supported higher state and a higher color back to H3 (both support parts remain nonempty). Thus all supported normalized deficits are equal to x3, hence zero. Section 2 yields \(P_Q\).

**All but one H3:** if \(b_3=Q-1\), transfer the lone higher color to H_Q; monotonicity \(x_Q\le x_r\) and the phase inequality force equality, so the resulting phase remains tight. For this phase t=1, its distinguished vector is q, and its nondistinguished phase has H3=1,H4=Q−1. Any nonleaf child can be distinguished, so every nonleaf child is a tight q tree, hence \(P_{Q-1}\). A leaf cannot be tight for the nondistinguished H-only vector (slack 1). The root has height at least two since the original tight H-only phase has zero potential. Therefore U consists of a root with k>=1 copies of \(P_{Q-1}\) as children. The k=1 case is \(P_Q\); the k>=2 cases are the new short-leg hubs.

We now establish the auxiliary characterization
\[
x_4(U)=-1\quad\Longleftrightarrow\quad U=P_{Q-1}. \tag{5}
\]
The all-H4 phase is tight on such a U. Its first reset has size 4, producing a with P=4,H5=Q−4 and b with H3=4,H5=Q−4. Here Q>=5. Along the a-trajectory after j steps for \(1\le j\le Q-3\), there are four colors at age j−1, one at each age 0,...,j−2, and the remaining \(Q-j-3\) at H_(4+j), if nonempty. The reset counts and terminal sizes follow exactly as for q: single resets while the high pile is nonempty, then zero resets at j=Q−3,Q−2, b-potential −1 at all j>=1, sigma=1 at j=Q−2, terminal size 2 at \(1\le j\le Q-3\) and 1 at j=Q−2. Thus any distinguished child at the first step is a tight unary path of at most Q−2 vertices. The initial b is of the intermediate-H3 type when Q>=6, or all-but-one-H3 type when Q=5; by the already established cases, a tight b tree has at least Q vertices. So no second child can be nonleaf (it could instead be distinguished), and no leaf is tight for b. U is a unary path of order at most Q−1, and congruence x4=−1 forces equality. The converse follows by the path cost computation.

**One H3, or one low color:** the remaining cases have one color at a state \(i\in\{H_1,H_2,H_3\}\) and Q−1 colors in H4+, including at least three H4. Transfer a H4 color to any later H state; the two low/high support parts stay admissible because H4 is not H_Q for d>=6 and at least two H4 remain. Early prefixes remain within the potential-zero limit. By monotonicity, this proves \(x_4=\cdots=x_Q\) and tightness gives \(x_i+(Q-1)x_4=0\). For i=H3 the admissible phase with Q−1 H3 and one H4 gives \((Q-1)x_i+x_4\ge0\), hence x4<=0. For i=H1 or H2 the analogous phase has potential −1, so \((Q-1)x_i+x_4\ge Q\), implying x4<0. Since x4>=−1 and integral, the zero case has x3=x4=0 and gives \(P_Q\); the negative case gives \(P_{Q-1}\) by (5).

This proves the needed exact containment: every zero-slack b tree with potential zero is either \(P_Q\), \(P_{Q-1}\), or a root with at least two children all equal to \(P_{Q-1}\). No degree bound has been used.

## 4. Uniform finite zero-run certificate

For d>=6, at a step following a distinguished transition the early H-prefixes through d−4 are at most h−1. Thus only the last eligible prefix can force \(t>1\), and its term is \(4-(P+R+m_1+m_2+m_3)\). After five steps the low counts P,R,m1,m2,m3 are the five previous reset counts (in reverse order). After six warmup steps all these counts lie in 0,...,4. For a zero-sigma run, if the five previous counts in chronological order are \(u=(u_0,\ldots,u_4)\), its next count t must satisfy
\[
t\ge4-\sum u_i,\qquad
t>1\Rightarrow t=4-\sum u_i,\qquad
u_4=0,\ u_3+u_2>0,\ u_3+u_2+u_1\ge2\Rightarrow t\ge2. \tag{6}
\]
The last constraint is (2). The possible optional resets never affect these necessary conditions.

For completeness the finite graph certificate is independent of d. On \(V=\{0,1,2,3,4\}^5\setminus\{(1,1,1,1,1)\}\), draw an edge from u to \((u_1,u_2,u_3,u_4,t)\in V\) iff (6) holds. Starting with \(S_0=V\), recursively take \(S_{k+1}\) to be all allowed successors of \(S_k\). Exhaustive integer evaluation gives cardinalities
\[
3124,\ 1034,\ 251,\ 92,\ 55,\ 37,\ 19,\ 7,\ 1,\ 0.
\]
The complete evaluation is the following small certificate (also in the accompanying script):
```python
from itertools import product
S = V = set(product(range(5), repeat=5)) - {(1,)*5}
def succ(u):
    for t in range(5):
        if t < 4-sum(u) or (t>1 and t != 4-sum(u)): continue
        if u[4]==0 and u[3]+u[2]>0 and u[3]+u[2]+u[1]>=2 and t<2: continue
        v = (*u[1:],t)
        if v in V: yield v
sizes=[]
for _ in range(10):
    sizes.append(len(S)); S={v for u in S for v in succ(u)}
assert sizes == [3124,1034,251,92,55,37,19,7,1,0]
```

Thus no zero run can avoid the all-ones state for more than eight edges after warmup. At that state t<=1. If t=0, the following zero step would require t>=2 by (6), inconsistent with the preceding sum 4. If t stays 1, oldest-first resetting must reset all Q distinct colors in any Q consecutive single resets: any color not yet reset is older than each already-reset color, and is eligible whenever the younger one is. After those resets the ages are 0,...,Q−1, one each. Every early prefix has at most h−2, so t0=0, and neither optional reset applies (low counts include P,R,H1,H2, and P+H1=2<Q−1). Hence a zero-sigma run has length less than \(L=Q+20\).

At d=5 only phases reachable from the path-initial states are needed. The complete reachable phase graph is below, with tuple order R,P,H1,H2,H3,H4, successor indices, sigma and c. The two starting indices are 3 and 4. This follows by the reset rule, and is checked in the script.

| Index | m | a | b | sigma | c |
|---:|:---:|---:|---:|---:|---:|
|0|000022|8|0|0|0|
|1|000121|6|0|0|0|
|2|000220|0|0|0|0|
|3|001111|7|1|1|1|
|4|001210|1|1|1|1|
|5|002200|2|2|1|1|
|6|010012|14|1|0|1|
|7|010111|11|1|0|1|
|8|020002|17|2|0|1|
|9|101110|3|3|1|1|
|10|102100|4|4|1|1|
|11|110011|12|3|0|1|
|12|111001|13|4|0|1|
|13|111100|9|4|0|1|
|14|120001|16|4|0|1|
|15|202000|5|5|1|1|
|16|211000|10|5|0|1|
|17|220000|15|5|0|1|

The longest distinguished zero run has four edges; the only b of potential zero is index 0, whose tightness is exactly E=0, hence \(P_Q\). This handles the small odd parity boundary without any large-d assumptions.

## 5. Degree-independent stability and short-leg elimination

Define \(\kappa(U)=0\) on the exceptional shapes of Section 3 (only \(P_Q\) when d=5), and otherwise \(1+\sum_i\kappa(U_i)\). The pruning lemma in Section 5 of [the p=4 theorem](p4-universal-two-thirds-agent51.md) applies verbatim with this definition: its hypotheses are inequality (3), a,b admissible, integer nonnegative slacks, \(c,\sigma\in\{0,1\}\), every tight b with c=0 having \(\kappa=0\), zero distinguished runs shorter than L, and terminal size \(N=s_m+R+P-\Phi\le s_m+Q+1\). All have been proved above (for d=5 use the closed 18-state set). For clarity, a tight subtree contributes at most \(K_0=L+Q+1\) to kappa by following its sole retained distinguished chain. In a general subtree distinguish a nonleaf maximizing kappa. Discard zero-slack b branches at c=0, and if a has zero slack also discard its b siblings (each has kappa at most K0, charge each nonzero slack). Total discarded kappa is at most \(K_0s_m\). Retained b edges with c=1 are charged by (3), and those with c=0 branch the positive-slack subtree, whose number of leaves is at most \(s_m\). Hence at most \(2s_m\) b edges remain, partitioning into at most \(2s_m+1\) distinguished chains. There are at most \(s_m\) positive-sigma edges, with each intervening zero run shorter than L. Terminal size adds at most \(s_m+Q(2s_m+1)\) beyond the chain-vertex count. Consequently
\[
\kappa(U)\le (4L+3Q+2)(s_m(U)+1). \tag{7}
\]

Remove a Q-vertex path of T and give the off-path components the path-initial phases of Agent 37. Their potentials are −1, and gluing the Q configurations as in his theorem gives \(\delta_T\ge b+\sum s_i\), with b the number of components. Keep the path in the core. Recursively cut exceptional subtrees: remove whole \(P_Q,P_{Q-1}\) paths as long or short legs; for a root with k>=2 short-path children, keep its root as an extra hub but remove all k short paths. Ordinary vertices plus the initial path form the base core, of order
\[
 N_{\rm base}\le Q+(4L+3Q+2)\delta_T.
\]
The total core (including the extra hubs) is connected and nonempty. Every removed component is an endpoint-attached path of order Q or Q−1. Each of the \(H_e\) extra hubs has at least two short legs. At d=5 no short legs occur and the desired stability is already proved. If no Q-path exists in T, one center dominates T and keeping the whole tree trivially satisfies the desired stability for n>=Q.

For d>=6, let \(N_0=N_{\rm base}+H_e\), let H be the number of core vertices with at least one private leg, \(L_\ell,L_s\) the long and short leg counts, \(H_s\) the number of hubs with short legs. Then
\[
 n=N_0+QL_\ell+(Q-1)L_s,\quad H_s\le N_{\rm base}+H_e,\quad H\ge H_e,\quad L_s\ge2H_e.
\]
Bipartition the core and choose the parity of short-leg hubs maximizing the sum of (short multiplicity minus one), at least \((L_s-H_s)/2\). At each chosen hub select the vertex two edges down any one of its short legs. At every unchosen short-leg hub select all short terminal leaves, and at every long leg select its terminal leaf. This forms a 5-packing: chosen short centers have mutual distance at least 2+2+2=6 by hub parity; a chosen center and a long terminal at the same hub have distance Q+2>=6; a chosen center and any terminal at another hub have distance at least 2+1+(Q−1)>=6; terminal pairs are at distance at least 2(Q−1)>=6. These centers dominate every hub and leg, since each chosen short center reaches every short leg of its hub within \(2+Q-1=d\). Greedily add any remaining undominated nonhub core vertices, preserving the packing since their current distance exceeds d. At most \(N_0-H\) additions are needed. The resulting cost yields
\[
\begin{split}
\delta_T&\ge QH-(Q-1)N_0+(Q/2-1)L_s-(Q/2)H_s\\
&\ge (Q/2-1)(L_s-H_e)-(3Q/2-1)N_{\rm base}\\
&\ge (Q/2-1)L_s/2-(3Q/2-1)N_{\rm base}.
\end{split}\tag{8}
\]
Thus \(L_s=O_d(\delta_T+1)\), and \(H_e\le L_s/2\) also. Absorb all the short paths into the core, which remains connected. Its new order is \(N_{\rm base}+H_e+(Q-1)L_s=O_d(\delta_T+1)\); the remaining legs are all Q-paths. This establishes the promised stability at every d>=5.

## 6. Matching exponent, evidence, and scope

The arbitrary-depth weighted hub-hit lemma of [the p=4 theorem](p4-universal-two-thirds-agent51.md), Section 1, applies for p=5 with \(B=a=2,J=8\). The new linear core bound therefore yields \(n=O_d((\delta_T+1)^{3/2})\), i.e. \(\delta(n)=\Omega_d(n^{2/3})\). The balanced two-level family in that paper gives the matching upper bound on delta for p=4; every 5-packing is a 4-packing, so the same lower bound on gamma and hence upper bound on delta holds unchanged for p=5, with the same Q=d−1. Thus the exponent is exactly 2/3.

The [reproducible certificate](../sims/p5-core-regression-agent51.py) verifies the finite 5-count graph, 18-state small-d graph, reachable phase transitions, q/H4 special trajectories and equality classifications. It passed d=5,...,12, respectively 18,141,269,460,706,816,1345,2269 reachable phases, on 11,312 tree/radius tests (each radius: every rooted unlabeled shape through order 10, 200 seeded random trees up to 501 vertices, both path lengths, and seven short-leg hubs up to degree 100). The only computer-dependent proof steps are the two fixed small graph evaluations; the unrestricted tree and d arguments above are analytic. The exact universal leading deficit coefficient remains open, as does the matching universal exponent for p>=6. This is a new companion theorem under review, not another original conjecture count.
