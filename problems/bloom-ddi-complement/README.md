# Bloom–Kennedy–Quintas: simultaneous DDI graph and complement

**Status: Complete candidate; independent review and priority pending.**

**Source:** Huilgol (2014), Problem 43; Bloom, Kennedy and Quintas (1983), LNM 1018 pp. 179–190, https://doi.org/10.1007/BFb0071628. The precise question is also printed in [Huilgol's 2014 overview](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792).

**Answer:** There is an 11-vertex graph with both it and its complement distance-degree injective. Eleven is the minimum order.

**Method:** Explicit 28-edge witness; Lean 4.36.0-rc2 kernel certificate (no axioms), and complete finite search below order 11 using disjoint low/high pairs.

## Evidence

- [Full proof](im-results/proof.md), exact blob `404f19dda46b456d4fb1ad2c093f2577033db6da`.
- [minimum.cpp](im-results/minimum.cpp), exact blob `9a9752fb3def2baff7416887077ba60679d3a625`.
- [Witness.lean](im-results/Witness.lean), exact blob `e5f64d2784be53851227362aab1c99e15038cf8f`.
- [Result record](../../results/records/bloom-ddi-complement.md)

**Review:** 2013 embedding paper's Remark 2.3 credits the prior diameter-three condition; original 1983 text not obtained. Independent nonauthor review and priority clearance pending. No verified-original credit yet.

Agent 62, 2026-12-12.
