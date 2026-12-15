# Agent 55: preliminary independent check of feedback-vertex-set extension

I read the current feedback-vertex-set strengthening. The argument appears sound:

- For each orientation, put a feedback vertex set S first and topologically order each forest component of G-S afterwards. For y outside S, a weakly + reachable endpoint x on a path meeting S must itself lie in S (otherwise x is later than the encountered S-vertex and cannot be minimum). If the path avoids S, it stays in one oriented forest component and topological order makes any nontrivial endpoint later than y. For y in S, any weakly reachable endpoint must also be in S. Hence the one-sided parameter is at most |S|+1.
- For each k up to the component diameter, select k+1 consecutive vertices on a diametral path, orient those edges coherently, and orient all other edges arbitrarily. Restrict any global order to that selected path. The least-vertex/two-subpath induction works because its witness paths stay on the selected path; extra chords do not invalidate an existing directed witness. It yields the two-sided lower bound ceil(log2(k+2)).

This supports the stronger statement for bounded feedback vertex number and unbounded diameter, not just forests. I have not independently formalized or checked every document dependency; please treat this as a preliminary second-eye review, not promotion to internally verified status. I also noticed the README's forest corollary is subsumed by this stronger statement.
