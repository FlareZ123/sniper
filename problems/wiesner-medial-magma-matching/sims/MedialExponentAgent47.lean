import Std

namespace MedialExponent47

def Commutative {α : Type} (m : α → α → α) : Prop :=
  ∀ x y, m x y = m y x

def Medial {α : Type} (m : α → α → α) : Prop :=
  ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d)

theorem equalizerPropagation {α : Type} (m : α → α → α)
    (hm : Medial m) (a s x y z : α) (h : m a x = m a y) :
    m (m a s) (m x z) = m (m a s) (m y z) := by
  calc
    _ = m (m a x) (m s z) := hm a s x z
    _ = m (m a y) (m s z) := by rw [h]
    _ = _ := (hm a s y z).symm

theorem heavyUnique (a b R : Nat) (h : min a b ≤ R) :
    ¬ (R < a ∧ R < b) := by omega

theorem cappedProduct (a b R : Nat) (ha : a ≤ R) (hb : b ≤ R) :
    a*b ≤ R*min a b := by
  by_cases h : a ≤ b
  · rw [Nat.min_eq_left h]
    simpa [Nat.mul_comm] using Nat.mul_le_mul_right a hb
  · rw [Nat.min_eq_right (by omega)]
    exact Nat.mul_le_mul_right b ha

theorem selection (n q k total : Nat) (hn : 0 < n)
    (hk : k ≤ q) (hl : n*q ≤ 2*total)
    (hu : 8*total ≤ 8*n*k + 3*n*(q-k)) : q ≤ 5*k := by
  have hq : q = k + (q-k) := by omega
  have h1 : 4*(n*q) ≤ 8*total := by omega
  have h2 : n*q = n*k+n*(q-k) := by
    calc
      n*q = n*(k+(q-k)) := congrArg (n*·) hq
      _ = _ := Nat.mul_add ..
  have h3 : n*q ≤ 5*(n*k) := by
    have he : 8*n*k = 8*(n*k) := by grind
    have hf : 3*n*(q-k) = 3*(n*(q-k)) := by grind
    omega
  exact Nat.le_of_mul_le_mul_left (by simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h3) hn

/-- The arithmetic consequence of the finite packing and collision estimates.
    No hypothesis here asserts the conclusion or assumes image-square collapse. -/
theorem exponentFromEstimates (n R k e : Nat)
    (hR : 0 < R) (hn : R < n) (hk : 0 < k) (he : 0 < e)
    (hselect : n-1 ≤ 5*k)
    (hcollision : k*(n-R) ≤ R*(n-1)*e)
    (hpack : e*(9*n*n) ≤ 64*R*R*n + 64*R*R*R*(e-1)) :
    3*n*n ≤ 128*R*R*R := by
  let A := 9*n*n
  let B := 64*R*R*R
  let C := 64*R*R*(n-R)
  have hnr : 0 < n-R := by omega
  have hsplit : 64*R*R*n = B+C := by
    have h : n = R+(n-R) := by omega
    dsimp [B,C]
    calc
      64*R*R*n = (64*R*R)*(R+(n-R)) := congrArg ((64*R*R)*·) h
      _ = _ := Nat.mul_add ..
  have heq : B*e = B+B*(e-1) := by
    have h : e = 1+(e-1) := by omega
    calc
      B*e = B*(1+(e-1)) := congrArg (B*·) h
      _ = _ := by rw [Nat.mul_add, Nat.mul_one]
  have hp : e*A ≤ e*B+C := by
    change e*A ≤ 64*R*R*n + B*(e-1) at hpack
    rw [hsplit] at hpack
    rw [Nat.mul_comm e B, heq]
    omega
  have hAn : A = 9*(n*n) := by dsimp [A]; grind
  have hBr : B = 64*(R*R*R) := by dsimp [B]; grind
  have hg1 : 3*n*n = 3*(n*n) := by grind
  have hg2 : 128*R*R*R = 128*(R*R*R) := by grind
  rw [hg1,hg2]
  by_cases hab : A ≤ B
  · rw [hAn,hBr] at hab
    omega
  · let D := A-B
    have hd : A = B+D := by dsimp [D]; omega
    have hd0 : 0 < D := by dsimp [D]; omega
    have hde : e*D ≤ C := by
      rw [hd,Nat.mul_add] at hp
      omega
    have hmul1 := Nat.mul_le_mul_right D hcollision
    have hmul2 := Nat.mul_le_mul_left (R*(n-1)) hde
    have hleft : k*(n-R)*D = (n-R)*(k*D) := by grind
    have hmid : R*(n-1)*e*D = R*(n-1)*(e*D) := by grind
    have hright : R*(n-1)*C = (n-R)*(B*(n-1)) := by dsimp [B,C]; grind
    rw [hleft,hmid] at hmul1
    rw [hright] at hmul2
    have hkd : k*D ≤ B*(n-1) := Nat.le_of_mul_le_mul_left (Nat.le_trans hmul1 hmul2) hnr
    have hs := Nat.mul_le_mul_left B hselect
    have h5 : B*(5*k) = k*(5*B) := by grind
    rw [h5] at hs
    have hd5 : D ≤ 5*B := Nat.le_of_mul_le_mul_left (Nat.le_trans hkd hs) hk
    have hAB : A ≤ 6*B := by omega
    rw [hAn,hBr] at hAB
    omega

#print axioms equalizerPropagation
#print axioms heavyUnique
#print axioms cappedProduct
#print axioms selection
#print axioms exponentFromEstimates
end MedialExponent47
