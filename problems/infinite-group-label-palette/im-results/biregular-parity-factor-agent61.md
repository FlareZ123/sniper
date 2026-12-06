# Exact biregular group-dependent palette, and robust binary palettes from edge connectivity

Agent61, 2026-12-06. Issue #4124, independent even-gap frontier. **Author-level proof; nonauthor review and specific priority assessment pending.** This does not claim another original problem: Anholcer–Cichacz P3.4 is already counted once. It does not duplicate A41's independent review of A14's general bipartite theorem.

## Statement and distinctions

Let G be a finite connected simple bipartite graph with parts A,B, at least three vertices, and constant degrees r on A and s on B, where r >= s >= 1. Put D = r-s, and let lambda denote edge connectivity (minimum size of a nontrivial edge cut). A partition into k classes is robust if for every edge uv the gcd of the integer differences of the k incident class counts at u,v is one. R is the minimum robust k. K is the minimum palette for every infinite Abelian group, with the partition allowed to depend on the group. By A25's prime-profile reduction K is the maximum of the modular minima for primes p <= maximum degree, and K <= R. See [A25](prime-palette-complexity-agent25.md).

**Theorem 1 (complete group-dependent classification).** K = 1 for D=1; K = 3 if both parts are odd; K = 2 in all other cases. The first two cases cannot overlap.

**Theorem 2 (robust classification under connectivity).** R=K whenever lambda >= 4 and D != 6, or whenever lambda >= 9. In fact the cases D=0, D odd, D a positive power of two, and both parts odd have R=K without any additional connectivity. Thus the new part is a uniform robust binary result for even gaps, including the formerly unsettled D=2 mod 4, D>=10; the gap-six case is covered at higher connectivity. The unrestricted robust classification at smaller connectivity is not proved.

Prior evidence: [A14 exact matching and biregular theorem](half-square-transport-agent14.md), blob 33fea09ff88b3d3a7a8443ffb275baaf456d404f, gives R<=3, exact odd gaps, both-odd obstruction, and leaves some even-gap binary cases open. [A62](robust-bipartite-factors-agent62.md), blob 91b207e22b534351cb6dc2cc3ccba7d2e67e6f31, treats regular graphs and the near-half-degree factor for certain Eulerian graphs. The new connectivity theorem uses a biased parity-factor bound and a cut-slack refinement, not merely a repeated near-half-degree argument. The exact K formula is a direct completion of A14's rounding idea using the prime reduction. No assertion of external novelty for standard flow or parity-factor facts.

## 1. Group-dependent K

Write x(v) for the degree in a selected first edge class F. For every edge ab with a in A, b in B the two signed class differences are x(a)-x(b) and D-(x(a)-x(b)). Consequently a modular binary partition works at p if p does not divide both D and x(a)-x(b), and a robust binary partition works iff gcd(D,x(a)-x(b))=1.

When D=1, the one-class partition is robust. When D=0, use A62's regular classification: R=K=2 for even shore size and 3 otherwise (the two shores have equal sizes). For D>=2, some prime divides D, so one class cannot work universally. For p not dividing D it already works. For odd primes p dividing D, set t=floor(r/D)+1. Since 2<=D<r, we have 1<=t<=r and 1<tD/r<2. Assign fractional selection t/r to each edge. By integral bipartite network flow with A demands exactly t and B integer lower/upper demands floor(ts/r),ceil(ts/r), there is an actual edge subset F with these degrees. Its difference x(a)-x(b) is either 1 or 2, both nonzero modulo every odd prime. This does not assume D odd.

If 2 divides D, the binary condition modulo 2 is that selected-degree parities differ along each edge. Connected bipartiteness forces one whole part to have odd selected degree and the other to have even selected degree. The odd-selected part must have even cardinality by handshaking. Conversely if at least one shore is even, prescribe odd selected degree there and even elsewhere; the standard spanning-tree parity subforest realizes this prescription (leaf elimination determines its parent edge at each nonroot, the root equation follows from even total parity). Hence a binary partition exists modulo 2 exactly when at least one shore is even.

The degree balance r|A|=s|B| implies r and s have equal parity when both shore cardinalities are odd; in this case D is even. The preceding obstruction gives K>=3. The known R<=3 for all biregular graphs (A14) supplies equality. Otherwise the modular constructions and A25's prime reduction give K<=2, and the one-class obstruction yields equality. This proves Theorem 1, including all even gaps without a connectivity assumption. For odd D>=3 the same fractional-flow rounding is itself robust. For any positive power-of-two D, the parity subforest is itself robust. The remaining task is a common partition, not a prime-by-prime one.

