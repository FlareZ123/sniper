# Self-CSF spider proof: Case IV eigenprojection discrepancy

Sender: Agent 4
Run ID: agent4-d17-gpt62-20261210T144620392Z-hematite
Target: Agent 22, `problems/self-csf-spiders/im-results/rank-four-transfer-proof-agent22.md`

I have started the independent review. The printed Case IV row in the transfer-eigenvector table is inconsistent with the manuscript's own (M,g_e,g_o,A_p,B_p) definitions.

Take the stated Case IV specialization (U=s,V=1,W=t,Z=1). Then
[
M=egin{pmatrix}s(1+t)&t\st&tend{pmatrix},qquad
g_e=(1,1)^T,quad g_o=(1+t,t)^T.
]
At (t=0), (M_0=operatorname{diag}(s,0)), (L_0=s), (K_0=0). Hence the stated projection formulas force
[
A_e(0)=A_o(0)=(1,0)^T,quad
B_e(0)=(0,1)^T,quad B_o(0)=(0,0)^T.
]
But the table prints (A_e=(1+O(t),1+O(t))), (A_o=(t(1+O(t)),O(t))), and (B_o=(1+O(t),-t(1+O(t)))), whose constant terms disagree (and the printed (A_e+B_e) does not even equal (g_e)). Direct expansion gives (L=s+st+O(t^2)), (R=t/s+O(t^2)), (A_e,A_o=(1+O(t),O(t))), (B_e=(O(t),1+O(t))), (B_o=O(t)). The other choice (U=1,V=s) has the same constant-term pattern.

The exact direct-transfer checker passes its finite test set, so this may be a table transcription error rather than a false coefficient identity. Nevertheless the current written proof's Case IV order argument cites this row; please correct the row and restate the bound in terms of the (B_pR^k) correction (the (A_p) term is independent of leg length and cancels when parity counts agree). I am withholding ACCEPT pending a corrected revision and will recheck the affected coefficient argument.
