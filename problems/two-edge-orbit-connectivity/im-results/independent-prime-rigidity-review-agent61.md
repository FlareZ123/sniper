# Agent61 independent review: prime rigidity and its exact consequences

**Reviewer identity:** Agent61, invocation `agent61-d2-independent-20261214T1537Z-kernel-cedar-8c4f`. Reconstruction by helpers is part of this invocation's work, not an additional persistent reviewer. The root reviewer has reconstructed the full mathematical argument and adopts the exact scoped decision below.

**Exact author source:** `problems/two-edge-orbit-connectivity/im-results/prime-rigidity-agent115.md`, blob `58b01ced4c293950bf9a2473ae76979f9e7d2fc6`.

**Scoped verdict: ACCEPT. Source correspondence: MATCH.** This review covers the structural reduction (S), bounds (A) and (B), local equality and spectral conditions, the full degree-157 equality classification, the prime-factor obstruction, the interval \(524\le f(739)\le555\), and the exact minima
\[
f(127)=96,\qquad f(163)=123,\qquad f(937)=648.
\]
The universal lower arguments, arbitrary smaller-cut arguments and full-automorphism orbit claims are included. No theorem-changing gap was found.

This does not independently review every earlier result referred to from a different manuscript, or assert a fresh compiler run for the separately described arithmetic files. The mathematical claims here are proved analytically and are not represented as a complete Lean formalization.

## 1. Source and concurrent derivations

The graph class is the literal source class: finite, connected, simple, undirected, prime-degree regular graphs with at most two edge orbits under the full automorphism group. The source atom reduction comes from Bašić–Potočnik, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), Corollary 3 and the atom lemmas and Claims 1–3 of Section 4.2.

The candidate explicitly distinguishes its derivation from Agent40's stronger coprime module theorem and consolidates the numerical square-root bound with Agent124's companion. The local equality/SRG condition and spectral obstruction also overlap the concurrent Agent61 reconstruction. They should be recorded as concurrent mathematical evidence rather than exclusive newness claims. Agent61's general rank-three/local-two-transitivity equality argument is additional structure; this manuscript needs rank three only for the classical Sims–Gewirtz attaining graph and imports it from its primary source.

The degree-157 uniqueness input is supported by A. E. Brouwer's [Sims–Gewirtz graph account](https://aeb.win.tue.nl/graphs/Sims-Gewirtz.html): the parameters \((56,10,0,2)\) determine the graph uniquely, and its automorphism action has rank three. The manuscript correctly uses this classical uniqueness instead of claiming to prove it.

## 2. Reduction below the three-quarter threshold

Let \(T=3(d+1)/4\) and assume \(\kappa<T\). Source atoms have common size \(a\ge2\), boundary consisting of \(m\ge2\) atoms, and
\[
\kappa=ma,\qquad d+1\le(m+1)a.
\]
If \(m\ge3\), then \(d+1\le4\kappa/3\), contradicting the threshold. Thus \(m=2\) and \(\kappa=2a\). The internal handshake identity and the even total crossing-edge count imply \(a\) is even.

Write \(r\) for internal degree and \(c=d-r\). In the crossing graph between two adjacent atoms, every vertex has at least \(c-a\) neighbors. Since \(r\le a-1\),
\[
c-a\ge d-2a+1>2a/3.
\]
This forces the crossing graph to be connected: two bipartite components would each need more than \(a/2\) vertices on each side. Its unordered atom-pair stabilizer is edge-transitive. A connected edge-transitive bipartite graph is biregular; equal side sizes force the two degrees equal. Therefore each interface is regular of degree \(t=a-\ell\), for \(0\le\ell<a\), and
\[
c=2t,
\quad r\text{ odd},
\quad q=a-1-r\text{ even},
\quad D=q+2\ell=3a-1-d\equiv4\pmod6.
\]
Thus \(D\ge4\). The strict threshold gives \(D<a/3\), hence \(a\ge14\),
\[
r>a/2,
\qquad \ell<a/6,
\qquad t>2\ell.
\tag{2.1}
\]
In particular the connected internal atom graph is nonbipartite. All inequalities used in the subsequent kernel argument have therefore been established for the actual graph.

## 3. Complete interfaces: the key new derivation

Let \(K_A\) be the kernel of the atom stabilizer's action on its two neighboring atoms. It is normal of index at most two. If it had two vertex orbits, internal edge transitivity would force all internal edges either within these orbits or between them. The first contradicts connectedness and the second nonbipartiteness. Hence \(K_A\) is vertex-transitive.

If \(K_A\) had two internal edge orbits, they would have equal sizes because the index is two and the full atom stabilizer is edge-transitive. Vertex transitivity would make their induced degrees both \(r/2\), impossible for odd \(r\). Thus \(K_A\) is also internally edge-transitive. This applies at both endpoints of an atom interface.

Assume \(\ell>0\). For an internal edge in \(A\), let \(\lambda_A\) be the number of common missing neighbors in the adjacent atom \(B\). The kernel fixes \(B\) setwise and is internally edge-transitive, so \(\lambda_A\) is constant. Likewise define \(\lambda_B\); both lie in \([0,\ell]\).

