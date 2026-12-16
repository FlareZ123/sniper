import Std

namespace HalasiPath39

def Good (B : Nat) : Nat → Nat → Prop
  | 0, x => x = 0
  | m+1, x => x % B ≤ 1 ∧ Good B m (x / B)

theorem sum_le_len (xs : List Nat) (h : ∀ x ∈ xs, x ≤ 1) : xs.sum ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons]
    omega

theorem bit_average (xs : List Nat) (b : Nat) (hb : b ≤ 1)
    (h : ∀ x ∈ xs, x ≤ 1) (hs : xs.sum = xs.length * b) : ∀ x ∈ xs, x = b := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 1 := fun y hy => h y (by simp [hy])
    have hh := sum_le_len xs ht
    have hb' : b = 0 ∨ b = 1 := by omega
    have he : x = b ∧ xs.sum = xs.length * b := by
      rcases hb' with h0|h1
      · subst b; simp at hs ⊢; omega
      · subst b; simp at hs ⊢; omega
    intro y hy
    rcases List.mem_cons.mp hy with hy|hy
    · exact hy.trans he.1
    · exact ih ht he.2 y hy

theorem sum_decompose (B : Nat) (xs : List Nat) :
    xs.sum = (xs.map (· % B)).sum + B * (xs.map (· / B)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.map_cons, Nat.mul_add]
    have hx := Nat.mod_add_div x B
    omega

theorem no_average (B m : Nat) (hB : 1 < B) (xs : List Nat) (d : Nat)
    (hx : ∀ x ∈ xs, Good B m x) (hd : Good B m d)
    (hlen : xs.length < B) (hs : xs.sum = xs.length*d) : ∀ x ∈ xs, x = d := by
  induction m generalizing xs d with
  | zero =>
    intro x h
    exact (hx x h).trans (Eq.symm hd)
  | succ m ih =>
    change d % B ≤ 1 ∧ Good B m (d / B) at hd
    have hr : ∀ x ∈ xs, x % B ≤ 1 := fun x h => (hx x h).1
    have hq : ∀ x ∈ xs, Good B m (x / B) := fun x h => (hx x h).2
    let rs := xs.map (· % B)
    let qs := xs.map (· / B)
    have hrs : ∀ x ∈ rs, x ≤ 1 := by
      intro x h
      obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
      exact hr y hy
    have hrl : rs.length = xs.length := List.length_map _
    have hql : qs.length = xs.length := List.length_map _
    have hrslt : rs.sum < B := by
      have h := sum_le_len rs hrs
      omega
    have hdl : xs.length * (d % B) < B := by
      have h := Nat.mul_le_mul_left xs.length hd.1
      simpa using Nat.lt_of_le_of_lt h (by simpa using hlen)
    have hdec := sum_decompose B xs
    change xs.sum = rs.sum + B * qs.sum at hdec
    have hddec := Nat.mod_add_div d B
    have hmul : xs.length * d = xs.length * (d % B) + B * (xs.length * (d / B)) := by
      calc
        xs.length * d = xs.length * (d % B + B * (d / B)) := by rw [hddec]
        _ = _ := by rw [Nat.mul_add]; ac_rfl
    have he : rs.sum + B * qs.sum = xs.length * (d % B) + B * (xs.length * (d / B)) := by omega
    have hem := congrArg (· % B) he
    rw [Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt hrslt, Nat.mod_eq_of_lt hdl] at hem
    have heq : qs.sum = qs.length * (d / B) := by
      rw [← hem] at he
      have h := Nat.add_left_cancel he
      rw [hql]
      exact Nat.mul_left_cancel (by omega) h
    have hrall := bit_average rs (d % B) hd.1 hrs (by rw [hrl]; exact hem)
    have hqall := ih qs (d / B) (by
      intro x h
      obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
      exact hq y hy) hd.2 (by omega) heq
    intro x h
    have hrx := hrall (x % B) (List.mem_map.mpr ⟨x,h,rfl⟩)
    have hqx := hqall (x / B) (List.mem_map.mpr ⟨x,h,rfl⟩)
    have hxx := Nat.mod_add_div x B
    rw [hrx, hqx] at hxx
    exact hxx.symm.trans hddec

end HalasiPath39
#print axioms HalasiPath39.no_average