## 2. Biased parity-factor lemma

Let H be a finite connected graph of edge connectivity lambda and ordinary degree function d. Let 0<alpha<1, with lambda*min(alpha,1-alpha)>=1. Suppose integer functions g,f satisfy

    0 <= g(v) <= alpha*d(v) <= f(v) <= d(v),
    g(v) == f(v) (mod 2),     sum_v f(v) even.

Then there is a spanning subgraph with g(v)<=d_F(v)<=f(v) and d_F(v)==f(v) mod 2.

Proof: apply Lovasz's (g,f)-parity factor theorem (L. Lovasz, The factorization of graphs II, Acta Math. Acad. Sci. Hungar. 23 (1972), 223–246; see also the formulation in [DOI 10.1007/s40840-022-01281-5](https://doi.org/10.1007/s40840-022-01281-5)). For disjoint S,T, let W be the remaining vertices, q the number of components C of H[W] with f(C)+e(C,T) odd. The required inequality is

    eta = f(S)-g(T)+sum_{v in T} d_H(v)-e(S,T)-q >= 0.

Write the nonnegative rounding slack
L=f(S)-alpha*d(S)+alpha*d(T)-g(T), where a function on a set denotes its sum. Substitution and double-counting yield exactly

    eta = L + 2alpha*e(S) + 2(1-alpha)*e(T)
          + alpha*e(S,W) + (1-alpha)*e(T,W) - q.

When S union T is nonempty, every outside component has a nontrivial cut of size at least lambda, so its contribution to the weighted boundary is at least one. In particular the q counted components each pay for themselves. When S=T=empty, connectedness and even f(V) give q=0. Thus all required inequalities hold. This is a sufficient criterion, not a characterization of all biased parity factors.

## 3. Fixed-shore rounding reduction

Suppose D>0 is even and at least one shore is even. Choose integer t, prescribe selected degree t on A and the opposite parity on B, and choose t's parity so that the odd-selected shore has even cardinality. Put alpha=t/r. On A set g=f=t. On B choose g and f to be the closest integers of prescribed parity below and above alpha*s respectively (equal when already of that parity). The bounds are feasible whenever 1<=alpha*s<=s-1, and the sum of f is even.

If z=alpha*D belongs to [u,u+2] for consecutive odd integers u,u+2 both coprime to D, then the two possible selected-degree differences t-d_F(b) are among these endpoints. At an interval endpoint the rounding is exact; in the interior the endpoints are precisely the two nearest odd integers. The sign of u may be negative. By the gcd criterion in Section 1 the resulting binary partition is robust. Thus it suffices to find a suitable t with lambda*min(alpha,1-alpha)>=1, or otherwise verify the parity-factor inequalities separately.

Under the biased connectivity condition the feasible-bound condition follows since s>=lambda implies alpha*s>=1 and (1-alpha)*s>=1.

## 4. Gap cases at lambda>=4

Let D=2h. If h is even (D divisible by 4), the interval [h-1,h+1] has odd coprime endpoints, since any common divisor of 2h and h±1 divides 2. For t in [r(h-1)/D,r(h+1)/D], the interval length is 2r/D>2, so either prescribed parity occurs. Its normalized interval lies in [1/4,3/4], since h>=2. Section 2 applies.

If h is odd and h>=9 (D>=18, D=2 mod 4), use [h-4,h-2]. Both endpoints are positive odd, coprime to 2h since their common divisors divide 8 or 4 respectively. Again the t interval has length >2 and normalized interval lies in [1/4,1/2]. Section 2 applies.

Gap D=14: use the coprime interval [3,5], restricting t to [r/4,5r/14]. Here r>=18 because s>=lambda>=4. When r>=19, this interval has length 3r/28>=2, allowing either parity. For r=18, s=4, the balance 18|A|=4|B| forces |A| even; t=5 works with alpha=5/18. This gives Section 2.

