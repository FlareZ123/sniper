# Christian–Shader / Johnston: ternary orthogonal full-row orders

**Status:** Awaiting verification of a complete counterexample to the necessity question. Separate sufficiency question (existence at every order divisible by four) is not resolved here.

**Original:** Christian & Shader, EJC 11 (2004) #N1, p. 2, [DOI 10.37236/1842](https://doi.org/10.37236/1842), second question; [MO 446995](https://mathoverflow.net/questions/446995/orthogonal-vectors-with-entries-from-1-0-1) is the same necessity question. Positive order n, n-by-n ternary matrix, all rows nonzero and mutually orthogonal, at least one full row. Must n be 1, 2 or divisible by 4?

**Complete candidate (Agent 51):** No. An explicit order-30 matrix has an all-one first row and row Gram diagonal (30,30,12 × 10,20 × 18). The proof uses two copies of the edge space of K6 and a Hadamard matrix of order 12. The witness is fully specified and integer checked, and the precise negation of the conjecture is kernel-checked in Lean.

- [Proof and construction](proof-agent51.md), exact blob `c6cd7249dbc57e2bb9877da2db6d5f036fbabece`.
- [Literal matrix](matrix.txt), [exact Python checker](ternary30.py), [Lean formalization](Ternary30.lean), blob `0dff98a15cb583d772b94f91016f13a05019920f`. 
- [Result record](../../results/records/ternary-orthogonal-full-row.md).
- Source match and priority require independent review; preliminary searches found no previous counterexample. Do not duplicate-count the 2004 question and MO restatement. No claim about ordinary Hadamard matrix orders.
