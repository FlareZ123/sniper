import Std
namespace GTFourRecurrence19

-- A quadrilateral identity, applied to the four positive weights a,b,c,1,
-- determines all triple values from those with a part equal to one.
theorem tripleBoundaryUnique {A : Type} (add : A → A → A)
    (cancel : ∀ x y z, add x y = add x z → y = z)
    (n : Nat) (f g : Nat → Nat → Nat → A)
    (hf : ∀ a b c, 0 < a → 0 < b → 0 < c → a+b+c+1=n →
      add (f (a+b) c 1) (f a b (c+1)) =
      add (f (a+c) b 1) (f a (b+1) c))
    (hg : ∀ a b c, 0 < a → 0 < b → 0 < c → a+b+c+1=n →
      add (g (a+b) c 1) (g a b (c+1)) =
      add (g (a+c) b 1) (g a (b+1) c))
    (hb : ∀ a b, 0 < a → 0 < b → a+b+1=n → f a b 1 = g a b 1) :
    ∀ a b c, 0 < a → 0 < b → 0 < c → a+b+c=n → f a b c = g a b c := by
  intro a b c
  induction c generalizing a b with
  | zero => omega
  | succ c ih =>
    intro ha hb0 hc hn
    by_cases hz : c = 0
    · subst c
      exact hb a b ha hb0 (by omega)
    · have hleft := hb (a+b) c (by omega) (by omega) (by omega)
      have hright := hb (a+c) b (by omega) hb0 (by omega)
      have hprev := ih a (b+1) ha (by omega) (by omega) (by omega)
      apply cancel (f (a+b) c 1)
      calc
        add (f (a+b) c 1) (f a b (c+1)) = add (f (a+c) b 1) (f a (b+1) c) := hf a b c ha hb0 (by omega) (by omega)
        _ = add (g (a+c) b 1) (g a (b+1) c) := by rw [hright,hprev]
        _ = add (g (a+b) c 1) (g a b (c+1)) := (hg a b c ha hb0 (by omega) (by omega)).symm
        _ = add (f (a+b) c 1) (g a b (c+1)) := by rw [hleft]

-- The unordered boundary triples (a,b,1) of total n are parametrized by
-- i=min(a,b), with 1 <= i <= floor((n-1)/2).
theorem boundaryRepresentative (n a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hn : a+b+1=n) : 0 < min a b ∧ min a b ≤ (n-1)/2 ∧ max a b = n-1-min a b := by
  by_cases h : a ≤ b
  · simp [Nat.min_eq_left h, Nat.max_eq_right h]
    omega
  · have h' : b ≤ a := by omega
    simp [Nat.min_eq_right h', Nat.max_eq_left h']
    omega

-- Every positive triple is connected to the reference triple by moves
-- (a+1,b,c) <-> (a,b+1,c), and swaps. Thus pair-merge differences determine
-- a common coset modulo the fixed local subspace D.
theorem mergeSecond {A : Type} (f : Nat → Nat → Nat → A) (n : Nat)
    (move : ∀ a b c, 0 < a → 0 < b → 0 < c → a+b+c+1=n →
      f (a+1) b c = f a (b+1) c) :
    ∀ a b c, 0 < a → 0 < b → 0 < c → a+b+c=n → f a b c = f (a+b-1) 1 c := by
  intro a b c
  induction b generalizing a with
  | zero => omega
  | succ b ih =>
    intro ha hb hc hn
    by_cases hz : b=0
    · subst b
      simp
    · calc
        f a (b+1) c = f (a+1) b c := (move a b c ha (by omega) hc (by omega)).symm
        _ = f (a+1+b-1) 1 c := ih (a+1) (by omega) (by omega) hc (by omega)
        _ = f (a+(b+1)-1) 1 c := by congr 1 <;> omega

theorem mergeConstant {A : Type} (f : Nat → Nat → Nat → A) (n : Nat)
    (swap : ∀ a b c, f a b c = f a c b)
    (move : ∀ a b c, 0 < a → 0 < b → 0 < c → a+b+c+1=n →
      f (a+1) b c = f a (b+1) c)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hn : a+b+c=n) :
    f a b c = f (n-2) 1 1 := by
  calc
    f a b c = f (a+b-1) 1 c := mergeSecond f n move a b c ha hb hc hn
    _ = f (a+b-1) c 1 := swap _ _ _
    _ = f (a+b-1+c-1) 1 1 := mergeSecond f n move _ _ _ (by omega) hc (by omega) (by omega)
    _ = f (n-2) 1 1 := by congr 1 <;> omega

-- In the characteristic-two case the local two-part constraints reduce
-- to adjacent sums h(i)+h(i+1)=h(1)+h(2). This forces a two-periodic list.
theorem twoPartParity {A : Type} (add : A → A → A)
    (comm : ∀ x y, add x y = add y x)
    (cancel : ∀ x y z, add x y = add x z → y = z)
    (h : Nat → A) (n : Nat)
    (adj : ∀ i, 0 < i → i+2<n → add (h i) (h (i+1)) = add (h 1) (h 2)) :
    ∀ i, 0 < i → i+2≤n → h i = if i%2=0 then h 2 else h 1 := by
  intro i
  induction i with
  | zero => omega
  | succ i ih =>
    intro hi hn
    by_cases hz : i=0
    · subst i
      simp
    · have hp := ih (by omega) (by omega)
      have hs := adj i (by omega) (by omega)
      by_cases he : i%2=0
      · have ho : (i+1)%2 ≠ 0 := by omega
        simp [he] at hp
        rw [hp] at hs
        have hv : h (i+1) = h 1 := cancel (h 2) _ _ (hs.trans (comm _ _))
        simpa [ho] using hv
      · have he' : (i+1)%2 = 0 := by omega
        simp [he] at hp
        rw [hp] at hs
        have hv : h (i+1) = h 2 := cancel (h 1) _ _ hs
        simpa [he'] using hv

theorem oddTwoPartConstant {A : Type} (add : A → A → A)
    (comm : ∀ x y, add x y = add y x)
    (cancel : ∀ x y z, add x y = add x z → y = z)
    (h : Nat → A) (n : Nat) (hn : 5 ≤ n) (ho : n%2=1)
    (adj : ∀ i, 0 < i → i+2<n → add (h i) (h (i+1)) = add (h 1) (h 2))
    (sym : ∀ i, i<n → h i = h (n-i)) :
    h 2 = h 1 := by
  have hp := twoPartParity add comm cancel h n adj (n-2) (by omega) (by omega)
  have he : (n-2)%2 ≠ 0 := by omega
  simp [he] at hp
  have hs := sym 2 (by omega)
  exact hs.trans hp

#print axioms tripleBoundaryUnique
#print axioms boundaryRepresentative
#print axioms mergeSecond
#print axioms mergeConstant
#print axioms twoPartParity
#print axioms oddTwoPartConstant
end GTFourRecurrence19
