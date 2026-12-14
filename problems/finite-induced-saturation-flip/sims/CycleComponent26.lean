import Std

namespace CycleComponent26

-- A column of the inverse of I+A(C_n), n = 6s+4.
def col (j : Nat) : Bool := j % 3 != 2

theorem col_rec (j : Nat) : (col j ^^ col (j+1) ^^ col (j+2)) = false := by
  have h : j % 3 = 0 ∨ j % 3 = 1 ∨ j % 3 = 2 := by omega
  have h1 : (j+1)%3 = (j%3+1)%3 := by omega
  have h2 : (j+2)%3 = (j%3+2)%3 := by omega
  rcases h with h | h | h <;> simp [col, h, h1, h2]

def cycCol (n j : Nat) : Bool := col (j%n)

theorem inverse_column (s j : Nat) (hj : j < 6*s+4) :
    let n := 6*s+4
    (cycCol n ((j+n-1)%n) ^^ cycCol n j ^^ cycCol n ((j+1)%n)) = (j == 0) := by
  dsimp only
  by_cases hz : j = 0
  · subst j
    have hn : 0 < 6*s+4 := by omega
    have h1 : 1 < 6*s+4 := by omega
    have hlast : 6*s+4-1 < 6*s+4 := by omega
    have hm : (6*s+4-1)%3 = 0 := by omega
    have hm0 : (6*s)%3=0 := by omega
    simp [cycCol, col, Nat.mod_eq_of_lt h1, hm0]
  · have hprev : (j+(6*s+4)-1)%(6*s+4) = j-1 := by
      rw [show j+(6*s+4)-1 = (6*s+4)+(j-1) by omega, Nat.add_mod_left, Nat.mod_eq_of_lt (by omega)]
    have hz' : (j == 0) = false := by simp [hz]
    rw [hprev,hz']
    by_cases he : j+1 = 6*s+4
    · have hm : j%3 = 0 := by omega
      have hm' : (j-1)%3 = 2 := by omega
      rw [he, Nat.mod_self]
      simp [cycCol, col, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt (show j-1 < 6*s+4 by omega), hm, hm']
    · have hnext : j+1 < 6*s+4 := by omega
      have hprev' : j-1 < 6*s+4 := by omega
      have h1 : j-1+1=j := by omega
      have h2 : j-1+2=j+1 := by omega
      rw [Nat.mod_eq_of_lt hnext]
      simp only [cycCol, Nat.mod_eq_of_lt hprev', Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hnext]
      simpa [h1,h2] using col_rec (j-1)

-- An arbitrary-length XOR window, used for the cycle-power argument.
def win (v : Nat → Bool) : Nat → Nat → Bool
  | 0, _ => false
  | m+1, j => v j ^^ win v m (j+1)

theorem win_shift (v : Nat → Bool) (m j : Nat) :
    (win v m j ^^ win v m (j+1)) = (v j ^^ v (j+m)) := by
  induction m generalizing j with
  | zero => simp [win]
  | succ m ih =>
    have h := ih (j+1)
    simp only [win]
    have hidx : j+1+m=j+(m+1) := by omega
    rw [← hidx]
    cases hv : v j <;> cases hv1 : v (j+1) <;>
      cases hw : win v m (j+1) <;> cases hw1 : win v m (j+1+1) <;>
      cases hz : v (j+1+m) <;> simp_all

theorem constant_window (v : Nat → Bool) (a : Bool) (m j : Nat)
    (hc : ∀ i, j ≤ i → i < j+m → v i = a) :
    win v m j = (a && (m%2 == 1)) := by
  induction m generalizing j with
  | zero => simp [win]
  | succ m ih =>
    have h0 := hc j (by omega) (by omega)
    have htail := ih (j+1) (fun i hl hr => hc i (by omega) (by omega))
    simp only [win,h0,htail]
    have hm : m%2=0 ∨ m%2=1 := by omega
    have hn : (m+1)%2 = (m%2+1)%2 := by omega
    rcases hm with hm|hm <;> cases a <;> simp [hm,hn]

-- If the inverse column's nonedge entries were constant, the all-nonedge
-- odd window would force that constant to be zero, contradicting v(m)=v(0)=1.
theorem nonedge_mixed (v : Nat → Bool) (k n : Nat) (hk : k≥1) (hn : n≥4*k+3)
    (h0 : v 0 = true) (hrec : v (2*k+1) = v 0)
    (hw : win v (2*k+1) (k+1) = false) :
    ¬ ∃ a : Bool, ∀ j, k+1 ≤ j → j < n-k → v j = a := by
  rintro ⟨a,ha⟩
  have hmid := ha (2*k+1) (by omega) (by omega)
  have hc := constant_window v a (2*k+1) (k+1) (fun i hl hr => ha i hl (by omega))
  have hodd : (2*k+1)%2=1 := by omega
  rw [hodd] at hc
  simp at hc
  rw [hw] at hc
  rw [hrec,h0] at hmid
  cases a <;> simp_all

-- The shifted inverse column is seeded by ones on 1..m-1, a zero at m,
-- and propagates with period m up to the last nonedge.
theorem shifted_pattern (w : Nat → Bool) (m n : Nat) (hm : m≥2)
    (hseed : ∀ i, 1 ≤ i → i < m → w i = true)
    (hm0 : w m = false)
    (hrec : ∀ i, 1≤i → i+m<n → w (i+m) = w i) :
    ∀ i, 1≤i → i<n → w i = (i%m != 0) := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi hn
    by_cases hlt : i<m
    · rw [hseed i hi hlt, Nat.mod_eq_of_lt hlt]
      simp [show i≠0 by omega]
    · by_cases he : i=m
      · subst i; simp [hm0]
      · have hp : i-m≥1 := by omega
        have hs : i-m+m=i := by omega
        have hr := hrec (i-m) hp (by omega)
        rw [hs] at hr
        rw [hr,ih (i-m) (by omega) hp (by omega)]
        rw [← Nat.add_mod_right (i-m) m, hs]

theorem all_edge_inverse_congruence (w : Nat → Bool) (m n : Nat) (hm : m≥2) (hn : n≥2*m+1)
    (hseed : ∀ i, 1≤i → i<m → w i = true) (hm0 : w m = false)
    (hrec : ∀ i, 1≤i → i+m<n → w (i+m) = w i) (hlast : w (n-1)=false) :
    n%m = 1 := by
  have h := shifted_pattern w m n hm hseed hm0 hrec (n-1) (by omega) (by omega)
  rw [hlast] at h
  have hz : (n-1)%m=0 := by simpa using h.symm
  have h1 : n = (n-1)+1 := by omega
  rw [h1, Nat.add_mod, hz]
  simp [Nat.mod_eq_of_lt (show 1<m by omega)]

-- Local exact quadratic computations: addition is XOR, multiplication is AND.
def bit (a : Bool) : Int := if a then -1 else 1

def plane (a b p x y : Bool) : Bool := (a && x) ^^ (b && y) ^^ (p && x && y)

theorem plane_sign (a b : Bool) :
    bit (plane a b true false false) + bit (plane a b true true false) +
    bit (plane a b true false true) + bit (plane a b true true true) =
    2 * bit (a && b) := by cases a <;> cases b <;> decide

-- The radical direction w has odd norm, and both toggled covectors take value one on w.
theorem odd_radical_toggle (q f g t : Bool) :
    q ^^ t ^^ ((f ^^ t) && (g ^^ t)) =
    q ^^ (f && g) ^^ (t && (f ^^ g)) := by
  cases q <;> cases f <;> cases g <;> cases t <;> decide

-- For a nonsingular plane with equal quadratic values a, the pair toggle
-- replaces it by the following rank-two three-coordinate form.
def lifted (a x y t : Bool) : Bool := (a && (x ^^ y)) ^^ (t && (x ^^ y))

theorem lifted_split (a x y t : Bool) : lifted a x y t = plane a false true (x ^^ y) t := by
  cases a <;> cases x <;> cases y <;> cases t <;> decide

theorem lifted_radical (a x y t : Bool) :
    (∀ x' y' t' : Bool,
      (lifted a (x^^x') (y^^y') (t^^t') ^^ lifted a x y t ^^ lifted a x' y' t') = false)
    ↔ x = y ∧ t = false := by
  constructor
  · intro h
    have h1 := h false false true
    have h2 := h true false false
    cases a <;> cases x <;> cases y <;> cases t <;> simp_all [lifted]
  · rintro ⟨rfl,rfl⟩ x' y' t'
    cases a <;> cases x <;> cases x' <;> cases y' <;> cases t' <;> decide

-- If the two original duals are orthogonal with equal q-values, their sum h
-- has q'(h)=0, and a shear by t*h cancels the t-coupling. The following
-- identity checks this shear on arbitrary values of q', f, g and t.
theorem zero_pair_shear (q f g t : Bool) :
    (q ^^ (t && (f ^^ g))) ^^ (t && (f ^^ g)) = q := by
  cases q <;> cases f <;> cases g <;> cases t <;> decide

-- Literal induced embeddings and one-pair flips. The saturation transfer
-- requires the two witnesses to use the opposite target pair statuses.
section GraphTransfer
variable {V W : Type} [DecidableEq V] [DecidableEq W]
abbrev Graph (V : Type) := V → V → Bool

def Pair (a b x y : V) : Bool :=
  ((decide (a=x)) && (decide (b=y))) || ((decide (a=y)) && (decide (b=x)))

def toggle (H : Graph V) (a b : V) : Graph V := fun x y => H x y ^^ Pair a b x y

def Embeds (H : Graph V) (G : Graph W) (f : V → W) : Prop :=
  Function.Injective f ∧ ∀ x y, G (f x) (f y) = H x y

def Contains (H : Graph V) (G : Graph W) : Prop := ∃ f, Embeds H G f

def Saturated (H : Graph V) (G : Graph W) : Prop :=
  ¬Contains H G ∧ ∀ x y : W, x ≠ y → Contains H (toggle G x y)

def PairTransitive (G : Graph W) : Prop :=
  ∀ a b x y : W, a ≠ b → x ≠ y → G a b = G x y →
    ∃ h : W → W, Function.Injective h ∧ h a = x ∧ h b = y ∧
      ∀ p q, G (h p) (h q) = G p q

theorem pair_map {f : V → W} (hf : Function.Injective f) (a b x y : V) :
    Pair (f a) (f b) (f x) (f y) = Pair a b x y := by
  have h (u v : V) : (f u = f v) ↔ u = v := ⟨fun he => hf he, congrArg f⟩
  simp [Pair, h]

theorem transport_toggle (H : Graph V) (G : Graph W) (a b : V)
    (f : V → W) (hf : Embeds (toggle H a b) G f) :
    Embeds H (toggle G (f a) (f b)) f := by
  refine ⟨hf.1, ?_⟩
  intro x y
  unfold toggle
  rw [hf.2, pair_map hf.1]
  unfold toggle
  cases H x y <;> cases Pair a b x y <;> decide

theorem witness_transport (H : Graph V) (G : Graph W) (a b : V) (x y : W)
    (hab : a ≠ b) (hxy : x ≠ y) (hc : Contains (toggle H a b) G)
    (ht : PairTransitive G) (hs : G x y = !H a b) : Contains H (toggle G x y) := by
  obtain ⟨f, hf⟩ := hc
  have hfg : G (f a) (f b) = G x y := by
    rw [hf.2, hs]
    simp [toggle, Pair]
  obtain ⟨h, hi, ha, hb, hp⟩ := ht (f a) (f b) x y (fun he => hab (hf.1 he)) hxy hfg
  let k := fun z => h (f z)
  have hk : Embeds (toggle H a b) G k := by
    refine ⟨fun _ _ he => hf.1 (hi he), ?_⟩
    intro u v
    exact (hp (f u) (f v)).trans (hf.2 u v)
  have hres := transport_toggle H G a b k hk
  change h (f a) = x at ha
  have hka : k a = x := ha
  have hkb : k b = y := hb
  rw [hka,hkb] at hres
  exact ⟨k,hres⟩

theorem two_witness_saturation (H : Graph V) (G : Graph W)
    (a b c d : V) (hab : a ≠ b) (hcd : c ≠ d)
    (he : H a b = true) (hn : H c d = false)
    (hf : ¬Contains H G) (ht : PairTransitive G)
    (hminus : Contains (toggle H a b) G)
    (hplus : Contains (toggle H c d) G) : Saturated H G := by
  refine ⟨hf, ?_⟩
  intro x y hxy
  cases hg : G x y
  · apply witness_transport H G a b x y hab hxy hminus ht
    simp [hg,he]
  · apply witness_transport H G c d x y hcd hxy hplus ht
    simp [hg,hn]
end GraphTransfer

#print axioms two_witness_saturation
#print axioms win_shift
#print axioms nonedge_mixed
#print axioms all_edge_inverse_congruence
#print axioms inverse_column
#print axioms plane_sign
#print axioms odd_radical_toggle
#print axioms lifted_split
#print axioms lifted_radical
#print axioms zero_pair_shear
end CycleComponent26
