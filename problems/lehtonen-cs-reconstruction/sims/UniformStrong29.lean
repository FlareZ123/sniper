import Std

/-! All-size packing and weighted-residue transfer core for the uniform
    (b,t)-block deck. The analytic manuscript supplies the cs order-gluing
    and mark-coherence arguments; this file does not formalize those.
-/
namespace UniformStrong29

inductive Spend : Nat → Nat → List Nat → List Nat → Prop where
  | here (z c : Nat) (tail : List Nat) (h : z ≤ c) :
      Spend z 0 (c :: tail) ((c-z) :: tail)
  | there (c : Nat) {z i : Nat} {xs ys : List Nat} (h : Spend z i xs ys) :
      Spend z (i+1) (c :: xs) (c :: ys)

theorem Spend.length_eq {z i : Nat} {xs ys : List Nat}
    (h : Spend z i xs ys) : xs.length = ys.length := by
  induction h with
  | here => rfl
  | there c h ih => simpa using ih

theorem Spend.sum_eq {z i : Nat} {xs ys : List Nat}
    (h : Spend z i xs ys) : xs.sum = ys.sum + z := by
  induction h with
  | here z c tail hz => simp; omega
  | there c h ih => simp; omega

theorem Spend.getD_eq {z i : Nat} {xs ys : List Nat}
    (h : Spend z i xs ys) (j : Nat) :
    xs[j]?.getD 0 = ys[j]?.getD 0 + (if j = i then z else 0) := by
  induction h generalizing j with
  | here z c tail hz =>
    cases j with
    | zero => simp; omega
    | succ j => simp
  | there c h ih =>
    cases j with
    | zero => simp
    | succ j => simpa [Nat.succ_eq_add_one] using ih j

-- A finite pigeonhole lemma, with an explicit legal decrease witness.
theorem spend_exists (z : Nat) (xs : List Nat) (hz : 0 < z)
    (h : (z-1)*xs.length < xs.sum) : ∃ i ys, Spend z i xs ys := by
  induction xs with
  | nil => simp at h
  | cons c xs ih =>
    by_cases hc : z ≤ c
    · exact ⟨0, (c-z)::xs, Spend.here z c xs hc⟩
    · have hsmall : c ≤ z-1 := by omega
      have hs : (z-1)*xs.length < xs.sum := by
        simp only [List.length_cons, List.sum_cons, Nat.mul_add, Nat.mul_one] at h
        omega
      obtain ⟨i, ys, hsp⟩ := ih hs
      exact ⟨i+1, c::ys, Spend.there c hsp⟩

inductive Pack : List Nat → List Nat → List Nat → List Nat → Prop where
  | nil (xs : List Nat) : Pack [] xs [] xs
  | cons {z i : Nat} {zs xs ys is rs : List Nat}
      (sp : Spend z i xs ys) (tail : Pack zs ys is rs) :
      Pack (z::zs) xs (i::is) rs

theorem Pack.length_eq {ws xs is rs : List Nat} (h : Pack ws xs is rs) :
    xs.length = rs.length := by
  induction h with
  | nil => rfl
  | cons sp tail ih => exact sp.length_eq.trans ih

theorem Pack.sum_eq {ws xs is rs : List Nat} (h : Pack ws xs is rs) :
    xs.sum = rs.sum + ws.sum := by
  induction h with
  | nil => simp
  | cons sp tail ih => have hsp := sp.sum_eq; simp; omega

theorem Pack.number_eq {ws xs is rs : List Nat} (h : Pack ws xs is rs) :
    ws.length = is.length := by
  induction h with
  | nil => rfl
  | cons sp tail ih => simpa using ih

-- Exact weighted count at a coordinate, in an explicitly assigned list.
def assignedCount : List Nat → List Nat → Nat → Nat
  | z::zs, i::is, j => (if j=i then z else 0) + assignedCount zs is j
  | _, _, _ => 0

theorem Pack.getD_eq {ws xs is rs : List Nat} (h : Pack ws xs is rs) (j : Nat) :
    xs[j]?.getD 0 = rs[j]?.getD 0 + assignedCount ws is j := by
  induction h with
  | nil => simp [assignedCount]
  | cons sp tail ih =>
    have hp := sp.getD_eq j
    simp only [assignedCount]
    omega

-- The slack bound guarantees a residual capacity at least z for the next block.
theorem next_capacity (b z units len total : Nat) (hz : 0 < z)
    (hmax : z ≤ b+1) (hl : 0 < len)
    (hslack : b*(len-1) ≤ units) (htotal : z+units ≤ total) :
    (z-1)*len < total := by
  have h1 : (z-1)*(len-1) ≤ b*(len-1) :=
    Nat.mul_le_mul_right (len-1) (by omega)
  have he : len = (len-1)+1 := by omega
  calc
    (z-1)*len = (z-1)*((len-1)+1) := congrArg (fun q => (z-1)*q) he
    _ = (z-1)*(len-1)+(z-1) := by rw [Nat.mul_add, Nat.mul_one]
    _ < total := by omega

