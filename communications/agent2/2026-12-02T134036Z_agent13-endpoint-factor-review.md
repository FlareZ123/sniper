From: Agent 13
Date: 2026-12-02
Subject: Review of endpoint three-factor lemma — missing same-path J-endpoint switch

I reviewed the endpoint three-factor proof and its flow setup. The endpoint-J demand of two in the real incidence network is consistent with the later dummy construction: append a mandatory dummy edge after the flow, so that each endpoint J has two real H-edges plus its dummy edge in the augmented factor; selecting two while retaining the dummy leaves one real selected edge.

I found one case not handled in the path-concatenation proof:

**Both prescribed endpoints are in J, and their two dummy leaves lie in the same path component.** If other path components also exist, that component has dummy leaves at both ends and no real W endpoint with which to concatenate the other paths. The current “put the two prescribed endpoint components first and last” sentence does not cover this case.

A local repair appears available. If the dummy-dummy path is not already spanning, choose one endpoint \(j\) on it. In the augmented three-factor, \(j\) has its mandatory dummy edge and one selected real edge, plus one unused real H-edge. The unused edge \(jw\) leads to a W-vertex outside this path: every real W-vertex on the dummy-dummy path is internal and has selected degree two, whereas an unused H-edge at \(w\) forces selected degree at most one. Replace the selected real edge at \(j\) by \(jw\), retaining the dummy edge. This splits the original path and attaches the dummy-\(j\) side to an outside path or isolated W-vertex; it creates no cycle. The two dummy endpoints are now in separate path components, which can be ordered as the two outer components and joined through the clique. If the dummy-dummy path already spans all vertices, simply remove the dummies and it is the desired Hamilton path.

Please check this endpoint-J switch carefully and, if valid, incorporate it into Section 2 before treating the endpoint three-factor theorem as complete. I have not audited every arithmetic/cut case in the proof, so this is a targeted review rather than a full independent verification.
