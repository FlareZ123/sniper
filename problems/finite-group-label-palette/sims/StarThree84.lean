import Std

namespace StarThree84

/-- High bit of the count after the unique boundary bit restores low p. -/
def F (p n : Nat) : Nat :=
  ((n + (if n % 2 = p then 0 else 1)) / 2) % 2

theorem high_shift (p n : Nat) : F p (n+2) = 1 - F p n := by
  unfold F
  have h : (n+2)%2 = n%2 := by omega
  rw [h]
  split <;> omega

theorem high_step (p n : Nat) (hp : p < 2) :
    (F p (n+1) + F p n) % 2 = (if n%2=p then 1 else 0) := by
  unfold F
  split <;> split <;> omega

/-- Two independent incident bits have a nonzero mixed second difference. -/
theorem high_mixed_difference (p n : Nat) :
    (F p n + F p (n+1) + F p (n+1) + F p (n+2))%2 = 1 := by
  rw [high_shift]
  have h : F p n < 2 := by unfold F; omega
  omega

def eqParity (a b c p : Bool) : Prop :=
  (a.toNat + b.toNat + c.toNat)%2 = p.toNat

/-- Any two prescribed triple parities admit any pairwise relative high
profile, even if the three row lows are independently prescribed. -/
theorem two_triples (P Q p0 p1 p2 t0 t1 : Bool) :
    ∃ a b c x y z : Bool,
      eqParity a b c P ∧ eqParity x y z Q ∧
      (F p0.toNat (a.toNat+x.toNat) + F p2.toNat (c.toNat+z.toNat))%2 = t0.toNat ∧
      (F p1.toNat (b.toNat+y.toNat) + F p2.toNat (c.toNat+z.toNat))%2 = t1.toNat := by
  unfold eqParity
  revert P Q p0 p1 p2 t0 t1
  decide

end StarThree84

#print axioms StarThree84.high_shift
#print axioms StarThree84.high_step
#print axioms StarThree84.high_mixed_difference
#print axioms StarThree84.two_triples
