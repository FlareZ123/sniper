import Std

/-! Independent verification of the literal star order polynomial.
    No mathlib or native decision procedure.  A labeled map is represented
    by its root value and the ordered list of its leaf values, all zero-based.
    Enumerators are proved duplicate-free and exactly characterize the maps.
-/
namespace PanovaReview112

set_option maxHeartbeats 4000000

def words (r j : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => (List.range' r j).flatMap fun a => (words r j m).map (fun w => a :: w)

theorem words_spec (r j m : Nat) (w : List Nat) :
    w ∈ words r j m ↔ w.length = m ∧ ∀ x ∈ w, r ≤ x ∧ x < r+j := by
  induction m generalizing w with
  | zero =>
    cases w <;> simp [words]
  | succ m ih =>
    cases w with
    | nil => simp [words]
    | cons a w =>
      simp only [words, List.mem_flatMap, List.mem_map, List.mem_range'_1, List.cons.injEq,
        List.length_cons, Nat.succ.injEq, List.mem_cons]
      constructor
      · rintro ⟨b, hb, v, hv, rfl, rfl⟩
        obtain ⟨hl, hw⟩ := (ih v).mp hv
        exact ⟨hl, fun x hx => hx.elim (fun h => h ▸ hb) (hw x)⟩
      · rintro ⟨hl, hw⟩
        exact ⟨a, hw a (Or.inl rfl), w, (ih w).mpr ⟨hl, fun x hx => hw x (Or.inr hx)⟩, rfl, rfl⟩

theorem words_length (r j m : Nat) : (words r j m).length = j^m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [words, List.length_flatMap, List.length_map, ih, List.map_const', List.length_range', List.sum_replicate_nat, Nat.pow_succ]
    exact Nat.mul_comm ..

theorem words_nodup (r j m : Nat) : (words r j m).Nodup := by
  induction m with
  | zero => simp [words]
  | succ m ih =>
    rw [words]
    apply List.pairwise_flatMap.mpr
    constructor
    · intro a _
      apply List.Pairwise.map _ _ ih
      intro u v huv h
      exact huv (List.cons.inj h).2
    · apply List.Pairwise.imp _ (List.nodup_range' (s := r) (n := j) 1)
      intro a b hab u hu v hv
      obtain ⟨u', _, rfl⟩ := List.mem_map.mp hu
      obtain ⟨v', _, rfl⟩ := List.mem_map.mp hv
      intro h
      exact hab (List.cons.inj h).1

/-- Root and leaf values are in {0,...,t-1}; root no larger than any leaf. -/
def starMaps (t m : Nat) : List (Nat × List Nat) :=
  (List.range t).flatMap fun k => (words (t-(k+1)) (k+1) m).map (fun w => (t-(k+1), w))

def legalStar (t m : Nat) (r : Nat) (w : List Nat) : Prop :=
  r < t ∧ w.length = m ∧ ∀ x ∈ w, r ≤ x ∧ x < t

theorem starMaps_spec (t m r : Nat) (w : List Nat) :
    (r,w) ∈ starMaps t m ↔ legalStar t m r w := by
  simp only [starMaps, List.mem_flatMap, List.mem_range, List.mem_map, Prod.mk.injEq, legalStar]
  constructor
  · rintro ⟨k,hk,v,hv,hr,hw⟩
    subst r
    subst w
    obtain ⟨hl,hx⟩ := (words_spec _ _ _ _).mp hv
    refine ⟨by omega, hl, fun x hmem => ?_⟩
    specialize hx x hmem
    omega
  · rintro ⟨hr,hl,hx⟩
    let k := t-r-1
    have hk : k < t := by omega
    have he : t-(k+1)=r := by omega
    refine ⟨k,hk,w,(words_spec _ _ _ _).mpr ⟨hl,fun x hmem => ?_⟩,he,rfl⟩
    specialize hx x hmem
    omega

theorem starMaps_nodup (t m : Nat) : (starMaps t m).Nodup := by
  rw [starMaps]
  apply List.pairwise_flatMap.mpr
  constructor
  · intro k _
    apply List.Pairwise.map _ _ (words_nodup _ _ _)
    intro u v huv h
    exact huv (Prod.mk.inj h).2
  · apply List.Pairwise.imp_of_mem _ (List.nodup_range (n:=t))
    intro k l hk hl hkl u hu v hv
    obtain ⟨u', _, rfl⟩ := List.mem_map.mp hu
    obtain ⟨v', _, rfl⟩ := List.mem_map.mp hv
    intro h
    have he := (Prod.mk.inj h).1
    simp only [List.mem_range] at hk hl
    omega

def starCount (t m : Nat) : Nat := (starMaps t m).length

theorem starCount_sum (t m : Nat) :
    starCount t m = ((List.range t).map fun k => (k+1)^m).sum := by
  simp [starCount, starMaps, words_length]

theorem starCount_succ (t m : Nat) : starCount (t+1) m = starCount t m + (t+1)^m := by
  rw [starCount_sum,starCount_sum,List.range_succ]
  simp

-- Independently check the polynomial identity for every integer, not just
-- the finite coefficient list.  The listed standard axioms are permitted.
def P (x : Int) : Int :=
  6*x^15+45*x^14+105*x^13-273*x^11+715*x^9-1287*x^7+1365*x^5-691*x^3+105*x

theorem P_difference (x : Int) : P (x+1)-P x = 90*(x+1)^14 := by
  unfold P
  grind

theorem P_counts_star (t : Nat) : P (Int.ofNat t) = 90 * Int.ofNat (starCount t 14) := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [starCount_succ]
    push_cast
    have h := P_difference (Int.ofNat t)
    grind

-- Rational extension of exactly the same polynomial.
def Q (x : Rat) : Rat :=
  (6*x^15+45*x^14+105*x^13-273*x^11+715*x^9-1287*x^7+1365*x^5-691*x^3+105*x)/90

/-- The rational polynomial actually restricts to the literal map count at every integer. -/
theorem Q_counts_star (t : Nat) : Q (t : Rat) = (starCount t 14 : Rat) := by
  have h : ((P (Int.ofNat t) : Int) : Rat) = (90 : Rat) * (starCount t 14 : Rat) := by
    rw [P_counts_star]
    push_cast
    rfl
  have hpoly : Q (t : Rat) = ((P (Int.ofNat t) : Int) : Rat) / 90 := by
    unfold Q P
    push_cast
    rfl
  rw [hpoly,h,Rat.mul_comm (90 : Rat)]
  exact Rat.mul_div_cancel (by decide : (90 : Rat) ≠ 0)

def normalized (x : Rat) : Rat := Q x / x^15

theorem rational_witness_domain : (1:Rat) < 101/100 := by
  rw [Rat.lt_iff]
  decide +kernel

theorem literal_nonmonotonicity : normalized 1 < normalized (101/100) := by
  rw [Rat.lt_iff]
  decide +kernel

theorem nonmonotone_on_domain : ¬ (∀ a b : Rat, 1 ≤ a → a ≤ b → normalized b ≤ normalized a) := by
  intro h
  have h' := h 1 (101/100) (Rat.le_refl) (Rat.le_of_lt rational_witness_domain)
  have hv := literal_nonmonotonicity
  exact (Rat.not_lt.mpr h') hv

#print axioms words_spec
#print axioms words_length
#print axioms words_nodup
#print axioms starMaps_spec
#print axioms starMaps_nodup
#print axioms starCount_sum
#print axioms starCount_succ
#print axioms P_difference
#print axioms P_counts_star
#print axioms Q_counts_star
#print axioms rational_witness_domain
#print axioms literal_nonmonotonicity
#print axioms nonmonotone_on_domain

end PanovaReview112
