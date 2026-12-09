import Std

namespace WeightedCritical23

/- The finite exact core of the weighted amplification and the
   near-collision composition transfer. Analytic PF and asymptotic
   statements are separate in the manuscript. -/

def choices : Nat → List (List Bool)
  | 0 => [[]]
  | r+1 => (choices r).map (false :: ·) ++ (choices r).map (true :: ·)

def mass (u v : Nat) : List Bool → Nat
  | [] => 1
  | b :: bs => (if b then v else u) * mass u v bs

theorem sum_mul_map (a : Nat) (xs : List Nat) :
    (xs.map (a * ·)).sum = a * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem choices_mass (u v r : Nat) :
    ((choices r).map (mass u v)).sum = (u+v)^r := by
  induction r with
  | zero => rfl
  | succ r ih =>
    simp only [choices, List.map_append, List.sum_append, List.map_map]
    change ((choices r).map (fun bs => u * mass u v bs)).sum +
      ((choices r).map (fun bs => v * mass u v bs)).sum = (u+v)^(r+1)
    have hu := sum_mul_map u ((choices r).map (mass u v))
    have hv := sum_mul_map v ((choices r).map (mass u v))
    simp only [List.map_map, Function.comp_def] at hu hv
    rw [hu, hv, ih, ← Nat.add_mul, Nat.pow_succ, Nat.mul_comm]

def inflate (B : Nat) (r : Nat) (flag : Bool) : Nat := r + if flag then B else 0

def decode (B t : Nat) : Nat × Bool := if B < t then (t-B, true) else (t,false)

theorem inflate_decode (B r : Nat) (flag : Bool) (hr : 0 < r ∧ r ≤ B) :
    decode B (inflate B r flag) = (r,flag) := by
  cases flag <;> simp [inflate, decode] at * <;> omega

/- Shift from a long coordinate b to a short coordinate a in multiples
   of K+1. The output recovers both the short input and the choice. -/
def transfer (K a b j : Nat) : Nat × Nat :=
  (a + (K+1)*j, b - (K+1)*j)

theorem transfer_sum (K a b j : Nat) (h : (K+1)*j ≤ b) :
    (transfer K a b j).1 + (transfer K a b j).2 = a+b := by
  simp [transfer]
  omega

theorem transfer_mod (K a b j : Nat) (ha : a ≤ K) :
    (transfer K a b j).1 % (K+1) = a := by
  simp only [transfer, Nat.add_mod, Nat.mul_mod_right, Nat.add_zero,
    Nat.mod_mod]
  exact Nat.mod_eq_of_lt (by omega)

theorem transfer_div (K a b j : Nat) (ha : a ≤ K) :
    (transfer K a b j).1 / (K+1) = j := by
  change (a+(K+1)*j)/(K+1)=j
  rw [Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega), Nat.zero_add]

theorem transfer_injective (K a b j a' b' j' : Nat)
    (ha : a ≤ K) (ha' : a' ≤ K)
    (hb : (K+1)*j ≤ b) (hb' : (K+1)*j' ≤ b')
    (h : transfer K a b j = transfer K a' b' j') :
    a=a' ∧ b=b' ∧ j=j' := by
  have hm := congrArg (fun p : Nat × Nat => p.1 % (K+1)) h
  rw [transfer_mod K a b j ha, transfer_mod K a' b' j' ha'] at hm
  have hd := congrArg (fun p : Nat × Nat => p.1 / (K+1)) h
  rw [transfer_div K a b j ha, transfer_div K a' b' j' ha'] at hd
  have hs := congrArg (fun p : Nat × Nat => p.1+p.2) h
  rw [transfer_sum K a b j hb, transfer_sum K a' b' j' hb'] at hs
  exact ⟨hm, by omega, hd⟩

/- Exact weight identity for inserting copies into a fixed word. -/
def wordWeight {A : Type} (w : A → Nat) (l : List A) : Nat := (l.map w).prod

theorem weight_replicate {A : Type} (w : A → Nat) (a : A) (k : Nat) :
    wordWeight w (List.replicate k a) = (w a)^k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ, wordWeight, List.map_cons, List.prod_cons]
    rw [← wordWeight, ih, Nat.pow_succ, Nat.mul_comm]

theorem weight_append {A : Type} (w : A → Nat) (u v : List A) :
    wordWeight w (u ++ v) = wordWeight w u * wordWeight w v := by
  simp [wordWeight, List.prod_append]

theorem repeat_weight {A : Type} (w : A → Nat) (u v : List A) (a : A) (k : Nat) :
    wordWeight w (u ++ List.replicate k a ++ v) =
      wordWeight w (u ++ v) * (w a)^k := by
  simp only [weight_append, weight_replicate]
  ac_rfl

def pad (d : Nat) (p : Nat × List Nat) : Nat × List Nat := (p.1+d,p.2)

theorem pad_injective (d : Nat) (x y : Nat × List Nat) (h : pad d x = pad d y) :
    x=y := by
  rcases x with ⟨x,xs⟩; rcases y with ⟨y,ys⟩
  simp [pad] at h
  simp [h]

#print axioms choices_mass
#print axioms inflate_decode
#print axioms transfer_sum
#print axioms transfer_mod
#print axioms transfer_div
#print axioms transfer_injective
#print axioms repeat_weight
#print axioms pad_injective

end WeightedCritical23
