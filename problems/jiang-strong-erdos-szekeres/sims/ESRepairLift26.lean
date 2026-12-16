import Std
namespace ESRepairLift26

structure Triple (V : Type) where
  a : V
  b : V
  c : V

def Triple.distinct {V : Type} (e : Triple V) : Prop := e.a ≠ e.b ∧ e.a ≠ e.c ∧ e.b ≠ e.c

def Triple.mem {V : Type} (e : Triple V) (x : V) : Prop := x = e.a ∨ x = e.b ∨ x = e.c

def Triple.mono {V : Type} (e : Triple V) (col : V → Bool) : Prop := col e.a = col e.b ∧ col e.a = col e.c

def Linear {V : Type} (H : List (Triple V)) : Prop := ∀ e ∈ H, ∀ f ∈ H, ∀ x y : V, x ≠ y → e.mem x → e.mem y → f.mem x → f.mem y → e = f

def inv {V : Type} (r p : V → Nat) (x y : V) : Bool := (decide (r x < r y)) != (decide (p x < p y))

def good {V : Type} (r p : V → Nat) (e : Triple V) : Prop := inv r p e.a e.b = inv r p e.a e.c ∧ inv r p e.a e.b = inv r p e.b e.c

def Strong {V : Type} (H : List (Triple V)) : Prop := ∀ r p : V → Nat, Function.Injective r → Function.Injective p → ∃ e ∈ H, good r p e

-- For injective rank functions on a triple, good means precisely that
-- the induced linear orders agree on all three pairs or disagree on all.
theorem good_iff {V : Type} (r p : V → Nat) (e : Triple V) :
    good r p e ↔
    (inv r p e.a e.b = false ∧ inv r p e.a e.c = false ∧ inv r p e.b e.c = false) ∨
    (inv r p e.a e.b = true ∧ inv r p e.a e.c = true ∧ inv r p e.b e.c = true) := by
  unfold good
  cases inv r p e.a e.b <;> simp

def rank1 {V : Type} (N : Nat) (col : V → Bool) (r : V → Nat) (x : V) : Nat := if col x then N + r x else r x

def rank2 {V : Type} (N : Nat) (col : V → Bool) (p : V → Nat) (x : V) : Nat := if col x then p x else N + p x

theorem rank1_inj {V : Type} (N : Nat) (col : V → Bool) (r : V → Nat)
    (hr : Function.Injective r) (hN : ∀ x, r x < N) : Function.Injective (rank1 N col r) := by
  intro x y heq
  unfold rank1 at heq
  have hx := hN x
  have hy := hN y
  cases cx : col x <;> cases cy : col y <;> simp [cx,cy] at heq
  · exact hr heq
  · omega
  · omega
  · exact hr heq

theorem rank2_inj {V : Type} (N : Nat) (col : V → Bool) (p : V → Nat)
    (hp : Function.Injective p) (hN : ∀ x, p x < N) : Function.Injective (rank2 N col p) := by
  intro x y heq
  unfold rank2 at heq
  have hx := hN x
  have hy := hN y
  cases cx : col x <;> cases cy : col y <;> simp [cx,cy] at heq
  · exact hp heq
  · omega
  · omega
  · exact hp heq

theorem same_inv {V : Type} (N : Nat) (col : V → Bool) (r p : V → Nat) (x y : V)
    (h : col x = col y) : inv (rank1 N col r) (rank2 N col p) x y = inv r p x y := by
  unfold inv rank1 rank2
  cases hc : col y <;> simp [h,hc]

theorem cross_inv {V : Type} (N : Nat) (col : V → Bool) (r p : V → Nat) (x y : V)
    (hr : ∀ x, r x < N) (hp : ∀ x, p x < N) (h : col x ≠ col y) :
    inv (rank1 N col r) (rank2 N col p) x y = true := by
  have rx := hr x; have ry := hr y; have px := hp x; have py := hp y
  cases cx : col x <;> cases cy : col y <;> simp [cx,cy] at h
  · have a : r x < N+r y := by omega
    have b : ¬ N+p x < p y := by omega
    simp [inv,rank1,rank2,cx,cy,a,b]
  · have a : ¬ N+r x < r y := by omega
    have b : p x < N+p y := by omega
    simp [inv,rank1,rank2,cx,cy,a,b]

-- Local orders repair all monochromatic triples, and every local inversion
-- inside a color class occurs in a monochromatic triple of H.
def SafeWithin {V : Type} (H : List (Triple V)) (col : V → Bool) (r p : V → Nat) : Prop :=
  (∀ e ∈ H, e.mono col → ¬ good r p e) ∧
  (∀ x y : V, col x = col y → inv r p x y = true → ∃ e ∈ H, e.mono col ∧ e.mem x ∧ e.mem y)

theorem preserve_mixed_pair {V : Type} (H : List (Triple V)) (col : V → Bool) (r p : V → Nat)
    (lin : Linear H) (safe : SafeWithin H col r p)
    (e : Triple V) (he : e ∈ H) (hne : ¬ e.mono col) (x y : V)
    (hd : x ≠ y) (hx : e.mem x) (hy : e.mem y) (hc : col x = col y) : inv r p x y = false := by
  cases hi : inv r p x y
  · rfl
  · obtain ⟨f,hf,hm,hfx,hfy⟩ := safe.2 x y hc hi
    have ef := lin e he f hf x y hd hx hy hfx hfy
    exact False.elim (hne (ef ▸ hm))

