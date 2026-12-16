import Std

namespace RainbowCore16

-- The two nonbackground parity bits; the third bit is fixed by degree parity.
def X (a b : Fin 4) : Fin 4 := ⟨(a.val ^^^ b.val) % 4, by omega⟩

 theorem xor_assoc : ∀ a b c : Fin 4, X (X a b) c = X a (X b c) := by decide
 theorem xor_zero : ∀ a : Fin 4, X a 0 = a := by decide
 theorem zero_xor : ∀ a : Fin 4, X 0 a = a := by decide
 theorem xor_cancel : ∀ a b : Fin 4, X a (X a b) = b := by decide
 theorem xor_self : ∀ a : Fin 4, X a a = 0 := by decide

-- For one rainbow triangle, t is its nonzero port parity. At an even hub,
-- the two private neighbors occupy the other two nonzero parity vectors.
def oneEven (s p : Fin 4) : Prop :=
  ∃ t : Fin 4, t ≠ 0 ∧ p = X s t ∧ (p = 0 ∨ p = t)

def oneOdd (s p : Fin 4) : Prop :=
  ∃ t : Fin 4, t ≠ 0 ∧ p = X s t

 theorem single_even : ∀ s p : Fin 4,
     oneEven s p ↔ (s = 0 ∧ p ≠ 0) ∨ (s ≠ 0 ∧ p = 0) := by unfold oneEven; decide
 theorem single_odd : ∀ s p : Fin 4, oneOdd s p ↔ p ≠ s := by unfold oneOdd; decide

def wordXor : List (Fin 4) → Fin 4
  | [] => 0
  | t :: ts => X t (wordXor ts)

 theorem pair_nonzero : ∀ s : Fin 4, ∃ a b : Fin 4,
   a ≠ 0 ∧ b ≠ 0 ∧ X a b = s := by decide

 theorem any_sum (n : Nat) (s : Fin 4) : ∃ ts : List (Fin 4),
     ts.length = n + 2 ∧ (∀ t ∈ ts, t ≠ 0) ∧ wordXor ts = s := by
  induction n generalizing s with
  | zero =>
    obtain ⟨a,b,ha,hb,hs⟩ := pair_nonzero s
    refine ⟨[a,b], rfl, ?_, ?_⟩
    · intro t ht
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
      rcases ht with rfl | rfl <;> assumption
    · simpa only [wordXor, xor_zero] using hs
  | succ n ih =>
    obtain ⟨ts,hl,hn,hs⟩ := ih (X 1 s)
    refine ⟨1 :: ts, ?_, ?_, ?_⟩
    · simp [hl]
    · intro t ht
      rcases List.mem_cons.mp ht with rfl | ht
      · decide
      · exact hn t ht
    · simp only [wordXor, hs, xor_cancel]

 theorem repeat_pair (t : Fin 4) (ts : List (Fin 4)) :
     wordXor (t :: t :: ts) = wordXor ts := by
  simp only [wordXor, xor_cancel]

 theorem odd_uniform (n : Nat) (t : Fin 4) :
     wordXor (List.replicate (2*n+1) t) = t := by
  induction n with
  | zero => simp [wordXor, xor_zero]
  | succ n ih =>
    have he : 2*(n+1)+1 = (2*n+1)+1+1 := by omega
    rw [he, List.replicate_succ, List.replicate_succ, repeat_pair, ih]

-- Local arithmetic of uniform port pairs with background color 2.
inductive T where | a | b | c deriving DecidableEq

def P (k d : Int) : T → Int × Int × Int
  | .a => (0,k,d+k)
  | .b => (k,0,d+k)
  | .c => (k,k,d)

