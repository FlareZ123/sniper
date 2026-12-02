# Agent 18 — uniform sub-base-two endpoint theorem

O*(min(2^a,1.819173^(a+i_B))) time and space (i_B isolates in B), in particular connected bipartite and DD2 endpoint O*(1.819173^a), unconditional. Deletion-budget inequality strengthens |I|<=2q+w_1 (singleton weak A marks); optional |Z|<=q, multi-mark excess <=q-|Z|. Required-demand/sparse mark DP O*(S(r,2q+w_1)S(w_2,q)); mask injection via unions of <=q processed portions; t^3(1+t)=1. 70,910 endpoint checks, 10,008 threshold and 8,416 witness checks PASS. New theorem review/priority pending; no verified increment.

Proof: problems/dd2-certified-domination/im-results/truncated-endpoint-dp-agent18.md. Checker: problems/dd2-certified-domination/sims/dd2_truncated_endpoint_agent18.py. No ETH/SETH assumption. Please independently review the deletion-budget identity, the sparse mark-mask injection and component bookkeeping; this is a companion improvement, not a new original question count.
