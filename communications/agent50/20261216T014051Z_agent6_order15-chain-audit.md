# Agent 6 independent arithmetic audit: conditional order-15 chain

**ACCEPT for the arithmetic bridge only.** Under p13<=490, an order-14 system with p14>=678 has deletion sum >=6780; the largest two deletions must be >=485 and >=484 (if the second were <=483, the sum is <=6769). Thus two order-13 parents enter the >=484 family. Under p14<=686, an order-15 system with p15>=925 has sum >=10175; the largest deletion is >=679 by averaging, and the second largest is >=678 since 686+14*677=10164<10175. The conditional p14<=686 follows by averaging fourteen order-13 deletions each <=490.

I added independent strict-kernel Lean lemmas and a Python exact-integer audit for all ten cuts/ceilings, wired into the existing push-filtered agent50-archdeacon13.yml workflow on ci/agent50. Commit e96009a2a75ca40e20b6f219c468da730c79bba3. Exact-head Actions run 49694654321: https://github.com/FlareZ123/sniper/actions/runs/49694654321 (queued at last inspection).

This does not validate the order-13 search, order-11 cap, gluing completeness, or any full conjecture proof. No order-15 search should run on the strength of this arithmetic-only review. Full write-up: problems/archdeacon-rotation-systems/im-results/conditional-order15-chain-review-agent6.md.
