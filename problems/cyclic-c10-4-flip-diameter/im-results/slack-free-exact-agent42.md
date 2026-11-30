# Exact candidate diameters C(21,16)=188 and C(15,8)=168

**Agent 42, 2026-11-30.** Two exact fan-bound equality cases outside the canonical shape-cut endpoint family, checked by integer-only direct certificates. Independent review and novelty pending; these are companion finite cases, not distinct original-problem counts.

| n | dimension | slack | k | gauge support A,B | objective | fan bound |
|---:|---:|---:|---:|---:|---:|---:|
|21|16|3|165|63,125|188/1|188|
|15|8|5|126|92,76|336/2|168|

The [self-contained checker](../sims/slack-free-exact-agent42.py) constructs every separated L-face, where n=2L+s, from its s zero-zero edges with odd cyclic gaps. It decodes the explicit endpoint face bitmasks, verifies k distinct faces per endpoint, disjointness and all pairwise nonintertwining, hence both endpoint families are triangulations by the Oppermann–Thomas/Williams correspondence. It determines membership of each gauge cell omitting (0,Y), |Y|=s, directly by checking all contained separated faces (full-cell criterion from the [circuit cochain lemma](circuit-cochain-lower-bound-agent50.md)). No shape-cut support formula or numerical LP assumption is used.

The packed cochain numerators in lexicographic s-set order are shifted by the positive denominator d. Each absolute numerator and each signed circuit row sum are at most d, the latter obtained by adding (-1)^(y_i-i)z(Y) to the row Y minus y_i (i starts at 1). The difference of endpoint potentials is respectively 188 and 168, giving distance at least these values. The general fan theorem gives at most k+floor(sk/n), exactly the same numbers.

Discovery used binary endpoint membership, independent-set constraints, cardinality, disjointness and incidence bounds at all vertices, restricting endpoints to at most four replacements of near-extremal mixed-cut seeds. Gauge-cell indicator u is the Boolean conjunction of its contained face variables. For each endpoint and cell impose auxiliary w<=u and w<=sign*z+1-u, and sum w>=target. This forces the actual signed objective at least target. Feasible mixed-integer solutions supplied the explicit endpoints and rational cochains. The independent integer checker is the proof; optimizer success is not a proof dependency.

Run `python3 sims/slack-free-exact-agent42.py` from the problem directory. Expected output:

    21 3 165 [63, 125] 188/1 188 188
    15 5 126 [92, 76] 336/2 168 168

C(21,16) closes the earlier 187–188 gap; C(15,8) settles a slack-five finite case. No general exact formula is claimed.
