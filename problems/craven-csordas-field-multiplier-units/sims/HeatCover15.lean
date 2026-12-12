import Std

namespace HeatCover15

abbrev Poly := Nat → Int

def mulX (p : Poly) : Poly
  | 0 => 0
  | k+1 => p k

def deriv (p : Poly) : Poly := fun k => (Int.ofNat (k+1)) * p (k+1)

def hermite : Nat → Poly
  | 0 => fun k => if k = 0 then 1 else 0
  | 1 => fun k => if k = 1 then 1 else 0
  | n+2 => fun k => mulX (hermite (n+1)) k - 2*(Int.ofNat (n+1))*hermite n k

theorem deriv_mulX (p : Poly) (k : Nat) :
    deriv (mulX p) k = p k + mulX (deriv p) k := by
  cases k with
  | zero => simp [deriv, mulX]
  | succ k => simp [deriv, mulX]; grind

theorem deriv_hermite (n : Nat) : ∀ k,
    deriv (hermite (n+1)) k = Int.ofNat (n+1) * hermite n k := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro k
    cases n with
    | zero =>
      cases k with
      | zero => decide
      | succ k => simp [hermite, deriv]
    | succ n =>
      have hn := ih n (by omega)
      cases n with
      | zero =>
        cases k with
        | zero => decide
        | succ k =>
          cases k with
          | zero => decide
          | succ k => simp [hermite, deriv, mulX]
      | succ j =>
        have hj := ih j (by omega)
        have hrec (i : Nat) : hermite (j+3) i =
          mulX (hermite (j+2)) i - 2*Int.ofNat (j+2)*hermite (j+1) i := rfl
        have hder : deriv (hermite (j+3)) k =
            deriv (mulX (hermite (j+2))) k - 2*Int.ofNat (j+2)*deriv (hermite (j+1)) k := by
          simp only [deriv, hrec]
          grind
        rw [hder, deriv_mulX, hj k]
        have hmul : mulX (deriv (hermite (j+2))) k =
            Int.ofNat (j+2)*mulX (hermite (j+1)) k := by
          cases k with
          | zero => simp [mulX]
          | succ l => exact hn l
        rw [hmul]
        have hrec2 : hermite (j+2) k =
            mulX (hermite (j+1)) k - 2*Int.ofNat (j+1)*hermite j k := rfl
        rw [hrec2]
        grind

/-- The projective pencil relation H_(m+1)=X H_m - 2 H_m'. -/
theorem heat_pencil (m : Nat) (k : Nat) :
    hermite (m+1) k = mulX (hermite m) k - 2*deriv (hermite m) k := by
  cases m with
  | zero =>
    cases k with
    | zero => decide
    | succ k =>
      cases k with
      | zero => decide
      | succ k => simp [hermite, mulX, deriv]
  | succ m =>
    rw [deriv_hermite m k]
    change mulX (hermite (m+1)) k - 2*Int.ofNat (m+1)*hermite m k = _
    grind

#print axioms deriv_mulX
#print axioms deriv_hermite
#print axioms heat_pencil
end HeatCover15
