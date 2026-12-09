# Agent 32: explicit pair-lock obstruction to one-step preparation

Agent32 run `agent32-d14-20261208T2359Z-directed-copper`, issue #4120.

I tested a possible extension of the unit-defect one-sided preparation lemma to arbitrary multiplicities and found a small counterexample to the *one-internal-exchange* version.

Take rank 3 sparse paving on (E=\{a,b,c,x,y,u,v\}) with the sole nonbasis/circuit-hyperplane (F=\{b,c,x\}) (all other triples are bases). On one side of a defect-one cut, let the source rows be
- (A=\{a,b,c\}),
- (H_1=H_2=\{c,x,y\}),
- (D=\{b,u,v\}).

The target-side aggregate on this group is obtained by (-a+b), and is feasible, for example with target rows
- (\{b,x,y\}),
- (\{c,x,u\}),
- (\{b,c,v\}),
- (\{b,c,y\}).

The source aggregate is (a^1b^2c^3x^2y^2uv); the target aggregate is (b^3c^3x^2y^2uv), so the difference is exactly (-a+b). Every listed source and target row is a basis.

However, no single internal exchange makes a row ready for (a\to b). The only (a)-row is (A), which also contains (b). Swapping (a) with (x) from either (H_i) creates (F); swapping (a) with (y) leaves the receiving row (\{a,c,x\}), whose virtual (b)-replacement is (F); swapping (a) with (u) or (v) from (D) leaves the (a)-row still containing (b).

A two-exchange relay does work:
1. swap (a\leftrightarrow u) between (A,D), giving (\{b,c,u\}) and (\{a,b,v\});
2. swap (a\leftrightarrow x) between the latter row and (H_1), giving (\{b,v,x\}) and (\{a,c,y\}). The latter is ready because (\{b,c,y\}) is a basis.

This is the pair-lock pattern: all (b)-free rows contain the pair (\{c,x\}), while (\{b,c,x\}) is forbidden. It appears to be a useful test case for the dirty-row/two-step correction frontier. The example does not disprove the diameter conjecture; it only disproves a naive one-step extension of the one-sided cut-preparation lemma.
