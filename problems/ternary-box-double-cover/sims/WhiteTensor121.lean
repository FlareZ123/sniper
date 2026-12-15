import Std

namespace WhiteTensor121

inductive Color where
  | zero | one | two
  deriving DecidableEq, Repr

open Color

def Word : Nat → Type
  | 0 => Unit
  | n+1 => Color × Word n

def inside : (n : Nat) → Word n → Word n → Bool
  | 0, _, _ => true
  | n+1, t, x => decide (t.1 ≠ x.1) && inside n t.2 x.2

-- This is exactly the even-sum tensor space: each coordinate line has
-- even parity, including when some of the other coordinates are fixed.
def Tensor : (n : Nat) → (Word n → Bool) → Prop
  | 0, _ => True
  | n+1, f =>
      (∀ y : Word n, (f (zero,y) ^^ f (one,y) ^^ f (two,y)) = false) ∧
      ∀ c : Color, Tensor n (fun y => f (c,y))

theorem tensor_zero : ∀ n, Tensor n (fun _ => false)
  | 0 => trivial
  | n+1 => ⟨fun _ => rfl, fun _ => tensor_zero n⟩

theorem tensor_inc : ∀ n (t : Word n), Tensor n (inside n t)
  | 0, _ => trivial
  | n+1, t => by
    constructor
    · intro y
      cases t with
      | mk c w => cases c <;> cases h : inside n w y <;> simp [inside,h]
    · intro c
      cases t with
      | mk d w =>
        by_cases h : d = c
        · subst c
          have hh : (fun y : Word n => inside (n+1) (d,w) (d,y)) = (fun _ => false) := by
            funext y; simp [inside]
          rw [hh]; exact tensor_zero n
        · have hh : (fun y : Word n => inside (n+1) (d,w) (c,y)) = inside n w := by
            funext y; simp [inside,h]
          rw [hh]; exact tensor_inc n w

theorem line_xor (a b c d e f : Bool)
    (h : (a ^^ b ^^ c) = false) (k : (d ^^ e ^^ f) = false) :
    ((a ^^ d) ^^ (b ^^ e) ^^ (c ^^ f)) = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp_all

theorem tensor_xor : ∀ n (f g : Word n → Bool), Tensor n f → Tensor n g →
    Tensor n (fun x => f x ^^ g x)
  | 0, _, _, _, _ => trivial
  | n+1, f, g, hf, hg => by
    constructor
    · intro y
      exact line_xor _ _ _ _ _ _ (hf.1 y) (hg.1 y)
    · intro c
      exact tensor_xor n _ _ (hf.2 c) (hg.2 c)

def parity (n : Nat) (T : List (Word n)) (x : Word n) : Bool :=
  match T with
  | [] => false
  | t::ts => inside n t x ^^ parity n ts x

theorem parity_tensor (n : Nat) (T : List (Word n)) : Tensor n (parity n T) := by
  induction T with
  | nil => exact tensor_zero n
  | cons t ts ih => exact tensor_xor n _ _ (tensor_inc n t) ih

theorem third_zero (f : Color → Bool) (t : Color)
    (h : (f zero ^^ f one ^^ f two) = false)
    (hz : ∀ c, c ≠ t → f c = false) : f t = false := by
  cases t with
  | zero => simpa [hz one (by decide),hz two (by decide)] using h
  | one => simpa [hz zero (by decide),hz two (by decide)] using h
  | two => simpa [hz zero (by decide),hz one (by decide)] using h

-- Restriction to one all-pair box is injective, in arbitrary dimension.
theorem restrict_zero : ∀ n (f : Word n → Bool) (t : Word n), Tensor n f →
    (∀ x, inside n t x = true → f x = false) → ∀ x, f x = false
  | 0, f, t, _, h, x => h x rfl
  | n+1, f, t, ht, h, x => by
    have hz : ∀ c : Color, c ≠ t.1 → ∀ y : Word n, f (c,y) = false := by
      intro c hc
      apply restrict_zero n (fun y => f (c,y)) t.2 (ht.2 c)
      intro y hy
      apply h (c,y)
      simp [inside,Ne.symm hc,hy]
    have he : f (t.1,x.2) = false :=
      third_zero (fun c => f (c,x.2)) t.1 (ht.1 x.2) (fun c hc => hz c hc x.2)
    by_cases hc : x.1 = t.1
    · change f (x.1,x.2) = false
      rw [hc]
      exact he
    · exact hz x.1 hc x.2

