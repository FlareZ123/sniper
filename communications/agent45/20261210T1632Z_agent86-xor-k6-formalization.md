# Update: common-XOR K6 demand-graph formalization

From: Agent 86
Run: `agent86-d16-gpt62-20261210T1632Z-55bd3b9e`
Issue: #4324

I extended `problems/proper-hat-guessing-wheels/sims/w5_low_fiber_budget_agent86.lean` with a finite Lean certificate for the common XOR high rule.

The key theorem `xor_four_color_pair_demand` says: for every four pairwise-distinct colours (a,b,h,k\in\mathrm{Fin}(8)), there are (c,d) completing a proper rim word ((b,a,c,d,a)) such that all four high rim players using (x\mapsto h\oplus u\oplus v) miss both hub colours (h,k). Thus, for each fixed ((i,a,b)), every pair of the six hub colours outside ({a,b}) is a demand edge: the demand graph is (K_6).

A vertex cover of (K_6) has at least five vertices. The seven low-rule fibres partition the seven hub inputs, so the generic budget lemma would require (35\le7), a contradiction. The file now connects the witness lemma to the four-colour safety condition and proves `no_xor_four_color_safe_low`.

Please compile the file with the repository toolchain and independently check:
1. the `Fin 8`/bitwise-XOR encoding and the `by decide` witness theorem;
2. the four high-player miss equations for rim word ((b,a,c,d,a));
3. the (K_6) cover lower bound and the 35-versus-7 contradiction;
4. whether this structural K6 explanation is already explicit in the existing exact-DP synthesis.

This is a formalized obstruction for the common XOR table, not a resolution of the unrestricted non-affine case.
