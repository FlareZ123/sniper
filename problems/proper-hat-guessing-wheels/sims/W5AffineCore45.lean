import Std

namespace W5Reduction45

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev C := Fin 8

def add (a b : C) : C := Fin.ofNat 8 (Nat.xor a.val b.val)
-- Polynomial basis with x^3=x+1; the literal table is checked below.
def multTable : Array (Array Nat) := #[
  #[0,0,0,0,0,0,0,0],
  #[0,1,2,3,4,5,6,7],
  #[0,2,4,6,3,1,7,5],
  #[0,3,6,5,7,4,1,2],
  #[0,4,3,7,6,2,5,1],
  #[0,5,1,4,2,7,3,6],
  #[0,6,7,1,5,3,2,4],
  #[0,7,5,2,1,6,4,3]]

def mul (a b : C) : C := Fin.ofNat 8 ((multTable[a.val]!)[b.val]!)
def inv (a : C) : C := Fin.ofNat 8 (#[0,1,5,6,7,2,3,4][a.val]!)
def div (a b : C) : C := mul a (inv b)

theorem mul_zero : ∀ b : C, mul b 0 = 0 := by decide
theorem mul_one : ∀ b : C, mul b 1 = b := by decide
theorem inverse_unique : ∀ u b : C, u ≠ 0 → mul b u = 1 → b = inv u := by decide
theorem inv_properties : ∀ u t : C, u ≠ 0 → u ≠ 1 → t ≠ 0 → t ≠ 1 → u ≠ t →
    inv u ≠ 0 ∧ inv u ≠ 1 ∧ mul (inv u) t ≠ 0 ∧ mul (inv u) t ≠ 1 ∧
    mul (inv u) t ≠ inv u ∧ mul (inv u) u = 1 := by decide

def High (f : C → C → C → C) : Prop :=
  ∀ h a b, h ≠ a → h ≠ b → a ≠ b → f h a b ≠ h ∧ f h a b ≠ a ∧ f h a b ≠ b

def Scaling (f : C → C → C → C) : Prop :=
  ∀ s, s ≠ 0 → ∀ h a b, f (mul s h) (mul s a) (mul s b) = mul s (f h a b)

-- Exact rainbow transversals for the two high vertices with repeated own color.
theorem repeated_left (f : C → C → C → C) (hf : High f) (hs : Scaling f)
    (t : C) (ht0 : t ≠ 0) (ht1 : t ≠ 1) :
    ∃ b : C, b ≠ 0 ∧ b ≠ 1 ∧ mul b t ≠ 0 ∧ mul b t ≠ 1 ∧ mul b t ≠ b ∧
      f 0 (mul b t) b = 1 ∧
      ∀ b' : C, b' ≠ 0 → f 0 (mul b' t) b' = 1 → b' = b := by
  let u := f 0 t 1
  have hu := hf 0 t 1 (Ne.symm ht0) (by decide) ht1
  let b := inv u
  have hp := inv_properties u t hu.1 hu.2.2 ht0 ht1 hu.2.1
  refine ⟨b,hp.1,hp.2.1,hp.2.2.1,hp.2.2.2.1,hp.2.2.2.2.1,?_,?_⟩
  · have H := hs b hp.1 0 t 1
    rw [mul_zero b,mul_one b] at H
    exact H.trans hp.2.2.2.2.2
  · intro b' hb' H
    have H' := hs b' hb' 0 t 1
    rw [mul_zero b',mul_one b',H] at H'
    exact inverse_unique u b' hu.1 H'.symm

theorem repeated_right (f : C → C → C → C) (hf : High f) (hs : Scaling f)
    (t : C) (ht0 : t ≠ 0) (ht1 : t ≠ 1) :
    ∃ b : C, b ≠ 0 ∧ b ≠ 1 ∧ mul b t ≠ 0 ∧ mul b t ≠ 1 ∧ mul b t ≠ b ∧
      f 0 b (mul b t) = 1 ∧
      ∀ b' : C, b' ≠ 0 → f 0 b' (mul b' t) = 1 → b' = b := by
  let u := f 0 1 t
  have hu := hf 0 1 t (by decide) (Ne.symm ht0) (Ne.symm ht1)
  let b := inv u
  have hp := inv_properties u t hu.1 hu.2.1 ht0 ht1 hu.2.2
  refine ⟨b,hp.1,hp.2.1,hp.2.2.1,hp.2.2.2.1,hp.2.2.2.2.1,?_,?_⟩
  · have H := hs b hp.1 0 1 t
    rw [mul_zero b,mul_one b] at H
    exact H.trans hp.2.2.2.2.2
  · intro b' hb' H
    have H' := hs b' hb' 0 1 t
    rw [mul_zero b',mul_one b',H] at H'
    exact inverse_unique u b' hu.1 H'.symm

-- h=0, repeated color=1 -> repeated color=0, low own color=1.
abbrev six (x : C) : Prop := x ≠ 0 ∧ x ≠ 1

abbrev triple (b c d : C) : Prop := six b ∧ six c ∧ six d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

def norm (b x : C) : C := div (add x 1) (add b 1)
def unnorm (h x : C) : C := add (mul x (inv h)) 1

theorem norm_legal : ∀ b c d : C, triple b c d → triple (norm b 0) (norm b c) (norm b d) := by decide

private theorem unnorm_legal : ∀ h c d : C, triple h c d →
    triple (unnorm h 1) (unnorm h c) (unnorm h d) := by decide
private theorem inverse_h : ∀ h : C, six h → norm (unnorm h 1) 0 = h := by decide
private theorem inverse_x : ∀ h x : C, six h → norm (unnorm h 1) (unnorm h x) = x := by decide
theorem norm_inverse (h c d : C) (ht : triple h c d) :
    triple (unnorm h 1) (unnorm h c) (unnorm h d) ∧
    norm (unnorm h 1) 0 = h ∧
    norm (unnorm h 1) (unnorm h c) = c ∧
    norm (unnorm h 1) (unnorm h d) = d :=
  ⟨unnorm_legal h c d ht, inverse_h h ht.1, inverse_x h c ht.1, inverse_x h d ht.1⟩

theorem norm_injective : ∀ b c d : C, triple b c d →
    unnorm (norm b 0) 1 = b ∧
    unnorm (norm b 0) (norm b c) = c ∧
    unnorm (norm b 0) (norm b d) = d := by decide

-- A two-center scaling choice on the cyclic multiplicative group of order 7
-- cannot vary with the argument when the map is a permutation.
private def step7 (r s x : Fin 7) := x + s - r
private def walk7 (r s : Fin 7) : Nat → Fin 7 → Fin 7
  | 0,x => x
  | n+1,x => step7 r s (walk7 r s n x)
private theorem step_eq : ∀ r s x : Fin 7, step7 r s x + r = x + s := by decide
private theorem step_ne : ∀ r s x : Fin 7, r ≠ s → step7 r s x ≠ x := by decide
private theorem reach7 : ∀ r s x y : Fin 7, r ≠ s → ∃ k : Fin 7, walk7 r s k.val x = y := by decide

theorem two_multiplier_rigidity (f : Fin 7 → Fin 7) (r s : Fin 7)
    (hinj : ∀ x y, f x = f y → x = y)
    (h : ∀ x, f x = x+r ∨ f x = x+s) :
    (∀ x, f x = x+r) ∨ (∀ x, f x = x+s) := by
  by_cases hrs : r=s
  · subst s; exact Or.inl (fun x => (h x).elim id id)
  · by_cases H : ∀ x, f x = x+r
    · exact Or.inl H
    · right
      obtain ⟨x,hx⟩ := Classical.not_forall.mp H
      have hx' : f x = x+s := (h x).resolve_left hx
      have prop : ∀ z, f z = z+s → f (step7 r s z) = step7 r s z+s := by
        intro z hz
        rcases h (step7 r s z) with hR|hS
        · exfalso
          have E : f (step7 r s z) = f z := by rw [hR,step_eq r s z,hz]
          exact step_ne r s z hrs (hinj _ _ E)
        · exact hS
      have along : ∀ n : Nat, f (walk7 r s n x) = walk7 r s n x+s := by
        intro n; induction n with
        | zero => exact hx'
        | succ n ih => exact prop _ ih
      intro y
      obtain ⟨k,hk⟩ := reach7 r s x y hrs
      simpa [hk] using along k.val

-- If per-color centers are restricted to two choices, one repeated center
-- at each vertex suffices to make all distinct-color edge compatibilities
-- simultaneous with a constant choice.
theorem repeated_center {A : Type} (f : Fin 8 → A) (u v : A)
    (h : ∀ a, f a = u ∨ f a = v) :
    ∃ t : A, ∃ a b : Fin 8, a ≠ b ∧ f a = t ∧ f b = t := by
  classical
  by_cases h01 : f 0 = f 1
  · exact ⟨f 0,0,1,by decide,rfl,h01.symm⟩
  by_cases h02 : f 0 = f 2
  · exact ⟨f 0,0,2,by decide,rfl,h02.symm⟩
  have h12 : f 1 = f 2 := by
    rcases h 0 with h0|h0 <;> rcases h 1 with h1|h1 <;> rcases h 2 with h2|h2
    all_goals first | exact h1.trans h2.symm | exact False.elim (h01 (h0.trans h1.symm)) | exact False.elim (h02 (h0.trans h2.symm))
  exact ⟨f 1,1,2,by decide,rfl,h12.symm⟩

theorem constant_centers {V A : Type} (f : V → Fin 8 → A) (Adj : V → V → Prop)
    (R : V → V → A → A → Prop)
    (two : ∀ i, ∃ u v, ∀ a, f i a = u ∨ f i a = v)
    (ok : ∀ i j, Adj i j → ∀ a b, a ≠ b → R i j (f i a) (f j b)) :
    ∃ g : V → A, (∀ i, ∃ a, f i a = g i) ∧
      ∀ i j, Adj i j → R i j (g i) (g j) := by
  classical
  have E : ∀ i, ∃ t : A, ∃ a b : Fin 8, a ≠ b ∧ f i a = t ∧ f i b = t := by
    intro i; obtain ⟨u,v,h⟩ := two i; exact repeated_center (f i) u v h
  let g : V → A := fun i => Classical.choose (E i)
  have Eg : ∀ i, ∃ a b : Fin 8, a ≠ b ∧ f i a = g i ∧ f i b = g i :=
    fun i => Classical.choose_spec (E i)
  refine ⟨g,?_,?_⟩
  · intro i; obtain ⟨a,b,hn,ha,hb⟩ := Eg i; exact ⟨a,ha⟩
  · intro i j hij
    obtain ⟨a,b,hn,ha,hb⟩ := Eg i
    obtain ⟨c,d,hn',hc,hd⟩ := Eg j
    by_cases hac : a=c
    · have H := ok i j hij b c (fun hbc => hn (hac.trans hbc.symm))
      rwa [hb,hc] at H
    · have H := ok i j hij a c hac
      rwa [ha,hc] at H

-- A normalized three-color word has form (0,1,0,1,c).
-- Its absent hub h lies in R\{c}; there are 6*5 worlds.
def pairLegal (c h : C) : Prop := six c ∧ six h ∧ c ≠ h
instance (c h : C) : Decidable (pairLegal c h) := inferInstanceAs (Decidable (six c ∧ six h ∧ c ≠ h))

-- The three high vertices in that word: positions 0,3,4.
-- Each sees distinct neighbors, so normalization maps a world (c,h)
-- to an ordered pair (input ratio, own ratio) of distinct elements of R.
def ratio0 (c h : C) : C × C := (div (add h c) (add 1 c), div c (add 1 c))
def ratio3 (c h : C) : C × C := (div h c, inv c)
def ratio4 (c h : C) : C × C := (add h 1, add c 1)

def ratios (j : Fin 3) (c h : C) : C × C :=
  if j=0 then ratio0 c h else if j=1 then ratio3 c h else ratio4 c h

def worlds3 : List (C × C) := (List.ofFn (fun c : C => c)).flatMap fun c =>
  ((List.ofFn (fun h : C => h)).filter fun h => decide (pairLegal c h)).map fun h => (c,h)

def ratioPairs (j : Fin 3) : List (C × C) := worlds3.map fun (c,h) => ratios j c h

theorem worlds3_count : worlds3.length = 30 := by decide
-- Exact multiset bijection: all ordered distinct R pairs occur once.
theorem ratio_bijection : ∀ j : Fin 3, ∀ u t : C,
    (ratioPairs j).count (u,t) = (if pairLegal u t then 1 else 0) := by decide

-- For a fixed legal low multiplier, five of the thirty worlds hit that
-- low vertex. Two adjacent low vertices in the normalized pattern see
-- repeated colors 0 and 1, and hit at h=r or h=1+s respectively.
def low0 (r : C) (w : C × C) : Bool := w.2 == r
def low1 (s : C) (w : C × C) : Bool := w.2 == add 1 s

theorem low_hits : ∀ r : C, six r → (worlds3.filter (low0 r)).length = 5 ∧
    (worlds3.filter (low1 r)).length = 5 := by decide

theorem low_overlap : ∀ r s : C, six r → six s →
    (worlds3.filter fun w => low0 r w && low1 s w).length = (if r=add 1 s then 5 else 0) := by decide

-- Pair-separation is exactly existence of a single allowed missed hub.
theorem pair_separation {A : Type} (P : A → Prop) :
    (∀ x y, x ≠ y → P x ∨ P y) ↔ (∀ x y, ¬ P x → ¬ P y → x=y) := by
  classical
  constructor
  · intro h x y hx hy
    by_cases hn : x = y
    · exact hn
    · exact False.elim ((h x y hn).elim hx hy)
  · intro h x y hn
    by_cases hx : P x
    · exact Or.inl hx
    · by_cases hy : P y
      · exact Or.inr hy
      · exact False.elim (hn (h x y hx hy))

-- Pure counting implication, independent of the particular finite encoding.
theorem duplicate_budget (total unique wasted : Nat)
    (ht : total = unique + wasted) (hu : 24 ≤ unique) (hs : total = 28) : wasted ≤ 4 := by omega

theorem same_low_impossible (unique wasted : Nat)
    (ht : 28 = unique + wasted) (hu : 24 ≤ unique) (hw : 5 ≤ wasted) : False := by omega

#print axioms repeated_left
#print axioms repeated_right
#print axioms norm_legal
#print axioms norm_inverse
#print axioms norm_injective
#print axioms two_multiplier_rigidity
#print axioms constant_centers
#print axioms worlds3_count
#print axioms ratio_bijection
#print axioms low_hits
#print axioms low_overlap
#print axioms pair_separation
#print axioms duplicate_budget
#print axioms same_low_impossible

end W5Reduction45