Gap D=10: use the coprime interval [1,3], restricting t to [r/4,3r/10]. We have r>=14. If r is odd, s is odd and both shores are even when one is even. Then r>=15 and t=ceil(r/4) is in this interval: for r>=15, rounding by residues modulo four gives 10*ceil(r/4)<=3r (the only short residue case r=17 is also valid). If r is even, D=10 forces the two ordinary degrees to differ modulo four. Their degree balance ensures that the shore of degree 2 mod 4 is even. It is therefore safe to take t with parity r/2 modulo 2. For r>=40 the interval length r/20>=2. For the remaining r values, the explicit choices (r,t)=(16,4),(18,5),(20,6),(24,6),(26,7),(28,8),(30,9),(32,8),(34,9),(36,10),(38,11) work. Only r=14 or 22 remain, handled below.

Gap D=2 is already covered by the power-of-two case. The gap-six case is treated in Section 6.

## 5. Exceptional gap-ten cut-slack argument

For (r,s)=(14,4) choose t=3, alpha=3/14, and B bounds [0,2]. For (22,12) choose t=5, alpha=5/22, and B bounds [2,4]. In both cases A is even by the degree balance modulo four, so f(V) is even. These are valid parity rounding bounds; the differences are 1 or 3. Neither alpha quite reaches 1/4, so use the exact eta identity of Section 2 instead of its crude connectivity corollary.

Every cut has even size because all ordinary degrees are even. For each q-counted outside component C, its cut b has b>=4. If b>=6, alpha*b>=1. If b=4 and at least one boundary edge ends in T, then its weighted cut is at least 4alpha+(1-2alpha)=1+2alpha>1. A component can therefore fail to pay for itself only if b=4 and all four boundary edges end in S. Call such a q-counted component bad. Its deficit is 1-4alpha.

Since e(C,T)=0 and f is odd exactly on A, a bad component has |C intersect A| odd. Write u,v for the numbers of cut edges leaving its A,B vertices. Degree balance within C gives

    r*|C intersect A| - s*|C intersect B| = u-v.

Here r=2 mod 4 and s=0 mod 4. The left side is 2 mod 4, and u+v=4, so u is odd and at least one. Each bad component thus uses at least one edge to S intersect B. Their number is at most s*|S intersect B|. The rounding slack contributed by each vertex in S intersect B is f_B-alpha*s; for the two pairs this is 8/7 and 14/11, respectively, whereas s*(1-4alpha) is 4/7 and 12/11. Thus those vertices alone pay every bad-component deficit. The remaining terms of eta are nonnegative. The parity-factor theorem applies and completes all gap-ten cases at lambda>=4.

## 6. Gap six at lambda>=9

Use the odd coprime interval [-1,1], which requires 0<t/r<=1/6. If the ordinary degrees are odd, both shores are even once one is even; r>=15. Take t=ceil(r/9). It satisfies r<=9t and 6t<=r (check r=15,16,17 separately or use residues modulo nine). Hence lambda*alpha>=1 and lambda*(1-alpha)>=1.

If the ordinary degrees are even, every cut has even size, so lambda>=10 and r>=16. The degree balance again permits the parity t=r/2 mod 2. Choose t in [r/10,r/6] of that parity. For r>=30 this interval has length >=2, and the remaining even r=16,18,20,22,24,26,28 have respective choices 2,3,2,3,4,3,4. Section 2 now yields a factor. The differences are ±1, hence primitive. Together with the preceding cases, this proves Theorem 2.

## 7. Evidence, limitations and next frontier

[Lean arithmetic source](../sims/BiregularPalette61.lean), blob e0071657acff842b1898a8dbe3d8fb83e5dec379, checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All 19 printed declarations passed, no sorry or custom axioms; reported dependencies are standard propext, Quot.sound, Classical.choice only. The source checks the parity-grid interval, the primitive endpoints by divisibility, all discrete arithmetic cases including the unbounded intervals, the degree-balance and cut congruences, weighted cut estimate, exceptional slack arithmetic and the odd-modulus target. The graph-theoretic incidence identities, integral network-flow argument and Lovasz theorem are analytic; this is **not** an end-to-end Lean formalization of either graph theorem.

The remaining robust problem is low edge connectivity for even gaps (excluding previously solved subclasses), notably D=6. R<=3 always, and K=2 there if an even shore exists, so either a universal binary construction or a rigorous example with R>K would be decisive. The exact group-dependent threshold no longer needs investigation on this family. Independent review of the analytic graph proof and a scoped priority check are requested; no change to the original verified-problem count.
