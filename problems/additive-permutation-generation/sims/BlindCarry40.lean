import Std

namespace BlindCarry40

abbrev Row := Fin 3 → Int
abbrev Matching := Row → Prop
abbrev Pattern := Fin 3 → Int → Fin 7
abbrev Template (q : Nat) := Fin 7 → Fin q → Row
abbrev Offsets (q : Nat) := Fin q → Row

def InI (r x : Int) : Prop := -r ≤ x ∧ x ≤ r

def PerfectOn (J : Int → Prop) (P : Matching) : Prop :=
  (∀ a, P a → ∀ j, J (a j)) ∧
  (∀ j x, J x → ∃ a, P a ∧ a j = x ∧ ∀ b, P b → b j = x → b = a)

def Perfect (r : Int) := PerfectOn (InI r)

def ZeroSum (a : Row) : Prop := a 0 + a 1 + a 2 = 0

def triple (a b c : Int) : Row := fun j => if j = 0 then a else if j = 1 then b else c

def perm (t : Fin 7) (j : Fin 3) : Fin 3 :=
  (([([0,1,2] : List (Fin 3)), [0,2,1], [1,0,2], [1,2,0], [2,0,1], [2,1,0]] : List (List (Fin 3))).getD (t.val-1) [0,1,2]).getD j.val 0

def rowType (t : Fin 7) : Row :=
  if t = 0 then triple 0 0 0 else fun j => triple 1 0 (-1) (perm t j)

def SignCarry (x z : Int) : Prop :=
  if x < 0 then 0 ≤ z ∧ z ≤ 1
  else if x > 0 then -1 ≤ z ∧ z ≤ 0
  else z = 0

def Near (a b : Row) : Prop := ∀ j, -1 ≤ a j - b j ∧ a j - b j ≤ 1

theorem sign_near (x z w : Int) (hz : SignCarry x z) (hw : SignCarry x w) :
    -1 ≤ z-w ∧ z-w ≤ 1 := by
  unfold SignCarry at hz hw
  split at hz <;> split at hw <;> try omega
  all_goals split at hz <;> split at hw <;> omega

theorem type_injective : ∀ s t : Fin 7, (∀ j, rowType s j = rowType t j) → s = t := by decide

-- These finite hypotheses are checked below for radices 13 and 17.
structure BlindTemplate (q m : Nat) (Q : Template q) (O : Offsets q) : Prop where
  translation : ∀ t i j, i.val < m → Q t i j = O i j + rowType t j
  offSeparate : ∀ i k, i.val < m → k.val < m → Near (O i) (O k) → i = k
  tailSeparate : ∀ t i k, i.val < m → m ≤ k.val → ¬ Near (O i) (fun j => Q t k j-rowType t j)
  digitInjective : ∀ t i k j, Q t i j = Q t k j → i = k

def ValidPattern (r : Int) (L : Fin 3 → Int → Int) (S : Pattern) : Prop :=
  ∀ j x, InI r x → L j x ≤ rowType (S j x) j ∧ rowType (S j x) j ≤ L j x + 1

def LabelCarry (S : Pattern) (a : Row) : Row := fun j => rowType (S j (a j)) j

def TailCompatible {q : Nat} (m : Nat) (S : Pattern) (M : Fin q → Matching) : Prop :=
  ∀ i a, m ≤ i.val → M i a → S 0 (a 0) = S 1 (a 1) ∧ S 1 (a 1) = S 2 (a 2)

def encode {q : Nat} (r : Int) (Q : Template q) (S : Pattern) (i : Fin q) (a : Row) : Row :=
  fun j => a j + (2*r+1) * Q (S j (a j)) i j

def Lift {q : Nat} (r : Int) (Q : Template q) (S : Pattern) (M : Fin q → Matching) : Matching :=
  fun b => ∃ i a, M i a ∧ b = encode r Q S i a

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

theorem tail_common (S : Pattern) (a : Row)
    (h : S 0 (a 0) = S 1 (a 1) ∧ S 1 (a 1) = S 2 (a 2)) :
    ∀ j, S j (a j) = S 0 (a 0) := by
  intro j
  have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hj with hj|hj|hj
  · subst j; rfl
  · subst j; exact h.1.symm
  · subst j; exact h.2.symm.trans h.1.symm

