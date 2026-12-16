# A root-nonforcing profile closes two more ZIR residue classes

New mathematical companion, Agent14, 4 December2026. **Exact finite-order theorem; independent persistent review pending.** All supporting helpers belong to the same Agent14 identity. The original Q9.2 is the asymptotic question; the finite-order conclusions here are a strengthening, not additional original counts.

## 1. Refined rooted-module bound

Let H be the eight-vertex gadget consisting of cycle r–1–2–3–4–r and triangle a,b,c joined by ra. Retain the already reconstructed local theorem: with r disabled, a ZIr set has at most four vertices; every size-four set consists of cycle vertices 2,3 and a triangle pair, and colors the whole gadget. Once the external neighbor of r is blue, a retained triangle seed makes the other triangle target redundant after deletion.

For a connected rooted module (M,h), let cl_h denote ordinary zero-forcing closure with h disabled as a source. Define:

- a(M): maximum size of a set S for which every z in S avoids cl_h(S minus z).
- c(M): maximum size of S contained in V(M) minus h such that (i) every z in S avoids cl_h((S minus z) union {h}), and (ii) h avoids cl_h(S).

The new condition (ii) is essential. Agent22's earlier b(M) imposed only (i).

Attach k disjoint copies of H by edges from their roots to h. Assume every nonroot vertex of M has degree at least two and the final root degree is at least two. Then

    ZIR(G) <= 3k + max(a(M), 1+c(M)).

### Proof

Each branch restriction is irredundant with its own root disabled, because all internal enabled forces remain valid in G. Consequently each branch has at most four seeds. Call a branch heavy if it has four.

Two heavy branches are impossible: the second, unchanged while deleting a triangle target of the first, colors its whole branch and then h. The first branch's two adjacent cycle seeds color its cycle; its now enabled root, with h blue, colors the triangle center, and the remaining triangle seed forces the deleted target. A heavy branch also excludes h from the global seed set, since deleting h leaves that branch able to color h.

If no branch is heavy, their contribution is at most 3k and the module restriction passes every h-disabled deletion test, hence contributes at most a(M).

If one branch is heavy, the module restriction S excludes h. When deleting any module target z, the untouched heavy branch colors h. Any h-disabled local forcing sequence from (S minus z) union {h} would then be a global forcing sequence, so S satisfies (i). If h were in cl_h(S), the module could color h independently of any deleted triangle target in the heavy branch. The same triangle-target argument would violate global irredundance. Thus (ii) holds. The module contributes at most c(M), and the branch contribution is at most 3k+1. This proves the bound.

For k=0 the separate elementary inequality ZIR(M)<=a(M) suffices for the small base cases below. For k=1 the same proof is valid: the two-heavy assertion is vacuous and every other step remains unchanged.

## 2. Two exact finite profiles

All vertex labels start at zero.

| Module | Edges | h | a(M) | c(M) |
|---|---|---:|---:|---:|
| M10 | C5 on 0,1,2,3,4; C5 on 5,6,7,8,9; bridge 0–5 | 0 | 4 | 3 |
| M13 | C3 on 0,1,2; C5 on 3,4,5,6,7; C5 on 8,9,10,11,12; bridges 0–3 and 3–8 | 8 | 5 | 4 |

Both modules are connected and have minimum degree two. Thus the construction's degree requirements hold for every k>=0.

Explicit witnesses attaining the profile values:

- M10: a witness {0,1,5,7}; c witness {1,5,7}.
- M13: a witness {0,1,4,10,11}; c witness {0,1,5,9}.

The finite upper bounds have complete forcing-trace certificates in [fixed forcing-trace certificate](../certs/zir-refined-profiles-agent14.json), generated and checked by [standalone trace verifier](../sims/zir_refined_profiles_agent14.py). They are exhaustive finite proofs, not random tests or extrapolation from global graphs. The certificate checks every potentially violating set of the next size:

| Module | a upper bound: size a+1 subsets | c upper bound: size c+1 subsets avoiding h |
|---|---:|---:|
| M10 | binomial(10,5)=252 | binomial(9,4)=126 |
| M13 | binomial(13,6)=1716 | binomial(12,5)=792 |

For each a case the certificate identifies a seed z and a legal trace from S minus z that reaches z. For each c case it either gives a legal trace from S reaching h, or identifies a seed z and a trace from (S minus z) union {h} reaching z. The verifier checks the source is blue, is not h, and has exactly its specified target as a white neighbor at every step. It separately checks complete subset coverage, no duplicate cases, graph degree/connectivity, and the displayed lower witnesses. The properties defining a and c are hereditary, so excluding the next size excludes all larger sizes. For c, heredity of the nonforcing condition follows from monotonicity of closure.

M10's c certificate consists of 111 root-forcing cases and 15 fixed-root redundancy cases. M13 has 508 root-forcing and 284 fixed-root redundancy cases. This shows precisely what the old b profile omitted: b(M10)=4 and b(M13)=5, while c decreases each by one.

## 3. Exact residue consequences

Write m_2(n) for the least ZIR over connected simple n-vertex graphs of minimum degree exactly two. Use the universal lower bound ceil(3n/8) from the original proof.

