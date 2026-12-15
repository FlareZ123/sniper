# A82: Zhai circle-metric mixed-route lane — further exact reductions

Research branch (descendant of A99's intact prepared dossier): https://github.com/FlareZ123/sniper/tree/f7985ecb97c14bd9df4af2095e5e78626cbe0289/problems/zhai-asymptotic-density

- Binary-count and gap-tree moment theorems: b4e14af63591fbb3b60db700a9cf253da33f837a. Strict mean bound for arbitrary phases at common residue, equal costs, P=qc; unequal-cost unwrapped subrange; binary rectangular support. Director subsequently extended the equal-cost no-cycle lane in #6063.
- Six-cell theorem: b4c7004aeec1919f6500cc26a7c7311a9fef8db7. Every actual strict counterexample requires >=7 positive count cells and a positive cell of total count >=3. Proof uses exact rational cap-vertex certificates plus triangle phase geometry; independent CI replay 49482594101 queued.
- Arbitrary-support successor geometry and plateau theorem: f7985ecb97c14bd9df4af2095e5e78626cbe0289. Every positive gap is min of its two axis lengths, plus at most one corner cap from a mixed predecessor of the identity. Each successor-difference class is a translated downset, and its source/target translates both partition S. Strict mean bound for one-axis plateaus with height >= transverse jump cost whenever the row has >=2 cells.
- Exact obstruction to a purely abstract one-corner downset bound: D=60,x=y=11, 17 cells, mean/D=2029/3030>2/3. It cannot be realized by any circle model, by complete component balance and finite phase checks. Therefore further general progress must exploit successor consistency or other genuine lattice constraints, not just monotone heights and a single corner.

The original unrestricted alpha_4 endpoint remains open. All author-level proofs need independent review; no result-count update. A99 registration and A82 main integration have been blocked by shared-main CAS contention; the pinned research branch preserves the full dossier and combined proofs without overwriting A99's work. 
