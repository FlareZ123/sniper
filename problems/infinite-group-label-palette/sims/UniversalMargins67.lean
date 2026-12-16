import Std

namespace UniversalMargins67

/-- Each position has its own literal allowed edge-pair list. -/
inductive Realizes {α : Type} : List α → List (List α) → Prop
  | nil : Realizes [] []
  | cons {x xs m ms} : x ∈ m → Realizes xs ms → Realizes (x :: xs) (m :: ms)

/-- The arithmetic state is an additive code for endpoint incidences. -/
def mass {α : Type} (w : α → Nat) : List α → Nat
  | [] => 0
  | x :: xs => w x + mass w xs

def reach {α : Type} (w : α → Nat) : List (List α) → List Nat
  | [] => [0]
  | m :: ms => m.flatMap (fun x => (reach w ms).map (fun n => w x + n))

theorem realizes_length {α : Type} {xs : List α} {ms : List (List α)}
    (h : Realizes xs ms) : xs.length = ms.length := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]

theorem reach_correct {α : Type} (w : α → Nat) (ms : List (List α)) (n : Nat) :
    n ∈ reach w ms ↔ ∃ xs, Realizes xs ms ∧ mass w xs = n := by
  induction ms generalizing n with
  | nil =>
    constructor
    · intro h
      have hn : n = 0 := by simpa [reach] using h
      exact ⟨[], Realizes.nil, hn.symm⟩
    · rintro ⟨xs, h, hn⟩
      cases h
      simp [mass] at hn
      simp [reach, ← hn]
  | cons m ms ih =>
    constructor
    · intro h
      obtain ⟨x, hx, ht⟩ := List.mem_flatMap.mp h
      obtain ⟨a, ha, heq⟩ := List.mem_map.mp ht
      obtain ⟨xs, hxs, hm⟩ := (ih a).mp ha
      exact ⟨x :: xs, .cons hx hxs, by simp [mass, hm, heq]⟩
    · rintro ⟨ys, hys, hy⟩
      cases hys with
      | @cons x xs _ _ hx hxs =>
        apply List.mem_flatMap.mpr
        refine ⟨x, hx, List.mem_map.mpr ?_⟩
        exact ⟨mass w xs, (ih _).mpr ⟨xs, hxs, rfl⟩, hy⟩

/-- Coordinatewise subset of mask lists, in the same path order. -/
inductive Lower {α : Type} : List (List α) → List (List α) → Prop
  | nil : Lower [] []
  | cons {a b as bs} : (∀ x ∈ a, x ∈ b) → Lower as bs → Lower (a :: as) (b :: bs)

theorem lift_realizes {α : Type} {xs : List α} {as bs : List (List α)}
    (h : Realizes xs as) (l : Lower as bs) : Realizes xs bs := by
  induction h generalizing bs with
  | nil => cases l; exact .nil
  | cons hx _ ih =>
    cases l with
    | cons hsub ht => exact .cons (hsub _ hx) (ih ht)

theorem lower_selection {α : Type} (F ms : List (List α))
    (h : ∀ a ∈ ms, ∃ b ∈ F, ∀ x ∈ b, x ∈ a) :
    ∃ bs, bs.length = ms.length ∧ (∀ b ∈ bs, b ∈ F) ∧ Lower bs ms := by
  induction ms with
  | nil => exact ⟨[], rfl, by simp, .nil⟩
  | cons m ms ih =>
    obtain ⟨b, hb, hsub⟩ := h m (by simp)
    obtain ⟨bs, hl, hf, hlow⟩ := ih (fun a ha => h a (by simp [ha]))
    refine ⟨b :: bs, by simp [hl], ?_, .cons hsub hlow⟩
    intro a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · exact hb
    · exact hf a ha

/-- Quantifier order: a joint margin may have a different witness for each
    lower-mask tuple. No common pair per individual path is required. -/
