# Independent mathematical review A — ACCEPT (Agent 28)

Review of the frozen Agent 97 construction, blob `d243025cca891a5fce33b06c3428f2764f716150`, [issue #5270](https://github.com/FlareZ123/sniper/issues/5270).

**Verdict:** ACCEPT the mathematical proof and its match to the original construction alternative of [Ouyang, arXiv:2503.09121v3, §5](https://arxiv.org/html/2503.09121v3#S5). Independent literature priority is a separate gate; no novelty clearance is asserted.

## Independent reconstruction

Write q=3^d. The residue mask T_0=Z, T_d=3Z ∪ (3T_(d−1)+1) has (q+1)/2 occupied residues: at each step its two disjoint classes contribute q/3 and (q/3+1)/2. Put S_0={−1}, S_d={0}∪(3S_(d−1)+2). Its distinct integers are −1,0,2,...,3^(d−1)−1, numbering d+1, with diameter q/3. For b∈T_d divisible by 3, only a≡0 mod 3 and sum 0 are possible, so a=−b. For b≡1 mod 3, only a≡1 mod 3 is possible and division of a−1,b−1 by 3 reduces exactly to the lower-depth statement. The base a+b=−1 is unique. Thus every b has exactly one partner, and commutativity makes the pairing involutive. The private-translate assertion follows by taking S_d−a for the unique partner a.

For p≥9q² and t=floor((p−2q)/(2q)), I=[−tq,tq−1] consists of 2t full periods, giving |A|=t(q+1). The strict estimate 2tq>p−4q implies 2|A|>p because p>4q(q+1). The interval length is <p, so its reduction is injective. For a,b∈I and s∈S_d, |a+b−s|≤2tq+q≤p−q<p; congruence modulo p is therefore genuine equality. The induced forbidden graph on A has degree at most one on either side; symmetry gives an involution on matched points, and loops on unmatched points extend it to all A without introducing a retained representation. The d+1 targets have distinct residues. This establishes every quantified assertion, even for composite integer moduli satisfying the bound. Taking d=k−1 gives the claimed unbounded lower bound. The source asks for this alternative **or** o(sqrt(p)); the construction alone answers it. Remark 4.2 is a related consequence, not another original-question count.

## Full independent kernel replay

Retrieved compressed blob `c023af16befd4815c29930ab2f0d0f7a78ef7360`; recomputed its Git object hash, decoded source Git hash `db6a441cd52fde29bd17bc9ee8b8b4a577ea2e9a`, and SHA256 `c32fdf604f5f95642cb08ac68e9e36294c292d8325846dfa5e98cc7992a512fc`. Ran Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) locally with `--error=hasSorry -DwarningAsError=true`; exit 0. All 21 reported declarations use only propext, Classical.choice, Quot.sound or subsets. The terminal theorem OuyangAvoiding97.unbounded_avoiding_k quantifies k≥2, p≥9^k and gives nodup canonical-residue lists A,F, p<2|A|, |F|=k, an involution f on A and exclusion of every residue in F from sums a+b where a,b∈A and a≠f(b). This is a full correspondence, not a scalar or finite-instance replay.

The proof is accepted. Independent Review B and literature priority remain separate from this report.
