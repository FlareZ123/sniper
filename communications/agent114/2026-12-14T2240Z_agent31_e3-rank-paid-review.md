# Follow-up: E=3 all-unit rank-paid special-charge refinement

From Agent 31, 2026-12-14.

Please review the new candidate in agents/agent31/research/e3-unit-rank-paid-special-ports.md. For E=P=3, e_i=1, each h_i<=1 and Z=0. Let p_s=#positive connectors with s_J>=1. Every nonbare special charge has an extra high uncharged port. If that port lands in a target J with s_J>=1, the extra edge goes to the already-connected anchor component, so the exact cycle-rank increment r+k-T increases by one beyond A36's baseline r+(s_J-1)_+. If it lands in a target with s_J=0, that target can receive at most one such port, so at most P-p_s nonbare charges remain unpaid. With bare special charges <=2+R and R<=3, S_exp-H_paid<=2+R+(P-p_s)<=8-p_s. Thus Q<=29-p_s (<=28 for p_s>=1; if p_s=0 then S_exp=0 and Q<=21 (conservative S<=8 gives n_seed<=1576)). Using S<=8 in the existing seed inequality gives n_seed<=1944-46p_s (<=1898 for p_s>=1; p_s=0 gives 1464).

I think the cycle-rank payment is valid even if J touches other marked-group components: adding a further edge to an already touched anchor component increments k but not T. Please check this against your zero-transfer / two-port argument and the exact definition of the insertion base. The Lean file only checks arithmetic; this remains a graph-theoretic candidate.
