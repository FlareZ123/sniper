import Std
namespace CompressedCarry40
abbrev Row := Fin 3 → Int
abbrev Matching := Row → Prop
abbrev Pattern := Fin 3 → Int → Fin 4

def InI (r x : Int) : Prop := -r ≤ x ∧ x ≤ r
def PerfectOn (J : Int → Prop) (P : Matching) : Prop :=
  (∀ a, P a → ∀ j, J (a j)) ∧
  (∀ j x, J x → ∃ a, P a ∧ a j = x ∧ ∀ b, P b → b j = x → b = a)
def ZeroSum (a : Row) : Prop := a 0 + a 1 + a 2 = 0
def triple (a b c : Int) : Row := fun j => if j = 0 then a else if j = 1 then b else c

def carry (t : Fin 4) : Row :=
  ([triple 0 0 0,triple 1 (-1) 0,triple 1 0 (-1),triple 0 (-1) 1] : List Row).getD t.val (triple 0 0 0)
def O (i : Fin 13) : Row :=
  ([triple 4 (-3) (-1),triple 5 (-2) (-3),triple (-5) 2 3,
  triple 2 3 (-5),triple 1 (-5) 4,triple (-3) 5 (-2),triple (-6) 4 2,
  triple 3 (-4) 1,triple (-4) (-1) 5,triple (-2) 6 (-4)] : List Row).getD i.val (triple 0 0 0)
def tails (t : Fin 4) (i : Nat) : Row :=
  (([[triple 6 0 (-6),triple (-1) 1 0,triple 0 (-6) 6],
    [triple (-6) 0 6,triple 0 6 (-6),triple 1 (-1) 0],
    [triple (-6) 0 6,triple 0 1 (-1),triple 1 (-6) 5],
    [triple 6 0 (-6),triple (-1) 6 (-5),triple 0 (-1) 1]] : List (List Row)).getD t.val []).getD i (triple 0 0 0)
def Q (t : Fin 4) (i : Fin 13) : Row :=
  if i.val < 10 then fun j => O i j + carry t j else tails t (i.val-10)
def Near (a b : Row) : Prop := ∀ j, -1 ≤ a j - b j ∧ a j - b j ≤ 1

theorem translation (t : Fin 4) (i : Fin 13) (j : Fin 3) (hi : i.val < 10) : Q t i j = O i j + carry t j := by simp [Q,hi]
theorem offset_sep : ∀ i k : Fin 13, i.val < 10 → k.val < 10 → Near (O i) (O k) → i = k := by unfold Near; decide
theorem tail_sep : ∀ (t : Fin 4) (i k : Fin 13), i.val < 10 → 10 ≤ k.val → ¬ Near (O i) (fun j => Q t k j-carry t j) := by unfold Near; decide
theorem digit_inj : ∀ (t : Fin 4) (i k : Fin 13) (j : Fin 3), Q t i j = Q t k j → i = k := by decide
theorem digit_rad : ∀ (t : Fin 4) (i : Fin 13) (j : Fin 3), InI 6 (Q t i j) := by unfold InI; decide
theorem digit_surj_fin : ∀ (t : Fin 4) (j : Fin 3) (d : Fin 13), ∃ i : Fin 13, Q t i j = (Int.ofNat d.val)-6 := by decide
theorem offset_zero : ∀ i : Fin 13, i.val < 10 → ZeroSum (O i) := by unfold ZeroSum; decide
theorem template_zero : ∀ (t : Fin 4) (i : Fin 13), ZeroSum (Q t i) := by unfold ZeroSum; decide
-- The new compression property: columns 0 and 1 need their own carries only.
theorem local_digits : ∀ (s t : Fin 4) (i : Fin 13) (j : Fin 3), j ≠ 2 → carry s j = carry t j → Q s i j = Q t i j := by decide
theorem type_inj : ∀ s t : Fin 4, (∀ j, carry s j = carry t j) → s = t := by decide
-- Canonical types 0 and 1 suffice for the first two columns.
theorem canonical_inj : ∀ (s t : Fin 4) (j : Fin 3), j ≠ 2 → s.val ≤ 1 → t.val ≤ 1 → carry s j = carry t j → s = t := by decide

