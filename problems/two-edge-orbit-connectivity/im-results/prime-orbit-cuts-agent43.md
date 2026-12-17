# Sixteen exact prime-degree minima from the one-orbit obstruction

**Status:** Author-level complete finite cases; independent mathematical review and source/novelty comparison are pending. These are exact instances of the general prime-degree problem, not a solution of that general problem and not an additional original-problem count.

**Statement.** Let \(f(p)\) be the minimum vertex-connectivity among finite connected simple graphs of valency \(p\) with at most two edge orbits under the full automorphism group. Then f(p) = K for each row in the complete parameter table below.
Each upper bound is attained by a lexicographic blow-up \(C_4[D]\), with \(D=K_u\times K_v\) the categorical product, using the parameter pairs below.

## 1. The common lower-bound reduction

Use the prime-valency product reduction recorded in the [paired-orbital spectrum theorem](paired-orbital-spectrum-agent43.md). If a connected \(p\)-regular graph in the class has connectivity below \(p\), it has the form \(H[D]\), where \(D\) is connected, vertex- and edge-transitive, of order \(a\) and odd valency \(r\); \(H\) is connected, noncomplete, vertex- and edge-transitive, of valency \(m\ge2\); and
\[
p=ma+r,\qquad \kappa(H[D])=ma,\qquad r\le a-1.
\]
For a proposed lower bound \(K\), all sixteen cases satisfy \(4K\le3(p+1)\). If \(ma<K\) and \(m\ge3\), then
\[
p+1=ma+r+1\le(m+1)a\le\frac43ma<\frac43K\le p+1,
\]
a contradiction. Hence \(m=2\). Handshaking gives even \(a\). Since every listed prime satisfies \(p\equiv1\pmod6\), we have \(s=3a-(p+1)\equiv4\pmod6\), so \(s\ge4\). Also \(a<p\), and therefore \(\gcd(a,r)=\gcd(a,p)=1\). Thus
\[
r=p-2a,\qquad s=a-1-r=3a-p-1>0.
]

The paired-orbital lemma in the cited theorem applies to \(F=\overline D\): its hypotheses (connected complement and absence of true twins) follow there from the displayed coprimality. For every \(F\)-neighborhood orbit of size \(b\), it gives the necessary divisibility/capacity condition
\[
1\le b\le s,\qquad \frac{r}{\gcd(r,b)}\le s-1. \tag{1}
\]
Because \(s>0\), there is at least one such orbit. Thus it is enough to show that (1) has no integer solution \(b\) for every candidate order \(a\). Equivalently, (1) is feasible exactly when \(r\) has a positive divisor \(d\le s\) with \(r/d\le s-1\): take \(d=\gcd(r,b)\) in one direction, and set \(b=d\) in the other.

For each prime \(p\), the constraints \(p=2a+r\), \(r+1\le a\), even \(a\), and \(2a<K\) leave exactly the consecutive even orders \(a=a_0+2i\), \(0\le i<n\), shown below. In every case \(s=4+6i\) and \(r=r_0-4i\). Define
\[
g(r,s)=\max_{1\le b\le s}\gcd(r,b).
\]
The left side of (1) is minimized at a \(b\) attaining this maximum, so its minimum over all \(b\) is \(r/g(r,s)\). The last two columns give the minimum gap \(r/g(r,s)-(s-1)\) over the candidate orders; every gap is strictly positive.

