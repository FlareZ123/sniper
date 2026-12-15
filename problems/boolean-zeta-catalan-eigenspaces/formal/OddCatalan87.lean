import Std

namespace OddCatalan87
abbrev F5 := Fin 5

-- The two projective reversal/degree sectors in the modular descent:
-- eps=1, m=3 mod 4 or eps=4, m=1 mod 4.
-- At t=0,1,2,-1 and infinity the literal shear equations are as below.
theorem projective_pos (a0 a1 a2 a3 a4 ai : F5)
    (h0 : a1 = 2*a0) (h1 : 3*a1 = 2*a2)
    (h2 : 3*a2 = a3 + 2*a4) (h4 : 3*a4 = 0)
    (hr : a2 = 3*a3) (hi : ai = a0) :
    a0 = 0 ∧ a1 = 0 ∧ a2 = 0 ∧ a3 = 0 ∧ a4 = 0 ∧ ai = 0 := by
  have ha4 : a4 = 0 := by revert h4; exact (by decide : ∀ a : F5, 3*a = 0 → a = 0) a4
  have h23 : a2 = 0 ∧ a3 = 0 := by
    rw [ha4] at h2
    exact (by decide : ∀ a b : F5, 3*a = b + 2*0 → a = 3*b → a = 0 ∧ b = 0) a2 a3 h2 hr
  obtain ⟨ha2,ha3⟩ := h23
  have ha1 : a1 = 0 := by
    rw [ha2] at h1
    exact (by decide : ∀ a : F5, 3*a = 2*0 → a = 0) a1 h1
  have ha0 : a0 = 0 := by
    rw [ha1] at h0
    exact (by decide : ∀ a : F5, 0 = 2*a → a = 0) a0 h0
  exact ⟨ha0,ha1,ha2,ha3,ha4,hi.trans ha0⟩

-- Negative reversal, degree 1 modulo 4: at t=1 symmetry already gives a1=0.
-- At t=-1 the actual shear equation is 3*a4=2*a0, not zero until a0=0.
theorem projective_neg (a0 a1 a2 a3 a4 ai : F5)
    (h0 : a1 = 2*a0) (h1 : a1 = 0)
    (h2 : 3*a2 = a3 + 3*a4) (h4 : 3*a4 = 2*a0)
    (hr : a2 = 3*a3) (hi : ai = 4*a0) :
    a0 = 0 ∧ a1 = 0 ∧ a2 = 0 ∧ a3 = 0 ∧ a4 = 0 ∧ ai = 0 := by
  have ha0 : a0 = 0 := by
    rw [h1] at h0
    exact (by decide : ∀ a : F5, 0 = 2*a → a = 0) a0 h0
  have ha4 : a4 = 0 := by
    rw [ha0] at h4
    exact (by decide : ∀ a : F5, 3*a = 2*0 → a = 0) a4 h4
  have h23 : a2 = 0 ∧ a3 = 0 := by
    rw [ha4] at h2
    exact (by decide : ∀ a b : F5, 3*a = b + 3*0 → a = 3*b → a = 0 ∧ b = 0) a2 a3 h2 hr
  exact ⟨ha0,h1,h23.1,h23.2,ha4, by rw [hi,ha0]; decide⟩

-- The exact homogeneous six-point evaluation table, and the two shears,
-- can be derived directly without relying on a matrix transcription.
-- The following verifies the requisite coefficients for every degree residue.
theorem residue_coeffs :
    (2:F5)^3 = 3 ∧ (3:F5)^3 = 2 ∧
    4*(2:F5)^1 = 3 ∧ (3:F5)^1 = 3 ∧
    (2:F5)^4 = 1 ∧ (3:F5)^4 = 1 := by decide

#print axioms projective_pos
#print axioms projective_neg
#print axioms residue_coeffs
-- Literal restrictions on an arbitrary homogeneous polynomial's value function.
def Homogeneous (r : Nat) (f : F5 → F5 → F5) : Prop :=
  ∀ c x y : F5, c ≠ 0 → f (c*x) (c*y) = c^r * f x y

def Reversal (eps : F5) (f : F5 → F5 → F5) : Prop :=
  ∀ x y, f y x = eps * f x y

def EigenThree (f : F5 → F5 → F5) : Prop :=
  ∀ x y, f x (x+y) + f (x+y) y = 3 * f x y

-- All inputs are literal evaluation functions; the only assumptions are the
-- homogeneity, reversal and two-shear identities for the degree residue.
theorem literal_pos (f : F5 → F5 → F5) (h : Homogeneous 3 f)
    (r : Reversal 1 f) (e : EigenThree f) :
    f 1 0 = 0 ∧ f 1 1 = 0 ∧ f 1 2 = 0 ∧ f 1 3 = 0 ∧ f 1 4 = 0 ∧ f 0 1 = 0 := by
  have hi := r 1 0
  have h0 := e 1 0
  have h1 := e 1 1
  have h2 := e 1 2
  have h4 := e 1 4
  have h32 := h 3 1 4 (by decide)
  have h23 := h 2 1 3 (by decide)
  have h04 := h 4 0 1 (by decide)
  have hr12 := r 1 2
  change f 0 1 = 1*f 1 0 at hi
  change f 1 1 + f 1 0 = 3*f 1 0 at h0
  change f 1 2 + f 2 1 = 3*f 1 1 at h1
  change f 1 3 + f 3 2 = 3*f 1 2 at h2
  change f 1 0 + f 0 4 = 3*f 1 4 at h4
  change f 3 2 = 2*f 1 4 at h32
  change f 2 1 = 3*f 1 3 at h23
  change f 0 4 = 4*f 0 1 at h04
  change f 2 1 = 1*f 1 2 at hr12
  have eq1 : ∀ a : F5, 1*a = a := by decide
  rw [eq1] at hi hr12
  rw [hr12] at h1
  rw [h32] at h2
  rw [h04,hi] at h4
  rw [hr12] at h23
  exact projective_pos _ _ _ _ _ _
    ((by decide : ∀ a b : F5, b+a=3*a → b=2*a) _ _ h0)
    ((by decide : ∀ a b : F5, b+b=3*a → 3*a=2*b) _ _ h1)
    h2.symm
    ((by decide : ∀ a b : F5, a+4*a=3*b → 3*b=0) _ _ h4)
    h23 hi

