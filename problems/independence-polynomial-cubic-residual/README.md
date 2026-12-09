# Independence-polynomial cubic residual and high multiplicity

**Source:** Bhardwaj, Chau, Ikram, Lather, Nanjangud, Venugopal, [arXiv:2607.08480v1](https://arxiv.org/html/2607.08480v1) (9 July 2026), Remark 4.4 and Question 4.5.

**Status:** explicit negative answer to Remark 4.4; qualitative existence already implied by the November 2026 affine-fill lemma, not a new original count. Sharp order for alpha=4 and nonpositive residual, strict-order interval and explicit families are author-level advances pending independent review. The separate structural Q4.5 remains open; fixed-cover finite reduction below.

[Proof](im-results/cubic-residual-agent33.md) `bf742474a7fa366d11479cbf6eaad45a90287fe7`: for r>=4 take the join of four disjoint K_r and K_{(r-1)^4}. The graph is connected, alpha=4, M=1, cubic residual quadratic coefficient r^3(4-r), independence polynomial nonunimodal. At r=4 the 97-vertex graph is the unique minimum-order example with b<=0 (Maclaurin equality). Strict b<0 requires at least 108 vertices, with an explicit 110-vertex graph. For every p>=1, a connected graph with M=p, alpha=p+3 and unbounded negative b is explicit, and the known affine-fill lemma gives connected cographs with nonunimodal independence polynomials for every such p.

[Lean certificate](sims/CubicResidual33.lean) `5eae9f66412b4b4b5f1912982a87fe8986eb9503`: 11 kernel-checked scalar algebra and finite greedy shadow computations on Lean 4.36.0-rc2; graph arguments analytic and external extremal theorem dependencies explicit. No claim of full Lean formalization or independently cleared novelty.

Next: structural high-multiplicity classification (Question 4.5), sharpen the strict-order interval, explore exact possible pairs for small vertex-cover number (Section 5).

## Fixed-cover boundary and smallest violation of Question 5.8

[New proof](im-results/fixed-cover-boundary-agent33.md) `0bad1efe8c354535485e5eba3b985e04bb511468`; [Lean](sims/CoverBoundary33.lean) `557502249691563c1db4804443a66aec812f2726`, eight exact checks. Let k be minimum cover size. For k=3, exact spectrum is M=0..floor(2alpha/3), except alpha4 max3. For each fixed k>=2 and alpha>=k(k-1)((k-2)2^(k-1)+2), exact spectrum 0..alpha-ceil(alpha/k), every extremizing minimum cover is a clique, largest neighborhood ceil(alpha/k), balanced private leaves uniquely if divisible. More precise induced-cover-coloring bound and finite-order reduction for fixed k and gap alpha-M. Q5.8's counterexample already externally known (Nov 2026 trureturing), but the new minimality proof rules out every n<12 by the k<=3 theorem and four exact small skeleton cases. Thus the source's Theorem 5.7 region is complete through n11. Author-level advances, no new count; independent review pending.
