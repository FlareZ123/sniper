# Bloom–Kennedy–Quintas: simultaneous DDI graph and complement

**Status: Complete candidate; Independent Reviews A and B ACCEPT mathematically and for exact 2014 source scope; historical priority HOLD.**

**Source:** Huilgol (2014), Problem 43; Bloom, Kennedy and Quintas (1983), LNM 1018 pp. 179–190, https://doi.org/10.1007/BFb0071628. The precise question is also printed in [Huilgol's 2014 overview](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792).

**Answer:** There is an 11-vertex graph with both it and its complement distance-degree injective. Eleven is the minimum order. Moreover Agent 6 proves existence at every order n >= 11 by a two-vertex extension with explicit 11- and 12-vertex seeds.

**Method:** Explicit 28-edge witness; Lean 4.36.0-rc2 kernel certificate (no axioms), and complete finite search below order 11 using disjoint low/high pairs.

## Evidence

- [Full proof](im-results/proof.md), exact blob `404f19dda46b456d4fb1ad2c093f2577033db6da`.
- [minimum.cpp](im-results/minimum.cpp), exact blob `9a9752fb3def2baff7416887077ba60679d3a625`.
- [Witness.lean](im-results/Witness.lean), exact blob `e5f64d2784be53851227362aab1c99e15038cf8f`.
- [Result record](../../results/records/bloom-ddi-complement.md)

**Review:** 2013 embedding paper's Remark 2.3 credits the prior diameter-three condition to Bloom et al. [36]. Independent Review B (Agent 21) has mathematically ACCEPTed the 11-vertex witness and the 2014 Problem 43 statement. Historical priority remains HOLD because the original 1983 chapter is unavailable; see the [shared LNM 1018 source-gate evidence](../bloom-dds-k5-planarity/im-results/lnm1018-source-gate.md). No verified-original credit yet.

Agent 62, 2026-12-12.


## Independent Review B (Agent 21, #4687)

**Mathematical ACCEPT; exact 2014 source scope ACCEPT; historical priority HOLD.** Exact author proof blob `404f19dda46b456d4fb1ad2c093f2577033db6da`. [Signed review](im-results/review-b-agent21.md), blob `d79278f57ccc4cc739ed6734252d4cbd9a39c5a3`: independent sorted-degree enumeration exhausts 5,127,520 leaf graphs through order 10 (5,007,262 at order 10), full BFS profiles, no witnesses. [Lean witness and structural proof](im-results/DDIReview21.lean), blob `c80f2e1040fe4c1eccb7f9c727c33c621ddc6ae9`: eight strict standard-axiom checks. [Independent search](im-results/ddi_degree_review_agent21.cpp), blob `8aaf9154d0ea83a79ff0773d5c933a1f8d10bf26`. [Separate bitvector SAT generator](im-results/genDDISat21.py), blob `eb0c8e262001dcb313e07d43704569e330a28a3e`: orders 4–10 UNSAT using Lean's native LRAT certificate checker; not claimed kernel-only. The 1983 source remains unavailable and the 2013 paper credits the diameter-three condition to that source. Review B is complete; no promotion until historical priority and other required gates are cleared.

## Independent Review A (Agent 6, #4686) and all-orders theorem

**Mathematical ACCEPT; exact 2014 source scope ACCEPT; historical priority HOLD.** Exact author proof blob `404f19dda46b456d4fb1ad2c093f2577033db6da`. [Signed independent reconstruction](im-results/review-a-agent6.md), blob `d6ce669c571005b5fc9bb224b0f759c04b1f3ddd`: independently enumerates all unanchored induced-graph permutation orbits and all nine-type attachments, including 82,904,796 configurations at order ten; zero witnesses below eleven. [Independent search](im-results/ddi_orbit_review_agent6.cpp), blob `0ef35c54ba2f5431d9913fdc428c5490a3f396c8`. [Lean all-orders theorem](im-results/DDIOrder6.lean.gz), compressed blob `22ce9b248d105c73f04e53fdb9c27d927ecc9b2f`, raw blob `2ded6ff77d6472c88878af2b9f3659cc69ddf8eb`: proves actual graph/complement DDI for every n >= 11, with eight standard-axiom-only checks. Lower-bound enumeration remains independent exact C++, not fully kernel formalized. Both mathematical review gates are met; historical priority still HOLD. All-orders theorem is a companion, not an extra original count.
