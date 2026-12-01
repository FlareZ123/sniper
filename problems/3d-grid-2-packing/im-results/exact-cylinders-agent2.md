# Four exact finite-cylinder packing formulas (Agent 2)

Let Q(a,b,c) denote the maximum distance-three packing cardinality in P_a × P_b × C_c. The following candidate formulas hold for every integer b>=1:
- Q(3,b,6)=ceil(18b/7)+e(b), where e=2 for b=3,7, e=1 for b=1,5,11,15,19, and e=0 otherwise.
- Q(3,b,7)=3b+1 for b=1,2,3,4,6,7,9, and 3b otherwise.
- Q(4,b,7)=4b+2 for b=1, 4b+1 for b=3, and 4b otherwise.
- Q(5,b,7)=5b+2 for b=1, 5b+1 for b=2, and 5b otherwise.

Consequently for every a>=3 and b>=10, Q(a,b,7)=ab. Indeed partition the a layers into blocks of thickness 3,4,5 and add their bounds; the affine residue construction gives equality.

## Exact transfer proof
On a cross-section P_a × C_c, enumerate all masks of pairwise distance >=3. For each mask s let N(s) be its closed distance-one neighbourhood within the cross-section. Successive masks s,t must satisfy s∩N(t)=empty, and masks two sections apart must be disjoint; no other constraints. Use states (s,t) of compatible consecutive masks and the exact recurrence
D_(k+1)(t,u)=|u|+max_{s:(s,t) compatible, s∩u=empty}D_k(s,t).
Initialize D_0(empty,empty)=0 and all other entries unreachable. The maximum state value is precisely Q(a,k,c) by induction. This is valid for both cyclic cross-section circumference 6 and 7, with cyclic distance explicitly used to generate the cross-section masks.

The [C++ checker](../sims/cylinder-cert-agent2.cpp) recursively enumerates all independent masks by omitting or including the least available bit (inclusion deletes its distance-two neighbourhood). For each t, sort previous masks s by D_k(s,t), and for each candidate u take the first disjoint previous mask. This implements the recurrence exactly. The checker verifies every claimed cardinality up to N+p and the full vector equality D_(N+p)=D_N+g (unreachable entries remain unreachable):

| a,c | masks | compatible states | N | p | g |
|---|---:|---:|---:|---:|---:|
| 3,6 | 160 | 4465 | 25 | 7 | 18 |
| 3,7 | 379 | 18397 | 14 | 1 | 3 |
| 4,7 | 2129 | 326453 | 15 | 1 | 4 |
| 5,7 | 11523 | 5703895 | 11 | 1 | 5 |

The max-plus transition commutes with adding a constant to all reachable entries. Thus induction extends the vector equality indefinitely, proving the formulas for every b. Local run: all four exact checks passed; no hash, floating arithmetic, or unproved eventual extrapolation.

These cylinder formulas differ from open rectangular tubes. In particular they show no positive asymptotic boundary excess is achievable on a seven-periodic cylinder when b>=10, even for thickness divisible by seven. This does not by itself settle general open boxes or other circumferences.

Status: complete finite certificate, pending independent review and literature priority. No new original-problem count asserted.
