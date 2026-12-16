import Std

namespace PropertyOReverse86

def weight (d : Nat) : Nat := if d = 0 then 5 else if d = 1 then 1 else 0
def zero (d : Nat) : Nat := if d = 0 then 1 else 0

def descents : List Nat -> Nat
  | a :: b :: xs => (if b < a then 1 else 0) + descents (b :: xs)
  | _ => 0

theorem weight_reverse (d : Nat) (hd : d <= 3) :
    weight d + weight (3-d) = 1 + 4*(zero d + zero (3-d)) := by
  have h : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 := by omega
  rcases h with h | h | h | h <;> subst d <;> decide

theorem rank_reverse (n a b : Nat) (ha : a < n) (hb : b < n) (hne : a ≠ b) :
    (if b < a then 1 else 0) + (if n-1-b < n-1-a then 1 else 0) = (1:Nat) := by
  split <;> split <;> omega

theorem descents_reverse (n a b c d : Nat) (ha : a < n) (hb : b < n)
    (hc : c < n) (hd : d < n) (hab : a ≠ b) (hbc : b ≠ c) (hcd : c ≠ d) :
    descents [a,b,c,d] + descents [n-1-a,n-1-b,n-1-c,n-1-d] = 3 := by
  have h1 := rank_reverse n a b ha hb hab
  have h2 := rank_reverse n b c hb hc hbc
  have h3 := rank_reverse n c d hc hd hcd
  simp [descents]
  omega