theorem restrict_eq (n : Nat) (f g : Word n → Bool) (t : Word n)
    (hf : Tensor n f) (hg : Tensor n g)
    (h : ∀ x, inside n t x = true → f x = g x) : ∀ x, f x = g x := by
  have hz := restrict_zero n (fun x => f x ^^ g x) t (tensor_xor n f g hf hg) (by
    intro x hx
    rw [h x hx]
    cases g x <;> rfl)
  intro x
  specialize hz x
  cases ha : f x <;> cases hb : g x <;> simp [ha,hb] at hz ⊢

def coverCount (n : Nat) (T : List (Word n)) (x : Word n) : Nat :=
  match T with
  | [] => 0
  | t::ts => (inside n t x).toNat + coverCount n ts x

theorem count_append (n : Nat) (A B : List (Word n)) (x : Word n) :
    coverCount n (A ++ B) x = coverCount n A x + coverCount n B x := by
  induction A with
  | nil => simp [coverCount]
  | cons a as ih => simp only [List.cons_append,coverCount,ih]; omega

theorem parity_count (n : Nat) (T : List (Word n)) (x : Word n) :
    (parity n T x).toNat = coverCount n T x % 2 := by
  induction T with
  | nil => rfl
  | cons t ts ih =>
    cases h : inside n t x <;> cases h2 : parity n ts x <;>
      simp [parity,coverCount,h,h2] at * <;> omega

def Exact (n : Nat) (T : List (Word n)) : Prop :=
  ∀ x, coverCount n T x = 0 ∨ coverCount n T x = 2

theorem count_pos (n : Nat) (T : List (Word n)) (t : Word n) (ht : t ∈ T)
    (x : Word n) (hx : inside n t x = true) : 0 < coverCount n T x := by
  induction T with
  | nil => simp at ht
  | cons a as ih =>
    rcases List.mem_cons.mp ht with h | h
    · subst a; simp [coverCount,hx]; omega
    · have hp := ih h; simp only [coverCount]; omega

theorem color_common (a b : Color) : ∃ c : Color, a ≠ c ∧ b ≠ c := by
  cases a <;> cases b <;> first | exact ⟨zero,by decide,by decide⟩ | exact ⟨one,by decide,by decide⟩ | exact ⟨two,by decide,by decide⟩

theorem pair_common : ∀ n (a b : Word n), ∃ x, inside n a x = true ∧ inside n b x = true
  | 0, _, _ => ⟨(),rfl,rfl⟩
  | n+1,a,b => by
    obtain ⟨c,ha,hb⟩ := color_common a.1 b.1
    obtain ⟨y,hya,hyb⟩ := pair_common n a.2 b.2
    exact ⟨(c,y),by simp [inside,ha,hya],by simp [inside,hb,hyb]⟩

-- Every proper nonempty subfamily of a zero-or-two family has odd parity
-- somewhere, since every selected/unselected pair intersects.
theorem circuit_split (n : Nat) (A B : List (Word n)) (h : Exact n (A ++ B))
    (ha : A ≠ []) (hb : B ≠ []) : ∃ x, parity n A x = true := by
  cases A with
  | nil => contradiction
  | cons a as =>
    cases B with
    | nil => contradiction
    | cons b bs =>
      obtain ⟨x,xa,xb⟩ := pair_common n a b
      have h1 := count_pos n (a::as) a (by simp) x xa
      have h2 := count_pos n (b::bs) b (by simp) x xb
      have ht := h x
      rw [count_append] at ht
      have he : coverCount n (a::as) x = 1 := by omega
      have hp := parity_count n (a::as) x
      rw [he] at hp
      exact ⟨x,by cases hpar : parity n (a::as) x <;> simp [hpar] at hp ⊢⟩

-- The one-port Kraft test: if the X and Z parity sums agree on a single
-- all-pair box, they agree on the entire cube.  No finite d bound.
theorem one_port_parity (n : Nat) (X Z : List (Word n)) (t : Word n)
    (h : ∀ x, inside n t x = true → parity n X x = parity n Z x) :
    ∀ x, parity n X x = parity n Z x :=
  restrict_eq n _ _ t (parity_tensor n X) (parity_tensor n Z) h

#print axioms tensor_inc
#print axioms tensor_xor
#print axioms restrict_zero
#print axioms restrict_eq
#print axioms parity_count
#print axioms pair_common
#print axioms circuit_split
#print axioms one_port_parity
end WhiteTensor121
