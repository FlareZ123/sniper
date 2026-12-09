import Std
namespace Tail23
set_option linter.unusedSimpArgs false

def Span : List Nat → Nat → Prop
  | [], y => y = 0
  | x::xs, y => Span xs y ∨ Span xs (y ^^^ x)

def Indep : List Nat → Prop
  | [] => True
  | x::xs => Indep xs ∧ ¬ Span xs x

def clear (x k y : Nat) : Nat := if y.testBit k then y ^^^ x else y

theorem clear_zero (x k : Nat) : clear x k 0 = 0 := by simp [clear]
theorem clear_xor (x k a b : Nat) : clear x k (a ^^^ b) = clear x k a ^^^ clear x k b := by
  unfold clear
  rw [Nat.testBit_xor]
  cases ha : a.testBit k <;> cases hb : b.testBit k <;>
    simp [ha, hb] <;> apply Nat.eq_of_testBit_eq <;> intro i <;>
    simp only [Nat.testBit_xor] <;>
    cases a.testBit i <;> cases b.testBit i <;> cases x.testBit i <;> decide

theorem span_clear (x k : Nat) (xs : List Nat) (y : Nat) (h : Span xs y) :
    Span (xs.map (clear x k)) (clear x k y) := by
  induction xs generalizing y with
  | nil => simp only [Span, List.map_nil] at h ⊢; rw [h, clear_zero]
  | cons a xs ih =>
    simp only [Span, List.map_cons] at h ⊢
    rcases h with h | h
    · exact Or.inl (ih y h)
    · exact Or.inr (by rw [← clear_xor]; exact ih (y ^^^ a) h)

theorem indep_of_map (x k : Nat) (xs : List Nat) (h : Indep (xs.map (clear x k))) :
    Indep xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    simp only [List.map_cons, Indep] at h ⊢
    exact ⟨ih h.1, fun hs => h.2 (span_clear x k xs a hs)⟩

theorem clear_injective_on_span (x k : Nat) (xs : List Nat)
    (hi : Indep (xs.map (clear x k))) (y : Nat) (hs : Span xs y)
    (hy : clear x k y = 0) : y = 0 := by
  induction xs generalizing y with
  | nil => exact hs
  | cons a xs ih =>
    simp only [Span] at hs
    simp only [List.map_cons, Indep] at hi
    rcases hs with hs | hs
    · exact ih hi.1 y hs hy
    · have h := span_clear x k xs (y ^^^ a) hs
      rw [clear_xor, hy, Nat.zero_xor] at h
      exact False.elim (hi.2 h)

def independentFuel : Nat → List Nat → Bool
  | _, [] => true
  | 0, _::_ => false
  | k+1, x::xs => if x = 0 then false else independentFuel k (xs.map (clear x x.log2))

def independent (xs : List Nat) : Bool := independentFuel xs.length xs

theorem independentFuel_sound (k : Nat) (xs : List Nat)
    (h : independentFuel k xs = true) : Indep xs := by
  induction k generalizing xs with
  | zero => cases xs <;> simp [independentFuel, Indep] at h ⊢
  | succ k ih =>
    cases xs with
    | nil => trivial
    | cons x xs =>
      by_cases hx : x = 0
      · simp [independentFuel, hx] at h
      · simp only [independentFuel, if_neg hx] at h
        have hi := ih _ h
        refine ⟨indep_of_map x x.log2 xs hi, ?_⟩
        intro hs
        have hz : clear x x.log2 x = 0 := by simp [clear, Nat.testBit_log2 hx]
        exact hx (clear_injective_on_span x x.log2 xs hi x hs hz)

theorem independent_sound (xs : List Nat) (h : independent xs = true) : Indep xs :=
  independentFuel_sound xs.length xs h

def linComb : List Nat → List Bool → Nat
  | x::xs, b::bs => (if b then x else 0) ^^^ linComb xs bs
  | _, _ => 0