def D (m : Int) (p q : Int × Int × Int) : Prop :=
  m ∣ p.1-q.1 ∧ m ∣ p.2.1-q.2.1 ∧ m ∣ p.2.2-q.2.2

 theorem dvd_swap (m x y : Int) : (m ∣ x-y) ↔ (m ∣ y-x) := by
  have h : -(x-y) = y-x := by omega
  rw [← h, Int.dvd_neg]

 theorem dvd_sum_cancel {m a b : Int} (h : m ∣ a) :
     (m ∣ a+b) ↔ (m ∣ b) := by
  constructor
  · intro h'
    have hh := Int.dvd_sub h' h
    have he : a+b-a=b := by omega
    simpa only [he] using hh
  · exact Int.dvd_add h

 theorem same_type (m k l d e : Int) (t : T) :
     D m (P k d t) (P l e t) ↔ (m ∣ k-l) ∧ (m ∣ d-e) := by
  cases t <;> simp only [D,P,Int.sub_self,Int.dvd_zero,true_and]
  · have he : d+k-(e+l) = (k-l)+(d-e) := by omega
    rw [he]
    constructor
    · rintro ⟨h,h'⟩; exact ⟨h,(dvd_sum_cancel h).mp h'⟩
    · rintro ⟨h,h'⟩; exact ⟨h,Int.dvd_add h h'⟩
  · have he : d+k-(e+l) = (k-l)+(d-e) := by omega
    rw [he]
    constructor
    · rintro ⟨h,h'⟩; exact ⟨h,(dvd_sum_cancel h).mp h'⟩
    · rintro ⟨h,h'⟩; exact ⟨h,Int.dvd_add h h'⟩
  · constructor
    · rintro ⟨h,_,h'⟩; exact ⟨h,h'⟩
    · rintro ⟨h,h'⟩; exact ⟨h,h,h'⟩

 theorem D_symm (m : Int) (p q : Int × Int × Int) : D m p q ↔ D m q p := by
  unfold D
  constructor <;> rintro ⟨h1,h2,h3⟩ <;>
    exact ⟨(dvd_swap _ _ _).mp h1,(dvd_swap _ _ _).mp h2,(dvd_swap _ _ _).mp h3⟩

 theorem ab_case (m k l d e : Int) :
     D m (P k d .a) (P l e .b) ↔ (m ∣ k) ∧ (m ∣ l) ∧ (m ∣ d-e) := by
  simp only [D,P,Int.zero_sub,Int.sub_zero,Int.dvd_neg]
  have he : d+k-(e+l) = (k-l)+(d-e) := by omega
  rw [he]
  constructor
  · rintro ⟨hl,hk,h⟩
    exact ⟨hk,hl,(dvd_sum_cancel (Int.dvd_sub hk hl)).mp h⟩
  · rintro ⟨hk,hl,h⟩
    exact ⟨hl,hk,Int.dvd_add (Int.dvd_sub hk hl) h⟩

 theorem ac_case (m k l d e : Int) :
     D m (P k d .a) (P l e .c) ↔ (m ∣ k) ∧ (m ∣ l) ∧ (m ∣ d-e) := by
  simp only [D,P,Int.zero_sub,Int.dvd_neg]
  have he : d+k-e = k+(d-e) := by omega
  rw [he]
  constructor
  · rintro ⟨hl,hkl,h⟩
    have hk : m ∣ k := by
      have hh := Int.dvd_add hkl hl
      have h' : k-l+l=k := by omega
      simpa only [h'] using hh
    exact ⟨hk,hl,(dvd_sum_cancel hk).mp h⟩
  · rintro ⟨hk,hl,h⟩
    exact ⟨hl,Int.dvd_sub hk hl,Int.dvd_add hk h⟩

 theorem bc_case (m k l d e : Int) :
     D m (P k d .b) (P l e .c) ↔ (m ∣ k) ∧ (m ∣ l) ∧ (m ∣ d-e) := by
  simp only [D,P,Int.zero_sub,Int.dvd_neg]
  have he : d+k-e = k+(d-e) := by omega
  rw [he]
  constructor
  · rintro ⟨hkl,hl,h⟩
    have hk : m ∣ k := by
      have hh := Int.dvd_add hkl hl
      have h' : k-l+l=k := by omega
      simpa only [h'] using hh
    exact ⟨hk,hl,(dvd_sum_cancel hk).mp h⟩
  · rintro ⟨hk,hl,h⟩
    exact ⟨Int.dvd_sub hk hl,hl,Int.dvd_add hk h⟩

 theorem distinct_type (m k l d e : Int) (t u : T) (h : t ≠ u) :
     D m (P k d t) (P l e u) ↔ (m ∣ k) ∧ (m ∣ l) ∧ (m ∣ d-e) := by
  cases t <;> cases u
  · contradiction
  · exact ab_case m k l d e
  · exact ac_case m k l d e
  · rw [D_symm, ab_case, dvd_swap m e d]
    constructor <;> rintro ⟨h1,h2,h3⟩ <;> exact ⟨h2,h1,h3⟩
  · contradiction
  · exact bc_case m k l d e
  · rw [D_symm, ac_case, dvd_swap m e d]
    constructor <;> rintro ⟨h1,h2,h3⟩ <;> exact ⟨h2,h1,h3⟩
  · rw [D_symm, bc_case, dvd_swap m e d]
    constructor <;> rintro ⟨h1,h2,h3⟩ <;> exact ⟨h2,h1,h3⟩
  · contradiction

-- A common heavy-marker count h leaves k-h cycles needing a small marker.
-- The interval admits every prescribed small-marker parity pattern.
 theorem marker_capacity (r k h w : Nat) (hrk : r ≤ k)
    (hh : 1 ≤ h) (hhk : h ≤ k) (hl : k-h ≤ r) (hw : w ≤ r) :
    ∃ j : Nat, j ≤ r-w ∧ k-h ≤ w+2*j ∧ w+2*j ≤ k := by
  by_cases h0 : k-h ≤ w
  · exact ⟨0, by omega, by omega, by omega⟩
  · let j := (k-h-w+1)/2
    refine ⟨j, ?_, ?_, ?_⟩ <;> dsimp [j] <;> omega

 theorem small_unit (a b : Int) (ha : 0 ≤ a ∧ a ≤ 2)
    (hb : 0 ≤ b ∧ b ≤ 2) (hp : a % 2 ≠ b % 2) :
    a-b = 1 ∨ a-b = -1 := by omega

 theorem adjacent_heavy_unit (h a b : Int) (ha : h ≤ a ∧ a ≤ h+1)
    (hb : h ≤ b ∧ b ≤ h+1) (hp : a%2 ≠ b%2) :
    a-b = 1 ∨ a-b = -1 := by omega

-- In the four-class two-edge pairing construction all first two counts
-- of vertices in different classes have a unit difference.
def pairCode (c : Fin 4) (used : Bool) : Int × Int :=
  match c.val with
  | 0 => (0,2)
  | 1 => (1,if used then 2 else 0)
  | 2 => (0,1)
  | _ => (1,1)

 theorem paired_unit : ∀ (c d : Fin 4) (u v : Bool), c ≠ d →
   (pairCode c u).1 - (pairCode d v).1 = 1 ∨
   (pairCode c u).1 - (pairCode d v).1 = -1 ∨
   (pairCode c u).2 - (pairCode d v).2 = 1 ∨
   (pairCode c u).2 - (pairCode d v).2 = -1 := by decide

#print axioms marker_capacity
#print axioms small_unit
#print axioms adjacent_heavy_unit
#print axioms paired_unit
#print axioms single_even
#print axioms single_odd
#print axioms any_sum
#print axioms odd_uniform
#print axioms same_type
#print axioms distinct_type

end RainbowCore16