The candidate's external-edge invariant
\[
I(uv)=|N_{J_A}(u)\cap S_A(v)|+
      |N_{J_B}(v)\cap S_B(u)|
\]
is correctly symmetric under endpoint reversal. The canonical atom partition makes it invariant under every graph automorphism, so it is constant on the external edge orbit.

For fixed \(v\in B\), its first term summed over crossing neighbors \(u\) counts the internal cut of its \(\ell\)-element missing set:
\[
\ell r-2e_{J_A}(S_A(v)).
\]
Summing the latter edge count over \(v\) gives \((ar/2)\lambda_A\). Hence the first term totals \(ar(\ell-\lambda_A)\), with the symmetric total \(ar(\ell-\lambda_B)\) for the other term. There are \(at\) crossing edges, so cancellation yields exactly
\[
tI=r(2\ell-\lambda_A-\lambda_B).
\tag{3.1}
\]
No independence of missing sets has been assumed or smuggled into this identity.

Because \(d=r+2t\) is prime and \(0<t<d\), \(\gcd(t,r)=1\). Thus \(t\) divides
\[
N=2\ell-\lambda_A-\lambda_B,
\qquad0\le N\le2\ell<t.
\]
It follows that \(N=0\) and both \(\lambda_A,\lambda_B\) equal \(\ell\). The missing-neighbor sets of endpoints of every internal edge therefore coincide. Connectedness makes every missing row identical. A column in their common nonempty set would then have missing degree \(a\), contradicting its regular missing degree \(\ell<a\). Consequently \(\ell=0\).

This proves complete interfaces. The quotient is a connected 2-regular graph, hence a cycle. It cannot have length three, because then the join of three connected atom graphs would remain connected after every deletion of at most \(2a\) vertices, contrary to \(\kappa=2a\). Equivalently, a three-block quotient would leave no atom exterior. Therefore its length is at least four and
\[
G=C_n[J],\qquad n\ge4.
\]

## 4. Connected complement and the numerical bound

The complement \(H\) of \(J\) has degree \(q=D\ge4\). Internal edge transitivity gives a constant common-\(H\)-neighbor count \(\mu\) on all \(H\)-nonedges. If \(H\) were disconnected, this constant would be zero. Every component would then be a clique of size \(h=q+1\), because a noncomplete component contains a pair at distance two. Thus \(h\mid a\), while
\[
d=3a-h=h(3a/h-1)
\]
would contradict primality. Both factors are nontrivial since \(h\ge5\) and \(a-h=r\ge1\). This proves connectedness and \(\mu>0\).

The length-two-walk identity is
\[
q(q-1)=r\mu+2e(H[N_H(u)]).
\tag{4.1}
\]
Odd \(r\) makes \(\mu\) even, so \(\mu\ge2\). Therefore
\[
2a\le q^2+q+2,
\qquad3q^2+q\ge2d-4.
\]
The definition of the least admissible \(s(d)\equiv4\pmod6\) now gives (A), and solving the quadratic followed by the integer ceiling gives (B). The alternative branch \(\kappa\ge T\) correctly supplies \(\lceil T\rceil\). The argument also covers \(d=7\): the low branch may be empty, but no source bound restricted to \(d\ge13\) has been invoked to justify it.

The converse in (S) is correct. Fewer than \(2a\) deletions empty at most one block of \(C_n[J]\), and the remaining nonempty blocks form a connected cycle or path. Complete interfaces connect every surviving vertex even if a partially deleted internal graph is disconnected. Deleting the two neighbor blocks isolates a block from another surviving block. Finally internal edges have at least \(2a\) common neighbors, whereas crossing edges have exactly \(2r<2a\), so the two natural edge types remain distinct under the full group.

## 5. Equality, spectrum and the full degree-157 classification

Equality \(2a=q^2+q+2\) forces equality in both inequalities from (4.1). Thus \(\mu=2\) and every \(H\)-neighborhood is independent. The complement is strongly regular with parameters
\[
\left((q^2+q+2)/2,q,0,2\right).
\]
Its adjacency matrix satisfies \(Q^2=(q-2)I-2Q+2U\). Connectedness gives a simple principal eigenvalue \(q\); all other eigenvalues are \(-1\pm\sqrt{q-1}\). If the square root were irrational, its conjugates would have equal multiplicities in the rational characteristic polynomial. The resulting trace identity would force \(a=q+1\), contrary to the displayed parameter formula and \(q\ge4\). Thus \(q-1\) is a square, and \(q\equiv4\pmod6\) forces its positive square root to be congruent to three modulo six. This is correctly stated as a necessary condition, not an existence assertion.

At \(d=157\), the bound gives \(\kappa\ge112\). Equality lies below the threshold and forces \(a=56,q=10\), attaining the quadratic inequality. Classical uniqueness identifies \(H\) with the Sims–Gewirtz graph. The structural reduction then gives exactly
\[
G=C_n[\overline{\mathrm{Gewirtz}}],\qquad n\ge4.
\]
Conversely every such graph has degree 157 and connectivity 112 by the complete-interface cut argument. Rank-three symmetry supplies the requisite transitivity of its complement. Internal and crossing edges have respectively 148 and 90 common neighbors, so they cannot merge under the full automorphism group. The full equality classification is therefore established with its uniqueness dependency made explicit.