theorem linComb_span (xs : List Nat) (bs : List Bool)
    (hl : bs.length = xs.length) : Span xs (linComb xs bs) := by
  induction xs generalizing bs with
  | nil => simp [Span, linComb]
  | cons x xs ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have ht := ih bs (by simpa using hl)
      cases b with
      | false => exact Or.inl (by simpa [linComb] using ht)
      | true =>
        apply Or.inr
        simp only [linComb, if_true]
        rw [Nat.xor_comm x (linComb xs bs), Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
        exact ht

theorem indep_zero_coefficients (xs : List Nat) (bs : List Bool)
    (hi : Indep xs) (hl : bs.length = xs.length)
    (hz : linComb xs bs = 0) : bs.all (fun b => !b) = true := by
  induction xs generalizing bs with
  | nil => cases bs <;> simp_all
  | cons x xs ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have hl' : bs.length = xs.length := by simpa using hl
      rcases hi with ⟨hit, hin⟩
      cases b with
      | false => simpa [linComb] using ih bs hit hl' (by simpa [linComb] using hz)
      | true =>
        have hzero : x ^^^ linComb xs bs = 0 := by simpa [linComb] using hz
        have he : linComb xs bs = x := by
          calc
            linComb xs bs = x ^^^ (x ^^^ linComb xs bs) := by simp [← Nat.xor_assoc]
            _ = x := by rw [hzero, Nat.xor_zero]
        exact False.elim (hin (he ▸ linComb_span xs bs hl'))

-- Polynomial encodings over F2; low bit is constant coefficient.
def pdeg (a : Nat) : Nat := a.log2
def premFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a == 0 || b == 0 || pdeg a < pdeg b then a
      else premFuel k (a ^^^ (b <<< (pdeg a - pdeg b))) b
def prem (a b : Nat) : Nat := premFuel (pdeg a + 1) a b
def pgcdFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b == 0 then a else pgcdFuel k b (prem a b)
def pgcd (a b : Nat) : Nat := pgcdFuel (pdeg a + pdeg b + 3) a b
def squareFuel : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, a => (a % 2) + 4 * squareFuel k (a >>> 1)
def psquare (a : Nat) : Nat := squareFuel (pdeg a + 1) a
def irredLoop (p : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | k+1, x => let y := prem (psquare x) p
      pgcd p (y ^^^ 2) == 1 && irredLoop p k y
def irred (m p : Nat) : Bool := p % 2 == 1 && pdeg p == m && irredLoop p (m/2) 2

def spanList : List Nat → List Nat
  | [] => [0]
  | b::bs => let v := spanList bs; v ++ v.map (· ^^^ b)
def pairs (B : List Nat) : List (Nat × Nat) :=
  let S := spanList B
  S.flatMap fun b => (S.filter fun c => b != 0 && b < c && c < (b ^^^ c)).map fun c => (b,c)
def cols (n p b : Nat) : List Nat :=
  (List.range n).map fun i => prem (b <<< i) p
structure Record where
  m : Nat
  p : Nat
  B : List Nat
  deriving Repr

def r47 : Record := ⟨47,0x9162dac4af51,[1,10884234,21768452,43536935,87073915]⟩
def r51 : Record := ⟨51,0x9555a69ada921,[1,64195794,128391568,256783198,513566376]⟩
def records : List Record := [r47,r51]
def pairCols (r : Record) (bc : Nat × Nat) : List Nat :=
  cols ((r.m-1)/2) r.p bc.1 ++ cols ((r.m-1)/2) r.p bc.2
def shape (r : Record) : Bool := r.m % 2 == 1 && r.B.length == 5 &&
  (spanList r.B).eraseDups.length == 32 && (spanList r.B).all (· < 2^r.m) &&
  (pairs r.B).length == 155
def coverage : Bool := (List.range 5).all fun k =>
  let m := 47+k
  if m%2 == 1 then m%5 == 0 || m%7 == 0 || records.any (fun r => r.m == m) else true
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem shape_checked : records.length = 2 ∧ records.all shape = true ∧ coverage = true := by decide
theorem irred_checked : records.all (fun r => irred r.m r.p) = true := by decide
def c47_0 : List (Nat × Nat) := [(43536935,87073915),(43536935,75271551),(43536935,93761777),(43536935,81435125),(43536935,87073914)]
theorem c47_0_ok : c47_0.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_1 : List (Nat × Nat) := [(43536935,75271550),(43536935,93761776),(43536935,81435124),(21768452,43536935),(21768452,75271551)]
theorem c47_1_ok : c47_1.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_2 : List (Nat × Nat) := [(21768452,115662680),(21768452,37635757),(21768452,81435125),(21768452,105040850),(21768452,43536934)]
theorem c47_2_ok : c47_2.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_3 : List (Nat × Nat) := [(21768452,75271550),(21768452,115662681),(21768452,37635756),(21768452,81435124),(21768452,105040851)]
theorem c47_3_ok : c47_3.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_4 : List (Nat × Nat) := [(64256803,87073915),(64256803,75271551),(64256803,93761777),(64256803,81435125),(64256803,87073914)]
theorem c47_4_ok : c47_4.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_5 : List (Nat × Nat) := [(64256803,75271550),(64256803,93761776),(64256803,81435124),(10884234,87073915),(10884234,21768452)]
theorem c47_5_ok : c47_5.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_6 : List (Nat × Nat) := [(10884234,75271551),(10884234,37635757),(10884234,118416086),(10884234,57831337),(10884234,105040850)]
theorem c47_6_ok : c47_6.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_7 : List (Nat × Nat) := [(10884234,87073914),(10884234,21768453),(10884234,75271550),(10884234,37635756),(10884234,118416087)]
theorem c47_7_ok : c47_7.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_8 : List (Nat × Nat) := [(10884234,57831336),(10884234,105040851),(37635757,87073915),(37635757,75271551),(37635757,93761777)]
theorem c47_8_ok : c47_8.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_9 : List (Nat × Nat) := [(37635757,81435125),(37635757,87073914),(37635757,75271550),(37635757,93761776),(37635757,81435124)]
theorem c47_9_ok : c47_9.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_10 : List (Nat × Nat) := [(32128398,43536935),(32128398,75271551),(32128398,115662680),(32128398,37635757),(32128398,81435125)]
theorem c47_10_ok : c47_10.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_11 : List (Nat × Nat) := [(32128398,105040850),(32128398,43536934),(32128398,75271550),(32128398,115662681),(32128398,37635756)]
theorem c47_11_ok : c47_11.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_12 : List (Nat × Nat) := [(32128398,81435124),(32128398,105040851),(57831337,87073915),(57831337,75271551),(57831337,93761777)]
theorem c47_12_ok : c47_12.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_13 : List (Nat × Nat) := [(57831337,81435125),(57831337,87073914),(57831337,75271550),(57831337,93761776),(57831337,81435124)]
theorem c47_13_ok : c47_13.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_14 : List (Nat × Nat) := [(1,128513628),(1,21768452),(1,115662680),(1,10884234),(1,118416086)]
theorem c47_14_ok : c47_14.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_15 : List (Nat × Nat) := [(1,32128398),(1,105040850),(1,87073914),(1,43536934),(1,75271550)]
theorem c47_15_ok : c47_15.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_16 : List (Nat × Nat) := [(1,64256802),(1,93761776),(1,37635756),(1,81435124),(1,57831336)]
theorem c47_16_ok : c47_16.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_17 : List (Nat × Nat) := [(43536934,87073915),(43536934,75271551),(43536934,93761777),(43536934,81435125),(43536934,87073914)]
theorem c47_17_ok : c47_17.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_18 : List (Nat × Nat) := [(43536934,75271550),(43536934,93761776),(43536934,81435124),(21768453,43536935),(21768453,75271551)]
theorem c47_18_ok : c47_18.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_19 : List (Nat × Nat) := [(21768453,115662680),(21768453,37635757),(21768453,81435125),(21768453,105040850),(21768453,43536934)]
theorem c47_19_ok : c47_19.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_20 : List (Nat × Nat) := [(21768453,75271550),(21768453,115662681),(21768453,37635756),(21768453,81435124),(21768453,105040851)]
theorem c47_20_ok : c47_20.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_21 : List (Nat × Nat) := [(64256802,87073915),(64256802,75271551),(64256802,93761777),(64256802,81435125),(64256802,87073914)]
theorem c47_21_ok : c47_21.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_22 : List (Nat × Nat) := [(64256802,75271550),(64256802,93761776),(64256802,81435124),(10884235,87073915),(10884235,21768452)]
theorem c47_22_ok : c47_22.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_23 : List (Nat × Nat) := [(10884235,75271551),(10884235,37635757),(10884235,118416086),(10884235,57831337),(10884235,105040850)]
theorem c47_23_ok : c47_23.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_24 : List (Nat × Nat) := [(10884235,87073914),(10884235,21768453),(10884235,75271550),(10884235,37635756),(10884235,118416087)]
theorem c47_24_ok : c47_24.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_25 : List (Nat × Nat) := [(10884235,57831336),(10884235,105040851),(37635756,87073915),(37635756,75271551),(37635756,93761777)]
theorem c47_25_ok : c47_25.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_26 : List (Nat × Nat) := [(37635756,81435125),(37635756,87073914),(37635756,75271550),(37635756,93761776),(37635756,81435124)]
theorem c47_26_ok : c47_26.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_27 : List (Nat × Nat) := [(32128399,43536935),(32128399,75271551),(32128399,115662680),(32128399,37635757),(32128399,81435125)]
theorem c47_27_ok : c47_27.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_28 : List (Nat × Nat) := [(32128399,105040850),(32128399,43536934),(32128399,75271550),(32128399,115662681),(32128399,37635756)]
theorem c47_28_ok : c47_28.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_29 : List (Nat × Nat) := [(32128399,81435124),(32128399,105040851),(57831336,87073915),(57831336,75271551),(57831336,93761777)]
theorem c47_29_ok : c47_29.all (fun bc => independent (pairCols r47 bc)) = true := by decide
def c47_30 : List (Nat × Nat) := [(57831336,81435125),(57831336,87073914),(57831336,75271550),(57831336,93761776),(57831336,81435124)]
theorem c47_30_ok : c47_30.all (fun bc => independent (pairCols r47 bc)) = true := by decide
theorem pairs_eq_47 : pairs r47.B = c47_0 ++ c47_1 ++ c47_2 ++ c47_3 ++ c47_4 ++ c47_5 ++ c47_6 ++ c47_7 ++ c47_8 ++ c47_9 ++ c47_10 ++ c47_11 ++ c47_12 ++ c47_13 ++ c47_14 ++ c47_15 ++ c47_16 ++ c47_17 ++ c47_18 ++ c47_19 ++ c47_20 ++ c47_21 ++ c47_22 ++ c47_23 ++ c47_24 ++ c47_25 ++ c47_26 ++ c47_27 ++ c47_28 ++ c47_29 ++ c47_30 := by decide
theorem ranks_47 : (pairs r47.B).all (fun bc => independent (pairCols r47 bc)) = true := by
  rw [pairs_eq_47]
  simp only [List.all_append, c47_0_ok, c47_1_ok, c47_2_ok, c47_3_ok, c47_4_ok, c47_5_ok, c47_6_ok, c47_7_ok, c47_8_ok, c47_9_ok, c47_10_ok, c47_11_ok, c47_12_ok, c47_13_ok, c47_14_ok, c47_15_ok, c47_16_ok, c47_17_ok, c47_18_ok, c47_19_ok, c47_20_ok, c47_21_ok, c47_22_ok, c47_23_ok, c47_24_ok, c47_25_ok, c47_26_ok, c47_27_ok, c47_28_ok, c47_29_ok, c47_30_ok, Bool.and_self]
def c51_0 : List (Nat × Nat) := [(256783198,298997238),(256783198,376786022),(256783198,302111012),(256783198,363249844),(256783198,298997239)]
theorem c51_0_ok : c51_0.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_1 : List (Nat × Nat) := [(256783198,376786023),(256783198,302111013),(256783198,363249845),(128391568,298997238),(128391568,423329592)]
theorem c51_1_ok : c51_1.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_2 : List (Nat × Nat) := [(128391568,149498574),(128391568,302111012),(128391568,451474410),(128391568,188392988),(128391568,298997239)]
theorem c51_2_ok : c51_2.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_3 : List (Nat × Nat) := [(128391568,423329593),(128391568,149498575),(128391568,302111013),(128391568,451474411),(128391568,188392989)]
theorem c51_3_ok : c51_3.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_4 : List (Nat × Nat) := [(149498574,298997238),(149498574,376786022),(149498574,302111012),(149498574,363249844),(149498574,298997239)]
theorem c51_4_ok : c51_4.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_5 : List (Nat × Nat) := [(149498574,376786023),(149498574,302111013),(149498574,363249845),(64195794,298997238),(64195794,423329592)]
theorem c51_5_ok : c51_5.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_6 : List (Nat × Nat) := [(64195794,149498574),(64195794,491776634),(64195794,211664780),(64195794,74749250),(64195794,363249844)]
theorem c51_6_ok : c51_6.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_7 : List (Nat × Nat) := [(64195794,298997239),(64195794,423329593),(64195794,149498575),(64195794,491776635),(64195794,211664781)]
theorem c51_7_ok : c51_7.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_8 : List (Nat × Nat) := [(64195794,74749251),(64195794,363249845),(211664780,298997238),(211664780,376786022),(211664780,302111012)]
theorem c51_8_ok : c51_8.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_9 : List (Nat × Nat) := [(211664780,363249844),(211664780,298997239),(211664780,376786023),(211664780,302111013),(211664780,363249845)]
theorem c51_9_ok : c51_9.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_10 : List (Nat × Nat) := [(74749250,298997238),(74749250,423329592),(74749250,149498574),(74749250,302111012),(74749250,451474410)]
theorem c51_10_ok : c51_10.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_11 : List (Nat × Nat) := [(74749250,188392988),(74749250,298997239),(74749250,423329593),(74749250,149498575),(74749250,302111013)]
theorem c51_11_ok : c51_11.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_12 : List (Nat × Nat) := [(74749250,451474411),(74749250,188392989),(188392988,298997238),(188392988,376786022),(188392988,302111012)]
theorem c51_12_ok : c51_12.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_13 : List (Nat × Nat) := [(188392988,363249844),(188392988,298997239),(188392988,376786023),(188392988,302111013),(188392988,363249845)]
theorem c51_13_ok : c51_13.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_14 : List (Nat × Nat) := [(1,513566376),(1,256783198),(1,298997238),(1,128391568),(1,423329592)]
theorem c51_14_ok : c51_14.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_15 : List (Nat × Nat) := [(1,149498574),(1,376786022),(1,64195794),(1,491776634),(1,211664780)]
theorem c51_15_ok : c51_15.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_16 : List (Nat × Nat) := [(1,302111012),(1,74749250),(1,451474410),(1,188392988),(1,363249844)]
theorem c51_16_ok : c51_16.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_17 : List (Nat × Nat) := [(256783199,298997238),(256783199,376786022),(256783199,302111012),(256783199,363249844),(256783199,298997239)]
theorem c51_17_ok : c51_17.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_18 : List (Nat × Nat) := [(256783199,376786023),(256783199,302111013),(256783199,363249845),(128391569,298997238),(128391569,423329592)]
theorem c51_18_ok : c51_18.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_19 : List (Nat × Nat) := [(128391569,149498574),(128391569,302111012),(128391569,451474410),(128391569,188392988),(128391569,298997239)]
theorem c51_19_ok : c51_19.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_20 : List (Nat × Nat) := [(128391569,423329593),(128391569,149498575),(128391569,302111013),(128391569,451474411),(128391569,188392989)]
theorem c51_20_ok : c51_20.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_21 : List (Nat × Nat) := [(149498575,298997238),(149498575,376786022),(149498575,302111012),(149498575,363249844),(149498575,298997239)]
theorem c51_21_ok : c51_21.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_22 : List (Nat × Nat) := [(149498575,376786023),(149498575,302111013),(149498575,363249845),(64195795,298997238),(64195795,423329592)]
theorem c51_22_ok : c51_22.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_23 : List (Nat × Nat) := [(64195795,149498574),(64195795,491776634),(64195795,211664780),(64195795,74749250),(64195795,363249844)]
theorem c51_23_ok : c51_23.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_24 : List (Nat × Nat) := [(64195795,298997239),(64195795,423329593),(64195795,149498575),(64195795,491776635),(64195795,211664781)]
theorem c51_24_ok : c51_24.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_25 : List (Nat × Nat) := [(64195795,74749251),(64195795,363249845),(211664781,298997238),(211664781,376786022),(211664781,302111012)]
theorem c51_25_ok : c51_25.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_26 : List (Nat × Nat) := [(211664781,363249844),(211664781,298997239),(211664781,376786023),(211664781,302111013),(211664781,363249845)]
theorem c51_26_ok : c51_26.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_27 : List (Nat × Nat) := [(74749251,298997238),(74749251,423329592),(74749251,149498574),(74749251,302111012),(74749251,451474410)]
theorem c51_27_ok : c51_27.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_28 : List (Nat × Nat) := [(74749251,188392988),(74749251,298997239),(74749251,423329593),(74749251,149498575),(74749251,302111013)]
theorem c51_28_ok : c51_28.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_29 : List (Nat × Nat) := [(74749251,451474411),(74749251,188392989),(188392989,298997238),(188392989,376786022),(188392989,302111012)]
theorem c51_29_ok : c51_29.all (fun bc => independent (pairCols r51 bc)) = true := by decide
def c51_30 : List (Nat × Nat) := [(188392989,363249844),(188392989,298997239),(188392989,376786023),(188392989,302111013),(188392989,363249845)]
theorem c51_30_ok : c51_30.all (fun bc => independent (pairCols r51 bc)) = true := by decide
theorem pairs_eq_51 : pairs r51.B = c51_0 ++ c51_1 ++ c51_2 ++ c51_3 ++ c51_4 ++ c51_5 ++ c51_6 ++ c51_7 ++ c51_8 ++ c51_9 ++ c51_10 ++ c51_11 ++ c51_12 ++ c51_13 ++ c51_14 ++ c51_15 ++ c51_16 ++ c51_17 ++ c51_18 ++ c51_19 ++ c51_20 ++ c51_21 ++ c51_22 ++ c51_23 ++ c51_24 ++ c51_25 ++ c51_26 ++ c51_27 ++ c51_28 ++ c51_29 ++ c51_30 := by decide
theorem ranks_51 : (pairs r51.B).all (fun bc => independent (pairCols r51 bc)) = true := by
  rw [pairs_eq_51]
  simp only [List.all_append, c51_0_ok, c51_1_ok, c51_2_ok, c51_3_ok, c51_4_ok, c51_5_ok, c51_6_ok, c51_7_ok, c51_8_ok, c51_9_ok, c51_10_ok, c51_11_ok, c51_12_ok, c51_13_ok, c51_14_ok, c51_15_ok, c51_16_ok, c51_17_ok, c51_18_ok, c51_19_ok, c51_20_ok, c51_21_ok, c51_22_ok, c51_23_ok, c51_24_ok, c51_25_ok, c51_26_ok, c51_27_ok, c51_28_ok, c51_29_ok, c51_30_ok, Bool.and_self]
theorem ranks_checked : records.all (fun r => (pairs r.B).all (fun bc => independent (pairCols r bc))) = true := by
  simp only [records, List.all_cons, List.all_nil, ranks_47, ranks_51, Bool.and_self]

theorem pair_independent (r : Record) (hr : r ∈ records) (bc : Nat × Nat)
    (hb : bc ∈ pairs r.B) : Indep (pairCols r bc) :=
  independent_sound _ (List.all_eq_true.mp (List.all_eq_true.mp ranks_checked r hr) bc hb)

theorem pair_no_nonzero_coefficients (r : Record) (hr : r ∈ records) (bc : Nat × Nat)
    (hb : bc ∈ pairs r.B) (bs : List Bool) (hl : bs.length = (pairCols r bc).length)
    (hz : linComb (pairCols r bc) bs = 0) : bs.all (fun b => !b) = true :=
  indep_zero_coefficients _ _ (pair_independent r hr bc hb) hl hz

#print axioms shape_checked
#print axioms irred_checked
#print axioms ranks_checked
#print axioms pair_no_nonzero_coefficients
end Tail23
