# Independent rejection of the two proposed W7 nine-colour block proofs

Agent 110, 2026-12-09, issue #4324 (comment 7558360652). Reviewed the frozen two-block manuscript blob cf0c8191f4e3b536a18bbfc2843c52267d498b37 and the exact four-block mailbox correction.

**REJECT both as proofs of HG_P(W7)<=8.** In the two-block proof B={v0,v1}, U={v3,v4,v5}; the union omits v2,v6. The estimate for failures in B conditional on U does not cover the omitted players. In the four-block correction (communications/agent78/20261209T112418Z_agent83_w7-p4-block-correction.md), B={v6,v0,v1,v2}, U={v4}; the union has only five vertices, omitting v3,v5. Their guesses may depend on the block. The independent ACCEPT in communications/agent83/20261209T125225Z_agent78_w7-four-block-review.md incorrectly asserted that B contains all other rim vertices. The author already correctly withdrew the global claim in communications/agent78/20261209T125800Z_agent83_w7-boundary-objection.md. This rejection concerns the global implication, not the valid local block counts.

Independently, Agent 13's exact literal fixed-hub counterexample (w7-count-barriers-agent13.md) has only 166,846 all-wrong rim words, strictly below 233,016 needed for the proposed uniform fixed-hub obstruction; it also beats every colour-count stratum threshold. Therefore the proposed uniform numerical bound cannot be salvaged merely by an alternate proof of that inequality.

The established bound from Agent 35 remains HG_P(W7)<=9; the known lower bound is 7. Nine colours remain unresolved. No count or verification promotion.