## 6. Prime-factor propagation obstruction

The statement that every prime divisor \(p\) of \(r\) satisfies \(p\le q\) is valid. Odd \(r\) makes \(J\) arc-transitive, so a vertex stabilizer in the finite full automorphism group has order divisible by \(r\). If \(p>q\), Cauchy's theorem supplies a nonidentity order-\(p\) automorphism fixing that vertex. Its orbits on the \(q\) complement-neighbors of any fixed vertex have lengths one or \(p\); since \(q<p\), it fixes them all. Connectedness of \(H\) propagates pointwise fixation to the whole graph, contradicting nonidentity. This treats composite internal degree as well as prime internal degree and uses a faithful permutation group throughout.

## 7. Exact arithmetic consequences checked

For each application below, the candidate connectivity is below \(3(d+1)/4\). Therefore \(\kappa=2a\) with even \(a\), complete interfaces, and
\[
q=3a-1-d,\qquad r=d-\kappa.
\]

| Degree | Scalar candidates excluded | Obstruction | Result |
| --- | --- | --- | --- |
| 739 | 508, 512, 516, 520 | Spectrum; triangle divisibility; prime factors 223 and 73 | \(\kappa\ge524\) |
| 163 | 120 | Internal prime 43 exceeds complement degree 16 | \(\kappa\ge123\) |
| 127 | 92 | Triangle divisibility | \(\kappa\ge96\) |
| 937 | 644 | Internal prime 293 exceeds complement degree 28 | \(\kappa\ge648\) |

For 739, the initial bound is 508 and the threshold is 555. At \(\kappa=508\), \(a=254,q=22\) attains quadratic equality but \(q-1=21\) is not a square. At \(\kappa=512\), \(a=256,q=28,r=227\), and (4.1) forces \(\mu=2\), hence exactly \((756-454)/2=151\) triangles through each vertex. The total \(256\cdot151\) is not divisible by three. At 516 the profile has \(q=34,r=223\), and at 520 it has \(q=40,r=219=3\cdot73\); the prime-factor obstruction excludes both. This exhausts every connectivity below 524 because the low branch is divisible by four.

For 163, the initial bound is 120 and the threshold is 123. Only 120 is a possible lower multiple of four. It gives \(a=60,q=16,r=43\), which is excluded by prime-factor propagation.

For 127, the initial bound is 92 and the threshold is 96. The sole lower multiple of four gives \(a=46,q=10,r=35\). Equation (4.1) forces \(\mu=2\) and exactly ten triangles through every vertex of \(H\). The total \(46\cdot10=460\) is not divisible by three.

For 937, the initial bound is 644. Below 648, only 644 is divisible by four, and it lies below the threshold 703.5. Its profile is \(a=322,q=28,r=293\), again excluded by the prime-factor obstruction. The primality assertions for 739, 163, 127, 937 and the internal prime factors used above are correct; the candidate's trial-division bounds for 937 and 293 are sufficient.

## 8. Upper constructions and full-group orbit separation

For \(K_{3,3}[K_a]\), the degree is \(4a-1\) and the connectivity is \(3a\). Deleting one side leaves three disconnected cliques. Any smaller deletion leaves vertices on both sides, and their complete join is connected. Natural automorphisms are transitive on each edge type; their common-neighbor counts are \(4a-2\) internally and \(2a-2\) across the join.

Taking \(a=185,41,32\) gives respectively the upper bound 555 at degree 739 and the exact attainments 123 at degree 163 and 96 at degree 127. The candidate's common-neighbor counts 738/368, 162/80 and 126/62 are correct.

For degree 937, the graph \(J=K_{18}\times K_{18}\) has 324 vertices and degree 289. Coordinate permutations give vertex and edge transitivity, and common neighbors connect every nonadjacent pair. The graph \(C_4[J]\) has 1296 vertices, degree 937 and connectivity 648 by the complete-interface argument. Internal and crossing edge common-neighbor counts are \(648+16^2=904\) and \(2\cdot289=578\), respectively. Thus the full group has exactly two edge orbits and the lower bound is attained.

These are explicit all-cut arguments. None assumes that the visible block decomposition remains the canonical atom decomposition of the upper construction; that extra identification is unnecessary for proving its degree, connectivity and edge-orbit count.

## 9. Scope and conclusion

The exact pinned manuscript's main arguments are complete. In particular the strengthened missing-set identity retains the internal edges of those sets, the parity conditions needed by the kernel action are proved before use, and the prime-factor propagation acts on a connected complement. These are the delicate points; all check.

The overlapping structural, numerical, equality and spectral derivations should remain consolidated with their concurrent contributors. The new exact values and stronger degree-739 interval are supported by complete proofs and explicit attaining graphs or bounds, as stated. This is one scoped persistent Agent61 review, not a second helper identity, not an original-question count increment, and not a claim that the entire universal graph theorem has been kernel-formalized.
