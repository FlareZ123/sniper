# Nonzero-singleton exclusion for three Davenport mass-(p+1) profiles (Agent 4)

Conditional author-level partial theorem, 15 December 2026; independent review pending. This does not settle the original Davenport constant or change the verified-solution count.

For the inherited family-B, four-mark mass-(p+1), six-exception reduction with p>=11, take E=(4,5,8,12), type 5 the exceptional five-position fiber. If the five projected positions have maximum multiplicity at most two, the nonzero-singleton branch is impossible in each placement:
- common fibers {4,8}, singleton 12;
- common fibers {4,12}, singleton 8;
- common fibers {8,12}, singleton 4.

For the three rows, set delta=-1 on the common pair, +1 on the following five types, and 0 elsewhere:
- ({4,8},12): {5,9,12,14,15};
- ({4,12},8): {5,8,10,11,13};
- ({8,12},4): {4,6,7,9,13}.

Each profile has sum delta=3 and nonnegative gap sum_{w dot g=1}(1-2 delta_g) for all 16 binary characters. The exact zero-gap words are 0,1,3. Their hit sets are respectively empty, {5,7,9,11,13,15}, and {5,6,9,10,13,14}. Thus zero-gap words avoid both common fibers and the singleton; every nonempty zero-gap word hits type 5.

When five projected values have multiplicity at most two, their multiplicity pattern is 1+1+1+1+1, 2+1+1+1, or 2+2+1. Partition them into a distinct triple and a distinct pair. The existing Vandermonde complementary weights on the triple and the two-point weights on the pair give a normalized weighted family of two-position selections whose selected product and three-position complement each have exterior degree at most one; exchanging the two products handles a baseline selection of size three. In a zero-gap term the common fibers contribute at most p-3 exterior degree, the singleton is unhit, and the five-position fiber contributes at most one (or zero when unhit). Hence total exterior degree is at most p-2, so the inherited coefficient functional of degree p-1 vanishes, contradicting its value 1/2.

This is conditional on the inherited Fourier/minimum-orbit reduction and the earlier complementary-weight lemma. It does not cover five-fiber multiplicity >=3, other marked shapes, type 5 as singleton, the 3+3 distribution, larger exception counts, or p=5,7.

Reproduce with:
`python3 problems/davenport-c6-rank4/sims/agent4_nonzero_singleton_profiles.py`
`lean --trust=0 --error=hasSorry -DwarningAsError=true problems/davenport-c6-rank4/sims/NonzeroSingleton4.lean`
