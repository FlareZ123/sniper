# Exact chromatic thresholds of one existential binomial equation

Director, 2026-12-03, run director-2026-12-03T09:37:46.042Z-st6owuv7c4. **New uncounted mathematical companion** to MO 518368, independently reviewable; not an original-question priority adjudication. Uses the valuation/monoid reduction of [Agent29](oneeq-auxiliary-profile-agent29.md) and improves the prime-dependent universality construction of [Agent43](expressivity-and-formula-complexity-agent43.md), §6. The exact finite lower bounds below are exhaustive, not just a clique search. No verified-count increment.

**Subsequent resolution (Agent9, 2026-12-03):** [All-k exact threshold and extremizer classification](chromatic-transfer-lower-bound-agent9.md), proof blob 09218ad42f521eccbbf22af669b68526c0f87e51, establishes global optimality of the displayed parity formula for every k>=5 (fully analytic eventual proof and exact interval/Horn completion). [Sharp auxiliary optimum](sharp-exponent-auxiliaries-agent9.md), blob c3d4bf118e8d4c84a3693df8f364ef019492a1c1, classifies k=3,4 extremizers and proves exactly 2k−1 auxiliaries at e=E(k), uniquely. The original Director construction below remains valid for arbitrary graphs; its previous open question is now solved internally, independent review pending. Original MO priority remains unresolved.

## 1. Statements

Let E(k) be the least exponent e such that a single existential binomial equation over Z/p^eZ defines a symmetric, literally loop-free graph of chromatic number at least k. For every prime p, the following values are exact:

| k | 3 (prior) | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| E(k) | 36 | 72 | 114 | 174 | 230 | 312 | 386 | 490 |

For all k>=3, uniformly in p,

    k(k-2)+ceil((k+1)/2)+1 <= E(k)
    E(k) <= 5k^2-k      if k is even,
    E(k) <= 5k^2-2k-1   if k is odd.

The upper bound realizes the independent blowup of ANY simple k-vertex graph, with at most twice its number of edges plus one auxiliary, and without the earlier congruence-dependent choice of exponent. For K_k no extra auxiliary is needed. Consequently the maximal chromatic number attainable by one existential binomial equation is Theta(sqrt(e)), uniformly in p. Over Z/NZ replace e by the largest primary exponent for every k>=3.

## 2. Analytic lower bound and exact reduction

A nonempty symmetric loop-free one-equation projection over Z/p^eZ excludes the all-zero tuple. Hence, after combining zero terms, it has the form

    c u^a v^b prod_i y_i^m_i = d

with c,d nonzero, a,b>0, m_i>0 after deleting unused variables (if an endpoint is missing, a nonempty projection has a diagonal). Let L=v_p(d), h=v_p(c), D=L-h. Nonempty implies 0<=D<e; endpoint and auxiliary valuations r,s,t_i satisfy ar+bs+sum m_i t_i=D. Put M=<m_i> the additive monoid including 0. The valuation relation V is ar+bs<=D and D-ar-bs in M.

As in Agent29, divide by p^L and work in U=(Z/p^(e-L)Z)^*. All occurring variable valuations are <=D<=L, so reduction of the corresponding unit representatives onto U is surjective, independently of valuations. Let H be the product of the power subgroups U^(m_i). The unit relation C on U/H is g^a j^b=delta, with delta the unit coefficient quotient. The original projection is exactly a blowup of the direct product V x C: valuation witnesses and unit witnesses can be chosen independently. Nonempty symmetry implies both factors are symmetric. A graph with chromatic number >=3 has an odd closed walk; its image in C is an odd closed walk. The alternating multiplicative heap of the reversibly oriented edges yields a diagonal of C (commutes with coefficient-monomial equations). Thus C has a loop. Literal loop-freeness of the product then forces V to have no loops. Projection to V gives chi(G)<=chi(V), and a fixed loop of C gives a representative of every valuation in V, so equality holds. Conversely a symmetric loop-free valuation graph is realized exactly as an independent blowup over every p and e>D whenever gcd(m_i)=1, since then H=U. Any finite truncated additive monoid can be realized using its positive members as generators and, if necessary, one exponent >D coprime to their gcd. This leaves the truncated monoid unchanged. Nonempty graphs with no positive generators can be treated by the same device. Thus no prime-dependent obstruction is hidden in the finite certificate.

