import Std

namespace UniformAdjacent29

-- Capacity is the exact number of b-classes that can fit in a content.
def capacity (b : Nat) (xs : List Nat) : Nat := (xs.map (fun x => x / b)).sum

theorem capacity_bound (b : Nat) (hb : 0 < b) (xs : List Nat) :
    xs.sum <= b * capacity b xs + (b-1) * xs.length := by
  induction xs with
  | nil => simp [capacity]
  | cons x xs ih =>
    have hmod := Nat.mod_lt x hb
    have hdiv := Nat.mod_add_div x b
    simp only [capacity, List.map_cons, List.sum_cons, List.length_cons,
      Nat.mul_add] at ih ⊢
    omega

theorem sufficient_capacity (b t m : Nat) (hb : 0 < b) (xs : List Nat)
    (hn : 0 < xs.length) (hs : xs.sum = b*t+m)
    (hm : (b-1)*(xs.length-1) <= m) : t <= capacity b xs := by
  have h := capacity_bound b hb xs
  have hd : (b-1)*(xs.length-1)+(b-1) = (b-1)*xs.length := by
    have e : xs.length-1+1 = xs.length := by omega
    calc (b-1)*(xs.length-1)+(b-1) = (b-1)*(xs.length-1+1) := by rw [Nat.mul_add,Nat.mul_one]
      _ = (b-1)*xs.length := by rw [e]
  by_cases hc : t <= capacity b xs
  · exact hc
  ·
    have hlt : capacity b xs + 1 <= t := by omega
    have hp := Nat.mul_le_mul_left b hlt
    rw [Nat.mul_add, Nat.mul_one] at hp
    omega

inductive Fits : List Nat → List Nat → Prop where
  | nil : Fits [] []
  | cons {y x : Nat} {ys xs : List Nat} : y <= x → Fits ys xs → Fits (y::ys) (x::xs)

theorem quota_exists (xs : List Nat) (t : Nat) (h : t <= xs.sum) :
    ∃ ys : List Nat, Fits ys xs ∧ ys.sum = t := by
  induction xs generalizing t with
  | nil =>
    simp only [List.sum_nil] at h
    have ht : t = 0 := by omega
    subst t
    exact ⟨[], Fits.nil, rfl⟩
  | cons x xs ih =>
    let y := min x t
    have hy : y <= x := by dsimp [y]; omega
    have hyt : y <= t := by dsimp [y]; omega
    have hz : t-y <= xs.sum := by
      simp only [List.sum_cons] at h
      dsimp [y]
      omega
    obtain ⟨ys, hfit, hsum⟩ := ih (t-y) hz
    exact ⟨y::ys, Fits.cons hy hfit, by simp only [List.sum_cons, hsum]; omega⟩

theorem pack_b_slots (b t m : Nat) (hb : 0 < b) (xs : List Nat)
    (hn : 0 < xs.length) (hs : xs.sum = b*t+m)
    (hm : (b-1)*(xs.length-1) <= m) :
    ∃ ys : List Nat, Fits ys (xs.map (fun x => x/b)) ∧ ys.sum = t :=
  quota_exists _ _ (sufficient_capacity b t m hb xs hn hs hm)

theorem pigeonhole_capacity (xs : List Nat) (h : Nat)
    (hs : (h-1)*xs.length < xs.sum) : ∃ x ∈ xs, h <= x := by
  induction xs with
  | nil => simp at hs
  | cons x xs ih =>
    by_cases hx : h <= x
    · exact ⟨x, by simp, hx⟩
    · have hrest : (h-1)*xs.length < xs.sum := by
        simp only [List.length_cons, List.sum_cons, Nat.mul_add, Nat.mul_one] at hs
        omega
      obtain ⟨z, hz, hh⟩ := ih hrest
      exact ⟨z, by simp [hz], hh⟩

-- Only the order of singleton labels matters, so swapping adjacent positions
-- preserves that order whenever at least one of the exchanged labels is absent.
theorem adjacent_singleton_order {A : Type} (p : A → Bool)
    (u v : List A) (a c : A) (h : p a = false ∨ p c = false) :
    (u ++ [a,c] ++ v).filter p = (u ++ [c,a] ++ v).filter p := by
  rcases h with ha | hc
  · cases hpc : p c <;> simp [List.filter_append, ha, hpc]
  · cases hpa : p a <;> simp [List.filter_append, hc, hpa]

def mass {A : Type} [DecidableEq A] (x : A) (xs : List (Nat × A)) : Nat :=
  (xs.map (fun p => if p.2 = x then p.1 else 0)).sum

theorem mass_append {A : Type} [DecidableEq A] (x : A) (u v : List (Nat × A)) :
    mass x (u ++ v) = mass x u + mass x v := by
  simp [mass, List.sum_append]

theorem equal_weight_swap {A : Type} [DecidableEq A] (x a c : A)
    (w : Nat) (u v : List (Nat × A)) :
    mass x (u ++ [(w,a),(w,c)] ++ v) = mass x (u ++ [(w,c),(w,a)] ++ v) := by
  by_cases ha : a=x <;> by_cases hc : c=x <;> simp [mass, List.sum_append,ha,hc] <;> omega

