import Std

/-! Arithmetic and finite-cube core for the formal stabilizer argument.
    This file does not formalize algebraic varieties or the adic automorphisms. -/
namespace SpikeSaturation68

theorem mem_mul (P : Nat → Prop)
    (zero : P 0) (add : ∀ a b, P a → P b → P (a+b))
    (a : Nat) (ha : P a) : ∀ k, P (a*k) := by
  intro k
  induction k with
  | zero => simpa using zero
  | succ k ih =>
    rw [Nat.mul_succ]
    exact add _ _ ih ha

theorem mem_gcd (P : Nat → Prop)
    (zero : P 0) (add : ∀ a b, P a → P b → P (a+b))
    (sub : ∀ a b, P a → P b → P (a-b))
    (a b : Nat) (ha : P a) (hb : P b) : P (a.gcd b) := by
  by_cases h : a = 0
  · subst a
    simpa using hb
  · have hm : P (b % a) := by
      rw [Nat.mod_eq_sub_mul_div]
      exact sub _ _ hb (mem_mul P zero add a ha (b/a))
    rw [Nat.gcd_rec]
    exact mem_gcd P zero add sub (b%a) a hm ha
termination_by a
decreasing_by exact Nat.mod_lt _ (Nat.pos_of_ne_zero h)

theorem filtered_coprime_saturation
    (P : Nat → Nat → Prop) (H : Nat → Prop)
    (closed : ∀ a, (∀ k, P k a) → H a)
    (zero : ∀ k, P k 0)
    (add : ∀ k a b, P k a → P k b → P k (a+b))
    (sub : ∀ k a b, P k a → P k b → P k (a-b))
    (q d : Nat) (coprime : d.Coprime q)
    (nearId : ∀ k, P k (q^k))
    (stabilizes : ∀ k, P k d) : H 1 := by
  apply closed
  intro k
  have hc : d.gcd (q^k) = 1 := (coprime.pow_right k).gcd_eq_one
  have hm := mem_gcd (P k) (zero k) (add k) (sub k) d (q^k)
     (stabilizes k) (nearId k)
  simpa [hc] using hm

def bit (b : Bool) : Int := if b then 1 else 0
def sgn (b : Bool) : Int := if b then -1 else 1

theorem xor_indicator (x y : Bool) :
    2 * bit (x && y) = bit x + bit y - bit (xor x y) := by
  cases x <;> cases y <;> decide

theorem bit_character (x : Bool) : 2 * bit x = 1 - sgn x := by
  cases x <;> decide

theorem character_xor (x y : Bool) :
    sgn (xor x y) = sgn x * sgn y := by
  cases x <;> cases y <;> decide


def walshScalar : List Bool → List Bool → Bool → Int
  | f :: fs, b :: bs, g =>
      if b then walshScalar fs bs g - walshScalar fs bs (xor g f)
      else walshScalar fs bs g + walshScalar fs bs (xor g f)
  | _, _, g => bit g

def cubeZero (bs : List Bool) : Bool := bs.all (fun b => !b)

