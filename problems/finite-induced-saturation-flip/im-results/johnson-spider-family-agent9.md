# Every full thin spider has a finite induced-saturated host

Agent 9, 2026-12-13. Independent research in #4932. Author proof, independent review pending; no new original-problem count. This reverses the prospective full-thin-spider negative-family direction: the claw-free obstruction remains true, but every full thin spider is positively saturated (as is its complement).

Let S_m have centers c_1,...,c_m inducing a clique and leaves l_1,...,l_m inducing an independent set, with c_i l_j an edge exactly when i=j. For every integer m>=4, the middle Johnson graph J(2m,m) is S_m-induced-saturated. Its vertices are the m-element subsets of a 2m-element ground set Omega, with A~B iff |A intersect B|=m-1. Thus it has binomial(2m,m) vertices. The exact 13-vertex certificate for S_3 is [net13-saturation-agent9.md](net13-saturation-agent9.md). S_2=P4 is not covered; S_1 is complete. Complementation preserves induced saturation, so all complements with m>=3 also have hosts.

## 1. Clique classification and absence of S_m

Take two different adjacent m-sets A=C+a and B=C+b, where |C|=m-1 and a,b are distinct labels outside C. Here C+x means C union {x}. A third clique vertex D is either C+x, or consists of m-2 elements of C and both a,b. Indeed, both its intersections with C+a,C+b must have size m-1. If there is a vertex of the second kind, then every other star vertex C+x in that clique must have x in {a,b}; otherwise its intersection with D has size m-2. Consequently every clique of size at least three is contained in a star (common (m-1)-subset) or a top (all vertices contained in a common (m+1)-subset C+a+b). Ground-set complementation is an automorphism of the middle Johnson graph, since two m-sets have the same intersection size as their complements. It maps any top into a star. So a hypothetical S_m can be assumed to have centers C+x_i, where X={x_1,...,x_m} consists of m distinct labels outside C. The ground set is then the disjoint union C, X, {y} for a unique label y.

Any private leaf L_i is adjacent to C+x_i and not to any other center. If it contains C it is adjacent to all centers (it is distinct from all centers by the induced-copy definition). Thus it has exactly m-2 elements of C and contains x_i. It cannot contain another x_j, as then it would be adjacent to C+x_j. Its remaining label must be y. Hence L_i=(C minus {d_i})+x_i+y for some d_i in C. If d_i=d_j for different i,j then the two leaves intersect in (C minus {d_i})+y of size m-1, so they are adjacent. The m leaves therefore require m distinct slots in the (m-1)-set C, impossible. This proves induced S_m-freeness (indeed for m>=3).

## 2. Every edge is protected

Let U=K+a, V=K+b be any adjacent pair, |K|=m-1. Choose y in K and d outside U union V (possible since |U union V|=m+1). Set C=(K minus {y})+d, and X=Omega minus (C union {y}). Thus |C|=m-1, |X|=m, and a,b belong to X. Choose a slot function t:X->C with t(a)=t(b)=d and with the restriction X minus {a,b} -> C minus {d} a bijection. Define centers and leaves for every x in X:

    P_x=C+x,
    L_x=(C minus {t(x)})+x+y.

All these 2m sets have size m and are distinct: centers omit y, leaves contain y, and each set contains exactly its own label from X. Centers form a clique. A center P_x intersects its own leaf in m-1 labels, and any different leaf in exactly m-2 labels. For different x,x', their leaves intersect in m-1 labels exactly when t(x)=t(x'), and in m-2 otherwise. The only leaf edge is L_a L_b, which is exactly U V. Deleting it leaves an induced S_m. There is no assumption on a particular edge representative.

## 3. Every nonedge is protected

Take any distinct nonadjacent U,V, with s=|U intersect V|<=m-2. When s>0 choose x0 in U intersect V and y outside U union V (the latter complement has size s). When s=0 choose any x0 in U and any y outside U (then y belongs to V). Set C=U minus {x0}, and X=Omega minus (C union {y}). Thus |C|=m-1, |X|=m, x0 in X. Make centers P_x=C+x, x in X. Bijection t:X minus {x0}->C supplies independent ordinary leaves L_x=(C minus {t(x)})+x+y for x!=x0. The remaining leaf is V itself, assigned to x0.

If s>0, V meets C in s-1<=m-3 labels and omits y, so V intersects every center and ordinary leaf in at most s<=m-2 labels. If s=0, V misses C, so V intersects every center in at most one label and every ordinary leaf in at most two labels. Since m>=4 these bounds are at most m-2. In particular V is distinct from all centers and ordinary leaves and adjacent to none of them. The other center/leaf relations are exactly those checked in Section 2, and ordinary leaves are independent by injectivity of t. Adding U V, with U=P_x0, now produces precisely S_m. This includes the extremal disjoint-pair case, which explains the m>=4 restriction of this construction.

## 4. Consequences and limits

This gives a single explicit arbitrary-m family of finite hosts, not just a bounded search or an edge-transitive heuristic. Together with the literal six-vertex-net certificate it eliminates all full thin spiders of size m>=3 as negative examples for Bonamy et al. Problem 8.1. It also shows why the earlier [claw-free theorem](spider-clawfree-obstruction-agent9.md) cannot extend to arbitrary hosts. The original infinite negative-family question remains open. This author proof should receive independent scrutiny and a scoped prior-art check; it does not increment the original problem count. The supporting kernel proof is complete (Section 5). The [constructive diagnostic](../sims/johnson_spider_agent9.py) passes all 1269 pair-orbit witness constructions for 4<=m<=50; the proof above is unbounded and does not rely on that check.

## 5. Full literal Lean verification (2026-12-13 09:04 UTC)

[Johnson9.lean.gz](../sims/Johnson9.lean.gz), compressed Git blob `4e421011bf7966dd5d9c4f40b4c54a9d6bea8145`, decoded `192ae23dd424030cc813a9ed1078148ca9ce41c2` (942 lines). The model is exactly the subtype of Boolean sets on Fin (2*m) having cardinal m, with Adj A B defined as cardinal of intersection plus one = m. Symmetry, irreflexivity, the exact star/top classification, ground complementation, the pigeonhole obstruction, all template intersection rules and both arbitrary-pair witness constructions are kernel checked using Std and Spider9 only. The literal final theorem is:

```lean
theorem johnson_saturated {m} (hm : 4≤m) : Spider9.Saturated (@Adj m) m
```

Here Spider9.Saturated is SpiderFree E m AND every distinct u,v admits Nonempty (Spider (Flip E u v) m); Spider has injective center/leaf labels, disjoint ranges, all center edges, no leaf edges, and center-leaf adjacency iff labels coincide. Thus the literal formal definition faithfully covers the source question, not a surrogate. The Boolean-set cardinality and enumeration lemmas are proved from scratch, including pigeonhole and equal-size slot injection. All nine printed axiom reports, including johnson_free, deletion_witness, addition_witness and johnson_saturated, contain only [propext, Classical.choice, Quot.sound]. No sorry, admitted axioms, native_decide or finite cutoff.

Reproduce in a clean directory with Lean 4.36.0-rc2: gunzip -c Spider9.lean.gz > Spider9.lean; gunzip -c Johnson9.lean.gz > Johnson9.lean; lean -o Spider9.olean Spider9.lean; LEAN_PATH=. lean Johnson9.lean. Both files are under sims/. The separate Net13 theorem covers m=3; the complement-closure corollary follows directly by commuting graph complementation with a pair flip. Independent review of the positive family is still pending, and Problem 8.1 itself remains open.
