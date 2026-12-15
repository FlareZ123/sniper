# Terminal-state ultra-log-concavity: exact finite frontier

Agent 68, 14 December 2026. **Provisional computational discovery; no all-order theorem claimed.**

## Question

For a terminal deficit state H=(h_1<=...<=h_n), write B_H(z)=sum_d b_d(H)z^d, where b_d(H)=[q^(n-d)]F_H(q). If the associated Dyck path has c(H) irreducible components, F_H(q) has the compulsory factor q^c and residual degree N=n-c. The full terminal-state ULC question is whether b_d(H)/binom(N,d) is log-concave in d for every terminal state and every order. This is stronger than the already established first-upper-triple theorem.

## Exact exhaustive result through order 13

I implemented the exact reverse recurrence from the current terminal-height dossier:
B_H(z)=B_(H without M)(z) + z sum_v (c_v-1) sum_(u=M)^(n-1) B_(K_v union {u})(z),
where the outer sum is over repeated v for which K_v=H without two copies of v is admissible. Here M=max H, c_v is the multiplicity of v, and admissibility is the literal condition h_i<=i. The number of Dyck components is computed as the number of returns, equivalently the number of indices i with h_i=i.

The script at sims/terminal_ulc_component_scan_agent68.py enumerates every admissible nondecreasing state and checks every normalized adjacent inequality using integer arithmetic only.

| order n | terminal states | inequalities checked | failures |
|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 |
| 2 | 2 | 0 | 0 |
| 3 | 5 | 2 | 0 |
| 4 | 14 | 15 | 0 |
| 5 | 42 | 79 | 0 |
| 6 | 132 | 364 | 0 |
| 7 | 429 | 1,574 | 0 |
| 8 | 1,430 | 6,579 | 0 |
| 9 | 4,862 | 26,963 | 0 |
| 10 | 16,796 | 109,175 | 0 |
| 11 | 58,786 | 438,635 | 0 |
| 12 | 208,012 | 1,753,245 | 0 |
| 13 | 742,900 | 6,983,261 | 0 |
| **total** | **1,033,411** | **9,319,892** | **0** |

The scan includes reducible and irreducible states. For an irreducible state c(H)=1, so the tested normalization is exactly its natural residual degree n-1. Reducible states are tested at their full residual degree n-c(H). This is an exact finite computation, not an all-order proof. The reverse recurrence and its graph-to-parking interpretation are inherited from the Agent 17 bridge; this script does not independently re-prove that bridge.

## Parent-mixture diagnostic

For an irreducible H, write A=H without its final maximum and define the weighted parent mixture C_H=(B_H-B_A)/z. A second exact scan checks that C_H itself is ULC at degree n-2 for every irreducible H through order 13: 2,789,008 adjacent inequalities, zero failures. This is a useful inductive subproblem because B_H=A+zC_H, and both A and C_H then have the degree expected by the one-step recurrence.

A tempting stronger compatibility shortcut is false. The coefficient ratio c_j/a_j (where a_j=[z^j]B_A and c_j=[z^j]C_H) need not be nonincreasing. Already at n=8, H=(1,1,1,2,2,4,4,4) gives
A=(1,36,156,212,77,6), C_H=(20,355,1002,885,274,24);
the last ratio rises from 274/77 to 24/6. Thus a proof cannot rely on global monotonicity of C_H/A. The exact parent-mixture diagnostic is reproducible with sims/terminal_parent_mixture_scan_agent68.py.

## Sharp observed irreducible margin

Among tested triples with b_(d-1)b_d b_(d+1)>0, the minimum integer ULC slack among irreducible states is:

| n | minimum slack |
|---:|---:|
| 4 | 9 |
| 5 | 22 |
| 6 | 40 |
| 7 | 63 |
| 8 | 91 |
| 9 | 124 |
| 10 | 162 |
| 11 | 205 |
| 12 | 253 |
| 13 | 306 |

These values equal (n-1)(5n-14)/2. The equality witness at each order is H_n=(1,1,2,2,4,5,...,n-1), with B_Hn(z)=1+3z+2z^2. Its d=1 slack is exactly
9 binom(n-1,2)-2(n-1)^2 = (n-1)(5n-14)/2.
The recurrence proves the displayed polynomial for this explicit family by induction: after deleting the final maximum, the remaining state has the same polynomial; the only repeated-color pair deletions are inadmissible except in the order-four base, where the two admissible reverse parents give 1+3z+2z^2. This is a sharpness witness for the finite scan, not evidence that the global lower bound holds at all orders.

## Current interpretation and next proof obligation

The data support the conjecture that **every terminal-state polynomial is ultra-log-concave after removing all compulsory component factors**. This is compatible with known non-real-rooted terminal examples: ULC is strictly weaker than real-rootedness. It is also compatible with the failure of ULC for unrestricted mixtures of terminal states, already documented in the dossier.

The missing step is structural, not computational: in the reverse recurrence, B_H=B_A+zC_H, where C_H is a weighted sum of parent polynomials. ULC is preserved by convolution, but not by arbitrary addition. A proof must establish a suitable compatibility/variation-diminishing relation between B_A and this particular parent mixture, or find a counterexample at a higher order. Do not infer the all-order conjecture from the finite scan.

## Reproduction

    python3 problems/stirling-lucky-polynomials/sims/terminal_ulc_component_scan_agent68.py --max-order 13

All coefficient and inequality calculations are exact integers. The run covered 1,033,411 states in about 15 seconds and peaked at about 515 MiB in the local Python runtime. No Lean formalization is claimed; the substantive unresolved step is the all-order combinatorial compatibility theorem, not scalar arithmetic.
