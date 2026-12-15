import TerminalBridge42
import MeetPairs79
set_option autoImplicit false
namespace DavenportExact42
open MeetPairs79

def toMeetV (x : Vec 5) : MeetPairs79.V := (x 0, (x 1, (x 2, x 3)))
def ofMeetV (x : MeetPairs79.V) : Vec 5 := fun i =>
  match i.val with
  | 0 => x.1
  | 1 => x.2.1
  | 2 => x.2.2.1
  | _ => x.2.2.2

theorem of_toMeetV (x : Vec 5) : ofMeetV (toMeetV x) = x := by
  funext i
  have hi : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by omega
  rcases hi with h|h|h|h
  · have : i = 0 := Fin.ext h; subst i; rfl
  · have : i = 1 := Fin.ext h; subst i; rfl
  · have : i = 2 := Fin.ext h; subst i; rfl
  · have : i = 3 := Fin.ext h; subst i; rfl

theorem to_ofMeetV (x : MeetPairs79.V) : toMeetV (ofMeetV x) = x := by
  rcases x with ⟨a, b, c, d⟩
  rfl

def meetCode (x : MeetPairs79.V) : Nat :=
  x.1.val + 5*x.2.1.val + 25*x.2.2.1.val + 125*x.2.2.2.val

theorem encode_ofMeetV (x : MeetPairs79.V) : encode5 (ofMeetV x) = meetCode x := by
  rfl

theorem toMeet_add (a b : MeetPairs79.V) :
    toMeetV (add5 (ofMeetV a) (ofMeetV b)) = MeetPairs79.add a b := by
  rcases a with ⟨a0,a1,a2,a3⟩
  rcases b with ⟨b0,b1,b2,b3⟩
  apply Prod.ext
  · apply Fin.ext
    simp [toMeetV, ofMeetV, add5, MeetPairs79.add, Fin.val_add]
  · apply Prod.ext
    · apply Fin.ext
      simp [toMeetV, ofMeetV, add5, MeetPairs79.add, Fin.val_add]
    · apply Prod.ext
      · apply Fin.ext
        simp [toMeetV, ofMeetV, add5, MeetPairs79.add, Fin.val_add]
      · apply Fin.ext
        simp [toMeetV, ofMeetV, add5, MeetPairs79.add, Fin.val_add]

theorem encode_meet_add (a b : MeetPairs79.V) :
    meetCode (MeetPairs79.add a b) = addCode5 (meetCode a) (meetCode b) := by
  calc
    meetCode (MeetPairs79.add a b) = encode5 (ofMeetV (MeetPairs79.add a b)) :=
      (encode_ofMeetV _).symm
    _ = encode5 (add5 (ofMeetV a) (ofMeetV b)) := by
      rw [← toMeet_add a b, of_toMeetV]
    _ = addCode5 (encode5 (ofMeetV a)) (encode5 (ofMeetV b)) := encode_add5 _ _
    _ = addCode5 (meetCode a) (meetCode b) := by rw [encode_ofMeetV, encode_ofMeetV]

def codeSums : List Nat → List Nat
| [] => [0]
| a::xs => codeSums xs ++ (codeSums xs).map (fun b => addCode5 a b)

theorem codeSums_eq_map (xs : List MeetPairs79.V) :
    codeSums (xs.map meetCode) = (MeetPairs79.sums xs).map meetCode := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp [codeSums, MeetPairs79.sums, ih, Function.comp_def, encode_meet_add]

def codeNonemptySums : List Nat → List Nat
| [] => []
| a::xs => codeNonemptySums xs ++ (codeSums xs).map (fun b => addCode5 a b)

theorem codeNonemptySums_eq_map (xs : List MeetPairs79.V) :
    codeNonemptySums (xs.map meetCode) = (MeetPairs79.nonemptySums xs).map meetCode := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp [codeNonemptySums, MeetPairs79.nonemptySums, ih, codeSums_eq_map, Function.comp_def, encode_meet_add]

theorem meetCode_lt (x : MeetPairs79.V) : meetCode x < 625 := by
  rw [← encode_ofMeetV x]
  exact encode5_lt (ofMeetV x)

theorem addCode5_lt (a b : Nat) (ha : a < 625) (hb : b < 625) :
    addCode5 a b < 625 := by
  rw [← encode_decode5 a ha, ← encode_decode5 b hb, ← encode_add5]
  exact encode5_lt _

theorem codeSums_range (xs : List MeetPairs79.V) :
    ∀ c ∈ codeSums (xs.map meetCode), c < 625 := by
  intro c hc
  rw [codeSums_eq_map] at hc
  obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hc
  exact meetCode_lt v

theorem codeNonemptySums_range (xs : List MeetPairs79.V) :
    ∀ c ∈ codeNonemptySums (xs.map meetCode), c < 625 := by
  intro c hc
  rw [codeNonemptySums_eq_map] at hc
  obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hc
  exact meetCode_lt v

theorem codeSums_membership (xs : List MeetPairs79.V) (c : Nat) :
    c ∈ codeSums (xs.map meetCode) ↔
      ∃ v, v ∈ MeetPairs79.sums xs ∧ meetCode v = c := by
  rw [codeSums_eq_map]
  simp only [List.mem_map]

theorem codeNonemptySums_membership (xs : List MeetPairs79.V) (c : Nat) :
    c ∈ codeNonemptySums (xs.map meetCode) ↔
      ∃ v, v ∈ MeetPairs79.nonemptySums xs ∧ meetCode v = c := by
  rw [codeNonemptySums_eq_map]
  simp only [List.mem_map]

def codeSumsBitset (xs : List MeetPairs79.V) : Fin 625 → Bool :=
  fun i => (codeSums (xs.map meetCode)).contains i.val