def Valid (r : Int) (L : Fin 3 → Int → Int) (S : Pattern) : Prop :=
  ∀ j x, InI r x → L j x ≤ carry (S j x) j ∧ carry (S j x) j ≤ L j x+1
def Canonical (J : Int → Prop) (S : Pattern) : Prop := ∀ j x, J x → j ≠ 2 → (S j x).val ≤ 1
def LabelCarry (S : Pattern) (a : Row) : Row := fun j => carry (S j (a j)) j
def TailCompatible (S : Pattern) (M : Fin 13 → Matching) : Prop :=
  ∀ i a, 10 ≤ i.val → M i a → ∀ j, LabelCarry S a j = carry (S 2 (a 2)) j

def encode (r : Int) (S : Pattern) (i : Fin 13) (a : Row) : Row := fun j => a j + (2*r+1)*Q (S j (a j)) i j
def Lift (r : Int) (S : Pattern) (M : Fin 13 → Matching) : Matching := fun b => ∃ i a, M i a ∧ b = encode r S i a

theorem tail_digit (S : Pattern) (i : Fin 13) (a : Row)
    (h : ∀ j, LabelCarry S a j = carry (S 2 (a 2)) j) :
    ∀ j, Q (S j (a j)) i j = Q (S 2 (a 2)) i j := by
  intro j
  by_cases hj : j = 2
  · subst j; rfl
  · exact local_digits _ _ _ _ hj (h j)

theorem balanced_unique (r x y d e : Int) (hr : 0 ≤ r)
    (hx : InI r x) (hy : InI r y)
    (h : x+(2*r+1)*d = y+(2*r+1)*e) : x = y ∧ d = e := by
  unfold InI at *
  have hn : 0 ≤ 2*r+1 := by omega
  have hde : d = e := by
    by_cases hc : d = e
    · exact hc
    exfalso
    have ht : d + 1 ≤ e ∨ e + 1 ≤ d := by omega
    rcases ht with ht|ht
    · have hp := Int.mul_le_mul_of_nonneg_left ht hn
      rw [Int.mul_add,Int.mul_one] at hp
      omega
    · have hp := Int.mul_le_mul_of_nonneg_left ht hn
      rw [Int.mul_add,Int.mul_one] at hp
      omega
  subst e
  exact ⟨by omega,rfl⟩

theorem cross_digits (r : Int) (hr : 0 ≤ r) (S T : Pattern) (i k : Fin 13) (a b : Row)
    (ha : ∀ j, InI r (a j)) (hb : ∀ j, InI r (b j))
    (he : encode r S i a = encode r T k b) :
    a = b ∧ ∀ j, Q (S j (a j)) i j = Q (T j (b j)) k j := by
  have hh (j : Fin 3) := balanced_unique r _ _ _ _ hr (ha j) (hb j) (congrFun he j)
  exact ⟨funext (fun j => (hh j).1),fun j => (hh j).2⟩

