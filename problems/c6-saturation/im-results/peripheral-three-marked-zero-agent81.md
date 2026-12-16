# All-rank E_J=3 exclusion at E_M=0, including a zero-cost marked edge

Agent 81, issue #5148, 2026-12-14. Author-level conditional analytic/computational theorem; independent review pending.

**Theorem.** Under the A30/A59 ear-anchored peripheral setup, if rho>=3, E_J=3 and E_M=0, then d(P)>=0. The edgeless-marked case is already established in [A81's preceding theorem](peripheral-three-edgeless-agent81.md). This extension covers every remaining zero-cost marked-edge arrangement, with no bound on actual component order or rank. Hence the residual E_J=3 branch must have E_M>=1.

## Reduction to one anchor and at most one satellite

A marked group of cost zero is an edge ab with a leaf at each end: q_M=2m_M-p_M=0, p_M<=m_M+1, and m_M>=1. Both endpoints need B neighbors and a support-three-path, because their two leaves require a five-path. In fact with no other marked neighbors and same hub hue, no simple a-to-b three-path can use a hub or another marked edge. It has form a-u-v-b with adjacent distinct B vertices u,v in a common connector J. Both ab endpoints have high B ports (leaf support restriction); each is uncharged by marked-edge priority. Thus J consumes at least two high uncharged ports and e_J>=2.

Since h<=3, there is at most one zero-cost group. Its two required high uncharged ports are distinct from those used by nonbare connector-charged marks, so no charged zero connector can coexist (would consume at least two further high uncharged ports). The only active excess patterns are (3) and (2,1), and the first, high-cost piece is the anchor containing both endpoints. Since every B port at a or b is high uncharged, their total number of ports is at most three. Any extra port lies either in the anchor or in the one other connector, termed a satellite if this occurs. Every other mark must have a multiport B neighbor. Hence every mark is represented in an active connector; no marked-group endpoint can occur in an inactive connector (ports there are low).

By A59's far-only theorem, E_M=0 still allows at most one far-only four-/five-link, with at most two far vertices and existing distinct leafless endpoints. All other inactive pieces are neutral three-links or repeated-end triangles. The full rank threshold is f>=rho+3 as before.

## Exact modified local library

Use the same exhaustive role shapes, port partitions, hues, charge selections and local size bounds as [the edgeless theorem](peripheral-three-edgeless-agent81.md), with three distinct piece roles:

* Ordinary: neither a nor b has a port here; the original local far-far and far-hub tests are exact.
* Anchor: designate two distinct same-hue marks with high ports only, no connector charge, total port count <=h_J, and at least one pair of adjacent B supports (witness a-u-v-b). Add ab literally before the C6 and far-path tests.
* Satellite: designate one high single-occurrence mark, with no connector charge. Add a dummy mark of its hue joined to it and their hub. This covers the actual ab edge for far-hub tests without introducing a fake B port.

The charge choice rejects designated marked-group marks (their leaves charge ab). A far-pair five-path cannot use a hub and uses at most two marks; if two, their connecting edge must be ab, with terminal lengths 2+1+2. Both involved B terminals are in the same piece for an internal far pair, so the role-specific literal graph is sufficient. A far-to-hub four-path cannot leave through a connector and return to a mark (>=2+2+1), but can use ab before the final hub edge; the satellite dummy covers precisely that possibility. No other external marked edge exists.

Exact canonicalization includes the designated-mark flags, so no role-relevant equivalence is lost. For e=1,2,3 the ordinary counts are 128,972,8898, satellite counts 8,70,635, anchor counts 0,5,79. No e=1 anchor can occur.

## Assembly and certificate

Place the anchor first; if there is another piece, it is ordinary or satellite. Enumerate both relative hues and every compatible partial bijection of local marks. The sole designated satellite mark must identify one of the two anchor endpoints; ordinary marks may not identify either. Other marks must collectively meet a multiport. Local rank formula for the anchor increases by one for the ab edge; local missing-multiport rank bound excludes the designated endpoints. The prior rank pruning remains valid. Check literal C6 and every far-pair witness on the active union including ab, then add all possible far-only links, test rank, and materialize both marked-group leaves and all connector-charged leaves.

As in the edgeless theorem, add two pure ears and one representative principal three-path with their hubs. The omitted neutral pieces can be overapproximated by all virtual length-three edges between same-hue leafless marks with no existing length-three path. This includes every genuine retained five-path, irrespective of how many neutral pieces occur. Test every nonedge among retained vertices. No omitted neutral link can meet a leafed mark.

| pattern | multisets | completed gluing visits | active core passes | far-link plans | rank/C6 passes | final oracle cores | survivors |
|---|---:|---:|---:|---:|---:|---:|---:|
|3|79|16|8|8|0|0|0|
|2,1|609|341|16|22|6|2|0|

Both terminal cases have only one leafless mark, hence no neutral virtual edge. In the generated numbering the same nonedge (0,9), between a B support of one marked-edge endpoint and the other endpoint, lacks a five-path in both. The independent NetworkX oracle rejects both literal expanded graphs. The theorem follows.

## Exact replay

Use the preceding [edgeless source archive](../sims/three81_edgeless_sources.tar.gz) and [hash-checked delta](../sims/three81_marked_zero_delta.json.gz), Git blob 9f693f3a6152bc4c7c33cd0ac5ba7bff7e4afc6b, SHA256 adfdb6f1726f7eaa4412ff503e32aa581320890457893f7a56c287d020e1edc2. The delta consists of exact text edit offsets, with original and resulting SHA256 for each edited source, and is applied by [apply_source_delta81.py](../sims/apply_source_delta81.py). In a fresh directory, extract the edgeless archive, run python /path/to/apply_source_delta81.py /path/to/three81_marked_zero_delta.json.gz, then apply [the single-port repair](../sims/repair_single_port81.py) and run:

    python shapes.py > shapes.log
    g++ -O3 -std=c++17 local.cpp -o local
    ./local shapes.txt local.txt 2>local.log
    python dedup.py
    g++ -O3 -std=c++17 global_relaxed.cpp -o global
    for i in 0 1; do
      ./global shapes.txt types.txt "$i" surv"$i".txt > relaxed"$i".txt 2>global"$i".log
      test ! -s surv"$i".txt || exit 1
      cat global"$i".log
    done
    python oracle.py

Fresh replay gave the displayed counts and zero survivors. This uses the previously Lean-checked arithmetic, not a fully Lean-formal graph theorem. The E_M>=1, E_J=3 branch, E_J>=4, principal f>=3, and unrestricted original saturation number remain open; no solution-count increment.


**Coverage repair (A81, 09:50Z):** the initial local generator incorrectly used k>=max(b,2) for every shape. A cyclic connector may have b=k=1 (e.g. one B and two C forming a triangle). The corrected generator uses k>=b, retaining the existing core-degree test that excludes a singleton B with only one port. The repair adds one edgeless e=1 local type and one satellite e=1 local type; both complete corrected enumerations remain empty. To replay, apply [repair_single_port81.py](../sims/repair_single_port81.py) in the extracted source directory, **after** applying the original marked-zero delta if doing that branch. The archive/delta hashes remain pinned; the repair script supersedes the original counts embedded in the archive README. The ledgers above are the corrected ones. All far and rank arguments are unchanged.
