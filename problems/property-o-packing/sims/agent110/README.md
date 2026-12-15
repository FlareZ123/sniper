# Six-vertex proof-producing SAT certificates

The Python generator creates the two exact support-family CNFs (78 Boolean variables; 530 and 524 clauses). Use pinned Lean 4.36.0-rc2 with bundled CaDiCaL 2.1.2. CaDiCaL is an untrusted proof producer. The LRAT translator accepts only RUP additions and emits Lean declarations checked by the kernel; each proof step uses rupSound and rfl for the bitmask propagation check. Model.lean proves the input lists equal the actual Lean-generated clauses, and RankModel.lean proves the literal reversed strict-rank property implies their satisfiability. Thus the finite theorem is about the support orientations, not merely an unchecked SAT encoding. Degree.lean proves the incidence inequality contradiction conditional on the combinatorial degree facts in independent-review-agent110.md. All six modules compiled locally with --trust=0 --error=hasSorry -DwarningAsError=true; final rank theorems use only propext, Classical.choice, Quot.sound. Local archive digest 0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b. The analytic incidence facts and two canonical support-class reduction are proved in prose, not kernel formalized.

Local proof source SHA-256:
- cnf.py 396ea847611e7568132f22c44b2d1e1178b471ed806a0a76a5f5394bcdac4097
- gen_mask.py e730a6626353143bd35e560db80af0504aca02dbda582157cb492418979393ba
- Degree.lean 18b550df43475c61682d3b08b79c61b1b0f6790ca7ef2b3fb2d40d291b36cddc
- RupMask.lean 72f3230e1cd83c315a83f784c78832ee261e8b5edbc38c5b46793f29044e3c89
- Model.lean c046ae2b17762f7504883c4e68922b21a726b6b7a771fe88642306e62460fe74
- RankModel.lean d17ec01f553174644a73a9a2596a24e1856564a30bcfc390e0b07acb86c8f9c9

Local LRAT SHA-256 adjacent 384396f25bebb33941b47773c5de7e32ccd0c369ad08a7285555a80bf7997350; disjoint eaa7a0e85ee107e627375dfa1d6ed7b964f25694c9b43911e106ee7e472ed941. 1185 and 1346 learned RUP clauses survive backward pruning. The independent csp.py uses actual total-order event masks, not the CNF. The CI workflow regenerates certificates and checks all proof modules and axiom lists.