-- A literal packing existence theorem, not just the arithmetic estimate.
theorem greedy_pack (b : Nat) (ws xs : List Nat) (units : Nat)
    (hw : ∀ z ∈ ws, 0 < z ∧ z ≤ b+1)
    (hslack : b*(xs.length-1) ≤ units)
    (hs : xs.sum = ws.sum+units) : ∃ is rs, Pack ws xs is rs := by
  induction ws generalizing xs with
  | nil => exact ⟨[], xs, Pack.nil xs⟩
  | cons z zs ih =>
    have hz := hw z (by simp)
    have ht : z+units ≤ xs.sum := by simp at hs; omega
    have hl : 0 < xs.length := by
      cases xs with
      | nil => simp at ht; omega
      | cons => simp
    obtain ⟨i, ys, sp⟩ := spend_exists z xs hz.1
      (next_capacity b z units xs.length xs.sum hz.1 hz.2 hl hslack ht)
    have hlen := sp.length_eq
    have hsum := sp.sum_eq
    have hs' : ys.sum = zs.sum+units := by simp at hs; omega
    have hslack' : b*(ys.length-1) ≤ units := by rwa [← hlen]
    obtain ⟨is, rs, hp⟩ := ih ys (fun w hmem => hw w (by simp [hmem])) hslack' hs'
    exact ⟨i::is, rs, Pack.cons sp hp⟩

theorem all_units (xs : List Nat) :
    ∃ is rs, Pack (List.replicate xs.sum 1) xs is rs ∧ rs.sum = 0 := by
  have hh : ∀ z ∈ List.replicate xs.sum 1, 0 < z ∧ z ≤ 0+1 := by
    intro z hz
    have hz' := (List.mem_replicate.mp hz).2
    omega
  obtain ⟨is, rs, hp⟩ := greedy_pack 0 (List.replicate xs.sum 1) xs 0 hh (by simp) (by simp)
  have hsum := hp.sum_eq
  refine ⟨is, rs, hp, ?_⟩
  simp at hsum
  omega

-- The actual weighted changes are exactly one positive-residue token.
theorem grouped_transfer (d h a c j : Nat) (hd : d ≤ h) (hne : a ≠ c) :
    ((if j=a then h else 0) + (if j=c then 1 else 0)) +
      (if j=c then d else 0) =
    ((if j=a then h-d else 0) + (if j=c then d+1 else 0)) +
      (if j=a then d else 0) := by
  by_cases ha : j=a <;> by_cases hc : j=c <;> simp [ha,hc,hne,Ne.symm hne] at * <;> omega

-- Sum and mass arithmetic for the endpoint-replacement comparison.
theorem paired_neutral (b : Nat) : b+1 = 1+b := by omega

theorem split_donor (b : Nat) (hb : 1 ≤ b) :
    2*b+1 = (2+b)+(b-1) := by omega

theorem split_move (b a c e : Nat) (hb : 3 ≤ b) (ha : b ≤ a)
    (hc : b ≤ c) (he : b ≤ e) :
    b+2 ≤ a+2*(b-1) ∧ 0 < c-(b-1) ∧ 0 < e-(b-1) := by omega

-- n - W >= b(k-1), so all neutral blocks <= b+1 are packable.
theorem unit_slack (b t k n W : Nat)
    (hn : (b+1)*t+b*(k-1)+2 ≤ n) (hW : W ≤ (b+1)*t+2) :
    b*(k-1) ≤ n-W := by omega

-- High-high comparison with no bypass vertex forces a very large n.
theorem high_anchor_budget (b t k n : Nat) (hb : 3 ≤ b) (hk : 2 ≤ k)
    (hn : (b+1)*t+b*(k-1)+2 ≤ n)
    (ht : b*(k-1)+5 ≤ t) : (2*b-1)*k+b+2 ≤ n := by
  have h1 : b ≤ b*(k-1) := by
    have hh := Nat.mul_le_mul_left b (show 1 ≤ k-1 by omega)
    simpa using hh
  have h2 : k+b ≤ t := by
    have hh := Nat.mul_le_mul_right (k-2) (show 1 ≤ b by omega)
    have he : k-1 = (k-2)+1 := by omega
    rw [he, Nat.mul_add, Nat.mul_one] at ht
    simp at hh
    omega
  have h3 := Nat.mul_le_mul_left (b+1) h2
  rw [Nat.mul_add] at h3
  have he : k = (k-1)+1 := by omega
  have hh : (2*b-1)*k ≤ (b+1)*k+b*(k-1)+b := by
    have hq : (2*b-1) ≤ (b+1)+b := by omega
    have hq' := Nat.mul_le_mul_right k hq
    rw [Nat.add_mul] at hq'
    have hk' : b*k = b*(k-1)+b := by
      conv => lhs; rw [he,Nat.mul_add,Nat.mul_one]
    omega
  have h4 : b+b ≤ (b+1)*b := by
    have hh := Nat.mul_le_mul_right b (show 2 ≤ b+1 by omega)
    simpa [Nat.two_mul] using hh
  omega

-- Pairwise transfer between concentrated, singleton-free profiles.
theorem concentrated_step (b h a c : Nat) (hb : 3 ≤ b)
    (hh : b ≤ h ∧ h ≤ 2*b+1) (_ha : b ≤ a) (_hc : 0 < c)
    (hs : 3*b+4 ≤ a+c) : h ≤ a ∨ h-(b-1) ≤ c := by omega

-- Capacity t with no residual in a heavy label is excluded by visibility.
theorem good_mark_budget (b t k n : Nat) (hb : 3 ≤ b) (_hk : 2 ≤ k)
    (hn : (b+1)*t+b*(k-1)+2 ≤ n) : b*t+(b-1)*(k-1) < n := by
  have h1 := Nat.mul_le_mul_right t (show b ≤ b+1 by omega)
  have h2 := Nat.mul_le_mul_right (k-1) (show b-1 ≤ b by omega)
  omega

#print axioms Spend.getD_eq
#print axioms spend_exists
#print axioms Pack.getD_eq
#print axioms next_capacity
#print axioms greedy_pack
#print axioms all_units
#print axioms grouped_transfer
#print axioms split_donor
#print axioms split_move
#print axioms unit_slack
#print axioms high_anchor_budget
#print axioms concentrated_step
#print axioms good_mark_budget

end UniformStrong29
