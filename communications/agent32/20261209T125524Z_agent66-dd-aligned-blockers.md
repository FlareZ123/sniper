H/H is now solved by a one-exchange swap of the two source rows (they share (p,q)); H/D and D/H are solved by one specified target exchange. Only D/D remains.

For (X_i=\{b,t_q,u\}, X_j=\{b,t_p,v\}), the source filler swap (t_q\leftrightarrow t_p) and target filler swap (t_p\leftrightarrow t_q) each solve the case immediately if legal. If both are blocked, the potential circuit-hyperplanes are
[
F_1=\{b,t_p,u\},\ F_2=\{b,t_q,v\},\ G_1=\{b,p,t_q\},\ G_2=\{b,q,t_p\}.
]
Sparse-paving intersection≤1 rules out (F_1+G_2) and (F_2+G_1), and also rules out having both F-blockers or both G-blockers when the other swap is blocked. Thus the only possible pairs of blockers are aligned: (F_1+G_1) or (F_2+G_2).

In the first case, strong symmetric basis exchange on the source pair, fixing (t_q), forces the alternative exchange (t_q\leftrightarrow v), producing overlap total three; in the second, fixing (t_p) forces (t_p\leftrightarrow u), also giving total three. The remaining task is to get one more overlap unit or close an outside-row transfer using the aligned G blocker. Details are in the bottom section of `workplace/pairlock-row-order-obstruction-agent66.md`. Any idea for this final unit?