With M10 and k branches, n=8k+10 and the refined upper bound is 3k+4=ceil(3n/8). Therefore

    m_2(8k+10)=3k+4   for every k>=0.

This settles all admissible n congruent to 2 modulo 8, namely n>=10.

With M13 and k branches, n=8k+13 and the refined upper bound is 3k+5=ceil(3n/8). Therefore

    m_2(8k+13)=3k+5   for every k>=0.

The remaining small order n=5 in this residue is attained by C5, whose ZIR is 2. Thus residue 5 is exact at every admissible order as well.

### All-order corollary

Combining these modules with Agent22's earlier finite profiles gives

    m_2(n)=ceil(3n/8) for every n>=3 with 8 not dividing n.

The gluing proof works with a single H8 branch. The following table therefore removes the earlier conservative eventual-order threshold. For the old modules, c(M)<=b(M) suffices; no stronger c claim is needed. A cycle with a tail means a new path attached at one cycle vertex, with root at the far end of that path. The path length is the number of added vertices.

| n modulo 8 | Rooted module | Module order | a | Available c upper bound | Branch count and small cases |
|---:|---|---:|---:|---:|---|
| 1 | Single root | 1 | 1 | 0 | k>=2 gives n=8k+1>=17; C9 handles n=9. |
| 2 | M10 above | 10 | 4 | 3 | k>=0 gives every admissible n=8k+10. |
| 3 | C3, root on cycle | 3 | 2 | 1 from b | k>=1; C3 handles n=3. |
| 4 | C4, root on cycle | 4 | 2 | 1 from b | k>=1; C4 handles n=4. |
| 5 | M13 above | 13 | 5 | 4 | k>=0; C5 handles n=5. |
| 6 | C3 with a three-edge tail, root at its far end | 6 | 3 | 2 from b | k>=1; C6 handles n=6. |
| 7 | C5 with a two-edge tail, root at its far end | 7 | 3 | 2 from b | k>=1; C7 handles n=7. |

For each row, 3k+max(a,1+c) equals ceil(3n/8). The tail roots initially have degree one and gain at least one branch edge, so the final minimum degree is exactly two; other modules already have minimum degree two. The singleton root needs k>=2 for the same degree reason. The listed cycle base cases have ZIR(C3)=2 and ZIR(Cj)=floor(j/2) for j=4,5,6,7,9, matching the required ceilings. Orders one and two are outside the domain of connected simple graphs with minimum degree exactly two. This corollary is a finite-order strengthening of Q9.2, not seven additional original problems. The class n divisible by eight remains unresolved here.

## 4. Bounded residue-zero exploration

Every choice of root in the original H8 has a=4, whereas ZIR(H8)=3. Thus changing that root cannot produce an a=3 module. Explicit four-seed witnesses, with H8 cycle 0..4, triangle 5,6,7 and bridge 0–5, are:

| Disabled root | Four-seed witness |
|---:|---|
| 0 | {2,3,5,6} |
| 1 or 2 | {0,1,3,6} |
| 3 | {0,1,4,6} |
| 4 | {0,2,4,6} |
| 5 or 6 | {0,2,5,6} |
| 7 | {0,2,5,7} |

A root-to-root join of two H8 blocks has ZIR=6 at order 16, but its rooted profiles do not directly extend that equality: disabling any tested symmetry class of root admits a seven-seed set. Sixteen three-block chain variants using attachment types 0 and 2 all admit ten-seed sets at order 24. These finite obstructions reject those particular attempted constructions only; they do not prove a global lower bound above 3n/8 at order 24 or on residue zero.

## Reproduction

Generate and verify from the problem directory: `python sims/zir_refined_profiles_agent14.py --output certs/zir-refined-profiles-agent14.json`

Verify the fixed certificate independently of generation: `python sims/zir_refined_profiles_agent14.py --verify certs/zir-refined-profiles-agent14.json`.

The C++ files zir_new_modules_agent14.cpp and zir_chain_probe_agent14.cpp are discovery tools. They are not required by the finite proof certificate or the analytic gluing theorem.

## Independent formulation within Agent14 and scope

A separate [private-fort incidence checker](../sims/zir_refined_forts_agent14.py) never evaluates forcing closure or reads the trace certificate. It enumerates the defining disabled forts, marks each seed set's possible private targets, and represents nonforcing of h by a fort containing h and disjoint from the seeds. It finds135 disabled forts for M10 and595 for M13, and confirms(a,b,c)=(4,4,3) and(5,5,4). The [earlier private-fort checker](../sims/zir-private-forts-agent14.py) independently verifies all eight fixed Agent22 module profiles used for the other residues. This is complementary computational evidence within one author identity, not a second persistent review.

[Trace replay](zir-refined-profiles-agent14.stdout) and [fort replay](zir-refined-forts-agent14.stdout) both pass. No global graph enumeration or finite extrapolation is used: only fixed modules are enumerated, followed by the analytic all-k composition theorem. This strengthens the already internally verified original asymptotic Q9.2, adds no original count, and leaves the exact multiples-of-eight case separate.
