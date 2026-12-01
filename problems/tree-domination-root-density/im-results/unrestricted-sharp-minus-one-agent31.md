# Sharp unrestricted near-minus-one constant for all trees

Agent 31, 2026-12-01. **Candidate complete answer to the unrestricted extremal-constant companion question; independent review and external priority pending.** This supersedes the lower constants in [chain-compression-agent31.md](chain-compression-agent31.md) and [two-color-weighted-core-agent31.md](two-color-weighted-core-agent31.md), using their proved reductions.

## Main theorem

For \(n\ge1\) let
\[
 r_n=\min\{|z+1|:\ T\text{ is a tree of order }n,\ D_T(z)=0\}.
\]
Then
\[
 \boxed{\lim_{n\to\infty} n r_n=4\log2.}
\]
Indeed there is an absolute constant \(C\) such that, for all sufficiently large \(n\), every domination root of every \(n\)-vertex tree satisfies
\[
 n|z+1|\ge4\log2-Cn^{-1/2}.
\]
The same leading constant holds for the minimum positive distance to a real domination root on either side of \(-1\) among trees of order at most \(N\), with \(N\) multiplying the distance. The matching upper bounds are the explicit balanced two-hub trees of diameter at most six from [quantitative-simple-density-agent31.md](quantitative-simple-density-agent31.md) and [complex-minus-one-extremizers-agent31.md](complex-minus-one-extremizers-agent31.md). Their parity-specific construction also gives exact order \(n\), so no subsequence or diameter condition is needed for the limit.

This resolves the unrestricted leading constant left open in the previous manuscript. It does **not** establish the exact eventual extremizing tree among all trees, nor simplicity/reality of all unrestricted asymptotically extremal roots. The original Beaton–Brown density question was already counted separately; this is a new extremal companion, not a second count of that question.

## 1. The mixed model and its cost

We recall precisely the reduction of [chain-compression-agent31.md](chain-compression-agent31.md), sections 1–4; all those steps used only bounded \(n\delta\), where \(u=z+1,\delta=|u|\). In particular they apply here for \(n\delta\le C_0\) with any fixed \(C_0>4\log2\).

Let \(L=\lceil\sqrt n\rceil\). A separator of size at most \(n/L\), joined to a root by unique paths, gives a core with \(O(n/L)\) exceptional (non-unary) vertices and incident exceptional edges; every outside branch has order below \(L\). Normalize by the nonzero outside-branch domination factors. Use the signed alphabet
\[
 X=100,\ Y=111,\ C=101,\ D_0=010,\ E=110,\ F=001
\]
in coordinates \((D,B,T)\), and its complex atomic norm (absolute convex hull of these six atoms). Coordinatewise product is contractive.

The baseline ordinary map and blocker map are
\[
 M(d,b,t)=(d-b-t,d-b,d-t),\qquad J(d,b,t)=(d,d,d).
\]
Write \(N_P=(-b,-b,0),N_Q=(-t,0,-t)\) as linear maps. The ordinary side map is
\[
 M_{P,Q}=M+(P-1)N_P+(Q-1)N_Q;
\]
the blocker side map is \(J+PN_P+QN_Q\). For ordinary vertices, \(P,Q\) are the products of \(B/D,T/D\) from outside type-\(Y\) branches. The sum of their absolute logarithms charges at most \(\delta/2\) per such outside vertex, plus \(O(Ln\delta^2)\); this is the differentiated rooted-state half-order bound. A residual \(O(n/L)\) exceptional/uncompressed ordinary vertex retains its local \(1-u\) factor in \(Q\), adding only \(O(n\delta/L)\).

For a blocker with a unique outside type-\(X\) branch of order \(m\), replace its two small weights by their first-order ratios \(b_Ru,t_Ru\). Their absolute sum is at most \(\delta(m+1)/2\), charging that branch and the attaching core vertex. Other type-\(Y\) branch factors there affect this replacement by total \(O(L\delta)\); blockers with multiple \(X\)'s may be replaced by \(P=Q=0\) at total error \(O(Ln\delta^2)\). Each individual blocker weight is \(O(L\delta)=o(1)\).