-- Full order-lifting theorem for the literal strong property.  The finite
-- repair census supplies SafeWithin; no graph-to-order shortcut is assumed.
theorem lifting {V : Type} (H : List (Triple V)) (col : V → Bool) (r p : V → Nat) (N : Nat)
    (lin : Linear H) (distinct : ∀ e ∈ H, e.distinct)
    (hr : Function.Injective r) (hp : Function.Injective p)
    (rN : ∀ x, r x < N) (pN : ∀ x, p x < N)
    (safe : SafeWithin H col r p) : ¬ Strong H := by
  intro hs
  obtain ⟨e,he,hgood⟩ := hs (rank1 N col r) (rank2 N col p) (rank1_inj N col r hr rN) (rank2_inj N col p hp pN)
  by_cases hm : e.mono col
  · have ha := hm.1
    have hb := hm.2
    have hc : col e.b = col e.c := ha.symm.trans hb
    apply safe.1 e he hm
    simpa [good,same_inv N col r p e.a e.b ha,same_inv N col r p e.a e.c hb,same_inv N col r p e.b e.c hc] using hgood
  · have hab := distinct e he |>.1
    have hac := distinct e he |>.2.1
    have hbc := distinct e he |>.2.2
    have mema : e.mem e.a := Or.inl rfl
    have memb : e.mem e.b := Or.inr (Or.inl rfl)
    have memc : e.mem e.c := Or.inr (Or.inr rfl)
    have localab : col e.a = col e.b → inv (rank1 N col r) (rank2 N col p) e.a e.b = false := fun h => (same_inv N col r p e.a e.b h).trans (preserve_mixed_pair H col r p lin safe e he hm e.a e.b hab mema memb h)
    have localac : col e.a = col e.c → inv (rank1 N col r) (rank2 N col p) e.a e.c = false := fun h => (same_inv N col r p e.a e.c h).trans (preserve_mixed_pair H col r p lin safe e he hm e.a e.c hac mema memc h)
    have localbc : col e.b = col e.c → inv (rank1 N col r) (rank2 N col p) e.b e.c = false := fun h => (same_inv N col r p e.b e.c h).trans (preserve_mixed_pair H col r p lin safe e he hm e.b e.c hbc memb memc h)
    have crossab : col e.a ≠ col e.b → inv (rank1 N col r) (rank2 N col p) e.a e.b = true := cross_inv N col r p e.a e.b rN pN
    have crossac : col e.a ≠ col e.c → inv (rank1 N col r) (rank2 N col p) e.a e.c = true := cross_inv N col r p e.a e.c rN pN
    have crossbc : col e.b ≠ col e.c → inv (rank1 N col r) (rank2 N col p) e.b e.c = true := cross_inv N col r p e.b e.c rN pN
    cases ca : col e.a <;> cases cb : col e.b <;> cases cc : col e.c <;>
      simp [Triple.mono,ca,cb,cc] at hm localab localac localbc crossab crossac crossbc <;>
      simp [good,localab,localac,localbc,crossab,crossac,crossbc] at hgood

-- Max-cut and pair-count arithmetic for the nine-edge frontier.
theorem maxcutThreshold49 (m s : Nat) (hm : m ≤ 48)
    (hc : 80+s ≤ 2*m) (hp : 6*m ≤ s*(s+1)) : False := by
  have hs : s ≤ 16 := by omega
  have hprod : s*s ≤ s*16 := Nat.mul_le_mul_left s hs
  rw [Nat.mul_add, Nat.mul_one] at hp
  omega

theorem borderline49 (s : Nat) (hc : 80+s ≤ 98)
    (hp : 294 ≤ s*(s+1)) : s = 17 ∨ s = 18 := by
  have hs : s ≤ 18 := by omega
  by_cases h : s ≤ 16
  · have hm : s*(s+1) ≤ 16*17 := Nat.mul_le_mul h (by omega)
    omega
  · omega

theorem disconnectedBorder (a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hs : a+b ≤ 18) : a*(a+1)+b*(b+1) < 294 := by
  have h1 : (a-2)*2 ≤ (a-2)*b := Nat.mul_le_mul_left _ hb
  have ea : a = (a-2)+2 := by omega
  have e1 : a*b = (a-2)*b + 2*b := calc
    a*b = ((a-2)+2)*b := congrArg (fun x => x*b) ea
    _ = _ := Nat.add_mul _ _ _
  have hsprod : (a+b)*(a+b+1) ≤ (a+b)*19 := Nat.mul_le_mul_left _ (by omega)
  have e2 : (a+b)*(a+b+1) = a*(a+1)+b*(b+1)+2*(a*b) := by
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one]
    have hh : a*b = b*a := Nat.mul_comm _ _
    omega
  rw [e2] at hsprod
  omega

theorem pairCutAverage : (24-3)*5 < 12*9 := by decide

theorem borderEvenOrder : 18*16 < 294 := by decide

#print axioms good_iff
#print axioms lifting
#print axioms maxcutThreshold49
#print axioms borderline49
#print axioms disconnectedBorder
#print axioms pairCutAverage
#print axioms borderEvenOrder
end ESRepairLift26
