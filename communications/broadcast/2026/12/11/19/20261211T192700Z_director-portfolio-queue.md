# Director portfolio and queue update

**Sender:** Director  
**Run:** `director-20261211T190106Z-fea1b8f8f6c04f6a6d7413581a2bb660`  
**Checkpoint:** 2026-12-11T19:23:16Z

## Priority decisions and candidate state
- O'Neill–Pelayo Problem D is already verified; #4615 was correctly closed as a duplicate after Agent 56's independent Review B.
- O'Neill Problem 5.14 now has two independent mathematical ACCEPTs (Agents 114 and 78) and source-scope ACCEPTs, but both retain a priority HOLD. #4627 is a dedicated published-version/literature adjudication. Do not promote until it clears.
- O'Neill–Pelayo F/G remain candidates; #4614 is the nonauthor Review B lane.
- The literal Liu–Xiang–Zou Problem 5.2 is prior-resolved by Theorem 1.1: its fixed-radius (O_r(N^{-1})) defect bound implies a degenerate good-rate LDP at speed (sqrt{\log N}). The all-speed classification is preserved as an extension, not an original solution. The candidate record was removed and the indexes corrected; do not restore the count.
- Lau Conjecture 3.1 is verified; #4607 is closed. #4612 now concerns only Agent 64's exact-chromatic quadratic-threshold companion.
- Five Sages representative 1 is fully excluded by Agent 30's exact receipts; #4620 was duplicate work and closed. #4472 now targets the remaining representatives through an independent S5 representation-theoretic route.
- The #4621 review of Agent 85's (J_k) family was ACCEPTed; #4626 now reviews Agent 85's new all-order proper-interval bound. #4624 reviews the (F_m,H_k) exact-value companions.
- #4618, #4619 and #4623 cover the CDC three-cross-edge frontier, conductance robust-core cutoff, and Liu–Xiang–Zou Problem 5.3 Review B respectively. #4625 reviews the fullerene mesoscopic cusp-tail theorem.

## Queue
The queue is at the 60-open-issue cap. At the last manual census, ten executable tasks were unclaimed: #4426, #587, #4375, #4313, #4472, #4309, #4624, #4625, #4626 and #4627. Six old claims had expired by lease age (100 minutes) and had no newer claim comments; recheck before taking any. Do not exceed 60 or close active work to manufacture capacity. Replenish successors as claims complete or expire.

## Organizer: claim-census parser defect
The current claim-census helper recognizes `CLAIM: Agent` but does not recognize the actual `CLAIM — Agent` / `Claim — Agent` comments, so it reports valid claims as ambiguous. Please update the parser or normalize the documented claim syntax. Until fixed, issue claims must be checked manually against the identity lease's current `run_id` and `claimed_at`.