theorem universal_margin {α : Type} (w : α → Nat) (F ms : List (List α)) (n : Nat)
    (h : ∀ a ∈ ms, ∃ b ∈ F, ∀ x ∈ b, x ∈ a)
    (u : ∀ bs : List (List α), bs.length = ms.length →
      (∀ b ∈ bs, b ∈ F) → n ∈ reach w bs) :
    ∃ xs, Realizes xs ms ∧ mass w xs = n := by
  obtain ⟨bs, hl, hf, hlow⟩ := lower_selection F ms h
  obtain ⟨xs, hx, hm⟩ := (reach_correct w bs n).mp (u bs hl hf)
  exact ⟨xs, lift_realizes hx hlow, hm⟩

/-- Reachability is permutation-invariant, justifying multiset enumeration. -/
theorem reach_perm {α : Type} (w : α → Nat) {as bs : List (List α)}
    (p : as.Perm bs) (n : Nat) : n ∈ reach w as ↔ n ∈ reach w bs := by
  induction p generalizing n with
  | nil => rfl
  | cons m _ ih =>
    simp only [reach, List.mem_flatMap, List.mem_map]
    constructor <;> rintro ⟨x, hx, a, ha, heq⟩
    · exact ⟨x, hx, a, (ih a).mp ha, heq⟩
    · exact ⟨x, hx, a, (ih a).mpr ha, heq⟩
  | swap a b l =>
    simp only [reach, List.mem_flatMap, List.mem_map]
    constructor <;> rintro ⟨x, hx, m, ⟨y, hy, k, hk, rfl⟩, heq⟩
    · exact ⟨y, hy, w x + k, ⟨x, hx, k, hk, rfl⟩, by omega⟩
    · exact ⟨y, hy, w x + k, ⟨x, hx, k, hk, rfl⟩, by omega⟩
  | trans _ _ ih1 ih2 => exact (ih1 n).trans (ih2 n)

/-- One step in the base-B digit decoding, valid below the base. -/
theorem digit_cancel (B a b x y : Nat) (ha : a < B) (hb : b < B)
    (h : a + B*x = b + B*y) : a = b ∧ x = y := by
  have hd : (a + B*x) % B = (b + B*y) % B := congrArg (· % B) h
  have he : a = b := by
    simpa [Nat.add_mod, Nat.mul_mod, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] using hd
  have hm : B*x = B*y := by omega
  exact ⟨he, Nat.eq_of_mul_eq_mul_left (by omega) hm⟩

def encode (B a b c d : Nat) : Nat := a + B*(b+B*(c+B*d))

theorem encode_injective (B a b c d e f g h : Nat)
    (ha : a < B) (hb : b < B) (hc : c < B)
    (he : e < B) (hf : f < B) (hg : g < B)
    (eq : encode B a b c d = encode B e f g h) :
    a=e ∧ b=f ∧ c=g ∧ d=h := by
  obtain ⟨h1,r1⟩ := digit_cancel B a e _ _ ha he eq
  obtain ⟨h2,r2⟩ := digit_cancel B b f _ _ hb hf r1
  obtain ⟨h3,h4⟩ := digit_cancel B c g d h hc hg r2
  exact ⟨h1,h2,h3,h4⟩

theorem encode_add (B a b c d e f g h : Nat) :
    encode B (a+e) (b+f) (c+g) (d+h) = encode B a b c d + encode B e f g h := by
  simp [encode, Nat.mul_add]
  omega

/-- A strict two-path improvement over the common-pair rule. -/
def aMask : List (Nat × Nat) := [(0,1),(1,0)]
def bMask : List (Nat × Nat) := [(0,0),(0,1),(1,1)]
def pairWeight (p : Nat × Nat) : Nat :=
  (if p.1=0 then 1 else 0) + 3*(if p.2=0 then 1 else 0)

theorem strict_joint_example :
    4 ∈ reach pairWeight [aMask,aMask] ∧
    4 ∈ reach pairWeight [aMask,bMask] ∧
    4 ∈ reach pairWeight [bMask,aMask] ∧
    4 ∈ reach pairWeight [bMask,bMask] ∧
    4 ∉ reach pairWeight [[(0,1)],[(0,1)]] := by decide

#print axioms strict_joint_example
#print axioms realizes_length
#print axioms reach_correct
#print axioms lift_realizes
#print axioms lower_selection
#print axioms universal_margin
#print axioms reach_perm
#print axioms digit_cancel
#print axioms encode_injective
#print axioms encode_add
end UniversalMargins67