theorem unit_transfer {A : Type} [DecidableEq A] (x a c : A)
    (b : Nat) (hb : 1 <= b) (u v : List (Nat × A)) :
    mass x (u ++ [(b,a),(1,c)] ++ v) + (if c=x then b-1 else 0) =
    mass x (u ++ [(b,c),(1,a)] ++ v) + (if a=x then b-1 else 0) := by
  by_cases ha : a=x <;> by_cases hc : c=x <;> simp [mass,List.sum_append,ha,hc] <;> omega

theorem merged_transfer {A : Type} [DecidableEq A] (x a c : A)
    (b : Nat) (hb : 1 <= b) (u v : List (Nat × A)) :
    mass x (u ++ [(b,a),(1,a),(2,c)] ++ v) + (if c=x then b-1 else 0) =
    mass x (u ++ [(b,c),(1,c),(2,a)] ++ v) + (if a=x then b-1 else 0) := by
  by_cases ha : a=x <;> by_cases hc : c=x <;> simp [mass,List.sum_append,ha,hc] <;> omega

theorem merged_equal_other {A : Type} [DecidableEq A] (x a c : A)
    (b : Nat) (u v : List (Nat × A)) :
    mass x (u ++ [(1,a),(b,a),(b+1,c)] ++ v) =
    mass x (u ++ [(1,c),(b,c),(b+1,a)] ++ v) := by
  by_cases ha : a=x <;> by_cases hc : c=x <;> simp [mass,List.sum_append,ha,hc] <;> omega

-- Complete list of adjacent overlap types with no common unit slot.
theorem zero_stock (a a' q r e m t : Nat)
    (ha : a' <= a) (ha2 : a <= 2) (hr : r+a'=q+a)
    (he : e+a+q=t) (hm : 2+q=m+a') (ht : t+1<=m) :
    (m=t+1 ∧ a=0 ∧ a'=0 ∧ q=t-1 ∧ r=q ∧ e=1) ∨
    (m=t+1 ∧ a=1 ∧ a'=0 ∧ q=t-1 ∧ r=t ∧ e=0) ∨
    (m=t+2 ∧ a=0 ∧ a'=0 ∧ q=t ∧ r=t ∧ e=0) := by omega

theorem ordinary_merged_budget (b t k m : Nat) (_hb : 2<=b) (ht : 2<=t)
    (hk : 2<=k) (hm : b*(k-1)+3<=m) : b*k+1 <= b*t+m-b-1 := by
  have h1 := Nat.mul_le_mul_left b ht
  have h2 : b*(k-1)+b=b*k := by
    have e : k-1+1=k := by omega
    calc b*(k-1)+b = b*(k-1+1) := by rw [Nat.mul_add,Nat.mul_one]
      _ = b*k := by rw [e]
  simp only [Nat.mul_succ, Nat.mul_zero, Nat.zero_add] at h1
  omega

theorem high_merged_budget (b t k m : Nat) (hb : 2<=b) (hk : 2<=k)
    (hm : b*(k-1)+3<=m) (hsmall : m+3<=2*t) :
    (2*b-1)*k+1 <= b*t+m-b-1 := by
  have h1 := Nat.mul_le_mul_right (k-1) hb
  have h2 : 2*(k-1)+2=2*k := by omega
  have ht : k+2<=t := by omega
  have h3 := Nat.mul_le_mul_left b ht
  rw [Nat.mul_add] at h3
  have h4 : b*(k-1)+b=b*k := by
    have e : k-1+1=k := by omega
    calc b*(k-1)+b = b*(k-1+1) := by rw [Nat.mul_add,Nat.mul_one]
      _ = b*k := by rw [e]
  have h5 := Nat.mul_le_mul_right k (show 2*b-1<=2*b by omega)
  rw [Nat.mul_assoc] at h5
  have h6 : b*2=2*b := Nat.mul_comm ..
  omega

theorem reserve_units_budget (b k s q : Nat) (hb : 1<=b) (hs : 1<=s)
    (hsk : s<=k) (hq : b*(k-1)+1<=q) :
    s<=q ∧ (b-1)*(s-1)<=q-s := by
  have h1 := Nat.mul_le_mul_left b (show s-1<=k-1 by omega)
  have h2 : (b-1)*(s-1)+(s-1)=b*(s-1) := by
    have e : b-1+1=b := by omega
    calc (b-1)*(s-1)+(s-1) = (b-1+1)*(s-1) := by rw [Nat.add_mul,Nat.one_mul]
      _ = b*(s-1) := by rw [e]
  omega

theorem reserve_after_swap (b k s m a : Nat) (hb : 1<=b) (hs : 1<=s)
    (hsk : s<=k) (hm : b*(k-1)+3<=m) : (b-1)*(s-1)<=m-3+a := by
  have h1 := Nat.mul_le_mul_left (b-1) (show s-1<=k-1 by omega)
  have h2 := Nat.mul_le_mul_right (k-1) (show b-1<=b by omega)
  omega

#print axioms capacity_bound
#print axioms sufficient_capacity
#print axioms quota_exists
#print axioms pack_b_slots
#print axioms pigeonhole_capacity
#print axioms adjacent_singleton_order
#print axioms equal_weight_swap
#print axioms unit_transfer
#print axioms merged_transfer
#print axioms merged_equal_other
#print axioms zero_stock
#print axioms ordinary_merged_budget
#print axioms high_merged_budget
#print axioms reserve_units_budget
#print axioms reserve_after_swap

end UniformAdjacent29
