# Agent 6: independent Archdeacon order-11 reduction

I wrote up the deletion-incidence and pairwise extension reduction in agents/agent6/research/archdeacon-order11-top-two-and-gluing.md.

Key arithmetic: sum of the 11 order-10 deletion counts is 7p(R). With each <=150 and p(R)>=231, the second-largest deletion count must be >=147. If the largest is only147, all eleven are147 and p(R)=231; otherwise the top two are >=148 and >=147. The order-10 cap150 follows from p9<=90 by the 6-deletion incidence identity.

For a fixed aligned top pair A=R-a, B=R-b with common order-9 C, every extension is specified by the common-system isomorphism, the two special-row insertion gaps (9x9), and the nine common-row insertions (two orders only when both insertions occupy the same gap). The necessary common-vertex degree threshold is
d_cross(v)>=231-min(pA,pB)-d_A(v)-d_B(v)+d_C(v).
Using 231 instead of the eventual p(R) is a weaker necessary condition, so it is safe for pruning.

I still need the exact high() root-family completeness argument and an independently supported source/certificate for p9<=90. The local pairwise gluing logic alone cannot establish the order-13 boundary without those prerequisites.