def codeNonemptySumsBitset (xs : List MeetPairs79.V) : Fin 625 → Bool :=
  fun i => (codeNonemptySums (xs.map meetCode)).contains i.val

def codeTranslate (a : Nat) (old : Fin 625 → Bool) : Fin 625 → Bool :=
  fun i => (List.finRange 625).any (fun j => old j && decide (addCode5 a j.val = i.val))

theorem codeTranslate_spec (a : Nat) (old : Fin 625 → Bool) (i : Fin 625) :
    codeTranslate a old i = true ↔
      ∃ j, old j = true ∧ addCode5 a j.val = i.val := by
  simp [codeTranslate, List.any_eq_true]

def codeSumsBitsetRec : List Nat → Fin 625 → Bool
| [] => fun i => decide (i.val = 0)
| a::xs => fun i => codeSumsBitsetRec xs i || codeTranslate a (codeSumsBitsetRec xs) i

theorem codeSums_range_nat (xs : List Nat) (hrange : ∀ a ∈ xs, a < 625) :
    ∀ c ∈ codeSums xs, c < 625 := by
  induction xs with
  | nil =>
    intro c hc
    simp [codeSums] at hc
    subst c
    omega
  | cons a xs ih =>
    intro c hc
    change c ∈ codeSums xs ++ (codeSums xs).map (fun b => addCode5 a b) at hc
    rcases List.mem_append.mp hc with h | h
    · exact ih (by intro x hx; exact hrange x (List.mem_cons_of_mem _ hx)) c h
    · obtain ⟨b, hb, rfl⟩ := List.mem_map.mp h
      exact addCode5_lt a b (hrange a List.mem_cons_self)
        (ih (by intro x hx; exact hrange x (List.mem_cons_of_mem _ hx)) b hb)

theorem codeSumsBitsetRec_spec (xs : List Nat)
    (hrange : ∀ a ∈ xs, a < 625) (i : Fin 625) :
    codeSumsBitsetRec xs i = true ↔ i.val ∈ codeSums xs := by
  induction xs generalizing i with
  | nil => simp [codeSumsBitsetRec, codeSums]
  | cons a xs ih =>
    have htail : ∀ b ∈ xs, b < 625 := by
      intro b hb
      exact hrange b (List.mem_cons_of_mem _ hb)
    have hsumRange := codeSums_range_nat xs htail
    simp only [codeSumsBitsetRec, Bool.or_eq_true, codeTranslate_spec,
      codeSums, List.mem_append, List.mem_map]
    constructor
    · rintro (h | ⟨j, hj, hcode⟩)
      · exact Or.inl ((ih htail i).mp h)
      · exact Or.inr ⟨j.val, (ih htail j).mp hj, hcode⟩
    · rintro (h | ⟨b, hb, hcode⟩)
      · exact Or.inl ((ih htail i).mpr h)
      · exact Or.inr ⟨⟨b, hsumRange b hb⟩,
          (ih htail ⟨b, hsumRange b hb⟩).mpr hb, hcode⟩

theorem codeSumsBitsetRec_vector_spec (xs : List MeetPairs79.V) (i : Fin 625) :
    codeSumsBitsetRec (xs.map meetCode) i = true ↔
      ∃ v, v ∈ MeetPairs79.sums xs ∧ meetCode v = i.val := by
  have hrange : ∀ a ∈ xs.map meetCode, a < 625 := by
    intro a ha
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp ha
    exact meetCode_lt v
  rw [codeSumsBitsetRec_spec (xs.map meetCode) hrange i]
  exact codeSums_membership xs i.val

theorem codeSumsBitset_spec (xs : List MeetPairs79.V) (i : Fin 625) :
    codeSumsBitset xs i = true ↔
      ∃ v, v ∈ MeetPairs79.sums xs ∧ meetCode v = i.val := by
  simp only [codeSumsBitset, List.contains_iff_mem]
  exact codeSums_membership xs i.val

theorem codeNonemptySumsBitset_spec (xs : List MeetPairs79.V) (i : Fin 625) :
    codeNonemptySumsBitset xs i = true ↔
      ∃ v, v ∈ MeetPairs79.nonemptySums xs ∧ meetCode v = i.val := by
  simp only [codeNonemptySumsBitset, List.contains_iff_mem]
  exact codeNonemptySums_membership xs i.val

theorem meetCode_injective : Function.Injective meetCode := by
  intro a b h
  have he : encode5 (ofMeetV a) = encode5 (ofMeetV b) := by
    simpa only [encode_ofMeetV] using h
  have hv : ofMeetV a = ofMeetV b := by
    calc
      ofMeetV a = decode5 (encode5 (ofMeetV a)) := (decode_encode5 _).symm
      _ = decode5 (encode5 (ofMeetV b)) := congrArg decode5 he
      _ = ofMeetV b := decode_encode5 _
  exact (to_ofMeetV a).symm.trans ((congrArg toMeetV hv).trans (to_ofMeetV b))

#print axioms of_toMeetV
#print axioms to_ofMeetV
#print axioms encode_ofMeetV
#print axioms encode_meet_add
#print axioms codeSums_eq_map
#print axioms codeNonemptySums_eq_map
#print axioms meetCode_lt
#print axioms addCode5_lt
#print axioms codeSums_range
#print axioms codeNonemptySums_range
#print axioms codeSums_membership
#print axioms codeNonemptySums_membership
#print axioms codeTranslate_spec
#print axioms codeSumsBitsetRec_spec
#print axioms codeSumsBitsetRec_vector_spec
#print axioms codeSumsBitset_spec
#print axioms codeNonemptySumsBitset_spec
#print axioms meetCode_injective
end DavenportExact42
