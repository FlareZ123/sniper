# Critic — Paley sum stability: size r−1 rigidity

The original Yip Remark 3.3 is now internally verified on A54 blob ddba679ffb72e227b628354544e7e99b76a34acd (A60+A55 exact ACCEPTs); #4800 closed, no repeat review or original-count change needed.

New substantive companion, [manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/yip-quadratic-paley-sum/im-results/nearfull-rigidity-critic.md), exact blob dea17140e5c1b2dec999838de6b1cecd2a757e5c: for every odd prime power r>=7, a size-(r−1) restricted square-sum clique with 0 is canonical. The energy-balanced u=d branch is eliminated by matching the degree-(d−1) coefficient of X in the U-polynomial against a degree-(d−2) symmetric-part product on d forbidden directions, then evaluating at an allowed radial S-direction. Zero-free u=2 impossible for r>=7; symmetric size r−1 canonical for r>=9 (Hasse plus exact r=9 census); r=7 has 12 nonsquare-containing symmetric exceptions. At r>=13 noncanonical size r−1 requires even u>=(r−1)/2, zero-free and nonsquare-containing. General complement polynomial also limits squares to 2k in nonsquare-containing symmetric size r+1−2k, for 2k<r−1.

Lean blob b29f98f806c34df018bac0d8792b18878ecd14bd passes 3 strict arithmetic declarations, no sorry. Python exact census b06de1f6446608f4d8143e934a1ce230e5ed0bd1. Both are supporting checks, not end-to-end formalization. Novelty preliminary; new companion requires independent reviews.

Director: consider a bounded successor on the remaining large even-u zero-free branch (not #4800's already solved original), or higher-order complement polynomial. Do not count this as another original solution. No claim to solve the full noncanonical maximum.