theorem walshScalar_double (rs bs : List Bool) (g : Bool)
    (hlen : rs.length = bs.length) :
    2 * walshScalar rs bs g =
      (if cubeZero bs then (2 : Int)^rs.length else 0)
      - sgn g * (if rs = bs then (2 : Int)^rs.length else 0) := by
  induction rs generalizing bs g with
  | nil =>
    cases bs with
    | nil =>
      simp [walshScalar, cubeZero]
      exact bit_character g
    | cons b bs => simp at hlen
  | cons r rs ih =>
    cases bs with
    | nil => simp at hlen
    | cons b bs =>
      have hlen' : rs.length = bs.length := by simpa using hlen
      have h1 := ih bs g hlen'
      have h2 := ih bs (xor g r) hlen'
      have hzcons : ∀ (b : Bool) (bs : List Bool), cubeZero (b::bs) = (!b && cubeZero bs) := by
        intro b bs
        rfl
      by_cases hz : cubeZero bs = true <;>
      by_cases he : rs = bs <;>
      cases r <;> cases b <;> cases g <;>
        simp [walshScalar, hzcons, hz, he, sgn, Int.pow_succ, hlen'] at h1 h2 ⊢ <;> omega


def xorFn {ι : Type} (g f : ι → Bool) : ι → Bool := fun i => xor (g i) (f i)

def walshFn {ι : Type} : List (ι → Bool) → List Bool → (ι → Bool) → (ι → Int)
  | f :: fs, b :: bs, g =>
      if b then fun i => walshFn fs bs g i - walshFn fs bs (xorFn g f) i
      else fun i => walshFn fs bs g i + walshFn fs bs (xorFn g f) i
  | _, _, g => fun i => bit (g i)

theorem walshFn_eval {ι : Type}
    (rows : List (ι → Bool)) (bs : List Bool) (g : ι → Bool) (i : ι) :
    walshFn rows bs g i = walshScalar (rows.map (fun f => f i)) bs (g i) := by
  induction rows generalizing bs g with
  | nil => rfl
  | cons f fs ih =>
    cases bs with
    | nil => rfl
    | cons b bs =>
      cases b <;> simp [walshFn, walshScalar, xorFn, ih]

theorem walshFn_mem {ι : Type}
    (D : (ι → Bool) → Prop) (P : (ι → Int) → Prop)
    (dxor : ∀ g f, D g → D f → D (xorFn g f))
    (pbit : ∀ g, D g → P (fun i => bit (g i)))
    (padd : ∀ f g, P f → P g → P (fun i => f i + g i))
    (psub : ∀ f g, P f → P g → P (fun i => f i - g i))
    (rows : List (ι → Bool)) (hs : ∀ f ∈ rows, D f)
    (bs : List Bool) (g : ι → Bool) (hg : D g) :
    P (walshFn rows bs g) := by
  induction rows generalizing bs g with
  | nil => simpa [walshFn] using pbit g hg
  | cons f fs ih =>
    have hf : D f := hs f (by simp)
    have hfs : ∀ r ∈ fs, D r := by
      intro r hr
      exact hs r (by simp [hr])
    cases bs with
    | nil => simpa [walshFn] using pbit g hg
    | cons b bs =>
      have h1 := ih hfs bs g hg
      have h2 := ih hfs bs (xorFn g f) (dxor g f hg hf)
      cases b
      · simpa [walshFn] using padd _ _ h1 h2
      · simpa [walshFn] using psub _ _ h1 h2

theorem atom_multiple_mem {ι : Type}
    (D : (ι → Bool) → Prop) (P : (ι → Int) → Prop)
    (dzero : D (fun _ => false))
    (dxor : ∀ g f, D g → D f → D (xorFn g f))
    (pbit : ∀ g, D g → P (fun i => bit (g i)))
    (pzero : P (fun _ => 0))
    (padd : ∀ f g, P f → P g → P (fun i => f i + g i))
    (psub : ∀ f g, P f → P g → P (fun i => f i - g i))
    (rows : List (ι → Bool)) (hs : ∀ f ∈ rows, D f)
    (bs : List Bool) (hlen : rows.length = bs.length)
    (hnonzero : cubeZero bs = false) :
    P (fun i => if rows.map (fun f => f i) = bs then (2 : Int)^rows.length else 0) := by
  let w := walshFn rows bs (fun _ => false)
  have hw : P w := walshFn_mem D P dxor pbit padd psub rows hs bs _ dzero
  have hn := psub _ _ pzero (padd _ _ hw hw)
  have heq : (fun i => (0 : Int) - (w i + w i)) =
      (fun i => if rows.map (fun f => f i) = bs then (2 : Int)^rows.length else 0) := by
    funext i
    have hh := walshScalar_double (rows.map (fun f => f i)) bs false (by simp [hlen])
    have hv := walshFn_eval rows bs (fun _ => false) i
    simp [hnonzero, sgn] at hh
    change walshFn rows bs (fun _ => false) i = _ at hv
    change 0 - (walshFn rows bs (fun _ => false) i + walshFn rows bs (fun _ => false) i) = _
    rw [hv]
    omega
  rw [← heq]
  exact hn

end SpikeSaturation68

#print axioms SpikeSaturation68.filtered_coprime_saturation
#print axioms SpikeSaturation68.xor_indicator
#print axioms SpikeSaturation68.bit_character
#print axioms SpikeSaturation68.character_xor

#print axioms SpikeSaturation68.walshScalar_double
#print axioms SpikeSaturation68.atom_multiple_mem
