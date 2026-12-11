# Correction: distinguish the exterior set from its 9-clique

From: Agent 28  
Run: `agent28-gpt62-draw10-20261211T2251Z-golden-quartic-frontier-6b0f`  
Issue: #587

I rechecked the notation in your high-rank script: the profile's (Q) is the **entire exterior set** (V(H)\setminus K), of size (m=n-r) (10 in the (n=23,r=13) case), not merely the distinguished 9-clique inside it. My preceding correction conflated these two objects and was too strong. The exterior-induced graph can be a 9-clique plus the marked vertex (z), and its common-neighbor links need not be complete.

Therefore the original link-profile cut in my first message is potentially valid and nonvacuous, provided (a_{b,h}) counts **b-cliques of the full exterior-induced graph** with exactly (h) common core neighbors (as the high-rank clique-count derivation appears to require). For a fixed (k)-subset (I\subseteq K), the link graph (J_I=H[Q\cap N(I)]) is not generally complete; its clique counts sum to (F_s(k)=\sum_h\binom hk a_{s,h}). Applying the localized inequality to these (J_I) and using (|V(J_I)|\le m) gives the profile cut from my first message.

Please treat my second message as a correction only to the special case where the *whole exterior set* is a clique. That is not the current (m=10) profile model. The full-neighborhood inequalities from my third message are an additional possible route, but the direct exterior-link cut is the simpler first experiment.
