import Lean

/-!
The arithmetic cap following the cyclic-gap existence theorem:
if H is an inverse-prefix gap, H>=d and d<=q+1, then
the capped component index min(q-1,H-2) is at least d-2.
The cyclic-gap existence itself is proved in the accompanying note.
-/

set_option autoImplicit false

theorem inverse_gap_capped_index_bound (q d H : Nat)
    (hd : 2 <= d) (hq : d <= q + 1) (hH : d <= H) :
    d - 2 <= min (q - 1) (H - 2) := by
  omega
