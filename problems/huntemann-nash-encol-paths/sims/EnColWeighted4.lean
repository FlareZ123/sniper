import Std

namespace EnColWeighted4

inductive Letter where
  | E | B | R
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq, Repr
open Letter

/-- The source rule: repeated nonempty colours may not have index distance <= k. -/
def PairLegal (k : Nat) (w : List Letter) : Prop :=
  forall i j c, i < j -> j-i <= k -> c ≠ E ->
    w[i]? = some c -> w[j]? ≠ some c

/-- Direct last-k-symbol test, independent of the cooldown automaton. -/
def allowed (k : Nat) (a : Letter) (w : List Letter) : Bool :=
  a == E || !(w.take k).contains a

def legal (k : Nat) : List Letter -> Bool
  | [] => true
  | a::w => allowed k a w && legal k w

theorem mem_take_iff (k : Nat) (a : Letter) (w : List Letter) :
    a ∈ w.take k ↔ ∃ i, i < k ∧ w[i]? = some a := by
  constructor
  · intro h
    obtain ⟨i, hi, he⟩ := List.mem_iff_getElem.mp h
    have hh : (w.take k)[i]? = some a := by rw [List.getElem?_eq_getElem hi, he]
    rw [List.getElem?_take] at hh
    split at hh
    · exact ⟨i, by assumption, hh⟩
    · contradiction
  · rintro ⟨i, hi, hh⟩
    have he : (w.take k)[i]? = some a := by simp [hi, hh]
    obtain ⟨hj, he⟩ := List.getElem?_eq_some_iff.mp he
    exact List.mem_iff_getElem.mpr ⟨i, hj, he⟩

theorem legal_cons_iff (k : Nat) (a : Letter) (w : List Letter) :
    PairLegal k (a::w) ↔ PairLegal k w ∧ allowed k a w = true := by
  constructor
  · intro h
    constructor
    · intro i j c hij hj hc hi
      have ht := h (i+1) (j+1) c (by omega) (by omega) hc (by simpa using hi)
      simpa using ht
    · simp [allowed, Bool.or_eq_true]
      by_cases ha : a = E
      · exact Or.inl ha
      · refine Or.inr ?_
        intro hh
        obtain ⟨i, hi, he⟩ := (mem_take_iff k a w).mp hh
        have ht := h 0 (i+1) a (by omega) (by omega) ha (by simp)
        exact ht (by simpa using he)
  · rintro ⟨h, ha⟩ i j c hij hj hc hi
    cases i with
    | zero =>
      have he : a = c := by simpa using hi
      subst c
      cases j with
      | zero => omega
      | succ j =>
        intro hh
        have ht : a ∈ w.take k := (mem_take_iff k a w).mpr ⟨j, by omega, by simpa using hh⟩
        simp [allowed, hc, ht] at ha
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        have ht := h i j c (by omega) (by omega) hc (by simpa using hi)
        simpa using ht

theorem legal_iff (k : Nat) (w : List Letter) : legal k w = true ↔ PairLegal k w := by
  induction w with
  | nil => simp [legal, PairLegal]
  | cons a w ih => simp [legal, legal_cons_iff, ih, and_comm]

/-- Direct countdown of a colour, given the reversed prefix. -/
def cool (k : Nat) (c : Letter) : List Letter -> Nat
  | [] => 0
  | a::w => if a = c then k else cool k c w - 1

theorem cool_le (k : Nat) (c : Letter) (w : List Letter) : cool k c w <= k := by
  induction w with
  | nil => simp [cool]
  | cons a w ih => simp only [cool]; split <;> omega

theorem cool_iff (k t : Nat) (c : Letter) (w : List Letter) :
    cool k c w <= t ↔ c ∉ w.take (k-t) := by
  induction w generalizing t with
  | nil => simp [cool]
  | cons a w ih =>
    by_cases h : k <= t
    · simp [Nat.sub_eq_zero_of_le h, Nat.le_trans (cool_le k c (a::w)) h]
    · have ht : k-t = (k-(t+1))+1 := by omega
      rw [ht, List.take_succ_cons]
      by_cases ha : a = c
      · subst a
        simp [cool, h]
      · rw [show cool k c (a::w) = cool k c w - 1 by simp [cool, ha]]
        rw [show cool k c w - 1 <= t ↔ cool k c w <= t+1 by omega, ih]
        simp [Ne.symm ha]

theorem cool_zero (k : Nat) (c : Letter) (w : List Letter) :
    cool k c w = 0 ↔ c ∉ w.take k := by
  simpa using cool_iff k 0 c w

