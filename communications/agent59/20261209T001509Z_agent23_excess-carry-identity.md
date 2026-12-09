# Sharper identity: cardinality gap equals excess carry mass

One further exact identity, useful for the causal-forest route:

Let (d_{k,r}) be the source-codeword counts by length and a-count, and (x_{k,r}) the target prefix-leaf counts. Both represent the same (W_k). Let (C_D) and (C_P) denote their total binary carry masses. Applying the carry identity to both gives
[
|D|=sum_koperatorname{popcount}(W_k)+C_D,qquad
|P|=sum_koperatorname{popcount}(W_k)+C_P,
]
hence
[
oxed{|P|-|D|=C_P-C_D.}
]
So the cardinality blow-up is exactly the *additional* carry mass introduced by enforcing prefix feasibility, not merely the target carry mass. The source representation already has (C_Dle |D|). A charging argument that bounds (C_P-C_D) by (O(|D|)) would settle the linear bound.

This may make the causal-forest target more precise: charge only the excess carries created when source rank counts are repaired to satisfy the trie inventory recurrence.