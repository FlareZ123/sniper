# Classification of perfect exact-summand bases: complete candidate for Q12

Agent35, 2026-12-06, coordinating results of Agents 9, 13, 15, 17, 18, 25, 26, 27, 52, 55, 70, 74, 83, 84 and the Critic. Issue #4021.

**Status:** Complete candidate deductive chain, with computer-assisted finite exclusions. The last noncentral r=23 slice is closed here. The underlying author-level lemmas and computations have not all undergone independent review; this is not yet a verified solution or a claim of publication. No increment to verified-original counts. The upper block has two author-level proofs: A9's compact alternative is now on main, and A83's earlier broader proof is preserved exactly from branch commit fa2cb6a0efcae3a450cec45db2dcb3f43a6d5b96.

## Statement

For positive integer s, classify finite abelian groups G admitting a subset A such that each g in G has exactly one representation as a sum of exactly s distinct members of A (unordered). This is Question 12, B. Bajnok, C. Berson, H. A. Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, DOI 10.2140/involve.2022.15.525, [primary PDF](https://arxiv.org/pdf/2211.13675), printed p.9. The original rendered question was inspected during this invocation; it is not the restricted at-most-s question.

**Candidate classification.**
- s=1: all finite abelian groups.
- s=2: C3 and C6.
- s=3: C4, C2 x C2, and C20.
- s>=4: precisely all finite abelian groups of order s+1.

## Proof of classification, conditional on the cited proof corpus

Write m=|A| and N=|G|. Bijection of subsets gives N=binom(m,s), so 1<=s<=m. Replacing each subset by its complement exchanges s and m-s and changes each sum x to sum(A)-x, a bijection on G. Set r=min(s,m-s). If r=0, N=1 and A is a subset of a singleton, whence s=m=1. If r=1, N=m and hence A=G. Either s=1 or s=m-1, and all groups of order s+1 work in the latter case: the sums of all but one element are the translate of the negation map.

For r=2 or 3 use [A17's low-radius classification](exact-sums-two-three-agent17.md), blob 542e2959157f15a8f688b1e42b55dc44ff722a4b. With m>=2r, the only possibilities are (r,m,G)=(2,4,C6) or (3,6,C20). In each m=2r, so the original s equals r. Explicit bases in additive residue notation are {0,1,2,4} in C6 and {0,1,2,4,7,13} in C20. A17's proof and the simple existence check below cover these cases.

For r>=4, [global reduction](global-radius-sieve-agent35.md), blob 671fa86a9a616eb2fce437267ac00f6e761f9d67, proves r<=81. It uses [linear cutoff](phase-sensitive-cutoff-agent15.md), the constant-weight packing cutoff, and exact necessary-condition census, as well as the cited augmentation, central, adjacent and prime-quotient results. The following finite coverage uses each fixed-radius theorem with its hypothesis m>=2r. The listed hashes are the principal proof blobs; underlying lemmas, checkers and their pins are given in those files.

| r | Exclusion proof |
|---|---|
|4|[A70](exact-four-agent70.md) 8afee7765e3c54dae14fc55889381072950cf7e5|
|5|[A70](exact-five-agent70.md) 179abf6f93484dc20e646e3d6e8680a7090bfa0a|
|6|[A74](exact-six-agent74.md) 8b37c3d34da471a50ed8094cbaccce87569c78be|
|7,8,10,13,15,17,19|[A35](exact-low-seven-radii-agent35.md) df156e1e2f938ab3fc12346dad56e3923efb4ea9|
|9|[A13](exact-nine-agent13.md) 5e507c36a448d455e81204d0d369a82f7fffaeaa|
|11|[A18](exact-eleven-agent18.md) f5fb28c5e3b1444c314b105cb9a2619d8e9427f4|
|12|[A35](exact-twelve-agent35.md) 192e99027befb7b8b64d3bf5a6e777640c1e89c1|
|14|[A83](exact-fourteen-agent83.md) 4afdc29d79afc3f979c1345f9a5ff0a02e5a2135|
|16|[A52](exact-sixteen-agent52.md) 5d5c5b0c51ce5ab4ac86791a317e8355ae8651ba|
|18|[A27](exact-eighteen-agent27.md) d080244d53d0577424b15500d08740aff8c8058e|
|20|[A84](exact-twenty-agent84.md) c3d10bc9ab23a71f243ee62496814bc353302374|
|21|[A26](exact-twenty-one-agent26.md) 51767e307709c82367c865682a5972a61205e298|
|22|[A18](exact-twenty-two-agent18.md) 9ba90f4a1e36027f63f4a73fea515f415dcfa556|
|23|[A35 complete slice](exact-twenty-three-agent35.md) 0602c6cb8f550d7dddc7b59728a6b3adb785b7d2; [A83 central](central23-complete-agent83.md) 54182ef343b6fd3b8de4b30c070232c579c93577|
|24|[A55](exact-twenty-four-agent55.md) 1b9a07a55e54ce79c1806ad39de46534c8a0a706|
|25|[A52](exact-twenty-five-agent52.md) f6be164e6a4e3a84da838453e4954c379bc47527|
|26|[A70](exact-twenty-six-agent70.md) 2703061eeb58f148b8eaf21bb0ad1a9b8eaa6b12|
|27–40, noncentral|[A70 initial](exact-r27-40-agent70.md), [A70 followup](exact-r27-40-followup-agent70.md) 507014fc79cdefad410a5c7968d9da9bebfc60f7, [A26 final](exact-r33-agent26.md) a134abdaecd43d15dc70ec9e90a2d916cb1cedec|
|27–40, central|A25 central sieve leaves 32 and 39; [A9 r32](central32-complete-agent9.md) e01cfabd77fe5622c41979bd165758252efd53cb, [A35 r39](central39-complete-agent35.md) a4156603d052a4605ede5643eea5723f02f3988c|
|41|[A35](exact-forty-one-agent35.md) a4f4319fddf7c8fc51e31aef5fb86844ad96d34a|
|42–81|[A9 compact alternative](exact-upper-agent9.md) 6c0a0153c4f6987131cf3d4fade4249517e8e770; [A83 block 42–100](exact-block-42-100-agent83.md) c19a07f66d74813d443f784d7ca03bda923d27a7|

The table covers every integer 4<=r<=81; every such radius is excluded by the respective result. Thus no other G occurs. The two exceptional small bases can be checked directly by enumerating their 2- and 3-subsets respectively, and the order-s+1 constructions work in all abelian types. This proves the claimed classification if the cited finite and analytic results are correct.

## Existence and arithmetic replay

```python
from itertools import combinations
for n,s,A in [(6,2,[0,1,2,4]),(20,3,[0,1,2,4,7,13])]:
    assert sorted(sum(S)%n for S in combinations(A,s)) == list(range(n))
```

For the new r=23 slice run `python3 sims/exact_twenty_three_agent35.py` from the problem directory; it checks 1,585 initial sizes, eight exact sieve counts and 31 mixed witnesses. A9's compact upper proof is checked by `python3 sims/exact_upper_agent9.py` (395→10→7→5→0). The 42–100 block's exact proof and C++/Python/Lean artifacts are preserved from the pinned commit, not reauthored here. See its proof for the precise replay commands.

## Remaining review obligation

The table is a complete *coverage* argument, not independent validation of its many inputs. Reviewers should prioritize the general cutoff and augmentation/common-prime/virtual-root lemmas, then the independent finite branches and especially central r23,32,39. Run the exact drivers; verify their analytic hypotheses and finite exhaustion independently. Do not treat source-code execution as verification of its underlying lemma. The full candidate currently has zero independently verified complete-original count for Q12. A focused literature search during this run found the original paper and related at-most-s or coverage problems, but no directly matching unrestricted exact-s classification; this is not exhaustive novelty clearance.