theorem total_reverse (ds : List Nat) (h : ∀ d ∈ ds, d <= 3) :
    (ds.map weight).sum + (ds.map fun d => weight (3-d)).sum =
    ds.length + 4*((ds.map zero).sum + (ds.map fun d => zero (3-d)).sum) := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    have hd := weight_reverse d (h d (by simp))
    have ht := ih (fun d hd => h d (by simp [hd]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem local_three (m a ar t tr : Nat) (hm : m <= 27)
    (hf : 18 <= t) (hr : 18 <= tr) (hid : t+tr = m+4*(a+ar)) :
    3 <= a+ar := by omega

theorem sum_lower (xs : List Nat) (h : ∀ x ∈ xs, 3 <= x) :
    3*xs.length <= xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.sum_cons]
    omega

theorem aggregate_impossible (m N : Nat) (xs : List Nat) (hN : 0 < N)
    (hlen : xs.length = N) (hm : m <= 27)
    (hlocal : ∀ x ∈ xs, 3 <= x)
    (hcount : 12*xs.sum = m*N) : False := by
  have hs := sum_lower xs hlocal
  rw [hlen] at hs
  have h1 : m*N <= 27*N := Nat.mul_le_mul_right N hm
  omega

structure Row where
  desc : List Nat
  deriving Repr

def Row.t (r : Row) := (r.desc.map weight).sum
def Row.tr (r : Row) := (r.desc.map fun d => weight (3-d)).sum
def Row.a (r : Row) := (r.desc.map zero).sum + (r.desc.map fun d => zero (3-d)).sum

theorem four_lower (m : Nat) (rows : List Row) (hn : rows ≠ [])
    (hsize : ∀ r ∈ rows, r.desc.length = m)
    (hvalid : ∀ r ∈ rows, ∀ d ∈ r.desc, d <= 3)
    (hcover : ∀ r ∈ rows, 18 <= r.t ∧ 18 <= r.tr)
    (hcount : 12*(rows.map Row.a).sum = m*rows.length) : 28 <= m := by
  apply Classical.byContradiction
  intro h
  have hm : m <= 27 := by omega
  have hN : 0 < rows.length := List.length_pos_iff.mpr hn
  have hloc : ∀ x ∈ rows.map Row.a, 3 <= x := by
    intro x hx
    obtain ⟨r, hr, hxr⟩ := List.mem_map.mp hx
    subst x
    have he := total_reverse r.desc (hvalid r hr)
    rw [hsize r hr] at he
    exact local_three m _ 0 r.t r.tr hm (hcover r hr).1 (hcover r hr).2 (by simpa [Row.t, Row.tr, Row.a] using he)
  exact aggregate_impossible m rows.length _ hN (by simp) hm hloc hcount

#print axioms weight_reverse
#print axioms descents_reverse
#print axioms total_reverse
#print axioms local_three
#print axioms aggregate_impossible
#print axioms four_lower

def rankSwap (x y : Bool) (v : Nat) : Nat :=
  if v = 0 then if x then 1 else 0 else
  if v = 1 then if x then 0 else 1 else
  if v = 2 then if y then 3 else 2 else
  if v = 3 then if y then 2 else 3 else v

def cost (x y : Bool) (e : List Nat) : Nat := weight (descents (e.map (rankSwap x y)))
def contrast (f : Bool → Bool → Nat) : Int :=
  (f false false : Int) - f true false - f false true + f true true

theorem own_contrast : contrast (fun x y => cost x y [0,1,2,3]) = 3 := by decide

theorem pair01_comparison (u v : Nat) (y : Bool)
    (h : ¬ (u = 0 ∧ v = 1) ∧ ¬ (u = 1 ∧ v = 0)) :
    (rankSwap false y u < rankSwap false y v) ↔
    (rankSwap true y u < rankSwap true y v) := by
  cases y <;>
  by_cases hu0 : u = 0 <;> by_cases hu1 : u = 1 <;>
  by_cases hu2 : u = 2 <;> by_cases hu3 : u = 3 <;>
  by_cases hv0 : v = 0 <;> by_cases hv1 : v = 1 <;>
  by_cases hv2 : v = 2 <;> by_cases hv3 : v = 3 <;>
  simp_all [rankSwap] <;> omega

theorem pair23_comparison (u v : Nat) (x : Bool)
    (h : ¬ (u = 2 ∧ v = 3) ∧ ¬ (u = 3 ∧ v = 2)) :
    (rankSwap x false u < rankSwap x false v) ↔
    (rankSwap x true u < rankSwap x true v) := by
  cases x <;>
  by_cases hu0 : u = 0 <;> by_cases hu1 : u = 1 <;>
  by_cases hu2 : u = 2 <;> by_cases hu3 : u = 3 <;>
  by_cases hv0 : v = 0 <;> by_cases hv1 : v = 1 <;>
  by_cases hv2 : v = 2 <;> by_cases hv3 : v = 3 <;>
  simp_all [rankSwap] <;> omega

theorem descents_map_congr (e : List Nat) (r s : Nat → Nat)
    (h : ∀ u ∈ e, ∀ v ∈ e, r u < r v ↔ s u < s v) :
    descents (e.map r) = descents (e.map s) := by
  induction e with
  | nil => rfl
  | cons u rest ih =>
    cases rest with
    | nil => rfl
    | cons v tail =>
      have h' := ih (fun a ha b hb => h a (by simp [ha]) b (by simp [hb]))
      have hcmp := h v (by simp) u (by simp)
      simp only [List.map_cons, descents]
      simp only [List.map_cons] at h'
      simp [h', hcmp]

theorem missing01 (e : List Nat) (h : 0 ∉ e ∨ 1 ∉ e) (y : Bool) :
    cost false y e = cost true y e := by
  unfold cost
  congr 1
  apply descents_map_congr
  intro u hu v hv
  apply pair01_comparison
  rcases h with h | h <;> constructor <;> intro he
  all_goals rcases he with ⟨he1,he2⟩; subst u; subst v; contradiction

theorem missing23 (e : List Nat) (h : 2 ∉ e ∨ 3 ∉ e) (x : Bool) :
    cost x false e = cost x true e := by
  unfold cost
  congr 1
  apply descents_map_congr
  intro u hu v hv
  apply pair23_comparison
  rcases h with h | h <;> constructor <;> intro he
  all_goals rcases he with ⟨he1,he2⟩; subst u; subst v; contradiction

theorem other_contrast (e : List Nat) (h : 0 ∉ e ∨ 1 ∉ e ∨ 2 ∉ e ∨ 3 ∉ e) :
    contrast (fun x y => cost x y e) = 0 := by
  rcases h with h | h | h | h
  · have h0 := missing01 e (Or.inl h) false
    have h1 := missing01 e (Or.inl h) true
    simp only [contrast]; omega
  · have h0 := missing01 e (Or.inr h) false
    have h1 := missing01 e (Or.inr h) true
    simp only [contrast]; omega
  · have h0 := missing23 e (Or.inl h) false
    have h1 := missing23 e (Or.inl h) true
    simp only [contrast]; omega
  · have h0 := missing23 e (Or.inr h) false
    have h1 := missing23 e (Or.inr h) true
    simp only [contrast]; omega

def total (es : List (List Nat)) (x y : Bool) : Nat := (es.map (cost x y)).sum

theorem total_contrast_zero (es : List (List Nat))
    (h : ∀ e ∈ es, 0 ∉ e ∨ 1 ∉ e ∨ 2 ∉ e ∨ 3 ∉ e) :
    contrast (total es) = 0 := by
  induction es with
  | nil => decide
  | cons e es ih =>
    have he := other_contrast e (h e (by simp))
    have ht := ih (fun f hf => h f (by simp [hf]))
    simp only [contrast] at he ht ⊢
    simp only [total, List.map_cons, List.sum_cons]
    unfold total at ht
    omega

theorem isolated_four (es : List (List Nat))
    (h : ∀ e ∈ es, 0 ∉ e ∨ 1 ∉ e ∨ 2 ∉ e ∨ 3 ∉ e) :
    contrast (total ([0,1,2,3] :: es)) = 3 := by
  have h1 := own_contrast
  have h2 := total_contrast_zero es h
  simp only [contrast] at h1 h2 ⊢
  simp only [total, List.map_cons, List.sum_cons]
  unfold total at h2
  omega

#print axioms own_contrast
#print axioms descents_map_congr
#print axioms missing01
#print axioms missing23
#print axioms isolated_four

end PropertyOReverse86