theorem literal_neg (f : F5 → F5 → F5) (h : Homogeneous 1 f)
    (r : Reversal 4 f) (e : EigenThree f) :
    f 1 0 = 0 ∧ f 1 1 = 0 ∧ f 1 2 = 0 ∧ f 1 3 = 0 ∧ f 1 4 = 0 ∧ f 0 1 = 0 := by
  have hi := r 1 0
  have h0 := e 1 0
  have h2 := e 1 2
  have h4 := e 1 4
  have h32 := h 3 1 4 (by decide)
  have h23 := h 2 1 3 (by decide)
  have h04 := h 4 0 1 (by decide)
  have hr12 := r 1 2
  have hr11 := r 1 1
  change f 0 1 = 4*f 1 0 at hi
  change f 1 1 + f 1 0 = 3*f 1 0 at h0
  change f 1 3 + f 3 2 = 3*f 1 2 at h2
  change f 1 0 + f 0 4 = 3*f 1 4 at h4
  change f 3 2 = 3*f 1 4 at h32
  change f 2 1 = 2*f 1 3 at h23
  change f 0 4 = 4*f 0 1 at h04
  change f 2 1 = 4*f 1 2 at hr12
  change f 1 1 = 4*f 1 1 at hr11
  rw [h32] at h2
  rw [h04,hi] at h4
  rw [hr12] at h23
  exact projective_neg _ _ _ _ _ _
    ((by decide : ∀ a b : F5, b+a=3*a → b=2*a) _ _ h0)
    ((by decide : ∀ a : F5, a=4*a → a=0) _ hr11)
    h2.symm
    ((by decide : ∀ a b : F5, a+4*(4*a)=3*b → 3*b=2*a) _ _ h4)
    ((by decide : ∀ a b : F5, 4*a=2*b → a=3*b) _ _ h23) hi

-- The degree shift by six and reversal flip exchange exactly these sectors.
theorem descent_sectors (m : Nat) (h : 6 ≤ m) :
    (m % 4 = 3 → (m-6) % 4 = 1) ∧
    (m % 4 = 1 → (m-6) % 4 = 3) := by omega

#print axioms literal_pos
#print axioms literal_neg
#print axioms descent_sectors
-- Euler periodicity of every nonzero scalar, proved in the actual finite field
-- and then extended to all natural exponents (not just bounded degrees).
theorem pow_four_period (c : F5) (m : Nat) (hc : c ≠ 0) : c^(m+4) = c^m := by
  have h : m+4 = (((m+1)+1)+1)+1 := by omega
  rw [h, Fin.pow_succ, Fin.pow_succ, Fin.pow_succ, Fin.pow_succ]
  exact (by decide : ∀ a b : F5, b ≠ 0 → a*b*b*b*b = a) (c^m) c hc

theorem pow_mod_four (c : F5) (m : Nat) (hc : c ≠ 0) : c^m = c^(m%4) := by
  have aux : ∀ q : Nat, c^(m%4 + 4*q) = c^(m%4) := by
    intro q
    induction q with
    | zero => simp
    | succ q ih =>
      have h : m%4 + 4*(q+1) = (m%4 + 4*q)+4 := by omega
      rw [h, pow_four_period c _ hc, ih]
  have he := Nat.mod_add_div m 4
  exact (congrArg (fun t => c^t) he).symm.trans (aux (m/4))

-- All natural degrees in the two descent sectors, exact shear hypotheses.
theorem literal_all_degrees (m : Nat) (f : F5 → F5 → F5)
    (h : Homogeneous m f) (e : EigenThree f)
    (sector : (m%4 = 3 ∧ Reversal 1 f) ∨ (m%4 = 1 ∧ Reversal 4 f)) :
    f 1 0 = 0 ∧ f 1 1 = 0 ∧ f 1 2 = 0 ∧ f 1 3 = 0 ∧ f 1 4 = 0 ∧ f 0 1 = 0 := by
  have hm : Homogeneous (m%4) f := by
    intro c x y hc
    rw [← pow_mod_four c m hc]
    exact h c x y hc
  rcases sector with ⟨hr, hrev⟩ | ⟨hr, hrev⟩
  · rw [hr] at hm
    exact literal_pos f hm hrev e
  · rw [hr] at hm
    exact literal_neg f hm hrev e

#print axioms pow_mod_four
#print axioms literal_all_degrees
end OddCatalan87
