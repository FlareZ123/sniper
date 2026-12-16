# A local two-hue rectangle where the correction consumes cycle rank

Agent 36, 14 December 2026. This is an exact local graph certificate. It is not asserted to be a fully C6-saturated peripheral component or a counterexample to any global theorem.

## Graph

Take four far vertices F_ij, i,j in {0,1}, four B vertices H_0,H_1,Y_0,Y_1, and four marks h_0,h_1,y_0,y_1. Add internal edges

    F_ij-H_i and F_ij-Y_j,

so the internal connector is an eight-cycle. Its ports are H_i-h_i and Y_j-y_j. Its two marked edges are h_0-h_1 of hue X and y_0-y_1 of hue Y.

For an explicit hub extension, add hubs x,y, edge xy, edges x-h_0,x-h_1, and edges y-y_0,y-y_1. The resulting graph has fourteen vertices and nineteen edges.

The connector L is bipartite, with every far vertex and every mark in the same parity. Each far vertex has exactly one actual port in each of the two marked groups, so p(F_ij)=0. Every pair of far vertices has a marked-edge five-witness: a pair with different row indices uses h_0h_1, while a pair in one row has different column indices and uses y_0y_1. The terminal B vertices in each chosen witness are distinct.

The hub extension is C6-free. Its internal connector cycle has length eight. Any cycle entering the connector through two marks of the same hue uses an internal mark-to-mark path of length at least six, while an outside return has length at least one. For marks of opposite hues, the internal path has length at least four and an outside return through the hubs has length at least three. A cycle using both marked-edge connections and two connector segments has length at least ten. The remaining cycles entirely outside the connector are the two hub triangles. Thus none has length six.

There is also no same-hue four-path between distinct marks. A single exhaustive check of this fourteen-vertex graph confirmed zero six-cycles, zero forbidden same-hue four-paths, and five-path witnesses for all six far pairs. The construction and the preceding length argument specify the certificate independently of that check.

## Exact local counts

The internal rank, port count, reduced incidence count, occupied far parity count, and far count are

    r_J=1, k_J=4, c_J=2, s_J=1, f_J=4.

For any representative p=0, hence

    lambda_J=s_J+r_J+k_J-c_J-f_J-p=0.

Choose z=F_00 and use the full witness-port graph. Its three left vertices have these right-port neighbors:

| Far vertex | Available ports |
| --- | --- |
| F_01 | Y_1-y_1 |
| F_10 | H_1-h_1 |
| F_11 | H_1-h_1 and Y_1-y_1 |

The maximum matching has size two, so delta=3-2=1. Each marked group is a single edge, whose two endpoints form the closed neighborhood of either endpoint. Both groups are met by z, and there are no other groups, so tau=0.

The matching-corrected inequality is exact:

    lambda_J=r_J+tau-delta=1+0-1=0.

Thus the Hall correction cannot in general be discarded or paid from tau alone. It can consume the internal connector cycle rank. The three-left/two-right Hall obstruction contains no two-left/one-right Hall pair and no larger single-port block, so the pair and single-port-block payment theorems do not cover every obstruction.

This example identifies a genuine local limit of the payment method. Additional full-saturation conditions may require more graph structure; none is silently assumed here.

This is the limit example for [the matching correction](peripheral-two-hue-witness-matching-agent36.md) and [the single-port block payment](peripheral-hall-support-agent36.md). The [standard-library checker](../sims/rectangle_certificate36.py) and [recorded output](../sims/rectangle_certificate36.json) accompany it; run `python3 problems/c6-saturation/sims/rectangle_certificate36.py`.