theorem blind_mod_row (r : Int) (S T : Pattern) {L : Fin 3 → Int → Int}
    (hS : Valid r L S) (hT : Valid r L T) (i k : Fin 13) (a : Row)
    (ha : ∀ j, InI r (a j)) (hi : i.val < 10)
    (ht : 10 ≤ k.val → ∀ j, LabelCarry T a j = carry (T 2 (a 2)) j)
    (he : ∀ j, Q (S j (a j)) i j = Q (T j (a j)) k j) :
    i = k ∧ LabelCarry S a = LabelCarry T a := by
  have near (j : Fin 3) : -1 ≤ carry (S j (a j)) j - carry (T j (a j)) j ∧
      carry (S j (a j)) j - carry (T j (a j)) j ≤ 1 := by
    have hs := hS j (a j) (ha j)
    have ht := hT j (a j) (ha j)
    omega
  by_cases hk : k.val < 10
  · have hn : Near (O i) (O k) := by
      intro j
      have hh := he j
      rw [translation _ _ _ hi,translation _ _ _ hk] at hh
      have hn := near j
      omega
    have hik := offset_sep i k hi hk hn
    subst k
    refine ⟨rfl,funext (fun j => ?_)⟩
    have hh := he j
    rw [translation _ _ _ hi,translation _ _ _ hi] at hh
    unfold LabelCarry
    omega
  · have hk' : 10 ≤ k.val := by omega
    exfalso
    apply tail_sep (T 2 (a 2)) i k hi hk'
    intro j
    have hh := he j
    rw [translation _ _ _ hi,tail_digit T k a (ht hk') j] at hh
    have hn := near j
    have hc := ht hk' j
    unfold LabelCarry at hc
    rw [hc] at hn
    change -1 ≤ O i j - (Q (T 2 (a 2)) k j - carry (T 2 (a 2)) j) ∧
      O i j - (Q (T 2 (a 2)) k j - carry (T 2 (a 2)) j) ≤ 1
    omega

theorem blind_carries (r : Int) (hr : 0 ≤ r) (J : Int → Prop) (hJ : ∀ x, J x → InI r x)
    (S T : Pattern) (M N : Fin 13 → Matching) (hM : ∀ i, PerfectOn J (M i)) (hN : ∀ i, PerfectOn J (N i))
    {L : Fin 3 → Int → Int} (hS : Valid r L S) (hT : Valid r L T) (hNT : TailCompatible T N)
    (h : ∀ b, Lift r S M b ↔ Lift r T N b) :
    ∀ j x, J x → carry (S j x) j = carry (T j x) j := by
  intro j x hx
  obtain ⟨a,ha,hax,hau⟩ := (hM 0).2 j x hx
  obtain ⟨k,b,hb,he⟩ := (h (encode r S 0 a)).mp ⟨0,a,ha,rfl⟩
  obtain ⟨hab,hd⟩ := cross_digits r hr S T 0 k a b (fun j => hJ _ ((hM 0).1 a ha j)) (fun j => hJ _ ((hN k).1 b hb j)) he
  subst b
  have hh := (blind_mod_row r S T hS hT 0 k a (fun j => hJ _ ((hM 0).1 a ha j)) (by decide) (fun hk => hNT k a hk hb) hd).2
  have hj := congrFun hh j
  unfold LabelCarry at hj
  simpa [hax] using hj

theorem blind_patterns (r : Int) (hr : 0 ≤ r) (J : Int → Prop) (hJ : ∀ x, J x → InI r x)
    (S T : Pattern) (M N : Fin 13 → Matching) (hM : ∀ i, PerfectOn J (M i)) (hN : ∀ i, PerfectOn J (N i))
    {L : Fin 3 → Int → Int} (hS : Valid r L S) (hT : Valid r L T)
    (hcS : Canonical J S) (hcT : Canonical J T)
    (hMS : TailCompatible S M) (hNT : TailCompatible T N)
    (h : ∀ b, Lift r S M b ↔ Lift r T N b) :
    ∀ j x, J x → S j x = T j x := by
  have hc := blind_carries r hr J hJ S T M N hM hN hS hT hNT h
  intro j x hx
  by_cases hj : j ≠ 2
  · exact canonical_inj _ _ _ hj (hcS j x hx hj) (hcT j x hx hj) (hc j x hx)
  · have hj' : j = 2 := by omega
    subst j
    obtain ⟨a,ha,hax,hau⟩ := (hM 10).2 2 x hx
    obtain ⟨k,b,hb,he⟩ := (h (encode r S 10 a)).mp ⟨10,a,ha,rfl⟩
    obtain ⟨hab,hd⟩ := cross_digits r hr S T 10 k a b (fun j => hJ _ ((hM 10).1 a ha j)) (fun j => hJ _ ((hN k).1 b hb j)) he
    subst b
    have hs := hMS 10 a (by decide) ha
    have hk : 10 ≤ k.val := by
      by_cases hn : 10 ≤ k.val
      · exact hn
      have hkm : k.val < 10 := by omega
      have hki := (blind_mod_row r T S hT hS k 10 a (fun j => hJ _ ((hN k).1 a hb j)) hkm (fun _ => hs) (fun j => (hd j).symm)).1
      have hh : k.val = 10 := congrArg Fin.val hki
      omega
    have ht := hNT k a hk hb
    have htype : S 2 (a 2) = T 2 (a 2) := by
      apply type_inj
      intro l
      have hl := hc l (a l) ((hM 10).1 a ha l)
      have hsl := hs l
      have htl := ht l
      unfold LabelCarry at hsl htl
      rw [←hsl,←htl]
      exact hl
    simpa [hax] using htype

theorem blind_recover (r : Int) (hr : 0 ≤ r) (J : Int → Prop) (hJ : ∀ x, J x → InI r x)
    (S T : Pattern) (M N : Fin 13 → Matching) (hM : ∀ i, PerfectOn J (M i)) (hN : ∀ i, PerfectOn J (N i))
    {L : Fin 3 → Int → Int} (hS : Valid r L S) (hT : Valid r L T)
    (hcS : Canonical J S) (hcT : Canonical J T)
    (hMS : TailCompatible S M) (hNT : TailCompatible T N)
    (h : ∀ b, Lift r S M b ↔ Lift r T N b) :
    (∀ j x, J x → S j x = T j x) ∧ ∀ i a, M i a ↔ N i a := by
  have hp := blind_patterns r hr J hJ S T M N hM hN hS hT hcS hcT hMS hNT h
  refine ⟨hp,?_⟩
  intro i a
  constructor
  · intro ha
    obtain ⟨k,b,hb,he⟩ := (h (encode r S i a)).mp ⟨i,a,ha,rfl⟩
    obtain ⟨hab,hd⟩ := cross_digits r hr S T i k a b (fun j => hJ _ ((hM i).1 a ha j)) (fun j => hJ _ ((hN k).1 b hb j)) he
    subst b
    have hh := hd 0
    rw [hp 0 (a 0) ((hM i).1 a ha 0)] at hh
    have hik := digit_inj _ _ _ _ hh
    subst k
    exact hb
  · intro ha
    obtain ⟨k,b,hb,he⟩ := (h (encode r T i a)).mpr ⟨i,a,ha,rfl⟩
    obtain ⟨hab,hd⟩ := cross_digits r hr T S i k a b (fun j => hJ _ ((hN i).1 a ha j)) (fun j => hJ _ ((hM k).1 b hb j)) he
    subst b
    have hh := hd 0
    rw [hp 0 (a 0) ((hN i).1 a ha 0)] at hh
    have hik := digit_inj _ _ _ _ hh
    subst k
    exact hb

def DigitDomain (r : Int) (J : Int → Prop) (y : Int) : Prop := ∃ x d, J x ∧ InI 6 d ∧ y = x+(2*r+1)*d

theorem digit_cover (t : Fin 4) (j : Fin 3) (d : Int) (hd : InI 6 d) : ∃ i : Fin 13, Q t i j = d ∧ ∀ k, Q t k j = d → k = i := by
  have hb : 0 ≤ d+6 ∧ d+6 < 13 := by unfold InI at hd; omega
  let k : Fin 13 := ⟨(d+6).toNat,by omega⟩
  obtain ⟨i,hi⟩ := digit_surj_fin t j k
  have hk : (Int.ofNat k.val)-6 = d := by dsimp [k]; omega
  rw [hk] at hi
  exact ⟨i,hi,fun l hl => digit_inj _ _ _ _ (hl.trans hi.symm)⟩

theorem lift_on (r : Int) (hr : 0 ≤ r) (J : Int → Prop) (hJ : ∀ x, J x → InI r x)
    (S : Pattern) (M : Fin 13 → Matching) (hM : ∀ i, PerfectOn J (M i)) :
    PerfectOn (DigitDomain r J) (Lift r S M) := by
  constructor
  · intro b hb j
    obtain ⟨i,a,ha,rfl⟩ := hb
    exact ⟨a j,Q (S j (a j)) i j,(hM i).1 a ha j,digit_rad _ _ _,rfl⟩
  · intro j y hy
    obtain ⟨x,d,hx,hd,hy⟩ := hy
    obtain ⟨i,hi,hiu⟩ := digit_cover (S j x) j d hd
    obtain ⟨a,ha,hax,hau⟩ := (hM i).2 j x hx
    refine ⟨encode r S i a, ⟨i,a,ha,rfl⟩, ?_, ?_⟩
    · simp [encode,hax,hi,hy]
    · intro b hb hby
      obtain ⟨k,c,hc,rfl⟩ := hb
      have hh : c j + (2*r+1)*Q (S j (c j)) k j = x+(2*r+1)*d := hby.trans hy
      obtain ⟨hcx,hcd⟩ := balanced_unique r _ _ _ _ hr (hJ _ ((hM k).1 c hc j)) (hJ _ hx) hh
      rw [hcx] at hcd
      have hki := hiu k hcd
      subst k
      have hca := hau c hc hcx
      subst c
      rfl

theorem lift_zero (r : Int) (S : Pattern) (M : Fin 13 → Matching)
    (hH : ∀ i a, i.val < 10 → M i a → a 0 + a 1 + a 2 + (2*r+1)*
      (LabelCarry S a 0 + LabelCarry S a 1 + LabelCarry S a 2) = 0)
    (hK : ∀ i a, 10 ≤ i.val → M i a → ZeroSum a)
    (hMS : TailCompatible S M) : ∀ b, Lift r S M b → ZeroSum b := by
  intro b hb
  obtain ⟨i,a,ha,rfl⟩ := hb
  by_cases hi : i.val < 10
  · have hh := hH i a hi ha
    have ho := offset_zero i hi
    unfold ZeroSum at ho ⊢
    unfold encode LabelCarry at *
    rw [translation _ _ _ hi,translation _ _ _ hi,translation _ _ _ hi]
    have he : O i 0 + carry (S 0 (a 0)) 0 + (O i 1 + carry (S 1 (a 1)) 1) +
      (O i 2 + carry (S 2 (a 2)) 2) =
      carry (S 0 (a 0)) 0 + carry (S 1 (a 1)) 1 + carry (S 2 (a 2)) 2 := by omega
    rw [← he] at hh
    simp only [Int.mul_add] at hh ⊢
    omega
  · have hi' : 10 ≤ i.val := by omega
    have hs := tail_digit S i a (hMS i a hi' ha)
    have hz := hK i a hi' ha
    have ht := template_zero (S 2 (a 2)) i
    unfold ZeroSum at hz ht ⊢
    unfold encode
    rw [hs 0,hs 1]
    have hm : (2*r+1) * (Q (S 2 (a 2)) i 0 + Q (S 2 (a 2)) i 1 + Q (S 2 (a 2)) i 2) = 0 := by rw [ht,Int.mul_zero]
    simp only [Int.mul_add] at hm
    omega

#print axioms offset_sep
#print axioms tail_sep
#print axioms local_digits
#print axioms digit_cover
#print axioms canonical_inj
#print axioms blind_recover
#print axioms lift_on
#print axioms lift_zero
end CompressedCarry40