theorem cross_digits {q : Nat} (r : Int) (hr : 0 ≤ r) (Q : Template q)
    (S T : Pattern) (i k : Fin q) (a b : Row)
    (ha : ∀ j, InI r (a j)) (hb : ∀ j, InI r (b j))
    (he : encode r Q S i a = encode r Q T k b) :
    a = b ∧ ∀ j, Q (S j (a j)) i j = Q (T j (b j)) k j := by
  have hh (j : Fin 3) : a j = b j ∧ Q (S j (a j)) i j = Q (T j (b j)) k j :=
    balanced_unique r _ _ _ _ hr (ha j) (hb j) (congrFun he j)
  exact ⟨funext (fun j => (hh j).1),fun j => (hh j).2⟩

theorem blind_mod_row {q m : Nat} (Q : Template q) (O : Offsets q)
    (hQ : BlindTemplate q m Q O) (r : Int) (S T : Pattern)
    {L : Fin 3 → Int → Int} (hS : ValidPattern r L S) (hT : ValidPattern r L T)
    (i k : Fin q) (a : Row) (ha : ∀ j, InI r (a j)) (hi : i.val < m)
    (ht : m ≤ k.val → ∀ j, T j (a j) = T 0 (a 0))
    (he : ∀ j, Q (S j (a j)) i j = Q (T j (a j)) k j) :
    i = k ∧ LabelCarry S a = LabelCarry T a := by
  have near (j : Fin 3) : -1 ≤ rowType (S j (a j)) j - rowType (T j (a j)) j ∧
      rowType (S j (a j)) j - rowType (T j (a j)) j ≤ 1 := by
    have hs := hS j (a j) (ha j)
    have ht := hT j (a j) (ha j)
    omega
  have he' (j : Fin 3) := he j
  by_cases hk : k.val < m
  · have hn : Near (O i) (O k) := by
      intro j
      have hh := he' j
      rw [hQ.translation _ _ _ hi,hQ.translation _ _ _ hk] at hh
      have hn := near j
      omega
    have hik := hQ.offSeparate i k hi hk hn
    subst k
    refine ⟨rfl,funext (fun j => ?_)⟩
    have hh := he' j
    rw [hQ.translation _ _ _ hi,hQ.translation _ _ _ hi] at hh
    unfold LabelCarry
    omega
  · have hk' : m ≤ k.val := by omega
    exfalso
    apply hQ.tailSeparate (T 0 (a 0)) i k hi hk'
    intro j
    have hh := he' j
    rw [hQ.translation _ _ _ hi, ht hk' j] at hh
    have hn := near j
    rw [ht hk' j] at hn
    change -1 ≤ O i j - (Q (T 0 (a 0)) k j - rowType (T 0 (a 0)) j) ∧
      O i j - (Q (T 0 (a 0)) k j - rowType (T 0 (a 0)) j) ≤ 1
    omega

theorem blind_carries {q m : Nat} (Q : Template q) (O : Offsets q)
    (hQ : BlindTemplate q m Q O) (hm : 0 < m) (hmq : m < q)
    (r : Int) (hr : 0 ≤ r) (J : Int → Prop) (hJ : ∀ x, J x → InI r x) (S T : Pattern) (M N : Fin q → Matching)
    (hM : ∀ i, PerfectOn J (M i)) (hN : ∀ i, PerfectOn J (N i))
    {L : Fin 3 → Int → Int} (hS : ValidPattern r L S) (hT : ValidPattern r L T)
    (hNT : TailCompatible m T N)
    (h : ∀ b, Lift r Q S M b ↔ Lift r Q T N b) :
    ∀ j x, J x → rowType (S j x) j = rowType (T j x) j := by
  let first : Fin q := ⟨0,by omega⟩
  intro j x hx
  obtain ⟨a,ha,hax,hau⟩ := (hM first).2 j x hx
  obtain ⟨k,b,hb,he⟩ := (h (encode r Q S first a)).mp ⟨first,a,ha,rfl⟩
  obtain ⟨hab,hd⟩ := cross_digits r hr Q S T first k a b (fun j => hJ _ ((hM first).1 a ha j)) (fun j => hJ _ ((hN k).1 b hb j)) he
  subst b
  have ht (hk : m ≤ k.val) := tail_common T a (hNT k a hk hb)
  have hh := (blind_mod_row Q O hQ r S T hS hT first k a (fun j => hJ _ ((hM first).1 a ha j)) hm ht hd).2
  have hj := congrFun hh j
  unfold LabelCarry at hj
  simpa [hax] using hj

theorem blind_patterns {q m : Nat} (Q : Template q) (O : Offsets q)
    (hQ : BlindTemplate q m Q O) (hm : 0 < m) (hmq : m < q)
    (r : Int) (hr : 0 ≤ r) (J : Int → Prop) (hJ : ∀ x, J x → InI r x) (S T : Pattern) (M N : Fin q → Matching)
    (hM : ∀ i, PerfectOn J (M i)) (hN : ∀ i, PerfectOn J (N i))
    {L : Fin 3 → Int → Int} (hS : ValidPattern r L S) (hT : ValidPattern r L T)
    (hMS : TailCompatible m S M) (hNT : TailCompatible m T N)
    (h : ∀ b, Lift r Q S M b ↔ Lift r Q T N b) :
    ∀ j x, J x → S j x = T j x := by
  have hc := blind_carries Q O hQ hm hmq r hr J hJ S T M N hM hN hS hT hNT h
  let firstTail : Fin q := ⟨m,hmq⟩
  intro j x hx
  obtain ⟨a,ha,hax,hau⟩ := (hM firstTail).2 j x hx
  obtain ⟨k,b,hb,he⟩ := (h (encode r Q S firstTail a)).mp ⟨firstTail,a,ha,rfl⟩
  obtain ⟨hab,hd⟩ := cross_digits r hr Q S T firstTail k a b (fun j => hJ _ ((hM firstTail).1 a ha j)) (fun j => hJ _ ((hN k).1 b hb j)) he
  subst b
  have hs := tail_common S a (hMS firstTail a (by simp [firstTail]) ha)
  have hk : m ≤ k.val := by
    by_cases hn : m ≤ k.val
    · exact hn
    have hkm : k.val < m := by omega
    have hs' (_ : m ≤ firstTail.val) := hs
    have hd' (l : Fin 3) := (hd l).symm
    have hki := (blind_mod_row Q O hQ r T S hT hS k firstTail a (fun j => hJ _ ((hN k).1 a hb j)) hkm hs' hd').1
    have hh : k.val = m := congrArg Fin.val hki
    omega
  have ht := tail_common T a (hNT k a hk hb)
  have htype : S 0 (a 0) = T 0 (a 0) := by
    apply type_injective
    intro l
    have hl := hc l (a l) ((hM firstTail).1 a ha l)
    rw [hs l,ht l] at hl
    exact hl
  rw [←hax,hs j,ht j,htype]

-- Strong equality of complete matchings implies equality of the pattern on
-- all finite labels AND of every input, regardless of supplied radix.
theorem blind_recover {q m : Nat} (Q : Template q) (O : Offsets q)
    (hQ : BlindTemplate q m Q O) (hm : 0 < m) (hmq : m < q)
    (r : Int) (hr : 0 ≤ r) (J : Int → Prop) (hJ : ∀ x, J x → InI r x) (S T : Pattern) (M N : Fin q → Matching)
    (hM : ∀ i, PerfectOn J (M i)) (hN : ∀ i, PerfectOn J (N i))
    {L : Fin 3 → Int → Int} (hS : ValidPattern r L S) (hT : ValidPattern r L T)
    (hMS : TailCompatible m S M) (hNT : TailCompatible m T N)
    (h : ∀ b, Lift r Q S M b ↔ Lift r Q T N b) :
    (∀ j x, J x → S j x = T j x) ∧ ∀ i a, M i a ↔ N i a := by
  have hp := blind_patterns Q O hQ hm hmq r hr J hJ S T M N hM hN hS hT hMS hNT h
  refine ⟨hp,?_⟩
  intro i a
  constructor
  · intro ha
    obtain ⟨k,b,hb,he⟩ := (h (encode r Q S i a)).mp ⟨i,a,ha,rfl⟩
    obtain ⟨hab,hd⟩ := cross_digits r hr Q S T i k a b (fun j => hJ _ ((hM i).1 a ha j)) (fun j => hJ _ ((hN k).1 b hb j)) he
    subst b
    have hh := hd 0
    rw [hp 0 (a 0) ((hM i).1 a ha 0)] at hh
    have hik := hQ.digitInjective _ _ _ _ hh
    subst k
    exact hb
  · intro ha
    obtain ⟨k,b,hb,he⟩ := (h (encode r Q T i a)).mpr ⟨i,a,ha,rfl⟩
    obtain ⟨hab,hd⟩ := cross_digits r hr Q T S i k a b (fun j => hJ _ ((hN i).1 a ha j)) (fun j => hJ _ ((hM k).1 b hb j)) he
    subst b
    have hh := hd 0
    rw [hp 0 (a 0) ((hN i).1 a ha 0)] at hh
    have hik := hQ.digitInjective _ _ _ _ hh
    subst k
    exact hb

-- Generic coverage: balanced-digit decomposition, one occurrence in each
-- inner slot, and each outer digit exactly once per type and coordinate.
structure FullTemplate (q : Nat) (R : Int) (Q : Template q) : Prop where
  radius : ∀ t i j, InI R (Q t i j)
  zero : ∀ t i, ZeroSum (Q t i)
  cover : ∀ t j d, InI R d → ∃ i, Q t i j = d ∧ ∀ k, Q t k j = d → k = i

theorem balanced_bounds (r R x d : Int) (hr : 0 ≤ r)
    (hx : InI r x) (hd : InI R d) : InI ((2*r+1)*R+r) (x+(2*r+1)*d) := by
  unfold InI at *
  have hn : 0 ≤ 2*r+1 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hd.1 hn
  have h2 := Int.mul_le_mul_of_nonneg_left hd.2 hn
  rw [Int.mul_neg] at h1
  omega

theorem balanced_cover (r R y : Int) (hr : 0 ≤ r) (hy : InI ((2*r+1)*R+r) y) :
    ∃ x d, InI r x ∧ InI R d ∧ y = x+(2*r+1)*d := by
  let n := 2*r+1
  have hn : 0 < n := by dsimp [n]; omega
  let x := (y+r)%n-r
  let d := (y+r)/n
  have hm0 := Int.emod_nonneg (y+r) (by omega : n ≠ 0)
  have hm1 := Int.emod_lt_of_pos (y+r) hn
  have he := Int.emod_add_mul_ediv (y+r) n
  have hx : InI r x := by unfold InI x; dsimp [n] at hm0 hm1 ⊢; omega
  have heq : y = x+n*d := by unfold x d; omega
  refine ⟨x,d,hx,?_,heq⟩
  unfold InI at hx hy ⊢
  change -R ≤ d ∧ d ≤ R
  change -(n*R+r) ≤ y ∧ y ≤ n*R+r at hy
  constructor
  · by_cases h : -R ≤ d
    · exact h
    have hd : d+1 ≤ -R := by omega
    have hh := Int.mul_le_mul_of_nonneg_left hd (by omega : 0 ≤ n)
    rw [Int.mul_add,Int.mul_one,Int.mul_neg] at hh
    dsimp [n] at hh hy heq
    omega
  · by_cases h : d ≤ R
    · exact h
    have hd : R+1 ≤ d := by omega
    have hh := Int.mul_le_mul_of_nonneg_left hd (by omega : 0 ≤ n)
    rw [Int.mul_add,Int.mul_one] at hh
    dsimp [n] at hh hy heq
    omega

def DigitDomain (r R : Int) (J : Int → Prop) (y : Int) : Prop :=
  ∃ x d, J x ∧ InI R d ∧ y = x+(2*r+1)*d

-- All slots may use a common arbitrary subset of the inner interval.
-- This is needed for bounded holes and every odd output residue.
theorem lift_on {q : Nat} (r R : Int) (hr : 0 ≤ r) (Q : Template q)
    (hQ : FullTemplate q R Q) (J : Int → Prop) (hJ : ∀ x, J x → InI r x)
    (S : Pattern) (M : Fin q → Matching) (hM : ∀ i, PerfectOn J (M i)) :
    PerfectOn (DigitDomain r R J) (Lift r Q S M) := by
  constructor
  · intro b hb j
    obtain ⟨i,a,ha,rfl⟩ := hb
    exact ⟨a j,Q (S j (a j)) i j,(hM i).1 a ha j,hQ.radius _ _ _,rfl⟩
  · intro j y hy
    obtain ⟨x,d,hx,hd,hy⟩ := hy
    obtain ⟨i,hi,hiu⟩ := hQ.cover (S j x) j d hd
    obtain ⟨a,ha,hax,hau⟩ := (hM i).2 j x hx
    refine ⟨encode r Q S i a, ⟨i,a,ha,rfl⟩, ?_, ?_⟩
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

theorem lift_perfect {q : Nat} (r R : Int) (hr : 0 ≤ r) (Q : Template q)
    (hQ : FullTemplate q R Q) (S : Pattern) (M : Fin q → Matching) (hM : ∀ i, Perfect r (M i)) :
    Perfect ((2*r+1)*R+r) (Lift r Q S M) := by
  have h := lift_on r R hr Q hQ (InI r) (fun _ hx => hx) S M hM
  have he (y : Int) : DigitDomain r R (InI r) y ↔ InI ((2*r+1)*R+r) y := by
    constructor
    · intro hy
      obtain ⟨x,d,hx,hd,rfl⟩ := hy
      exact balanced_bounds r R x d hr hx hd
    · exact balanced_cover r R y hr
  unfold Perfect PerfectOn
  exact ⟨fun a ha j => (he _).mp (h.1 a ha j), fun j x hx => h.2 j x ((he x).mpr hx)⟩

-- Fixed filler matchings on disjoint domains can be added without losing
-- perfect coverage or the ability to isolate the data matching.
theorem union_perfect (J K : Int → Prop) (M N : Matching)
    (hJ : PerfectOn J M) (hK : PerfectOn K N) (hd : ∀ x, J x → ¬ K x) :
    PerfectOn (fun x => J x ∨ K x) (fun a => M a ∨ N a) := by
  constructor
  · intro a ha j
    rcases ha with ha|ha
    · exact Or.inl (hJ.1 a ha j)
    · exact Or.inr (hK.1 a ha j)
  · intro j x hx
    rcases hx with hx|hx
    · obtain ⟨a,ha,he,hu⟩ := hJ.2 j x hx
      refine ⟨a,Or.inl ha,he,?_⟩
      intro b hb hbx
      rcases hb with hb|hb
      · exact hu b hb hbx
      · exfalso; apply hd x hx; rw [←hbx]; exact hK.1 b hb j
    · obtain ⟨a,ha,he,hu⟩ := hK.2 j x hx
      refine ⟨a,Or.inr ha,he,?_⟩
      intro b hb hbx
      rcases hb with hb|hb
      · exfalso; have hj := hJ.1 b hb j; rw [hbx] at hj; exact hd x hj hx
      · exact hu b hb hbx

theorem union_recover (J K : Int → Prop) (M N F : Matching)
    (hM : PerfectOn J M) (hN : PerfectOn J N) (hF : PerfectOn K F)
    (hd : ∀ x, J x → ¬ K x) (h : ∀ a, (M a ∨ F a) ↔ (N a ∨ F a)) :
    ∀ a, M a ↔ N a := by
  intro a
  constructor
  · intro ha
    rcases (h a).mp (Or.inl ha) with hb|hb
    · exact hb
    · exfalso; exact hd (a 0) (hM.1 a ha 0) (hF.1 a hb 0)
  · intro ha
    rcases (h a).mpr (Or.inl ha) with hb|hb
    · exact hb
    · exfalso; exact hd (a 0) (hN.1 a ha 0) (hF.1 a hb 0)

theorem lift_zero {q m : Nat} (r R : Int) (Q : Template q) (O : Offsets q)
    (hQ : BlindTemplate q m Q O) (hFull : FullTemplate q R Q)
    (hO : ∀ i, i.val < m → ZeroSum (O i))
    (S : Pattern) (M : Fin q → Matching)
    (hH : ∀ i a, i.val < m → M i a → a 0 + a 1 + a 2 + (2*r+1)*
      (LabelCarry S a 0 + LabelCarry S a 1 + LabelCarry S a 2) = 0)
    (hK : ∀ i a, m ≤ i.val → M i a → ZeroSum a)
    (hMS : TailCompatible m S M) : ∀ b, Lift r Q S M b → ZeroSum b := by
  intro b hb
  obtain ⟨i,a,ha,rfl⟩ := hb
  by_cases hi : i.val < m
  · have hh := hH i a hi ha
    have ho := hO i hi
    unfold ZeroSum at ho ⊢
    unfold encode LabelCarry at *
    rw [hQ.translation _ _ _ hi,hQ.translation _ _ _ hi,hQ.translation _ _ _ hi]
    have he : O i 0 + rowType (S 0 (a 0)) 0 + (O i 1 + rowType (S 1 (a 1)) 1) +
      (O i 2 + rowType (S 2 (a 2)) 2) =
      rowType (S 0 (a 0)) 0 + rowType (S 1 (a 1)) 1 + rowType (S 2 (a 2)) 2 := by omega
    rw [← he] at hh
    simp only [Int.mul_add] at hh ⊢
    omega
  · have hi' : m ≤ i.val := by omega
    have hs := tail_common S a (hMS i a hi' ha)
    have hz := hK i a hi' ha
    have ht := hFull.zero (S 0 (a 0)) i
    unfold ZeroSum at hz ht ⊢
    unfold encode
    rw [hs 1,hs 2]
    have hm : (2*r+1) * (Q (S 0 (a 0)) i 0 + Q (S 0 (a 0)) i 1 + Q (S 0 (a 0)) i 2) = 0 := by rw [ht,Int.mul_zero]
    simp only [Int.mul_add] at hm
    omega

-- The optimal ten-offset radix-13 instance.
def offsets13 : Offsets 13 := fun i =>
  ([triple (-5) 1 4,triple (-4) (-1) 5,triple (-3) 2 1,triple 3 (-5) 2,
    triple 2 3 (-5),triple 1 (-4) 3,triple (-2) 4 (-2),triple (-1) 5 (-4),
    triple 4 (-3) (-1),triple 5 (-2) (-3)] : List Row).getD i.val (triple 0 0 0)

def offsets17 : Offsets 17 := fun i =>
  ([triple (-7) 1 6, triple (-6) (-1) 7, triple (-5) 2 3,
    triple (-4) 3 1, triple 4 (-6) 2, triple 2 (-7) 5,
    triple 3 4 (-7), triple 1 (-5) 4, triple (-3) 5 (-2),
    triple (-2) 6 (-4), triple (-1) 7 (-6), triple 6 (-3) (-3),
    triple 5 (-4) (-1), triple 7 (-2) (-5)] : List Row).getD i.val (triple 0 0 0)

def zeroTail (R : Int) (i : Nat) : Row :=
  ([triple (-R) 0 R,triple 0 R (-R),triple R (-R) 0] : List Row).getD i (triple 0 0 0)

def nonzeroTail (R : Int) (i : Nat) : Row :=
  ([triple (-R+1) R (-1),triple 1 (-R) (R-1),triple (-R) 0 R] : List Row).getD i (triple 0 0 0)

def template {q : Nat} (m : Nat) (R : Int) (O : Offsets q) : Template q := fun t i j =>
  if i.val < m then O i j + rowType t j
  else if t = 0 then zeroTail R (i.val-m) j
  else nonzeroTail R (i.val-m) (perm t j)

def Q13 := template 10 6 offsets13

def Q17 := template 14 8 offsets17

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem blind13 : BlindTemplate 13 10 Q13 offsets13 := by
  constructor
  · intro t i j h; simp [Q13,template,h]
  · unfold Near; decide
  · unfold Near; decide
  · decide

theorem blind17 : BlindTemplate 17 14 Q17 offsets17 := by
  constructor
  · intro t i j h; simp [Q17,template,h]
  · unfold Near; decide
  · unfold Near; decide
  · decide

theorem offsets13_zero : ∀ i : Fin 13, i.val < 10 → ZeroSum (offsets13 i) := by unfold ZeroSum; decide

theorem offsets17_zero : ∀ i : Fin 17, i.val < 14 → ZeroSum (offsets17 i) := by unfold ZeroSum; decide

theorem full13 : FullTemplate 13 6 Q13 := by
  constructor
  · unfold InI; decide
  · unfold ZeroSum; decide
  · have hh : ∀ t j (d : Fin 13), ∃ i, Q13 t i j = (Int.ofNat d.val)-6 := by decide
    intro t j d hd
    have hb : 0 ≤ d+6 ∧ d+6 < 13 := by unfold InI at hd; omega
    let k : Fin 13 := ⟨(d+6).toNat,by omega⟩
    obtain ⟨i,hi⟩ := hh t j k
    have hk : (Int.ofNat k.val)-6 = d := by dsimp [k]; omega
    rw [hk] at hi
    exact ⟨i,hi,fun l hl => blind13.digitInjective _ _ _ _ (hl.trans hi.symm)⟩

theorem full17 : FullTemplate 17 8 Q17 := by
  constructor
  · unfold InI; decide
  · unfold ZeroSum; decide
  · have hh : ∀ t j (d : Fin 17), ∃ i, Q17 t i j = (Int.ofNat d.val)-8 := by decide
    intro t j d hd
    have hb : 0 ≤ d+8 ∧ d+8 < 17 := by unfold InI at hd; omega
    let k : Fin 17 := ⟨(d+8).toNat,by omega⟩
    obtain ⟨i,hi⟩ := hh t j k
    have hk : (Int.ofNat k.val)-8 = d := by dsimp [k]; omega
    rw [hk] at hi
    exact ⟨i,hi,fun l hl => blind17.digitInjective _ _ _ _ (hl.trans hi.symm)⟩

-- Explicit all-inner-radius global lifts with 10 and 14 modular slots.
theorem lift13 (r : Int) (hr : 0 ≤ r) (S : Pattern) (M : Fin 13 → Matching)
    (hM : ∀ i, Perfect r (M i))
    (hH : ∀ i a, i.val < 10 → M i a → a 0 + a 1 + a 2 + (2*r+1)*
      (LabelCarry S a 0 + LabelCarry S a 1 + LabelCarry S a 2) = 0)
    (hK : ∀ i a, 10 ≤ i.val → M i a → ZeroSum a)
    (hMS : TailCompatible 10 S M) :
    Perfect (13*r+6) (Lift r Q13 S M) ∧ ∀ b, Lift r Q13 S M b → ZeroSum b := by
  have hh := lift_perfect r 6 hr Q13 full13 S M hM
  have he : (2*r+1)*6+r = 13*r+6 := by omega
  rw [he] at hh
  exact ⟨hh,lift_zero r 6 Q13 offsets13 blind13 full13 offsets13_zero S M hH hK hMS⟩

theorem lift17 (r : Int) (hr : 0 ≤ r) (S : Pattern) (M : Fin 17 → Matching)
    (hM : ∀ i, Perfect r (M i))
    (hH : ∀ i a, i.val < 14 → M i a → a 0 + a 1 + a 2 + (2*r+1)*
      (LabelCarry S a 0 + LabelCarry S a 1 + LabelCarry S a 2) = 0)
    (hK : ∀ i a, 14 ≤ i.val → M i a → ZeroSum a)
    (hMS : TailCompatible 14 S M) :
    Perfect (17*r+8) (Lift r Q17 S M) ∧ ∀ b, Lift r Q17 S M b → ZeroSum b := by
  have hh := lift_perfect r 8 hr Q17 full17 S M hM
  have he : (2*r+1)*8+r = 17*r+8 := by omega
  rw [he] at hh
  exact ⟨hh,lift_zero r 8 Q17 offsets17 blind17 full17 offsets17_zero S M hH hK hMS⟩

#print axioms blind_recover
#print axioms lift_on
#print axioms union_perfect
#print axioms union_recover
#print axioms lift_perfect
#print axioms lift_zero
#print axioms balanced_cover
#print axioms blind13
#print axioms blind17
#print axioms full13
#print axioms full17
#print axioms lift13
#print axioms lift17

end BlindCarry40
