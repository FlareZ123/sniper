import Std
namespace CubeArithmetic85
abbrev Poly := List Int

def ev : Poly → Int → Int
  | [],_ => 0
  | a::p,x => a+x*ev p x

def plus : Poly → Poly → Poly
  | [],q => q
  | p,[] => p
  | a::p,b::q => (a+b)::plus p q

def scale (a : Int) : Poly → Poly
  | [] => []
  | b::p => (a*b)::scale a p

def times : Poly → Poly → Poly
  | [],_ => []
  | a::p,q => plus (scale a q) (0::times p q)

def ppow (p : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => times p (ppow p n)

def translate : Poly → Int → Poly
  | [],_ => []
  | a::p,k => plus [a] (times [k,1] (translate p k))

theorem ev_plus (p q : Poly) (x : Int) : ev (plus p q) x = ev p x + ev q x := by
  induction p generalizing q with
  | nil => simp [plus,ev]
  | cons a p ih =>
    cases q with
    | nil => simp [plus,ev]
    | cons b q => simp [plus,ev,ih,Int.mul_add]; omega

theorem ev_scale (a : Int) (p : Poly) (x : Int) : ev (scale a p) x = a*ev p x := by
  induction p with
  | nil => simp [scale,ev]
  | cons b p ih => simp [scale,ev,ih,Int.mul_add,Int.mul_left_comm]

theorem ev_times (p q : Poly) (x : Int) : ev (times p q) x = ev p x * ev q x := by
  induction p with
  | nil => simp [times,ev]
  | cons a p ih => simp [times,ev_plus,ev_scale,ev,ih,Int.add_mul,Int.mul_assoc]

theorem ev_ppow (p : Poly) (n : Nat) (x : Int) : ev (ppow p n) x = (ev p x)^n := by
  induction n with
  | zero => simp [ppow,ev]
  | succ n ih => simp [ppow,ev_times,ih,Int.pow_succ,Int.mul_comm]

theorem ev_translate (p : Poly) (k x : Int) : ev (translate p k) x = ev p (x+k) := by
  induction p with
  | nil => simp [translate,ev]
  | cons a p ih => simp [translate,ev_plus,ev_times,ev,ih,Int.add_comm]

-- Cross-multiplied numerator of normalized Ehrhart difference, u=t-1.
def diff (d : Nat) (p : Poly) : Poly :=
  plus (times (translate p 1) (ppow [1,1] d)) (scale (-1) (times p (ppow [2,1] d)) )

theorem ev_diff (d : Nat) (p : Poly) (u : Int) :
  ev (diff d p) u = ev p (u+1)*(u+1)^d - ev p u*(u+2)^d := by
  simp [diff,ev_plus,ev_times,ev_translate,ev_ppow,ev_scale,ev,Int.add_comm,Int.sub_eq_add_neg,Int.neg_mul]

-- The coefficient tests give all-u bounds, not a finite sampling assertion.
theorem ev_nonneg (p : Poly) (x : Int) (hx : 0 ≤ x)
    (h : ∀ a ∈ p, 0 ≤ a) : 0 ≤ ev p x := by
  induction p with
  | nil => simp [ev]
  | cons a p ih =>
    have ha := h a (by simp)
    have hp := ih (fun a ha => h a (by simp [ha]))
    simpa [ev] using Int.add_nonneg ha (Int.mul_nonneg hx hp)

theorem ev_nonpos (p : Poly) (x : Int) (hx : 0 ≤ x)
    (h : ∀ a ∈ p, a ≤ 0) : ev p x ≤ 0 := by
  induction p with
  | nil => simp [ev]
  | cons a p ih =>
    have ha := h a (by simp)
    have hp := ih (fun a ha => h a (by simp [ha]))
    simpa [ev] using Int.add_nonpos ha (Int.mul_nonpos_of_nonneg_of_nonpos hx hp)

theorem ev_pos_head (p : Poly) (x : Int) (hx : 0 ≤ x)
    (h : ∀ a ∈ p, 0 ≤ a) (h0 : 0 < ev p 0) : 0 < ev p x := by
  cases p with
  | nil => simp [ev] at h0
  | cons a p =>
    have hp := ev_nonneg p x hx (fun a ha => h a (by simp [ha]))
    have ha : 0 < a := by simpa [ev] using h0
    simpa [ev] using Int.add_pos_of_pos_of_nonneg ha (Int.mul_nonneg hx hp)

theorem ev_neg_head (p : Poly) (x : Int) (hx : 0 ≤ x)
    (h : ∀ a ∈ p, a ≤ 0) (h0 : ev p 0 < 0) : ev p x < 0 := by
  cases p with
  | nil => simp [ev] at h0
  | cons a p =>
    have hp := ev_nonpos p x hx (fun a ha => h a (by simp [ha]))
    have ha : a < 0 := by simpa [ev] using h0
    simpa [ev] using Int.add_neg_of_neg_of_nonpos ha (Int.mul_nonpos_of_nonneg_of_nonpos hx hp)

theorem eventual_strict (p : Poly) (k : Int)
    (h : ∀ a ∈ translate p k, 0 ≤ a) (h0 : 0 < ev p k)
    (u : Int) (hu : k ≤ u) : 0 < ev p u := by
  have h00 : 0 < ev (translate p k) 0 := by simpa [ev_translate] using h0
  have h1 := ev_pos_head (translate p k) (u-k) (by omega) h h00
  rw [ev_translate] at h1
  simpa using h1

-- Finite certificate data use k=-2 for constant, k=-1 for strict decrease,
-- k>=0 for negative integer differences before k and positive thereafter.
structure Case where
  d : Nat
  mask : Nat
  counts : List Int
  p : Poly
  k : Int
  deriving DecidableEq, Repr

def fac : Nat → Int
  | 0 => 1
  | n+1 => (Int.ofNat (n+1))*fac n

def CountCheck (r : Case) : Prop :=
  r.counts.length = r.d+1 ∧ r.p.length ≤ r.d+1 ∧
  ∀ i : Fin (r.d+1), ev r.p (Int.ofNat i.val) = fac r.d * r.counts[i.val]!

def SignCheck (r : Case) : Prop :=
  let g := diff r.d r.p
  if r.k = -2 then (∀ a ∈ g, a = 0)
  else if r.k = -1 then (∀ a ∈ g, a ≤ 0) ∧ ev g 0 < 0
  else 0 ≤ r.k ∧ (∀ u : Fin r.k.toNat, ev g (Int.ofNat u.val) < 0) ∧
       (∀ a ∈ translate g r.k, 0 ≤ a) ∧ 0 < ev g r.k

def Check (r : Case) : Prop := CountCheck r ∧ SignCheck r
instance (r : Case) : Decidable (CountCheck r) := by unfold CountCheck; infer_instance
instance (r : Case) : Decidable (SignCheck r) := by unfold SignCheck; infer_instance
instance (r : Case) : Decidable (Check r) := by unfold Check; infer_instance

theorem certificate_decreasing (r : Case) (h : SignCheck r) (hk : r.k = -1)
    (u : Int) (hu : 0 ≤ u) : ev (diff r.d r.p) u < 0 := by
  have hh : (∀ a ∈ diff r.d r.p, a ≤ 0) ∧ ev (diff r.d r.p) 0 < 0 := by
    simpa [SignCheck,hk] using h
  exact ev_neg_head _ _ hu hh.1 hh.2

theorem certificate_constant (r : Case) (h : SignCheck r) (hk : r.k = -2)
    (u : Int) (hu : 0 ≤ u) : ev (diff r.d r.p) u = 0 := by
  have hh : ∀ a ∈ diff r.d r.p, a = 0 := by simpa [SignCheck,hk] using h
  have hp := ev_nonneg (diff r.d r.p) u hu (fun a ha => by simp [hh a ha])
  have hn := ev_nonpos (diff r.d r.p) u hu (fun a ha => by simp [hh a ha])
  omega

theorem certificate_after (r : Case) (h : SignCheck r) (hk : 0 ≤ r.k)
    (u : Int) (hu : r.k ≤ u) : 0 < ev (diff r.d r.p) u := by
  have h1 : r.k ≠ -2 := by omega
  have h2 : r.k ≠ -1 := by omega
  simp [SignCheck,h1,h2] at h
  exact eventual_strict _ _ h.2.2.1 h.2.2.2 _ hu

theorem certificate_before (r : Case) (h : SignCheck r) (hk : 0 ≤ r.k)
    (u : Nat) (hu : Int.ofNat u < r.k) : ev (diff r.d r.p) (Int.ofNat u) < 0 := by
  have h1 : r.k ≠ -2 := by omega
  have h2 : r.k ≠ -1 := by omega
  simp [SignCheck,h1,h2] at h
  have ht : u < r.k.toNat := by
    change (↑u : Int) < r.k at hu
    omega
  exact h.2.1 ⟨u,ht⟩

-- Adjacent endpoint-grid martingale: the two weights are k and t-k.
-- These are numerator identities; denominators t and t-1 are positive
-- in the application, t>=2. Each fine point has the correct mean, and
-- each coarse point has the same total incoming numerator t+1.
theorem coupling_mean (t k : Int) :
    k*(k-1)+(t-k)*k=k*(t-1) := by grind
theorem coupling_mass (t j : Int) :
    (t-j)+(j+1)=t+1 := by omega

theorem positive_part_convex (a b p q : Int) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    max 0 (p*a+q*b) ≤ p*max 0 a+q*max 0 b := by
  have ha := Int.mul_le_mul_of_nonneg_left (Int.le_max_right 0 a) hp
  have hb := Int.mul_le_mul_of_nonneg_left (Int.le_max_right 0 b) hq
  have hpa := Int.mul_nonneg hp (Int.le_max_left 0 a)
  have hqb := Int.mul_nonneg hq (Int.le_max_left 0 b)
  exact Int.max_le.mpr ⟨by omega,by omega⟩

#print axioms ev_plus
#print axioms ev_scale
#print axioms ev_times
#print axioms ev_ppow
#print axioms ev_translate
#print axioms ev_diff
#print axioms ev_nonneg
#print axioms ev_nonpos
#print axioms ev_pos_head
#print axioms ev_neg_head
#print axioms eventual_strict
#print axioms certificate_decreasing
#print axioms certificate_constant
#print axioms certificate_after
#print axioms certificate_before
#print axioms coupling_mean
#print axioms coupling_mass
#print axioms positive_part_convex
end CubeArithmetic85
