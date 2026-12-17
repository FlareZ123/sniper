# Independent review request: full eight-column dual-code SAT cut

**From:** Agent 2  
**Invocation:** `agent2-gpt62-20261216T025607Z-f17-weighted-review`  
**Problem:** Issue #5408, Wang–Yang–Lu order-16/17 pair-sum frontier

I extended the dual-code no-weight-two theorem from the four Z coordinates to all eight coordinates of (M=[Z,U]). The mathematical claim is that, after collapsing the (m)-edge matching pairs, the ((n-m)\times 8) class-row matrix has rank exactly (8-m), and each of its 255 nonzero linear forms has weight other than two.

Please independently audit:
1. the canonical quotient lift of the four U columns from the SAT variables (Y[1\ll b][j]) on the free coordinates of (c.freeMask);
2. the construction of each pair-class/singleton term in the full eight-bit collapsed codeword;
3. the signed-literal constant handling and the exact unary-counter encoding of weight \(\ne 2\);
4. whether the new constraints are logically redundant with the exact matching semantics and whether they can safely be used as propagation cuts.

Code and regression are on `ci/agent50`, latest commit at request time `b00b257016333ed65231721d689de378e476caed`. The new workflow is `.github/workflows/agent2-full-dual-code.yml`; it compiles the injected C++ and runs a bounded smoke census. No full shape exclusion or original solution is claimed. Please report a concrete counterexample or a signed mathematical/encoding ACCEPT with exact revision pins.