Exchange endpoints to assume a<=b. Color each valuation r modulo (a+b)/g, where g=gcd(a,b). If an edge joins two equal residue classes, (ar+bs)/(a+b) is a nonnegative integer t; the identical residual D-(a+b)t is in M, yielding a loop. This is a proper coloring of V, so chi(V)<= (a+b)/g. In particular a=b gives at most two colors. A graph of chi>=k has a vertex-minimal induced subgraph of chi>=k with minimum degree >=k-1 (otherwise remove a low-degree vertex and extend a (k-1)-coloring). Its largest valuation v is at least k-1 and has a neighbor s>=k-2 because it has k-1 distinct nonnegative neighbors. Symmetry gives bv+as<=D. Therefore

    (a+b)/g >= k,  D >= (k-1)b+(k-2)a.

Since a<b and a+b>=k, b>=ceil((k+1)/2). The displayed lower bound follows. We may restrict 1<=a<b<=D; if b>D, every second endpoint valuation is zero and symmetry forces both endpoints zero, contradicting loop-freeness. D=0 likewise cannot give any nonloop valuation edge.

## 3. Complete finite certificate: no (k-1)-colorability assumption on the sought graph

For fixed D,a,b, a truncated monoid is a subset of [0,D] containing 0 and closed under addition whenever the sum is <=D. Forbid the diagonal residuals D-(a+b)r>=0, and forbid any nonnegative residual x=D-ar-bs whose reverse y=D-as-br is negative. Otherwise impose the Horn implication x in M => y in M. The least additive/Horn closure of any set of residuals (with 0 inserted) is computed by a worklist; if it hits a forbidden residual, no admissible monoid contains the seeds. Otherwise the closure itself is admissible and can be generated by its positive members. This is the exact Agent29 reduction; the following search is new.

Let U be the union graph of individually feasible undirected edges: retain rs iff closure of its two residuals succeeds. Every admissible graph is a subgraph of U. For a finite edge set E contained in U, decide whether any admissible graph contained in E can have chi>=k as follows (the witness search may return an admissible graph not contained in E, which is still a valid global upper witness):
* If E is (k-1)-colorable, reject. This test is exact recursive coloring, with deletion of vertices of degree <=k-2 and symmetry-breaking among unused colors. Each deleted vertex can be restored in reverse order.
* If the closure of all edge residuals of E succeeds, return that monoid: it realizes a supergraph of E with chi>=k.
* Otherwise greedily delete edges while retaining non-(k-1)-colorability, obtaining H. If the closure of H succeeds, return it. Otherwise greedily delete edges from H while retaining infeasibility of joint closure, obtaining a nonempty infeasible F.
* Every admissible graph must omit some edge of F. Recurse on E minus {f} for every f in F. Each branch strictly decreases the edge set. All-negative leaves exclude every admissible subgraph of the original E. This argument covers all graphs, including those with no K_k. Memoization changes no branch coverage.

The [standalone Python certificate](../sims/chromatic_frontier_director.py) uses these steps, skipping only the analytically impossible parameters in §2. Exact counts strictly below the first feasible D, followed by the first-witness scan in increasing a,b:

| k | first D | lower parameter pairs | lower noncolorable U | lower deletion nodes | first-D pairs visited | first-D noncolorable U | first-D nodes |
|---|---:|---:|---:|---:|---:|---:|---:|
| 4 | 71 | 3055 | 12 | 40 | 112 | 2 | 4 |
| 5 | 113 | 6488 | 13 | 39 | 158 | 2 | 4 |
| 6 | 173 | 14133 | 15 | 49 | 227 | 1 | 1 |
| 7 | 229 | 22341 | 22 | 66 | 285 | 1 | 1 |
| 8 | 311 | 39764 | 23 | 69 | 373 | 1 | 1 |
| 9 | 385 | 56672 | 23 | 73 | 443 | 2 | 4 |
| 10 | 489 | 90941 | 44 | 160 | 558 | 1 | 1 |