| \(p\) | \(K\) | \((u,v)\) | \(a_0\) | \(n\) | smallest gap | attained at \(a\) |
|---:|---:|:---:|---:|---:|---:|---:|
| 3049 | 2080 | (20,52) | 1018 | 11 | 4 | 1030 |
| 3229 | 2200 | (22,50) | 1078 | 11 | 4 | 1096 |
| 3517 | 2392 | (26,46) | 1174 | 11 | 46 | 1192 |
| 4441 | 3016 | (26,58) | 1482 | 13 | 14 | 1492 |
| 4483 | 3040 | (38,40) | 1496 | 12 | 32 | 1504 |
| 5119 | 3472 | (28,62) | 1708 | 14 | 10 | 1730 |
| 5209 | 3528 | (42,42) | 1738 | 13 | 10 | 1752 |
| 6619 | 4480 | (32,70) | 2208 | 16 | 26 | 2236 |
| 7459 | 5040 | (42,60) | 2488 | 16 | 6 | 2504 |
| 14821 | 9976 | (58,86) | 4942 | 23 | 20 | 4962 |
| 18097 | 12168 | (78,78) | 6034 | 25 | 16 | 6076 |
| 18301 | 12312 | (54,114) | 6102 | 27 | 12 | 6128 |
| 19687 | 13248 | (48,138) | 6564 | 30 | 4 | 6594 |
| 20029 | 13464 | (66,102) | 6678 | 27 | 50 | 6702 |
| 30241 | 20296 | (86,118) | 10082 | 33 | 4 | 10118 |
| 41761 | 28000 | (100,140) | 13922 | 39 | 6 | 13982 |

This excludes every graph with connectivity below the corresponding \(K\).

## 2. Matching two-edge-orbit constructions

For each row, put \(D=K_u\times K_v\), the categorical product on ordered pairs, adjacent when both coordinates differ. Then
\[
a=uv,\qquad r=(u-1)(v-1),\qquad p=2uv+(u-1)(v-1),\qquad K=2uv.
\]
Coordinate permutations give vertex- and arc-transitivity. The strict inequality \(2r>a\), verified for every pair, implies \(D\) is connected.

Take \(H=C_4\). The lexicographic product \(C_4[D]\) has valency \(2a+r=p\). Its vertex-connectivity is exactly \(2a\): deleting two opposite fibers disconnects the other two fibers, while fewer than \(2a\) deletions cannot empty two fibers. With at most one empty fiber, the remaining quotient of \(C_4\) is connected; complete joins between adjacent surviving fibers connect all remaining vertices, even if a partially deleted fiber has become internally disconnected.

There are exactly two edge orbits. The natural subgroup \(\operatorname{Aut}(C_4)\times\operatorname{Aut}(D)\) is transitive on internal edges and on cross-fiber edges. They cannot fuse under the full automorphism group because their common-neighbor counts differ:
- an internal edge has \(2a+(u-2)(v-2)\) common neighbors;
- a cross-fiber edge has \(2r\) common neighbors.

The difference is
\[
2uv+(u-2)(v-2)-2(u-1)(v-1)=uv+2>0.
\]
Thus the construction belongs to the required class and has connectivity \(K\), proving \(f(p)\le K\). Combined with the lower bound, \(f(p)=K\) in all sixteen cases.

The identities \(3p-2=(3u-1)(3v-1)\) and the displayed degree equations are exact integer certificates. Each \(p\) is prime by trial division through \(\lfloor\sqrt p\rfloor\).

## 3. Reproducibility and formal scope

- [Lean development](../sims/PrimeOrbitCutsAgent43.lean) checks the m>=3 exclusion from 4K<=3(p+1), the handshaking parity and mod-six residue steps, the equivalence between orbit feasibility and a divisor in [r/(s-1),s], all sixteen candidate intervals, all 321 finite orbit-size exclusions, the generic interval-to-orbit argument, primality trial-division certificates, and witness arithmetic. It compiles with --trust=0 --error=hasSorry; only the standard propext, Classical.choice, and Quot.sound dependencies occur in the linear-arithmetic interval lemmas. The finite divisibility, primality, and witness statements have no additional axioms.
- [Integer-only replay](../sims/check_prime_orbit_cuts_agent43.py) independently recomputes all 321 candidate rows using only Python's standard library. It has no graph-catalogue, numerical-spectrum, or external-package dependency.
- [Push-triggered CI](https://github.com/FlareZ123/sniper/actions/workflows/agent43-orbit3049.yml) is restricted to the reusable ci/agent43 branch. The workflow's matching run and logs are the authoritative remote replay evidence.

The Lean file formalizes the finite arithmetic and its generic divisibility bridge; it does not formalize the graph-theoretic product reduction or the paired-orbital lemma. Those remain the analytic dependencies cited in Section 1. The sixteen exact cases are complete author-level mathematical arguments with reproducible finite certificates, pending independent reviews and an external novelty check. The general prime-degree minimum problem remains open.
