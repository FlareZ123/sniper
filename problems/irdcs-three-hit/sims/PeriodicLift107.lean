import Std
/- Arithmetic kernel for the affine-phase obstruction. The injection/counting
   argument and the support-specific residue census are in the companion note. -/
namespace PeriodicLift107
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem leftResidue : ∀ d : Fin 420, ∀ j : Fin 9,
    Nat.gcd (((j.val+1)*d.val)%420) 420 = 1 → j.val = 0 := by decide

theorem rightResidue : ∀ d : Fin 420, ∀ j : Fin 9,
    Nat.gcd (((j.val+1)*d.val)%420) 420 ≤ 2 → j.val ≤ 1 := by decide

theorem pointResidue (a d j : Nat) (ha : a%420=d%420) :
    (a+j*d)%420 = ((j+1)*(d%420))%420 := by
  calc
    (a+j*d)%420 = (a%420 + (j*d)%420)%420 := Nat.add_mod ..
    _ = (d%420 + (j*(d%420))%420)%420 := by
      rw [ha, Nat.mul_mod j d 420, Nat.mul_mod j (d%420) 420, Nat.mod_mod]
    _ = (d%420 + j*(d%420))%420 := by
      rw [Nat.add_mod (d%420) (j*(d%420)) 420, Nat.mod_mod]
    _ = ((j+1)*(d%420))%420 := by rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]

theorem leftHit (a d j : Nat) (ha : a ≤ d) (hj : j < 9)
    (haff : a%420=d%420) (hg : Nat.gcd ((a+j*d)%420) 420 = 1) :
    j = 0 ∧ a+j*d ≤ d ∧ (a+j*d)%420=d%420 := by
  let df : Fin 420 := ⟨d%420, Nat.mod_lt _ (by decide)⟩
  let jf : Fin 9 := ⟨j,hj⟩
  have hz : j=0 := leftResidue df jf (by
    change Nat.gcd (((j+1)*(d%420))%420) 420 = 1
    rwa [←pointResidue a d j haff])
  subst j
  simp [ha, haff]

theorem rightHit (n D d b j x : Nat) (hd : d ≤ D) (hn : 3*D < n+1)
    (hb : b ≤ d) (hj : j < 9) (haff : b%420=d%420)
    (hx : x+b+j*d = n+1) (hg : Nat.gcd ((b+j*d)%420) 420 ≤ 2)
    (hpre : x ≤ D) : False := by
  let df : Fin 420 := ⟨d%420, Nat.mod_lt _ (by decide)⟩
  let jf : Fin 9 := ⟨j,hj⟩
  have hz : j≤1 := rightResidue df jf (by
    change Nat.gcd (((j+1)*(d%420))%420) 420 ≤ 2
    rwa [←pointResidue b d j haff])
  have : j=0 ∨ j=1 := by omega
  rcases this with h|h <;> subst j <;> simp at hx <;> omega

theorem specialResidue : Nat.gcd 23 420 = 1 ∧ Nat.gcd 398 420 = 2 := by decide

#print axioms leftResidue
#print axioms rightResidue
#print axioms pointResidue
#print axioms leftHit
#print axioms rightHit
#print axioms specialResidue
end PeriodicLift107