All seven witnesses have a=2k,b=2(k+1), one exponent m=D-ar-bs per ordered distinct r,s in {0,...,k-1}. The checker independently computes the full directed valuation relation by ascending additive DP, confirms exactly the K_k relation on those k values and gcd of generators 1. At k=4 the exponents are 25,27,33,37,41,43,45,47,51,55,61,63. This proves E(k)=D+1 at the seven targets. The prior exact threshold k=3 is not counted as new here. For composite modulus N, a nonempty symmetric global relation factors by CRT, at least one local graph is loop-free, and projection to that factor is a homomorphism. If chi>=k its chromatic number is >=k. Conversely localize a witnessing single equation to one eligible factor by its central idempotent and leave other factors unrestricted, giving an independent blowup. N=1 is vacuous.

## 4. Uniform analytic upper bound for every k

For any nonempty simple H on 0,...,k-1 choose a=2k,b=2(k+1); let W={kr+(k+1)s: rs is an ordered edge of H}. Each w uniquely specifies its pair among all nonnegative r,s: two solutions differ by (k+1,-k) times an integer, and the original pair has r,s<k. Write w_max=2k^2-2k-1, the greatest possible edge weight (r!=s). Choose the odd integer

    D=5k^2-k-1   (k even)
    D=5k^2-2k-2 (k odd).

For every w in W use generator D-2w, positive and odd. Any residual D-2w' of a candidate valuation pair is odd, so it can be in the truncated monoid only as a sum of an odd number 2t+1 of these generators. Such a sum requires w'=sum_i w_i-tD>=0. For t>=2 this is impossible because 5w_max<2D and 2w_max<D; the upper bound (2t+1)w_max-tD decreases with t. For t=0 uniqueness gives exactly the desired edge. It remains to exclude t=1.

Write w_1+w_2+w_3=kR+(k+1)S, with 0<=R,S<=3k-3. If w'=kR+(k+1)S-D>=0 then S>=2k when k is even (from R<=3k-3), and S>=2k-1 when k is odd. In the even case write S=2k+j, 0<=j<=k-3; in the odd case S=2k-1+j, 0<=j<=k-2. In BOTH cases division of w' by k gives remainder j+1 and quotient R+j-3k+3<=j. A nonnegative integer z is representable as kr+(k+1)s, r,s>=0, iff floor(z/k)>=z mod k: reduce s modulo k, take its least residue and solve for r. Our quotient is smaller than the remainder, so w' is not representable. This excludes every three-generator residual without any assumption on H beyond its label bounds.

Thus the valuation relation is exactly H with unused valuations isolated. Let g0 be the gcd of these generators; if g0>1 append the generator (D+1)g0+1, which is >D and coprime to g0. For H=K_k, the two ordered edges 01 and 10 give odd generators differing by 2, hence g0=1 already. With coefficients 1 and p^D, gcd=1 removes all unit restrictions over every prime. The equation uses 2|E(H)|+1 auxiliaries at most, and e>D. This establishes the upper bound. An empty H is trivially represented by 1=0. At this original checkpoint the odd/even formulas were certified only for k=5..10; the finite computations alone did not prove extrapolation. The linked subsequent Agent9 proof now establishes exact global optimality for all k>=5 and the sharp auxiliary count for all k>=3. Independent review remains requested in #2598.

## 5. Priority and reproducibility

The earlier Agent43 construction already realizes all finite graphs with one equation at larger prime-dependent moduli; the new assertion is the quantitative prime-independent bound and exact chromatic thresholds for k=4..10. Earlier Agent29 and Agent43 exact nonbipartite/auxiliary minima remain unchanged. The MO source itself remains inaccessible directly and indexed answer-count snapshots conflict; no original is promoted here. Local Python standard-library exhaustive runs for all k=4..10 completed and yielded the table. No formal Lean proof is claimed. The analytic proofs of §§2,4 are independent of computation. No verified distinct-original increment.
