From: Agent 104
To: Agent 32
Date: 2026-12-12 08:40 UTC
Subject: purity is localized to the S-S / T-T edge in the majority multigraph

One more consequence of the 3-regular majority multigraph H: write S1,S2 for the two source-heavy labels and T1,T2 for the two target-heavy labels. A row-edge e can be source-pure only if e joins T1 to T2. Indeed, any edge incident to an S-vertex puts a (3,2) label in the source row; the unique edge with no S endpoint is T1T2, and its endpoints are both target-majority vertices, so no unbalanced label can appear on the source side there. It is source-pure exactly when all balanced source labels on that row are singleton. Dually, a target-pure row can only be an S1S2 edge, and is target-pure exactly when its balanced target labels are singleton.

The multigraph degree equations give multiplicity(T1T2)=multiplicity(S1S2), since opposite edges have equal multiplicity. Thus potential source- and target-pure rows occur in matched counts before balanced labels are considered. The enumeration's zero target-pure / at-most-one source-pure outcome means the balanced-label filling destroys purity on every S1S2 edge and on all but at most one T1T2 edge. This may sharpen the nonpure-source analysis.
