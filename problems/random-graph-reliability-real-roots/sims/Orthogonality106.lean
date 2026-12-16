import Std

namespace Reliability106

/-- An unnormalized one-coordinate Bernoulli product integral: state `false`
    has weight `b`, state `true` has weight `a`. -/
def bernSum (a b : Int) : (n : Nat) → (List Bool → Int) → Int
  | 0, f => f []
  | n+1, f => b * bernSum a b n (fun xs => f (false :: xs)) +
              a * bernSum a b n (fun xs => f (true :: xs))

/-- Centered state values: b*(-a)+a*b=0. -/
def centered (a b : Int) (x : Bool) : Int := if x then b else -a

def monomial (a b : Int) : List Bool → List Bool → Int
  | [], _ => 1
  | _ :: _, [] => 1
  | s :: ss, x :: xs => (if s then centered a b x else 1) * monomial a b ss xs

theorem bernSum_mul (a b c : Int) (n : Nat) (f : List Bool → Int) :
    bernSum a b n (fun xs => c * f xs) = c * bernSum a b n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [bernSum, ih]
    grind

/-- The factor for one edge in the cross moment. -/
def localMoment (a b : Int) (s t : Bool) : Int :=
  b * (if s then centered a b false else 1) * (if t then centered a b false else 1) +
  a * (if s then centered a b true else 1) * (if t then centered a b true else 1)

def moment (a b : Int) : List Bool → List Bool → Int
  | [], _ => 1
  | _, [] => 1
  | s::ss,t::ts => localMoment a b s t * moment a b ss ts

/-- Tensor factorization of the exact sum over all 2^n assignments. -/
theorem moment_tensor (a b : Int) (ss ts : List Bool) (h : ss.length = ts.length) :
    bernSum a b ss.length (fun xs => monomial a b ss xs * monomial a b ts xs) =
      moment a b ss ts := by
  induction ss generalizing ts with
  | nil => cases ts with
    | nil => rfl
    | cons t ts => simp at h
  | cons s ss ih =>
    cases ts with
    | nil => simp at h
    | cons t ts =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [List.length_cons, bernSum, monomial, moment, localMoment]
      have hF : (fun xs => (if s then centered a b false else 1) * monomial a b ss xs *
            ((if t then centered a b false else 1) * monomial a b ts xs)) =
          (fun xs => ((if s then centered a b false else 1) * (if t then centered a b false else 1)) *
            (monomial a b ss xs * monomial a b ts xs)) := by
        funext xs; grind
      have hT : (fun xs => (if s then centered a b true else 1) * monomial a b ss xs *
            ((if t then centered a b true else 1) * monomial a b ts xs)) =
          (fun xs => ((if s then centered a b true else 1) * (if t then centered a b true else 1)) *
            (monomial a b ss xs * monomial a b ts xs)) := by
        funext xs; grind
      rw [hF, hT, bernSum_mul, bernSum_mul, ih ts h]
      grind

/-- A mismatched support coordinate contributes exactly zero. -/
theorem localMoment_ne (a b : Int) (s t : Bool) (h : s ≠ t) :
    localMoment a b s t = 0 := by
  cases s <;> cases t <;> simp_all [localMoment, centered] <;> grind

theorem moment_ne (a b : Int) (ss ts : List Bool) (h : ss.length = ts.length)
    (hne : ss ≠ ts) : moment a b ss ts = 0 := by
  induction ss generalizing ts with
  | nil => cases ts <;> simp_all
  | cons s ss ih =>
    cases ts with
    | nil => simp at h
    | cons t ts =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      by_cases he : s = t
      · subst t
        have ht : ss ≠ ts := by intro hh; subst ts; exact hne rfl
        simp [moment, ih ts h ht]
      · simp [moment, localMoment_ne a b s t he]

/-- Kernel-checked orthogonality for arbitrary support masks and all n. -/
theorem orthogonality (a b : Int) (ss ts : List Bool) (h : ss.length = ts.length)
    (hne : ss ≠ ts) :
    bernSum a b ss.length (fun xs => monomial a b ss xs * monomial a b ts xs) = 0 := by
  rw [moment_tensor a b ss ts h, moment_ne a b ss ts h hne]

/-- The diagonal moment is the product of a+b for absent edges and
    a*b*(a+b) for present edges. -/
def diagonal (a b : Int) : List Bool → Int
  | [] => 1
  | s::ss => (if s then a*b*(a+b) else a+b) * diagonal a b ss

theorem moment_diag (a b : Int) (ss : List Bool) : moment a b ss ss = diagonal a b ss := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    simp only [moment, diagonal, ih]
    cases s <;> simp [localMoment, centered] <;> grind

