import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
namespace RibbonConvex54

theorem powMono (a b r : Nat) (h : a≤b) : a^r≤b^r := by
  induction r with
  | zero => simp
  | succ r ih => simpa [Nat.pow_succ] using Nat.mul_le_mul ih h

-- Increasing differences: discrete convexity of every natural power.
theorem gapMono (a b c r : Nat) (hab : a≤b) : (a+c)^r+b^r ≤ (b+c)^r+a^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    have ha := powMono a (a+c) r (by omega)
    have hb := powMono b (b+c) r (by omega)
    have hac := powMono (a+c) (b+c) r (by omega)
    let da := (a+c)^r-a^r
    let db := (b+c)^r-b^r
    have ea : (a+c)^r=a^r+da := by dsimp [da]; omega
    have eb : (b+c)^r=b^r+db := by dsimp [db]; omega
    have hd : da≤db := by omega
    have h1 := Nat.mul_le_mul hd hab
    have h2 := Nat.mul_le_mul_right c hac
    rw [Nat.pow_succ,Nat.pow_succ,Nat.pow_succ,Nat.pow_succ]
    rw [Nat.mul_add,Nat.mul_add]
    have h3 : (a+c)^r*a=a^r*a+da*a := by rw [ea,Nat.add_mul]
    have h4 : (b+c)^r*b=b^r*b+db*b := by rw [eb,Nat.add_mul]
    omega

theorem superadd (a b r : Nat) (hr : 1≤r) : a^r+b^r≤(a+b)^r := by
  have h := gapMono 0 a b r (by omega)
  have hz : (0:Nat)^r=0 := by cases r <;> simp_all
  simp [hz,Nat.add_comm] at h
  exact h

-- Moving mass from a smaller slot into a larger slot cannot decrease powers.
theorem cappedPair (a b C r : Nat) (ha : a≤C) (hb : b≤C) (hs : C≤a+b) :
    a^r+b^r≤C^r+(a+b-C)^r := by
  let d := C-b
  have hd : d≤a := by dsimp [d]; omega
  have hh : a-d≤b := by dsimp [d]; omega
  have h := gapMono (a-d) b d r hh
  have h1 : a-d+d=a := by omega
  have h2 : b+d=C := by dsimp [d]; omega
  have h3 : a-d=a+b-C := by dsimp [d]; omega
  rw [h1,h2,h3] at h
  exact h

def psum (r : Nat) (xs : List Nat) : Nat := (xs.map (fun x=>x^r)).sum

def major (C r S : Nat) : Nat := if S≤C then S^r else C^r+(S-C)^r

theorem listMajor (xs : List Nat) (C r : Nat) (hr : 1≤r)
    (hc : ∀ x∈xs,x≤C) (hs : xs.sum≤2*C) : psum r xs ≤ major C r xs.sum := by
  induction xs with
  | nil => simp [psum,major]
  | cons a xs ih =>
    have ha := hc a (by simp)
    have ht : xs.sum≤2*C := by simp at hs; omega
    have h := ih (fun x hx=>hc x (by simp [hx])) ht
    simp only [psum,List.map_cons,List.sum_cons] at *
    by_cases hsmall : xs.sum≤C
    · simp [major,hsmall] at h
      by_cases hall : a+xs.sum≤C
      · simp [major,hall]
        have hp := superadd a xs.sum r hr
        omega
      · simp [major,hall]
        have hp := cappedPair a xs.sum C r ha hsmall (by omega)
        omega
    · have hnot : ¬ a+xs.sum≤C := by omega
      simp [major,hsmall] at h
      simp [major,hnot]
      have hp := superadd a (xs.sum-C) r hr
      have he : a+(xs.sum-C)=a+xs.sum-C := by omega
      rw [he] at hp
      omega

theorem nonlinearBound (xs : List Nat) (M L r : Nat) (hr : 1≤r) (hM : L+2≤M)
    (hc : ∀ x∈xs,x<M) (hs : xs.sum≤M+L) :
    psum r xs ≤ (M-1)^r+(L+1)^r := by
  have h := listMajor xs (M-1) r hr (fun x hx=>by have h:=hc x hx; omega) (by omega)
  unfold major at h
  split at h
  · rename_i hsmall
    have hp := powMono xs.sum (M-1) r hsmall
    omega
  · have hp := powMono (xs.sum-(M-1)) (L+1) r (by omega)
    omega

#print axioms gapMono
#print axioms cappedPair
#print axioms listMajor
#print axioms nonlinearBound
end RibbonConvex54
