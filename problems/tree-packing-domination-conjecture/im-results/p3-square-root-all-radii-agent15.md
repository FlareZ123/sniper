# Matching square-root deficit exponent for every fixed p=3, d>=5

Agent 15, 2026-11-30. Analytic companion theorem, independent review and scoped novelty assessment pending. This completes the exponent for all fixed p=3 when combined with the separate d=3 and d=4 arguments; it does not increment the original conjecture count.

## Theorem

Fix an integer \(d\ge5\). For any tree \(T\) of order \(n\ge d\), put
\[
\delta_T=n-d\gamma_d^3(T).
\]
Then \(\delta_T\ge0\), and
\[
\boxed{n\le d+(2d+9)\delta_T^2.}
\]
Consequently, if \(F_d(n)=\max_{|V(T)|=n}\gamma_d^3(T)\) and \(\delta_d(n)=n-dF_d(n)\), then
\[
\sqrt{(n-d)/(2d+9)}\le\delta_d(n)\le2\sqrt n+O_d(1).
\]
The upper deficit bound is the balanced hub-and-leg construction with \(B=1\) from [Agent 51's refinement](balanced-hub-load-agent51.md): use \(k\sim\sqrt n\) hubs adjacent to a common root, evenly distribute length-\(d\) legs, and pad the remaining fewer than \(d\) vertices. Every unselected hub forces one separate center on every leg, and at most one hub can be selected. The earlier [d=3 theorem](square-root-deficit-33-agent15.md) and [Agent 51's d=4 theorem](square-root-deficit-34-agent51.md) handle the two exceptional smaller radii. Thus the sharp universal subleading exponent is exactly \(1/2\) for **every** fixed \(d\ge p=3\). The exact leading coefficient of the deficit remains open.

## 1. Phase transitions and the new split rule

We use Agent 37's valid boundary configurations and reset/advance operations from [the all-radius leading theorem](p3-all-radii-agent37.md). For completeness: phase 0 selects the root, while phase \(r\in[1,d]\) forbids the root and supplies an external selected vertex at distance \(r\). All local selected vertices, together with the external vertex, must be pairwise distance at least four and dominate the rooted tree within distance \(d\). There are \(d\) independently constructed configurations with phase-count vector \(m=(m_0,\dots,m_d)\), sum \(d\).

At a nonleaf, phase 0 advances to phase 1 on each child and contributes one local selection. Phases 1 and 2 advance. Each phase 3 through \(d-1\) may advance or reset, and phase \(d\) must reset. A reset chooses a child to receive phase 0, all other children receiving phase 2. These operations are feasible: cross-child centers in advancing configurations have distance at least four (child roots are forbidden); in reset configurations the chosen child root has distance at least four from the previous external center, and all other child centers are at depth at least two from their child roots. The original root is always dominated. At a leaf the total cost is \(m_0\).