theorem diagonal_integral (a b : Int) (ss : List Bool) :
    bernSum a b ss.length (fun xs => monomial a b ss xs * monomial a b ss xs) = diagonal a b ss := by
  rw [moment_tensor a b ss ss rfl, moment_diag]

/-- A list of terms denotes an arbitrary finite multilinear edge polynomial. -/
def polynomial (a b : Int) (terms : List (List Bool × Int)) (xs : List Bool) : Int :=
  match terms with
  | [] => 0
  | (ss,c) :: rest => c * monomial a b ss xs + polynomial a b rest xs

theorem bernSum_add (a b : Int) (n : Nat) (f g : List Bool → Int) :
    bernSum a b n (fun xs => f xs + g xs) = bernSum a b n f + bernSum a b n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih => simp only [bernSum, ih]; grind

theorem bernSum_zero (a b : Int) (n : Nat) : bernSum a b n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [bernSum, ih]

def valid (n : Nat) (terms : List (List Bool × Int)) : Prop :=
  ∀ x ∈ terms, x.1.length = n

theorem cross_zero (a b : Int) (n : Nat) (ss : List Bool)
    (terms : List (List Bool × Int)) (hs : ss.length = n) (hv : valid n terms)
    (hne : ss ∉ terms.map Prod.fst) :
    bernSum a b n (fun xs => monomial a b ss xs * polynomial a b terms xs) = 0 := by
  induction terms with
  | nil => simp [polynomial, bernSum_zero]
  | cons x rest ih =>
    obtain ⟨tt,c⟩ := x
    have ht : tt.length = n := hv (tt,c) (by simp)
    have hvr : valid n rest := by intro x hx; exact hv x (by simp [hx])
    have hst : ss ≠ tt := by intro he; exact hne (by simp [he])
    have hnr : ss ∉ rest.map Prod.fst := by intro he; exact hne (by simp [he])
    have hc : bernSum a b n (fun xs => monomial a b ss xs * monomial a b tt xs) = 0 := by
      rw [← hs]; exact orthogonality a b ss tt (hs.trans ht.symm) hst
    have hf : (fun xs => monomial a b ss xs * polynomial a b ((tt,c)::rest) xs) =
        (fun xs => c * (monomial a b ss xs * monomial a b tt xs) +
                    monomial a b ss xs * polynomial a b rest xs) := by
      funext xs; simp only [polynomial]; grind
    rw [hf, bernSum_add, bernSum_mul, hc, ih hvr hnr]
    simp

def energy (a b : Int) : List (List Bool × Int) → Int
  | [] => 0
  | (ss,c) :: rest => c*c*diagonal a b ss + energy a b rest

/-- Parseval for arbitrary distinct-support multilinear polynomials, with exact
    unnormalized Bernoulli weights.  This is the finite combinatorial identity
    used in the reliability proof's L2 error estimates. -/
theorem parseval (a b : Int) (n : Nat) (terms : List (List Bool × Int))
    (hv : valid n terms) (hd : (terms.map Prod.fst).Nodup) :
    bernSum a b n (fun xs => polynomial a b terms xs * polynomial a b terms xs) =
      energy a b terms := by
  induction terms with
  | nil => simp [polynomial, energy, bernSum_zero]
  | cons x rest ih =>
    obtain ⟨ss,c⟩ := x
    have hs : ss.length = n := hv (ss,c) (by simp)
    have hvr : valid n rest := by intro x hx; exact hv x (by simp [hx])
    have hne : ss ∉ rest.map Prod.fst := by simpa using (List.nodup_cons.mp hd).1
    have hdr : (rest.map Prod.fst).Nodup := by simpa using (List.nodup_cons.mp hd).2
    have hc := cross_zero a b n ss rest hs hvr hne
    have hdiag : bernSum a b n (fun xs => monomial a b ss xs * monomial a b ss xs) = diagonal a b ss := by
      rw [← hs]; exact diagonal_integral a b ss
    have hf : (fun xs => polynomial a b ((ss,c)::rest) xs * polynomial a b ((ss,c)::rest) xs) =
      (fun xs => c*c*(monomial a b ss xs * monomial a b ss xs) +
          ((2*c)*(monomial a b ss xs * polynomial a b rest xs) +
          polynomial a b rest xs * polynomial a b rest xs)) := by
      funext xs; simp only [polynomial]; grind
    rw [hf, bernSum_add, bernSum_add, bernSum_mul, bernSum_mul, hdiag, hc, ih hvr hdr]
    simp [energy]

#print axioms parseval
#print axioms bernSum_mul
#print axioms moment_tensor
#print axioms orthogonality
#print axioms diagonal_integral

end Reliability106
