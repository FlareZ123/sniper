import Recurrence34

namespace AntiRamseyParity34
open AntiRamseyRecurrence34

def deg (f : Colouring) (c : Col) (V : List Nat) (v : Nat) : Nat :=
  (V.filter (fun x => decide (x ≠ v ∧ f v x = c))).length

def degSum (f : Colouring) (c : Col) (V : List Nat) : Nat :=
  (V.map (deg f c V)).sum

theorem sum_add (V : List Nat) (a b : Nat → Nat) :
    (V.map (fun x => a x + b x)).sum = (V.map a).sum + (V.map b).sum := by
  induction V with
  | nil => rfl
  | cons x xs ih => simp [ih]; omega

theorem sum_congr_mem (V : List Nat) (a b : Nat → Nat) (h : ∀ x ∈ V, a x = b x) :
    (V.map a).sum = (V.map b).sum := by
  induction V with
  | nil => rfl
  | cons x xs ih =>
    simp [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem sum_indicator (V : List Nat) (p : Nat → Bool) :
    (V.map (fun x => if p x then 1 else 0)).sum = (V.filter p).length := by
  induction V with
  | nil => rfl
  | cons x xs ih => by_cases h : p x = true <;> simp [h,ih] <;> omega

theorem deg_self_cons (f : Colouring) (c : Col) (v : Nat) (W : List Nat) :
    deg f c (v::W) v = deg f c W v := by simp [deg]

theorem deg_other_cons (f : Colouring) (c : Col) (v x : Nat) (W : List Nat)
    (h : x ≠ v) : deg f c (v::W) x = deg f c W x + (if f x v = c then 1 else 0) := by
  have hh : v ≠ x := Ne.symm h
  by_cases he : f x v = c <;> simp [deg,hh,he]

theorem degSum_cons (f : Colouring) (hf : Symmetric f) (c : Col) (v : Nat)
    (W : List Nat) (hv : v ∉ W) :
    degSum f c (v::W) = degSum f c W + 2 * deg f c W v := by
  simp only [degSum,List.map_cons,List.sum_cons,deg_self_cons]
  have he : (W.map (deg f c (v::W))).sum =
      (W.map (fun x => deg f c W x + (if f x v = c then 1 else 0))).sum := by
    apply sum_congr_mem
    intro x hx
    apply deg_other_cons
    intro hh; subst x; exact hv hx
  rw [he,sum_add]
  have hi : (W.map (fun x => if f x v = c then 1 else 0)).sum = deg f c W v := by
    unfold deg
    rw [← sum_indicator W (fun x => decide (x ≠ v ∧ f v x = c))]
    apply sum_congr_mem
    intro x hx
    have hne : x ≠ v := by intro hh; subst x; exact hv hx
    simp [hne,hf x v]
  omega

theorem degree_sum_even (f : Colouring) (hf : Symmetric f) (c : Col)
    (V : List Nat) (hn : V.Nodup) : ∃ e : Nat, degSum f c V = 2*e := by
  induction V with
  | nil => exact ⟨0,rfl⟩
  | cons v W ih =>
    rw [List.nodup_cons] at hn
    obtain ⟨e,he⟩ := ih hn.2
    exact ⟨e+deg f c W v,by rw [degSum_cons f hf c v W hn.1,he];omega⟩

theorem deg_nonN (f : Colouring) (c : Col) (v : Nat) (W : List Nat) (hv : v ∉ W) :
    deg f c (v::W) v + (nonN f v c W).length = W.length := by
  rw [deg_self_cons]
  induction W with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ≠ v := by intro he; subst x; exact hv (by simp)
    have hv' : v ∉ xs := fun hm => hv (by simp [hm])
    have hh := ih hv'
    by_cases he : f v x = c <;> simp [deg,nonN,hx,he] at hh ⊢ <;> omega

theorem degree_sum_const (f : Colouring) (c : Col) (V : List Nat) (d : Nat)
    (h : ∀ v ∈ V, deg f c V v = d) : degSum f c V = V.length*d := by
  unfold degSum
  rw [sum_congr_mem V (deg f c V) (fun _ => d) h]
  clear h f c
  induction V with
  | nil => simp
  | cons x xs ih =>
    simp [Nat.succ_mul,ih,Nat.add_comm]

theorem deg_perm (f : Colouring) (c : Col) (V W : List Nat) (v : Nat)
    (h : V.Perm W) : deg f c V v = deg f c W v :=
  (h.filter _).length_eq

theorem equal_nonN (f : Colouring) (v : Nat) (W : List Nat) (t : Threshold)
    (hW : (v::W).Nodup) (ht : ∀ c, 0<t c) (hg : validOn f (v::W) t)
    (a b c : Nat) (h0 : Bound (lower t 0) a) (h1 : Bound (lower t 1) b)
    (h2 : Bound (lower t 2) c) (hf : Symmetric f) (he : 2*W.length=a+b+c) :
    (nonN f v 0 W).length=a ∧ (nonN f v 1 W).length=b ∧ (nonN f v 2 W).length=c := by
  rw [List.nodup_cons] at hW
  have b0 := h0 f hf (nonN f v 0 W) (hW.2.filter _) (nonN_valid f v W t hW.1 ht hg 0)
  have b1 := h1 f hf (nonN f v 1 W) (hW.2.filter _) (nonN_valid f v W t hW.1 ht hg 1)
  have b2 := h2 f hf (nonN f v 2 W) (hW.2.filter _) (nonN_valid f v W t hW.1 ht hg 2)
  have h := nonN_length_sum f v W
  omega

-- Equality in the non-neighbour bound at odd order can force an odd regular colour.
theorem parity_bound (t : Threshold) (a b c n d : Nat) (ht : ∀ i, 0<t i)
    (h0 : Bound (lower t 0) a) (h1 : Bound (lower t 1) b) (h2 : Bound (lower t 2) c)
    (hs : a+b+c=2*n) (hd : a+d=n) (hodd : (n+1)*d % 2 = 1) : Bound t n := by
  intro f hf V hn hg
  have hh := recur_non t a b c ht h0 h1 h2 f hf V hn hg
  have hlen : V.length ≤ n+1 := by omega
  by_cases hbad : V.length ≤ n
  · exact hbad
  have hlen' : V.length=n+1 := by omega
  have hreg : ∀ v ∈ V, deg f 0 V v=d := by
    intro v hv
    let W := V.erase v
    have p : V.Perm (v::W) := List.perm_cons_erase hv
    have hnd := p.nodup_iff.mp hn
    have hW : v ∉ W := (List.nodup_cons.mp hnd).1
    have hgood : validOn f (v::W) t := by
      intro j S hS hm hl hp
      exact hg j S hS (fun x hx => p.mem_iff.mpr (hm x hx)) hl hp
    have hwlen : W.length=n := by
      have hp := p.length_eq
      simp at hp
      omega
    have hEq := equal_nonN f v W t hnd ht hgood a b c h0 h1 h2 hf (by omega)
    have hDeg := deg_nonN f 0 v W hW
    have hperm := deg_perm f 0 V (v::W) v p
    omega
  obtain ⟨e,he⟩ := degree_sum_even f hf 0 V hn
  have hdg := degree_sum_const f 0 V d hreg
  rw [hlen'] at hdg
  omega

-- Consequence of F554 <=14 and the previous exact table premises.
theorem upper6_67 (h554 : Bound (triple 5 5 4) 14)
    (h356 : Bound (triple 3 5 6) 10) (h446 : Bound (triple 4 4 6) 12)
    (h366 : Bound (triple 3 6 6) 12) : Bound (triple 6 6 6) 67 := by
  have h455 := swap01 5 4 5 14 (swap12 5 5 4 14 h554)
  have h555 := upper5_22 h554
  have h456 : Bound (triple 4 5 6) 19 := recur_triple 4 5 6 10 12 14
    (by decide) (by decide) (by decide) h356 h446 h455
  have h466 : Bound (triple 4 6 6) 26 := recur_triple 4 6 6 12 19 19
    (by decide) (by decide) (by decide) h366 h456 (swap12 4 5 6 19 h456)
  have h556 : Bound (triple 5 5 6) 30 := by
    apply parity_bound (triple 5 5 6) 19 19 22 30 11 (triple_pos 5 5 6 (by decide) (by decide) (by decide))
    · simpa [lower0] using h456
    · simpa [lower1] using swap01 4 5 6 19 h456
    · simpa [lower2] using h555
    · decide
    · decide
    · decide
  have h566 : Bound (triple 5 6 6) 44 := recur_triple 5 6 6 26 30 30
    (by decide) (by decide) (by decide) h466 h556 (swap12 5 5 6 30 h556)
  exact recur_triple 6 6 6 44 44 44 (by decide) (by decide) (by decide) h566
    (swap01 5 6 6 44 h566) (swap12 6 5 6 44 (swap01 5 6 6 44 h566))

#print axioms degree_sum_even
#print axioms parity_bound
#print axioms upper6_67
end AntiRamseyParity34
