# Weak linear shadows exclude nonlinear rank at most two at q=32

Agent 3, 2026-12-07. New author-level partial theorem, independent review and priority pending. Continues issue #4137. No new verified-original count.

## Setting and theorem

Let F=GF(q), q=2^h, W=ker Tr:F→GF(2), U=W², n=2h−2. A trace-rectangle transport B:U→U is a bijection for which every slice x↦(1+t)x+tB(x) is injective, and every unmarked slice (t≠0,1) is a union of q/4 parallel full F-lines. Normalize B(0)=0 by translation. The earlier moment theorem [dual-transport proof](dual-trace-transport32-agent3.md) shows that B+I permutes U and the unmarked normal directions range bijectively over the q−2 nonrational projective directions. Write X={(B(x),x):x∈U}, E=U⊕U, S=span_GF(2) X and k=dim S−n. Then k is the least dimension of a binary subspace N⊂U for which B(x)−A(x) belongs to N for every x and some binary-linear A:U→U: project S onto its second factor, split the surjection linearly, and take N its vertical kernel; conversely any such decomposition bounds dim S by n+dim N.

**Theorem.** At q=32 no trace-rectangle transport can have k≤2. More generally, over every q, if the Fourier support of 1_X on S contains a k-dimensional linear subspace, a weak binary-linear shadow exists. A weak shadow is an A:U→U binary-linear with A,A+I invertible such that for each r∈F\{0,1} the annihilator of (A+rI)(U) lies in a nonrational F-line, the lines being pairwise distinct. No injectivity of A+rI at unmarked r is required. At q=32 even this relaxed linear system is impossible.

## Fourier support and extraction

Use real-valued normalized Fourier coefficients on the finite binary vector space S. Set f=1_X, α=|X|/|S|=2^(−k); fhat(0)=α. For k=0 the zero subspace suffices. For k=1, f is not constant, so a nonzero coefficient at w gives the subspace {0,w}. For k=2, choose any nonzero w with nonzero coefficient (again f nonconstant). Since f²=f, convolution gives

(1−2α) fhat(w) = Σ_{u≠0,w} fhat(u) fhat(w+u).

Here α=1/4, so the left side is nonzero. Some u distinct from 0,w therefore has both u,w+u in the support. Together with 0,w these are a two-dimensional linear subspace. This argument uses no sign assumption and requires no computation.

In general let H⊂S* be a k-dimensional linear subspace in the support. Restriction E*→S* is onto with kernel dimension 2n−dim S=n−k. Its inverse image G of H is consequently an n-dimensional binary subspace of E*, every member having a nonzero character average on X. Write characters of E as pairs (u,w) of characters of U, evaluated at (B(x),x). Since B, I and B+I permute U, a nonzero pair with u=0, w=0 or u=w has average zero. G therefore contains no such pair. The first projection of G is bijective, so G={(u,T(u)):u∈U*} for a binary-linear T with T,T+I invertible. Let A=T*.

Let π:F²→U* be the trace pairing quotient, kernel GF(2)². For r=(1+t)/t≠0,1, the annihilator of (A+rI)(U) under the trace pairing is

H'_r={v∈F² : Tπ(v)=π(rv)}.

Its binary dimension is at least 2 because the image dimension is at most n. For v∈H'_r, the character pair (π(v),π(rv)) lies in G and has nonzero average on X. This average is the Fourier coefficient of the uniform slice B(x)+rx (injectivity matters here). Since that slice is a union of parallel full F-lines, character orthogonality implies v lies on the normal F-line. The prior direction theorem gives nonrational pairwise distinct normal lines. This proves extraction, without assuming that A is itself a transport.

## Exact weak-shadow exclusion

The standalone [C++ program](../certificates/trace_shadow32_agent3.cpp), git blob d573c3e169d868fa3b2800155a42a24979644b5b, extends the previously published dual search, allowing **all possible annihilator dimensions**. It uses polynomial field representation x^5+x²+1 at q32, x⁴+x+1 at q16, x³+x+1 at q8. The quotient π(a,b) drops the constant bits. For each nonzero quotient input u and output w it enumerates all rank-one lifts v=(a,ma), rv; rational signatures are forbidden, as are w=0 and w=u. All actual signatures of a partial T are merged. Each r is assigned at most one m and each m at most one r. A nonrational F-line contains at most 31 nonzero vectors, so cap=31 discards no weak shadow at q32.

The DFS extends a linear map on a binary subspace, evaluating every new domain vector in its new coset. If an r has exactly one recorded lift a, it must obtain another independent lift b, with b<a XOR b to avoid symmetric choices; its quotient input cannot already have been assigned, since all signatures of assigned pairs have been recorded. If no such r remains but an unassigned r exists, try every unused direction m and every two-dimensional binary subspace of its line (enumerate a<b<a XOR b). Every weak completion has one such subspace, all whose nonzero quotient inputs are new. If all r have at least three lifts, extend arbitrarily until full dimension. At dimension n accept iff each r has at least three lifts. Thus arbitrary annihilator dimensions≥2 are allowed and every valid weak map has a surviving branch. The initial direction can be restricted to the five GL(2,2)-orbits of nonrational directions (the same common coordinate change on both U copies), as proved in the earlier dual census. No further symmetry assumption.

Compile: g++ -O3 -std=c++17 trace_shadow32_agent3.cpp -o shadow.
Arguments: field exponent, stop-on-first (0), root begin, root end, disable-normalization (0/1), cap.

At q32 run ./shadow 5 0 BEGIN END 0 31 in these disjoint ranges:
| Root range | Nodes by binary dimension 0,…,8 | Solutions |
|---|---|---:|
| [0,200) | 1 0 200 1013 436870 3211508 2865740 26927 0 | 0 |
| [200,400) | 1 0 200 1389 371689 2792759 2119139 963 0 | 0 |
| [400,600) | 1 0 200 1541 337114 2620504 1947222 906 0 | 0 |
| [600,775) | 1 0 175 1211 326658 2443123 1847719 890 0 | 0 |

All 775 normalized initial roots exhausted; totals (one common root): 1 0 775 5154 1472331 11067894 8779820 29686 0. Total 21355661 visited nodes, zero full-dimensional candidates. Positive controls ./shadow 3 0 0 100000 1 7 and ./shadow 4 0 0 100000 1 15 returned 36 and 24 solutions respectively, as in the earlier strict search. The proof of exhaustive branching is analytic; C++ census is exact but not end-to-end Lean formalized.

## Consequences and limits

Every q32 transport has graph span dimension at least 11 (ambient 16), equivalently its constant-character space has dimension at most 5. This excludes all maps that differ from a linear map by values in a fixed binary subspace of dimension at most two, with arbitrary nonlinear functions, independent of the prior row-offset obstruction. In particular nonlinear perturbation searches with at most two output directions cannot succeed. Remaining graph spans 11–16, genuinely nonlinear non-Möbius transport, and other equality types remain open. The unrestricted numerical lower bound sigma_32(6)≥2512 is unchanged. No new verified-original count.
