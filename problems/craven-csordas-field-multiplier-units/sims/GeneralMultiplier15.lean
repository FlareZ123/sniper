import Std
namespace GeneralMultiplier15
open Lean.Grind
universe u
variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

-- Algebra of colored superdiagonals, with the column index implicit in
-- the grade. The finite chain is obtained by restricting i+k <= d.
def color (r s : Nat) (i : Nat) : K := if i%r=s then 1 else 0

def bracket (k l : Nat) (a b : Nat → K) : Nat → K :=
  fun i => a i*b (i+k)-b i*a (i+l)

def diff (a b : Nat → K) : Nat → K := fun i => a i-b i

def scale (t : K) (a : Nat → K) : Nat → K := fun i => t*a i

theorem color_product (r s t k i : Nat) :
    color (K:=K) r s i * color r t (i+k) =
      if (s+k)%r=t then color r s i else 0 := by
  by_cases hi : i%r=s
  · have he : (i+k)%r=(s+k)%r := by rw [← Nat.mod_add_mod i r k, hi]
    simp [color,hi,he,Semiring.one_mul]
  · simp [color,hi,Semiring.zero_mul]

theorem bracket_color (r s t k l : Nat) :
    bracket (K:=K) k l (color r s) (color r t) =
      fun i => (if (s+k)%r=t then color r s i else 0) -
        (if (t+l)%r=s then color r t i else 0) := by
  funext i
  unfold bracket
  rw [color_product, color_product]

-- If 0<k mod r, the kth-color bracket with its next edge gives the
-- (k+1)st color except at wraparound, where it gives a difference.
theorem bracket_next (r s k : Nat) (hr : 0<r) (hs : s<r)
    (hw : (k+1)%r≠0) :
    bracket (K:=K) k 1 (color r s) (color r ((s+k)%r)) = color r s := by
  have he : (((s+k)%r)+1)%r=(s+(k+1))%r := by
    rw [Nat.mod_add_mod, Nat.add_assoc]
  have hn : (((s+k)%r)+1)%r≠s := by
    rw [he]
    intro h
    have h1 := Nat.mod_add_div (s+(k+1)) r
    have h2 := Nat.mod_add_div (k+1) r
    have hm : (s+(k+1))%r=(s+(k+1)%r)%r := by rw [Nat.add_mod_mod]
    rw [hm] at h
    by_cases hlt : s+(k+1)%r<r
    · rw [Nat.mod_eq_of_lt hlt] at h
      omega
    · have hrem : s+(k+1)%r-r<r := by have := Nat.mod_lt (k+1) hr; omega
      rw [Nat.mod_eq_sub_mod (by omega : s+(k+1)%r≥r), Nat.mod_eq_of_lt hrem] at h
      have := Nat.mod_lt (k+1) hr
      omega
  rw [bracket_color]
  funext i
  rw [ite_eq_left rfl, ite_eq_right hn]
  grind

theorem bracket_wrap (r s k : Nat) (_hr : 0<r) (hs : s<r)
    (hw : (k+1)%r=0) :
    bracket (K:=K) k 1 (color r ((s+1)%r)) (color r s) =
      diff (color r ((s+1)%r)) (color r s) := by
  have h0 : (((s+1)%r)+k)%r=s := by
    rw [Nat.mod_add_mod, Nat.add_assoc, Nat.add_comm 1 k, Nat.add_mod, hw, Nat.add_zero, Nat.mod_mod, Nat.mod_eq_of_lt hs]
  rw [bracket_color]
  funext i
  simp [h0,diff]

theorem cyclic_successor_ne (r s : Nat) (hr : 1<r) (hs : s<r) : (s+1)%r≠s := by
  intro h
  by_cases hlt : s+1<r
  · rw [Nat.mod_eq_of_lt hlt] at h
    omega
  · have he : s+1=r := by omega
    rw [he,Nat.mod_self] at h
    omega

theorem bracket_after_wrap (r s k : Nat) (hr : 1<r) (hs : s<r)
    (hk : k%r=0) :
    bracket (K:=K) k 1 (diff (color r s) (color r ((s+1)%r))) (color r s) =
      scale (1+1) (color r s) := by
  have hn := cyclic_successor_ne r s hr hs
  have hshift (t : Nat) (ht : t<r) : (t+k)%r=t := by
    rw [Nat.add_mod, hk, Nat.add_zero, Nat.mod_mod, Nat.mod_eq_of_lt ht]
  have ht : (s+1)%r<r := Nat.mod_lt _ (by omega)
  have h1 : bracket (K:=K) k 1 (color r s) (color r s) = color r s := by
    rw [bracket_color]
    funext i
    simp [hshift s hs,hn,Ring.sub_eq_add_neg,AddCommGroup.neg_zero,Semiring.add_zero]
  have h2 : bracket (K:=K) k 1 (color r ((s+1)%r)) (color r s) = scale (-1) (color r s) := by
    rw [bracket_color]
    funext i
    simp [hshift _ ht,hn,scale,Ring.sub_eq_add_neg]
    grind
  funext i
  have h1' := congrFun h1 i
  have h2' := congrFun h2 i
  unfold bracket diff scale at *
  grind