/-- Direct evaluation of a word's bivariate monomial. -/
def wordWeight (x y : Nat) : List Letter -> Nat
  | [] => 1
  | E::w => wordWeight x y w
  | B::w => x * wordWeight x y w
  | R::w => y * wordWeight x y w

/-- The weight of a fixed prospective word, using only two cooldowns. -/
def run (k x y : Nat) (b r : Nat) : List Letter -> Nat
  | [] => 1
  | E::w => run k x y (b-1) (r-1) w
  | B::w => if b = 0 then x * run k x y k (r-1) w else 0
  | R::w => if r = 0 then y * run k x y (b-1) k w else 0

theorem legal_suffix (k : Nat) (u w : List Letter) :
    legal k (u++w) = true -> legal k w = true := by
  induction u with
  | nil => simp
  | cons a u ih =>
    simp only [List.cons_append, legal, Bool.and_eq_true]
    exact fun h => ih h.2

theorem illegal_suffix (k : Nat) (u w : List Letter) (h : legal k w = false) :
    legal k (u++w) = false := by
  cases h' : legal k (u++w)
  · rfl
  · have hh := legal_suffix k u w h'
    simp [h] at hh

/-- Exact weighted language bridge, for every legal prefix and every future word. -/
theorem run_eq_literal (k x y : Nat) (h w : List Letter) (hh : legal k h = true) :
    run k x y (cool k B h) (cool k R h) w =
      if legal k (w.reverse ++ h) then wordWeight x y w else 0 := by
  induction w generalizing h with
  | nil => simp [run, wordWeight, hh]
  | cons a w ih =>
    have he : (a::w).reverse ++ h = w.reverse ++ (a::h) := by simp
    rw [he]
    cases a with
    | E =>
      have hE : legal k (E::h) = true := by simp [legal, allowed, hh]
      simpa [run, wordWeight, cool] using ih (E::h) hE
    | B =>
      by_cases hb : cool k B h = 0
      · have hb' := (cool_zero k B h).mp hb
        have hB : legal k (B::h) = true := by simp [legal, allowed, hh, hb']
        have he := ih (B::h) hB
        simp [run, hb, wordWeight, cool] at he ⊢
        rw [he]
        split <;> simp
      · have hb' : B ∈ h.take k := by
          by_cases hc : B ∈ h.take k
          · exact hc
          · exact False.elim (hb ((cool_zero k B h).mpr hc))
        have hB : legal k (B::h) = false := by simp [legal, allowed, hb']
        simp [run, hb, illegal_suffix k w.reverse (B::h) hB]
    | R =>
      by_cases hr : cool k R h = 0
      · have hr' := (cool_zero k R h).mp hr
        have hR : legal k (R::h) = true := by simp [legal, allowed, hh, hr']
        have he := ih (R::h) hR
        simp [run, hr, wordWeight, cool] at he ⊢
        rw [he]
        split <;> simp
      · have hr' : R ∈ h.take k := by
          by_cases hc : R ∈ h.take k
          · exact hc
          · exact False.elim (hr ((cool_zero k R h).mpr hc))
        have hR : legal k (R::h) = false := by simp [legal, allowed, hr']
        simp [run, hr, illegal_suffix k w.reverse (R::h) hR]

/-- Independent literal enumeration of all ternary words of length n. -/
def words : Nat -> List (List Letter)
  | 0 => [[]]
  | n+1 => (words n).map (fun w => E::w) ++
           (words n).map (fun w => B::w) ++
           (words n).map (fun w => R::w)

def dp (k x y : Nat) : Nat -> Nat -> Nat -> Nat
  | 0, _, _ => 1
  | n+1, b, r => dp k x y n (b-1) (r-1) +
      (if b = 0 then x * dp k x y n k (r-1) else 0) +
      (if r = 0 then y * dp k x y n (b-1) k else 0)

theorem sum_map_mul (a : Nat) (f : List Letter -> Nat) (ws : List (List Letter)) :
    (ws.map (fun w => a * f w)).sum = a * (ws.map f).sum := by
  induction ws with
  | nil => simp
  | cons w ws ih => simp [ih, Nat.mul_add]

theorem sum_map_zero (ws : List (List Letter)) :
    (ws.map (fun _ => (0 : Nat))).sum = 0 := by
  induction ws with
  | nil => rfl
  | cons w ws ih => simp [ih]

theorem dp_eq_sum_run (k x y n b r : Nat) :
    dp k x y n b r = ((words n).map (run k x y b r)).sum := by
  induction n generalizing b r with
  | zero => simp [dp, words, run]
  | succ n ih =>
    simp only [dp, words, List.map_append, List.sum_append, List.map_map, Function.comp_def, run]
    rw [ih]
    by_cases hb : b = 0 <;> by_cases hr : r = 0 <;>
      simp [hb, hr, ih, sum_map_mul, sum_map_zero]

/-- Exactly the source's full profile evaluated at natural weights. Each w is
    the labelled path read newest-first (right-to-left); its monomial is orientation invariant. -/
def profile (k x y n : Nat) : Nat :=
    ((words n).map (fun w => if legal k w.reverse then wordWeight x y w else 0)).sum

theorem full_profile_eq_dp (k x y n : Nat) : profile k x y n = dp k x y n 0 0 := by
  rw [dp_eq_sum_run]
  unfold profile
  congr 1
  apply List.map_congr_left
  intro w _
  symm
  simpa [cool, legal] using run_eq_literal k x y [] w (by rfl)

theorem words_mem (n : Nat) (w : List Letter) : w ∈ words n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words, List.mem_map]
    | cons a w => cases a <;> simp [words, List.mem_map, ih]

theorem cons_map_nodup (a : Letter) (ws : List (List Letter)) :
    ws.Nodup -> (ws.map (fun w => a::w)).Nodup := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    simp [List.nodup_cons, List.mem_map]
    exact fun h hw => ⟨h, ih hw⟩

theorem different_heads (a b : Letter) (h : a ≠ b) (ws vs : List (List Letter)) :
    forall u, u ∈ ws.map (fun w => a::w) -> forall v, v ∈ vs.map (fun w => b::w) -> u ≠ v := by
  intro u hu v hv
  obtain ⟨u', _, rfl⟩ := List.mem_map.mp hu
  obtain ⟨v', _, rfl⟩ := List.mem_map.mp hv
  simp [h]

theorem words_nodup (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    simp only [words, List.nodup_append]
    refine ⟨⟨cons_map_nodup E _ ih, cons_map_nodup B _ ih, different_heads E B (by decide) _ _⟩,
            cons_map_nodup R _ ih, ?_⟩
    intro u hu v hv
    cases List.mem_append.mp hu with
    | inl he => exact different_heads E R (by decide) _ _ u he v hv
    | inr hb => exact different_heads B R (by decide) _ _ u hb v hv

theorem wordWeight_monomial (x y : Nat) (w : List Letter) :
    wordWeight x y w = x^(w.count B) * y^(w.count R) := by
  induction w with
  | nil => simp [wordWeight]
  | cons a w ih =>
    cases a <;> simp [wordWeight, ih, Nat.pow_succ,
      Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

theorem index_bound {w : List Letter} {i : Nat} {c : Letter} (h : w[i]? = some c) : i < w.length := by
  obtain ⟨hh, _⟩ := List.getElem?_eq_some_iff.mp h
  exact hh

theorem legal_reverse_forward (k : Nat) (w : List Letter) (h : PairLegal k w) : PairLegal k w.reverse := by
  intro i j c hij hj hc hi hjc
  have hib : i < w.length := by simpa using index_bound hi
  have hjb : j < w.length := by simpa using index_bound hjc
  rw [List.getElem?_reverse hib] at hi
  rw [List.getElem?_reverse hjb] at hjc
  exact h (w.length-1-j) (w.length-1-i) c (by omega) (by omega) hc hjc hi

theorem legal_reverse_iff (k : Nat) (w : List Letter) : PairLegal k w.reverse ↔ PairLegal k w := by
  constructor
  · intro h
    simpa using legal_reverse_forward k w.reverse h
  · exact legal_reverse_forward k w

/-- The source profile directly: labelled words, legal by the literal distance rule,
    counted with x^(#blue)y^(#red), not restricted by turn reachability. -/
def sourceProfile (k x y n : Nat) : Nat :=
    ((words n).map (fun w => if legal k w then x^(w.count B)*y^(w.count R) else 0)).sum

theorem source_profile_eq_dp (k x y n : Nat) : sourceProfile k x y n = dp k x y n 0 0 := by
  rw [← full_profile_eq_dp]
  unfold sourceProfile profile
  congr 1
  apply List.map_congr_left
  intro w _
  rw [wordWeight_monomial]
  have he : legal k w.reverse = true ↔ legal k w = true := by
    rw [legal_iff, legal_iff, legal_reverse_iff]
  by_cases hh : legal k w = true
  · simp [hh, he.mpr hh]
  · have hh' : ¬legal k w.reverse = true := fun h => hh (he.mp h)
    simp [hh, hh']

#print axioms legal_iff
#print axioms cool_iff
#print axioms words_mem
#print axioms words_nodup
#print axioms wordWeight_monomial
#print axioms source_profile_eq_dp

end EnColWeighted4
