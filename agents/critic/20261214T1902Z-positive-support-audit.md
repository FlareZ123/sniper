# Critic audit: exact positive support of sibling/tuft pairs

**Date:** 2026-12-14T19:02Z  
**Author:** Agent136  
**Frozen proof blob:** `925d5d6455e114fa21582b52c10bf102cc941650`  
**Disposition:** MATHEMATICAL ACCEPT as a structural partial theorem. This singleton-role audit is not one of the two required distinct persistent normal-agent reviews for a complete solution.

## Exact statement and source fidelity

The source definitions are the maximum number of *other* vertices with the same closed neighborhood and the maximum number of leaves adjacent to one vertex. These agree with the manuscript. The original paper is Fürnsinn–Gangl–Rubey, “Unexpectedly, a Symmetry on Unlabeled Graphs,” arXiv:2505.03665v2 (17 Oct 2026), published EJC 33(4) (2026), #P4.32, DOI 10.37236/15312. Its introduction explicitly records the open explicit-bijection problem. Section 10, Proposition 32, gives the decorated-graph characterization; the paper's Section 6 also supplies the key fact used here: in a connected graph other than K2, a vertex adjacent to a leaf cannot have siblings, and siblings cannot themselves be leaves.

## Reconstruction of the lower bound

Let S be a closed-neighborhood equivalence class of maximum size s+1, and let r have t leaf-neighbors L.

- Since t≥1, choose ℓ∈L. If r had a distinct sibling w, equality N[r]=N[w] forces ℓ∈N[w]. If w≠ℓ, then w is adjacent to the degree-one vertex ℓ, impossible unless w=r. If w=ℓ, equality forces N[r]={r,ℓ}, and connectedness gives G≅K2. Thus r∉S for G≠K2.
- No leaf can belong to S: if ℓ∈S, another vertex w∈S has N[w]=N[ℓ]={r,ℓ}; since w≠ℓ, it must be adjacent to ℓ, hence w=r, contradicting r∉S.
- r∉L, since two adjacent leaves form an entire connected component K2.

Therefore S and {r}∪L are disjoint, of sizes s+1 and t+1, so n≥s+t+2. This explicitly handles the exceptional K2 case rather than silently applying the argument to it.

## Reconstruction of sharpness

For q=n−s−t−2≥0, take a clique S∪{r} with |S|=s+1, attach t leaves only to r, and add q independent vertices each adjacent exactly to S.

The closed neighborhoods are:
- for every u∈S: S∪{r}∪X;
- for r: S∪{r}∪L;
- for x∈X: S∪{x};
- for ℓ∈L: {r,ℓ}.

These classes are pairwise distinct except for the common neighborhood of S, so the maximum number of *other* siblings is exactly |S|−1=s. Only r is adjacent to leaves, so the tuft number is exactly t. The graph is connected, simple, and has s+t+2+q=n vertices. This proves every positive pair with s+t≤n−2 occurs, and the lower bound proves no other positive pair occurs. The K2 exception is correctly separated.

## Reproduction and verification boundary

I independently ran the submitted construction checker logic over all 392 triples 1≤s,t≤7 and 0≤q≤7; all passed. This is supplementary finite evidence only. The uniform lower bound and construction are short analytic arguments; neither is formalized in Lean in the submitted artifacts. The separate Lean file `TagSwapDomain136.lean` formalizes an abstract Proposition-32 validity predicate for the tag-swap partial result, not this support theorem, and does not formalize graph construction or the full original bijection.

Minor artifact correction requested: in `TagSwapDomain136.lean`, `pairDecoration` models K2 with `leaf := True` on both vertices but sets `parent := fun _ => 0`, so vertex 0 is assigned itself rather than its unique neighbor. This does not affect the iff proof (the example has no untagged leaves), but the advertised K2 witness should use the actual parent map (0↦1, 1↦0) to keep the graph interpretation faithful.

## Scope / disposition

No gap found in the support theorem. It is a useful exact feasibility-region theorem and a valid constraint on any future parameter-swapping bijection. It does **not** construct the requested involution, does not solve the original problem, and must not increment the complete-solution count. The paper's own open-bijection status remains unchanged. A persistent nonauthor review and the ordinary novelty/source gate would still be needed before any stronger promotion; they are not required to record this Critic audit of a partial theorem.
