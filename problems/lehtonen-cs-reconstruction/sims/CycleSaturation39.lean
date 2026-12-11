import Std

namespace CycleSaturation39

abbrev Vec (d : Nat) := Fin d → Nat

def add {d : Nat} (a b : Vec d) : Vec d := fun i => a i + b i

def zero {d : Nat} : Vec d := fun _ => 0

def shift {S : Type} {d : Nat} (t : S × Vec d) (q : Vec d) : S × Vec d :=
  (t.1, add t.2 q)

theorem shift_zero {S : Type} {d : Nat} (t : S × Vec d) : shift t zero = t := by
  rcases t with ⟨s,a⟩
  change (s, add a zero) = (s,a)
  congr 1

theorem shift_add {S : Type} {d : Nat} (t : S × Vec d) (p q : Vec d) :
    shift (shift t p) q = shift t (add p q) := by
  rcases t with ⟨s,a⟩
  change (s, add (add a p) q) = (s, add a (add p q))
  congr 1
  funext i
  exact Nat.add_assoc (a i) (p i) (q i)

theorem shift_comm {S : Type} {d : Nat} (t : S × Vec d) (p q : Vec d) :
    shift (shift t p) q = shift (shift t q) p := by
  rw [shift_add, shift_add]
  congr 1
  funext i
  exact Nat.add_comm (p i) (q i)

/-- Parallel addition is derived from three translated edges. -/
theorem parallel_add {S : Type} {d : Nat} (R : (S × Vec d) → (S × Vec d) → Prop)
    (hs : ∀ a b, R a b → R b a)
    (ht : ∀ a b c, R a b → R b c → R a c)
    (hshift : ∀ a b q, R a b → R (shift a q) (shift b q))
    (x y : S × Vec d) (p q p' q' : Vec d)
    (h0 : R x y) (h1 : R (shift x p) (shift y q))
    (h2 : R (shift x p') (shift y q')) :
    R (shift x (add p p')) (shift y (add q q')) := by
  have A := hshift _ _ p' h1
  have B := hs _ _ (hshift _ _ (add q p') h0)
  have C := hshift _ _ q h2
  rw [shift_add, shift_add] at A
  rw [shift_comm x p' q, shift_comm y q' q, shift_add, shift_add] at C
  exact ht _ _ _ A (ht _ _ _ B C)

def sumV {d : Nat} : List (Vec d) → Vec d
  | [] => zero
  | p :: ps => add p (sumV ps)

/-- Zero increments plus single increments generate every finite
    parallel combination, with repetitions allowed. -/
theorem all_parallel {S : Type} {d : Nat} (R : (S × Vec d) → (S × Vec d) → Prop)
    (hs : ∀ a b, R a b → R b a)
    (ht : ∀ a b c, R a b → R b c → R a c)
    (hshift : ∀ a b q, R a b → R (shift a q) (shift b q))
    (x y : S × Vec d) (h0 : R x y) (ps : List (Vec d × Vec d))
    (h : ∀ pq ∈ ps, R (shift x pq.1) (shift y pq.2)) :
    R (shift x (sumV (ps.map Prod.fst))) (shift y (sumV (ps.map Prod.snd))) := by
  induction ps with
  | nil => simpa [sumV, shift_zero] using h0
  | cons pq ps ih =>
    have hp := h pq (by simp)
    have ht' := ih (fun ab hab => h ab (by simp [hab]))
    simp only [List.map_cons, sumV]
    exact parallel_add R hs ht hshift x y _ _ _ _ h0 hp ht'

/-- Coordinatewise least-common-multiple exponent controls every
    translated overlap of two rewriting rules. -/
theorem overlap (a b x : Nat) (ha : a ≤ x) (hb : b ≤ x) :
    x-a = (max a b-a)+(x-max a b) ∧
    x-b = (max a b-b)+(x-max a b) := by omega

theorem overlap_vec {d : Nat} (a b x : Vec d)
    (ha : ∀ i, a i ≤ x i) (hb : ∀ i, b i ≤ x i) :
    (fun i => x i-a i) = add (fun i => max (a i) (b i)-a i) (fun i => x i-max (a i) (b i)) ∧
    (fun i => x i-b i) = add (fun i => max (a i) (b i)-b i) (fun i => x i-max (a i) (b i)) := by
  constructor <;> funext i
  · exact (overlap (a i) (b i) (x i) (ha i) (hb i)).1
  · exact (overlap (a i) (b i) (x i) (ha i) (hb i)).2

/-- Integer packing into common-multiple batches loses less than one
    batch from each stock. -/
theorem floor_capacity (a g w : Nat) (hg : 0 < g) :
    a*w ≤ (a/g)*(g*w)+(g*w-w) := by
  have hr : a%g ≤ g-1 := by have := Nat.mod_lt a hg; omega
  have hm := Nat.mul_le_mul_right w hr
  have eq : a*w = (a/g)*(g*w)+(a%g)*w := by
    calc
      a*w = (a%g+g*(a/g))*w := by rw [Nat.mod_add_div]
      _ = (a/g)*(g*w)+(a%g)*w := by
        rw [Nat.add_mul]
        ac_rfl
  have hgw : (g-1)*w = g*w-w := by simpa using Nat.sub_mul g 1 w
  rw [hgw] at hm
  omega

/-- Reserve arithmetic: largest coordinate leaves enough balanced padding
    whenever total mass is at least k times the fixed stock buffer. -/
theorem reserve_budget (N k C x : Nat) (hk : 0 < k)
    (hN : k*C ≤ N) (hx : N ≤ k*x) (hxN : x ≤ N) :
    N-x ≤ N-C := by
  have hmul : k*C ≤ k*x := Nat.le_trans hN hx
  have hc : C ≤ x := by
    by_cases h : C ≤ x
    · exact h
    · have hlt : x < C := by omega
      have := Nat.mul_lt_mul_of_pos_left hlt hk
      omega
  omega

/-- A scalar stock reserve suffices for every residue path. -/
theorem lift_reserve (R P L q : Nat) (_hP : 0 < P) (hL : q < L/P) :
    R+q ≤ R+(L/P-1) := by omega

/-- Any total demand no larger than total stock can be split greedily. -/
theorem split_capacity (caps : List Nat) (q : Nat) (h : q ≤ caps.sum) :
    ∃ used : List Nat, used.length = caps.length ∧ used.sum = q ∧
      ∀ i (hi : i < used.length) (hj : i < caps.length), used[i] ≤ caps[i] := by
  induction caps generalizing q with
  | nil =>
    have : q=0 := by simp at h; omega
    subst q
    exact ⟨[], rfl, rfl, by simp⟩
  | cons a as ih =>
    have hrest : q-min q a ≤ as.sum := by simp at h; omega
    obtain ⟨us,hlen,hsum,hcap⟩ := ih (q-min q a) hrest
    refine ⟨min q a :: us, ?_, ?_, ?_⟩
    · simp [hlen]
    · simp [hsum]; omega
    · intro i hi hj
      cases i with
      | zero => exact Nat.min_le_right q a
      | succ i =>
        simp only [List.getElem_cons_succ]
        exact hcap i (by simp at hi; omega) (by simp at hj; omega)

#print axioms shift_zero
#print axioms shift_add
#print axioms shift_comm
#print axioms parallel_add
#print axioms all_parallel
#print axioms overlap
#print axioms overlap_vec
#print axioms floor_capacity
#print axioms reserve_budget
#print axioms lift_reserve
#print axioms split_capacity
end CycleSaturation39