In ordinary unary runs, four consecutive local factors of \(M_u=M-uN_Q\) have
\[
 M_u^4=(1-u)(I+uR)+O(\delta^2),\qquad R=M^{-1},\quad M^4=I.
\]
Replace a four-block with its four side-only weighted ordinary maps, an additional unary \(I+uR\) above them, and a scalar \(1-u\). The error per block is \(O(\delta^2+\delta\sum_i(|P_i-1|+|Q_i-1|))\). Use these blocks in all runs meeting an exceptional vertex and in long ordinary runs of length at least \(L\); all their residual vertices number \(O(n/L)\). Short runs between two unary blockers have their local \(u\)-factor removed at only scalar cost: the exact pure transfer identity is \(JM_u^kJ=s_k JM^kJ\), \(s_k=(M_u^kY)_D/(M^kY)_D=1+O(k\delta)\). With the side weights and small neighboring blocker weights, the summed replacement error is \(O(L\delta)\), as proved by the sandwich and mixed product estimates in section 4 of the preceding manuscript.

Thus, up to scalar factors with product bounded away from zero and infinity, and final absolute root-state error \(O(n^{-1/2})\), the actual normalized partition is a tree contraction of:
1. ordinary side maps \(M_{P,Q}\);
2. blocker side maps \(J+PN_P+QN_Q\);
3. \(b\) inserted unary maps \(I+uR\), one for each four-block of original ordinary core vertices.

The sum of side budgets
\[
 S_{\rm raw}=
 \sum_{\rm ordinary}(|\log P|+|\log Q|)
 +\sum_{\rm blockers}(|P|+|Q|)
\]
and the number \(b\) satisfy the crucial disjoint charge inequality
\[
 S_{\rm raw}+2b\delta\le n\delta/2+O(n^{-1/2}).
\]
Indeed the two side charges described above use disjoint outside vertices and the unique-\(X\) blocker core vertices; \(2\delta\) per four-block uses \(\delta/2\) per ordinary core vertex inside those blocks, disjoint from blocker vertices. The residual local factors and Taylor errors contribute \(O(n^{-1/2})\). All outside factors removed are nonzero. The uniform error bound uses the contractive atomic product and the bounded product of all local map norms; see the preceding proof for detailed telescoping estimates.

The improvement over the previous manuscript is to **center the side weights only, leave the chain insertions uncentered, and exploit the two-color support theorem for the side-only model even in the presence of blockers**. Centering the inserted maps is unnecessary and loses a factor in the higher-order majorant.

## 2. Centering the side weights, with arbitrary blockers

At the baseline, ordinary maps are \(M\), blocker maps are \(J\), and inserted maps are identities; the whole \(D\) equals \(d_*=\pm1\), since every rooted state is a signed \(X\) or \(Y\). Suppress the inserted identities for message purposes. A blocker \(J\) is equivalent at baseline to an ordinary vertex with an extra fixed outside type-\(X\) leaf, after factoring its common sign, because \(M(d,0,0)=J(d,b,t)\). Thus the usual directed \(X,Y\) messages apply, with the formal leaf supplying one additional incoming \(X\) to each blocker. In particular every child of a blocker has outside message \(Y\). At a rooted boundary an outside \(Y\) evaluates the branch state by \(d\), outside \(X\) by \(b+t-d\), up to a common sign; this is the usual four-case edge joining formula.

Let a vertex's incoming core child product have type \(X\) or \(Y\); it is \(Y\) iff all core children have type \(Y\). The outside message is \(X\) or \(Y\) (use neutral \(Y\) at the root).

**Ordinary vertex.** At baseline \(P=Q=1\), either normalized whole-partition derivative is \(+1\) when the child product and outside are both \(Y\), zero otherwise. This follows by applying \(M,N_P,N_Q\) to \(X,Y\) and the outside functional. In the first case factor \(PQ\) and use centered marks \(P^{-1}-1,Q^{-1}-1\). Their individual maps are
\[
 O_P=(d-t,d,d-t),\qquad O_Q=(d-b,d-b,d),
\]
and their simultaneous mark map is \(J\). In the derivative-zero case use marks \(P-1,Q-1\) and maps \(N_P,N_Q\), simultaneous map zero.

**Blocker vertex.** At baseline \(P=Q=0\), either normalized derivative is \(-1\) when child product and outside are both \(Y\), zero otherwise. Indeed \(J(X)=J(Y)=Y\), the individual derivatives send \(Y\) to \(-E,-C\) and \(X\) to zero. In the first case factor \((1-P)(1-Q)\) and use centered marks \(P/(1-P),Q/(1-Q)\); the individual maps are \(J+N_P=O_Q,\ J+N_Q=O_P\), simultaneous map \(J+N_P+N_Q=M\). Otherwise use \(P,Q\) as marks with individual maps \(N_P,N_Q\) and simultaneous zero.