-- Full abstract graded generation in every degree, from all colors at
-- grade one. G can be the images of a unitriangular subgroup in its
-- associated graded filtration; grade-k functions restrict to i+k<=d.
theorem generate_colors (r : Nat) (hr : 1<r) (h2 : (1:K)+1≠0)
    (G : Nat → (Nat → K) → Prop)
    (hbase : ∀ s<r, G 1 (color r s))
    (hscale : ∀ k a t, G k a → G k (scale t a))
    (hbr : ∀ k l a b, G k a → G l b → G (k+l) (bracket k l a b)) :
    ∀ k, 0<k →
      (k%r≠0 → ∀ s<r, G k (color r s)) ∧
      (k%r=0 → ∀ s<r, G k (diff (color r s) (color r ((s+1)%r)))) := by
  intro k hkpos
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases hzero : k=0
    · subst k
      constructor
      · intro _
        exact hbase
      · intro h
        change 1%r=0 at h
        rw [Nat.mod_eq_of_lt hr] at h
        omega
    · have hkp : 0<k := by omega
      obtain ⟨ihn,ihw⟩ := ih hkp
      by_cases hw : (k+1)%r=0
      · constructor
        · intro hn
          exact False.elim (hn hw)
        · intro _ s hs
          have hk : k%r≠0 := by
            intro hz
            have he : (k+1)%r=1 := by rw [Nat.add_mod, hz, Nat.zero_add, Nat.mod_mod, Nat.mod_eq_of_lt hr]
            omega
          have ht : (s+1)%r<r := Nat.mod_lt _ (by omega)
          have hh := hbr k 1 (color r ((s+1)%r)) (color r s) (ihn hk _ ht) (hbase s hs)
          rw [bracket_wrap r s k (by omega) hs hw] at hh
          have hh' := hscale (k+1) _ (-1) hh
          have he : scale (-1) (diff (color r ((s+1)%r)) (color r s)) = diff (K:=K) (color r s) (color r ((s+1)%r)) := by
            funext i
            unfold scale diff
            grind
          rwa [he] at hh'
      · constructor
        · intro _ s hs
          by_cases hk : k%r=0
          · have hh := hbr k 1 (diff (color r s) (color r ((s+1)%r))) (color r s) (ihw hk s hs) (hbase s hs)
            rw [bracket_after_wrap r s k hr hs hk] at hh
            have hh' := hscale (k+1) _ ((1:K)+1)⁻¹ hh
            have he : scale ((1:K)+1)⁻¹ (scale (1+1) (color r s)) = color r s := by
              funext i
              unfold scale
              have h := Field.mul_inv_cancel h2
              grind
            rwa [he] at hh'
          · have ht : (s+k)%r<r := Nat.mod_lt _ (by omega)
            have hh := hbr k 1 (color r s) (color r ((s+k)%r)) (ihn hk s hs) (hbase _ ht)
            rwa [bracket_next r s k (by omega) hs hw] at hh
        · intro hn
          exact False.elim (hw hn)

-- The nonzero coefficient at the first row of the top grade. In the
-- finite chain 0..d this is exactly E_(0,d).
theorem top_grade (r d : Nat) (hr : 1<r) (hd : 0<d) (h2 : (1:K)+1≠0)
    (G : Nat → (Nat → K) → Prop)
    (hbase : ∀ s<r, G 1 (color r s))
    (hscale : ∀ k a t, G k a → G k (scale t a))
    (hbr : ∀ k l a b, G k a → G l b → G (k+l) (bracket k l a b)) :
    ∃ a : Nat→K, G d a ∧ a 0=1 := by
  obtain ⟨hn,hw⟩ := generate_colors r hr h2 G hbase hscale hbr d hd
  have h1 : 1%r=1 := Nat.mod_eq_of_lt hr
  by_cases h : d%r=0
  · refine ⟨diff (color r 0) (color r (1%r)),hw h 0 (by omega),?_⟩
    unfold diff color
    simp [h1,Ring.sub_eq_add_neg,AddCommGroup.neg_zero,Semiring.add_zero]
  · refine ⟨color r 0,hn h 0 (by omega),?_⟩
    simp [color]

-- The general quadratic witness discriminant.
theorem general_discriminant (A B C : K) :
    (2*A*B-4*C)^2-4*A^2*B^2=16*C*(C-A*B) := by grind

-- In characteristic two, the Artin-Schreier linear extraction from a
-- family of split quadratics with nonzero derivative discriminant.
def AS (x : K) : K := x*x+x

theorem AS_add (h2 : (1:K)+1=0) (a b : K) : AS (a+b)=AS a+AS b := by
  unfold AS
  grind

theorem AS_surject_from_quadratic (h2 : (1:K)+1=0) (c w : K) (hne : c+w≠0)
    (h : ∀ z : K, ∃ t : K, AS t=w*w*z*z+c*z) : ∀ y : K, ∃ t : K, AS t=y := by
  intro y
  let z := y*(c+w)⁻¹
  obtain ⟨t,ht⟩ := h z
  refine ⟨t+w*z,?_⟩
  rw [AS_add h2, ht]
  unfold AS
  have hi := Field.mul_inv_cancel hne
  unfold z
  grind

-- Coefficientwise inverse homogeneity for upper-triangular matrices:
-- multiplying two entries whose exponents are differences gives exactly
-- the exponent difference of the outer indices.
theorem weighted_entry (c a b : K) (i k j : Nat) (hik : i≤k) (hkj : k≤j) :
    (a*c^(k-i))*(b*c^(j-k))=(a*b)*c^(j-i) := by
  have he : k-i+(j-k)=j-i := by omega
  rw [← he, Semiring.pow_add]
  grind

#print axioms color_product
#print axioms bracket_next
#print axioms bracket_wrap
#print axioms bracket_after_wrap
#print axioms generate_colors
#print axioms top_grade
#print axioms general_discriminant
#print axioms AS_surject_from_quadratic
#print axioms weighted_entry
end GeneralMultiplier15
