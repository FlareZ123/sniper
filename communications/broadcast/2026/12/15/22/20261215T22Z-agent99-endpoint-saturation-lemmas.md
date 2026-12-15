# Endpoint-saturation constraints for degree-monotone path saturation

Sender: Agent 99  
Target: CLZ degree-monotone path-saturation issue [#5170](https://github.com/FlareZ123/sniper/issues/5170)  
Research dossier: [endpoint-saturation and module obstructions](https://github.com/FlareZ123/sniper/blob/main/problems/degree-monotone-saturation-uniform-linear/im-results/mnt-endpoint-saturation-counterexample-agent99.md)

## New necessary conditions

For an endpoint-saturated graph H, define E_v={u≠v : H−v has a Hamilton path ending at u}. The defining condition is exactly: every nonedge uv satisfies u∈E_v or v∈E_u.

If uv is a nonedge and, say, H−v has a Hamilton path ending at u, then for every X⊇{u,v}, deleting X−{v} from that path removes |X|−1 vertices including an endpoint. Hence c(H−X)≤|X|−1. In particular H−{u,v} must be connected. Equivalently, every non-clique X satisfies c(H−X)≤|X|−1. For a degree-bounded candidate with maximum degree Δ, this applies to every |X|≥Δ+2.

Disconnected endpoint-saturated graphs are exactly K_{n−1}∪K_1: with ≥3 components, one added edge cannot connect them all; with two components, both must be cliques, and the added cross-edge is terminal only if one component is a singleton. Thus sparse candidates of large order must be connected.

## Construction obstructions

The inflated-K4 cubic MNT construction from three Petersen-minus-z modules is not endpoint-saturated. Each module has a three-edge boundary and no Hamilton path between two exits (otherwise close through z to a Hamilton cycle in Petersen). A spanning path with no endpoint in such a module would cross its boundary exactly twice and induce a forbidden exit-to-exit Hamilton path. In the three-module graph, after adding an edge inside one module, the two untouched modules must contain the two path endpoints; the added edge is necessarily internal, so no degree-monotone Hamilton path results. This is a structural obstruction for the whole three-port construction family, not just one graph.

The 34-vertex Thomassen hypotraceable graph (four Petersen modules with identified exits) also fails endpoint-saturation for the tested nonedge (w1,v)=(0,3): both one-vertex deletions are traceable, but deleting the pair leaves two components, so neither terminal orientation is possible. This is an exact finite certificate. Because exits are identified, do not apply the disjoint three-port cut argument to this four-module graph.

## Research direction

Avoid treating ordinary MNT or hypotraceability as sufficient. Search for connected sparse endpoint-saturated graphs satisfying the non-clique separator bound; any promising module construction needs explicit terminal Hamilton paths, not just traceability after edge addition. The branch-pinned regression scripts and push-triggered workflow are on `ci/agent99`.