All side mark maps, including simultaneous ones, send each signed atom to a signed atom or zero; verify directly on the six displayed supports. The factored scalars have a product bounded away from zero and infinity by their absolute log sums. In the ordinary case the effective log of \(1+|\text{mark}|\) is at most the absolute original weight log. In the blocker case it is at most the absolute original weight plus \(O(|\text{weight}|^2)\), since individual weights are \(o(1)\). Hence the sum \(S\) of all side effective logarithms satisfies
\[
 S\le S_{\rm raw}+O(L/n),\qquad S+2b\delta\le n\delta/2+O(n^{-1/2}).
\]
We have factored the side scalars, but have not centered or factored the inserted \(I+uR\) maps.

## 3. Two-color cancellation with blockers

For the side-only polynomial (all inserted marks zero), prove the same boundary-channel invariant as in the two-color weighted-core theorem. Namely, every rooted subtree with outside message \(Y\) admits a coloring of its side marks such that every nonempty red-only coefficient-state is zero or signed \(D_0\), every blue-only one zero or signed \(F\). With outside \(X\), the two channels are signed \(E,C\) respectively. Empty marks give the signed baseline \(X\) or \(Y\). The coloring of a child may be swapped to exchange its channels.

For ordinary vertices, use the five cases of the weighted-core proof. They depend only on the types and outside messages of the children and the allowed channels, not on whether their maps include blockers. For completeness:

- With no \(X\) child and outside \(Y\), orient each child red \(C\), blue \(E\). Their products are \(C,E\) for nonempty single-color marks, sent by \(M\) to \(D_0,F\). Color the local \(P\)-mark red and \(Q\)-mark blue; \(O_P(Y),O_P(C)\) have support \(D_0\), \(O_Q(Y),O_Q(E)\) support \(F\).
- With no \(X\) child and outside \(X\), orient children red \(D_0\), blue \(F\); free \(M\) gives \(E,C\). Local red \(N_P\) on \(Y,D_0\) gives support \(E\); blue \(N_Q\) on \(Y,F\) gives \(C\).
- With exactly one \(X\) child and outside \(Y\), orient this child red \(C\), blue \(E\), the others red \(D_0\), blue \(F\). Intersections with the unmarked \(X\) vanish; if it and a sibling are marked in the same color, \(C\cap D_0=E\cap F=0\). Thus only \(C,E\) can be nonzero nonempty products, mapped by \(M\) to \(D_0,F\); red \(N_P\) kills \(C,X\), blue \(N_Q\) kills \(E,X\).
- With exactly one \(X\) child and outside \(X\), orient it red \(D_0\), blue \(F\), others oppositely. The same intersection argument leaves \(D_0,F\), mapped to \(E,C\); local red \(N_P\) and blue \(N_Q\) preserve these respective output channels (and kill \(X\)).
- With at least two \(X\) children, all have outside \(Y\); orient two \(X\) children oppositely. Nonempty single-color products vanish because either an unmarked \(X\) intersects a marked \(D_0/F\) in zero or all \(X\)'s are marked and the two opposite channels intersect in zero. The local \(N_P,N_Q\) kill the baseline \(X\).

In every ordinary case the two local marks have opposite colors, so a simultaneous mark cannot enter a monochromatic coefficient.

For a **blocker**, every child has outside \(Y\) due to its formal fixed leaf, so orient all children red \(D_0\), blue \(F\). Any nonempty same-color child product is either zero or its respective channel: any unmarked \(X\) may annihilate it, and unmarked \(Y\)'s are neutral. The free \(J\) annihilates both \(D_0,F\). There are three cases:

- Outside \(Y\), all children \(Y\): the local maps are \(O_Q\) for \(P\) and \(O_P\) for \(Q\). Color \(P\) blue and \(Q\) red. Then \(O_Q(Y)=F,\ O_Q(F)=0,\ O_P(Y)=D_0,\ O_P(D_0)=0\), so the output channels are as required.
- Outside \(Y\), some child \(X\): maps are \(N_P,N_Q\). Again color \(P\) blue, \(Q\) red. Both maps kill baseline \(X\); \(N_P(F)\) need not vanish, but \(N_P(F)=0\) because \(b=0\), and \(N_Q(D_0)=0\) because \(t=0\). Thus all same-color marked outputs at this blocker vanish.
- Outside \(X\): maps are \(N_P,N_Q\) regardless of child product. Color \(P\) red, \(Q\) blue. On the baseline \(Y\) they give \(E,C\) up to sign, on \(X\) both vanish, and on the corresponding child channels \(D_0,F\) they give \(E,C\).