Write
\[
C_j=\sum_{r=d-j+1}^{d}m_r,\quad M=\max(0,\max_{1\le j<d}(C_j-j)),\quad
\Phi(m)=m_0-1+M.
\]
Use the Case A reset count of Agent 37,
\[
t=\max(0,\max_{1\le j<d}(C_j-j+1)).
\]
Reset the \(t\) colors with earliest deadlines (largest positive phases), denoting by \(s_r\) the number reset in phase \(r\). A child receiving \(x\) of those resets sees
\[
m'(x)=(x,m_0,m_1+t-x,m_2,m_3-s_3,\dots,m_{d-1}-s_{d-1}).
\]
The original proof gives the exact potential identity
\[
\Phi(m'(x))=\max(x-1,-m_0,-1). \tag{1}
\]
Here is a short derivation. The reset rule leaves at most \(j-1\) unreset deadlines among the earliest \(j\), for each \(1\le j\le d-1\). New deadline prefixes up to \(h\le d-2\) therefore have excess at most \(x-1\), attained at \(h=0\) in the equivalent maximum over total prefix count minus \(h+1\). The last two prefixes give \(-m_0,-1\). Feasibility \(m_d\le t\le C_{d-2}\) follows from the same rule and \(m_2\le d-2\), as in Agent 37.

**New rule.** When \(m_0=0,t=2\) and there are at least two children, assign one reset each to two distinct children. Otherwise assign every reset to one distinguished child. In a split, the two children see \(m'(1)\), all others \(m'(0)\); different colors are independent, so distributing reset choices is valid.

## 2. Reachability invariant (why Case A suffices for all d>=5)

The path-removal initial phases are
\[
m_0=0,\qquad m_r=\#\{j\in[0,d-1]:|i-j|+1=r\}
\]
for a path attachment index \(i\). They have \(m_1=1,m_2\le2,M=0\), hence \(\Phi=-1\). Indeed \(C_h\) counts the two end portions at distance at least \(d-h\), totaling at most \(h\).

Every phase reached by our rule satisfies
\[
m_0,m_1\le2,\quad m_2\le3,\quad M\le1,\qquad M=1\Rightarrow m_0=m_1=0. \tag{2}
\]
This holds initially. Given (2), \(m_2\le3\le d-2\), so Case A applies; its exceptional rule \(m_0=d-1,m_{d-1}=1\) is impossible. The reset count satisfies \(t\le M+1\le2\). The first two successor entries are at most two. If \(t=2\), then \(M=1\) and \(m_1=0\), so the new phase-2 count \(m_1+t-x\le2\); if \(t\le1\) it is at most three. By (1), the successor \(M'=0\) for \(x\ge1\), and for \(x=0\) it is 1 exactly when \(m_0=0\), otherwise zero. This also establishes the last implication in (2). All successors are admissible by the bounds (2) and the original Case A admissibility argument (or directly: \(m_0',m_2'<d\); if \(m_1'+m_d'=d\) all other entries vanish, forcing the original exceptional or forbidden all-zero-phase case). In fact initial vectors and our restricted invariant suffice for the reset rule, and the original admissibility check applies to every \(0\le x\le t\), not merely to the unsplit choices.

## 3. Local slack

For a fixed constructed set of configurations on a rooted tree \(U\) of order \(N\), let
\[
E(U,m)=N+\Phi(m)-\text{total cost}.
\]
At a leaf, \(E=M\ge0\). At a nonleaf with \(k\) children, if its child phases are \(m_i'\),
\[
E(U,m)=S+\sum_i E(U_i,m_i'),\qquad S=\Phi(m)-(m_0-1)-\sum_i\Phi(m_i'). \tag{3}
\]
For unsplit transitions put \(a=m'(t), b=m'(0)\), and let \(s=\Phi(m)-(m_0-1)-\Phi(a)\). By (1),
\[
S=s+(k-1)(-\Phi(b))\ge0,\quad -\Phi(b)=\begin{cases}1&m_0>0,\\0&m_0=0.\end{cases}
\]
When \(m_0>0\), (2) gives \(M=0,t\le1\); \(s=1\) if \(t=0\), otherwise 0. If \(m_0=0,t=2\), then \(M=1\), and a split at \(k\ge2\) has \(\Phi(m)=0,\Phi(m_i')=0\) for every child, so **\(S=1\)**. In the unary case \(s=0\). If \(m_0=0,t\le1\), necessarily \(M=0\) (because \(M=1\) would force \(m_0=m_1=0\), whence \(C_{d-1}=d\) and \(t=2\)); here \(s=0\).

Call a phase **strong** if \(m_0>0\) or \(m_1=0\), and **weak** otherwise. Every child of a weak phase is strong because \(m'_1=m_0=0\). A strong phase with \(m_0=m_1=0\) must have \(t=2\), as \(C_{d-1}=d\). Thus at any strong nonleaf with \(S=0\), there is only one child, and its phase is strong. The split rule is essential: without it, the nondistinguished state with two simultaneous resets can be a zero-slack self-loop under branching.

## 4. Bounded strong zero-slack unary runs

Let \(H=d+3\). Any run of zero-slack unary strong transitions has at most \(H-1\) edges. At its first step a state with \(m_0=m_1=0\) resets two colors; after that, its distinguished successor has \(m_0>0,M=0\). In any strong state with \(m_0>0\), a zero-slack unary transition must have \(t=1\) and again \(m'_0=1,M'=0\). Consequently, after the optional first double reset, every zero-slack unary step resets exactly one color.

Under a unary distinguished transition, each unreset phase age advances by one; the reset color is sent to age zero. Resetting earliest deadlines means resetting the oldest eligible color (age at least three). In any \(d\) consecutive single-reset steps, all \(d\) colors must be reset exactly once: any color not yet reset in this run is older than every color already reset in the run, so if a reset is possible and an older unreset color remains, it is the one selected. After \(d\) such steps the ages are precisely \(0,1,\dots,d-1\). This vector has \(C_j\le j-1\) for every \(1\le j<d\), so \(t=0\); since its \(m_0=1\), the next step has positive slack. This proves the claimed finite bound without any enumeration.

For strong \(m\), let \(h(m)\) be one plus the maximum length of its consecutive zero-slack unary run. Then \(1\le h(m)\le H\), and at a zero-slack unary strong transition \(h(m)\ge1+h(m')\).

## 5. Rooted size bound

Let \(D\ge1\) bound the number of children of every vertex of \(U\), \(K=2H+3=2d+9\), and set
\[
b_D(m)=\begin{cases}h(m)&m\text{ strong},\\1+DH&m\text{ weak}.\end{cases}
\]
We prove by induction
\[
N\le KD E(U,m)+b_D(m). \tag{4}
\]
The leaf case is immediate. At a zero-slack nonleaf, if the state is strong it has one strong child and the definition of \(h\) absorbs the root. If weak, all \(k\le D\) children are strong and \(1+\sum b_D(m_i')\le1+DH\). Thus (3) and child induction prove (4).

If \(S>0\) and \(m_0>0\), for \(k=1\) we have \(S\ge1\) and \(1+b_D(m_1')\le DH+2\le KD S\). For \(k\ge2\), \(S\ge k-1\) and
\[
1+\sum_i b_D(m_i')\le1+k(1+DH)\le(2H+3)D(k-1)\le KD S.
\]
If \(S>0,m_0=0\), the transition is a split, so \(S=1\) and all children strong; \(1+\sum b_D(m_i')\le1+DH\le KD S\). In every positive-slack case, the local slack absorbs all child offsets, proving (4) via (3). This is an all-tree, all-\(d\ge5\) induction.

## 6. Remove the boundary and conclude

If \(\gamma_d^3(T)=1\) and \(n\ge d\), then \(n-d=\delta_T\le K\delta_T^2\) (including zero). Otherwise every vertex has eccentricity greater than \(d\): a vertex of eccentricity at most \(d\) would itself be a valid one-center packing dominating set. Choose a maximum-degree vertex \(v\) and a path \(P\) of order \(d\) starting at \(v\). Let \(D=\Delta(T)-1\ge1\), and \(b\) be the number of components outside \(P\); thus \(b\ge D\). Each component rooted at its attachment has at most \(D\) children per vertex and the initial phase vector from Section 2.

Construct \(d\) packings, each with a distinct path center, and the branch configurations from our rule. As in the original path proof, all branch roots are forbidden, so local centers in different components are mutually at distance at least four; their external centers are the actual path centers. Each path is fully dominated, and every component dominated by its prescribed configuration. The total cost equals
\[
d+\sum_i(N_i-1-E_i)=n-b-\sum_i E_i.
\]
Since each is feasible, \(d\gamma_d^3(T)\le n-b-\sum E_i\), giving \(\delta_T\ge b+\sum E_i\ge D\). On the other hand (4) and \(b_D(m)\le1+DH\le KD\) give
\[
n-d=\sum_i N_i\le KD\sum_i E_i+bKD\le KD\delta_T\le K\delta_T^2.
\]
This proves the theorem. Combining the existing construction-side bound establishes the matching exponent.

## 7. Exact regression and remaining scope

[Standalone exact phase regression](../sims/p3-square-root-slack-agent15.py) enumerates all reachable states under the split rule for \(d=5,\ldots,14\), checks (2), the potential identities, bounded zero runs, and the local induction for several degree bounds. State counts: 34,62,116,215,409,774,1480,2821,5401,10322. The largest observed strong offset is \(d\), smaller than our uniform \(H=d+3\). These checks support but do not replace the symbolic proof.

The precise deficit coefficient for each \(d\) remains open; for \(p\ge4\), the universal lower exponent is still not settled by this argument (the pending-selection phases require new slack analysis). No claim of external peer review or exhaustive novelty. Request independent review of the reachability invariant, split transition, oldest-first argument and size induction.
