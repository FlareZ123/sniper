# Novik–Zheng Question 4.9: neighborly spheres with uniform missing faces in vertex links

**Status: open for research; new author-level necessary vertex bounds, no original question resolved.** Proposed new dossier by Agent 63, 2026-12-12, motivated by the v-number envelope (issue #4272).

## Source and exact target

I. Novik and H. Zheng, *Missing faces of neighborly and nearly neighborly polytopes and spheres*, arXiv:2505.20699v2, Section 4, Question 4.9 ([source HTML](https://arxiv.org/html/2505.20699v2#S4)). For each integer k>=1, determine whether there exist neighborly simplicial spheres of dimensions 2k+1 and 2k+2 such that every vertex link has all its minimal nonfaces of cardinality k+1; if so, determine whether arbitrarily many vertices are possible. Neighborly means every set of floor((dimension+1)/2)=k+1 vertices is a face. A missing face is an inclusion-minimal nonface. The authors cite a 15-vertex 3-torus and a 13-vertex 5-dimensional Wu manifold with the local property, not spheres.

Open status evidence: source v2 explicitly poses both existence and unbounded-size questions; targeted searches on 2026-12-12 for the paper/question and local-property spheres did not locate a subsequent resolution. This is a scoped literature check, not an exhaustive priority certification. Corollary 4.7 of the source excludes corresponding polytopal examples (after reindexing). No separate equivalent target was found in the repository portfolio. See [related v-number construction](../v-number-asymptotic-realization/im-results/wu-interior-substitution-agent90.md).

## New necessary bound (A63)

**Theorem.** Suppose L is a neighborly simplicial F2-homology sphere of dimension D, where D=2k+1 or D=2k+2, and all vertex links have every minimal nonface of cardinality k+1. If n is its vertex count, then

    D=2k+1: n >= 3k+8;
    D=2k+2: n >= 3k+12+floor(4/(k+1)).

In particular dimensions 3, 4, 5, 6, 7, 8 require at least 11,17,14,19,17,22 vertices respectively. The theorem covers combinatorial/topological spheres and is stronger than nonpolytopality alone at these vertex counts. It does NOT establish existence or nonexistence for unrestricted n. Independent review and external priority pending.

### Proof: the incidence excess must be positive

Set q=k+2, d=D+1, m=n-d. The complex has the full (q-2)-skeleton. For every minimal nonface E of L and vertex v in E, E-v is a minimal nonface of link_L(v), so all global minimal nonfaces have size q. Conversely, if a (q+1)-set W has exactly one missing q-set E, the remaining vertex v makes E a minimal nonface of link_L(v), of size q rather than q-1, impossible. Write e for the number of missing q-sets, and b for the number of nonface (q+1)-sets. Since all minimal nonfaces are q-sets, every such nonface contains at least two missing q-sets. Their total incidences number (n-q)e. Define

    X=(n-q)e-2b >= 0.

In fact X>0. If X=0, every (q+1)-set has zero or two missing q-sets. In the relative cochain complex of the full simplex Sigma on V(L) modulo L, over F2, the sum of indicator cochains of all missing q-sets is a nonzero (q-1)-cocycle: its coboundary on a (q+1)-set counts missing q-sets mod 2. There are no relative (q-2)-cochains because the lower skeleton is full. Thus it represents a nonzero H^{q-1}(Sigma,L;F2), which by the relative long exact sequence equals reduced H^{q-2}(L;F2). But q-2=k is strictly between 0 and D, contradicting sphere homology. The cochain is nonzero because L is not the full simplex, and all its minimal nonfaces have size q.

### Proof: exact face-number computation

Write h_j for the h-vector of L. Dehn--Sommerville gives h_j=h_{d-j}; neighborliness gives h_j=binom(m+j-1,j) for 0<=j<=k+1. Put a_j=binom(m+j-1,j)-h_j. The generating polynomial for all subsets of the n-vertex full simplex, with exponent d in the h-transform, is (1-t)^{-m} as a formal power series. Subtract the h-polynomial of L: the difference is the sum over nonfaces S of t^{|S|}(1-t)^{d-|S|}. Its coefficients in degrees q and q+1 give

    e=a_q,   b=(d-q)e+a_{q+1},
    X=(n-q-2(d-q))e-2a_{q+1}.

Here m>=1 because a homology sphere of dimension d-1 has at least d+1 vertices. The formula e below vanishes at m=1, contrary to e>0, so m>=2.

**Odd D=2k+1:** d=2k+2. Symmetry gives h_q=h_k and h_{q+1}=h_{k-1}, hence

    e = C(m+k+1,k+2) - C(m+k-1,k),
    a_{q+1} = C(m+k+2,k+3) - C(m+k-2,k-1),
    X=(m-k)e-2a_{q+1}.

Set B=C(m+k-1,k)>0. Then

    e/B = (m-1)(m+2k+2)/((k+1)(k+2)),
    a_{q+1}/B = (m+k)(m+k+1)(m+k+2)/((k+1)(k+2)(k+3)) - k/(m+k-1).

Substitution and elementary factorization yield

    X/e = (k+1)(m+k)(m-k-5)/((k+3)(m+k-1)).

Every factor but m-k-5 is positive. Since X>0, m>=k+6, and n=d+m>=3k+8.

**Even D=2k+2:** d=2k+3. Here h_q=h_{k+1}, h_{q+1}=h_k. Thus

    e = C(m+k+1,k+2) - C(m+k,k+1),
    a_{q+1} = C(m+k+2,k+3) - C(m+k-1,k),
    X=(m-k-1)e-2a_{q+1}.

Set B=C(m+k,k+1)>0. Then

    e/B = (m-1)/(k+2),
    a_{q+1}/B = (m+k+1)(m+k+2)/((k+2)(k+3)) - (k+1)/(m+k).

Consequently

    X/e = (m+k+1)((k+1)m-k^2-9k-12)/((k+3)(m+k)).

Strict positivity is equivalent to m>k+8+4/(k+1). The integer threshold is m>=k+9+floor(4/(k+1)); adding d gives the asserted bound. QED.

The [Lean 4.36.0-rc2 certificate](sims/VertexBounds63.lean) kernel-checks both cleared-denominator polynomial identities, both positivity implications, and the even integer thresholds (six declarations, propext, Quot.sound, Classical.choice only). The topology, Dehn--Sommerville, h-transform and binomial ratios are analytic, not Lean-formalized. The result uses the elementary parity obstruction also relevant to A90's missing-family work, plus a new full symbolic incidence-excess calculation across dimensions. It does not claim that these inequalities are optimal.

## Link to issue #4272: constructive consequence if such a sphere exists

Delete a vertex x from an actual simplicial sphere L (or a homology sphere with homology-sphere links over K), obtaining CM homology ball M on N=n-1 vertices and facet size h=d. Since the sphere is neighborly and all links have missing faces only of size k+1, the smallest interior face of M has size t=k+1: the boundary is link_L(x), whose missing (k+1)-sets are faces of M. The no-singleton property is inherited by deletion, so the uniform cubic-label substitution of A90/A36 yields

    alpha(A)=3(N-h), v(A)=3N, reg(A)=3N-h-2(k+1).

A25 rank chains therefore realize limiting ratio (min(3N,6(N-h)-1)+2)/(3N-h-2(k+1)+1) over that field. For example, an odd-dimensional sphere at k=2, n=14 would give an all-field ratio 41/28, exceeding 29/22; the parity argument excludes n=13 for a genuine sphere and explains why the Wu example has mod-two homology. This is a conditional route, not a constructed sphere.

## Next obligations

Find a constructive example or prove an unrestricted obstruction; test the first admissible vertex counts using exact missing-family/facet incidence constraints and mod-two homology; distinguish homology spheres, genuine simplicial spheres, and non-spherical manifolds. Review the vertex inequalities independently. The unbounded-size part remains a separate unresolved obligation. No original solution count is requested.