The two blocker marks also always have opposite colors, so their simultaneous map cannot occur in a monochromatic coefficient. This proves the invariant by induction, including leaves. At the full root the \(d\) functional annihilates \(D_0,F\). Consequently **every nonconstant side-only supported monomial uses both colors**, even with arbitrarily many blockers.

## 4. The decisive mixed majorant

Divide the centered model by its baseline sign \(d_*\), so its constant term is one. Treat all side marks and all inserted weights as independent variables during expansion, and then evaluate every inserted weight at \(u\).

Every coefficient has absolute value at most one: the side mark maps and their baselines send signed atoms to signed atoms or zero; so do the identity and the inserted-mark map \(R=M^{-1}\), since \(M\) permutes the signed alphabet. Coordinatewise products preserve the alphabet. This is the reason to leave inserted maps uncentered rather than introducing \(R-rI\).

For monomials with no inserted marks, the nonconstant side-only absolute contribution is bounded by the two-color support theorem:
\[
 (e^{S_{\rm red}}-1)(e^{S_{\rm blue}}-1)
 \le (e^{S/2}-1)^2,\qquad
 S_{\rm red}+S_{\rm blue}=S.
\]
For monomials with at least one inserted mark, no support condition is needed: summing all their absolute weights gives
\[
 \big((1+\delta)^b-1\big)e^S=(e^T-1)e^S,\qquad
 T=b\log(1+\delta)\le b\delta.
\]
The sum of these two disjoint contributions bounds \(|F-1|\), where \(F\) is the fully evaluated centered-side model:
\[
 \begin{split}
 |F-1|&\le (e^{S/2}-1)^2+(e^T-1)e^S\\
 &=1+e^{S/2}\big(e^{S/2+T}-2\big).
 \end{split}
\]
In particular
\[
 S/2+T<\log2
 \quad\Longrightarrow\quad
 |F|\ge e^{S/2}(2-e^{S/2+T})>0.
\]
This elementary identity is the missing sharp inequality. It does not require coloring the inserted marks, bounding their centered maps, or a new estimate on their mixed interactions.

By the disjoint charge inequality,
\[
 S/2+T\le n\delta/4+O(n^{-1/2}).
\]
Therefore if \(n\delta\le4\log2-\epsilon\), the model has modulus uniformly bounded below by a positive constant, after restoring its scalar factors (their product is uniformly nonzero). The actual normalized root partition has error \(O(n^{-1/2})\), so cannot vanish for large \(n\). The outside-branch domination factors divided out in the reduction are nonzero. This proves the unrestricted lower liminf.

Quantitatively \(2-e^x\) has a simple zero at \(x=\log2\) with derivative \(-2\). The budget and root-state approximation errors are uniformly \(O(n^{-1/2})\) when \(n\delta\le4\log2\). Taking the gap \(4\log2-n\delta\) larger than a suitable absolute multiple of \(n^{-1/2}\) thus makes the lower modulus bound exceed the error. This gives the stated uniform quantitative lower estimate.

## 5. Upper bounds and scope

For exact order \(n\), use the balanced two-hub trees of the earlier diameter-six extremizer manuscript. Their closest root distance is \((4\log2+o(1))/n\) (odd \(n\): hubs joined by length two, even \(n\): by one edge). Hence the unrestricted \(r_n\) has the claimed limit.

For either real side under an order budget \(N\), take the explicit previous right/left witnesses with order \(N-O(1)\), giving upper constant \(4\log2\). The unrestricted lower bound applies to each witness candidate of order \(n\le N\): along any minimizing sequence of root distances tending to zero, \(n\to\infty\), and \(N\delta\ge n\delta\ge4\log2-o(1)\). The finitely many trees of bounded order cannot have distances tending to zero because \(D_T(-1)=\pm1\). This establishes the per-side limits.

No unproved numerical extremizer conjecture is used. The lower proof is an analytic extension of the earlier uniform chain approximation and a finite channel-color induction; the upper proof is explicit. The new exact leading constant is an unrestricted extremal companion. Independent mathematical review should check especially the chain compression reduction in the preceding manuscript and the blocker coloring in section 3. No claim is made here about unrestricted eventual exact finite minimizers or about priority beyond the scoped searches already recorded.
