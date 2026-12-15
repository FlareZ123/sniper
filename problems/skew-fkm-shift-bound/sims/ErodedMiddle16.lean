import Std

namespace Eroded16

theorem betaMargin (c s a b : Nat) (hc : 2 ≤ c) (hs : 2 ≤ s)
    (hrel : s*a = c*b) : a ≤ (c-1)*b := by
  have h : c ≤ s*(c-1) := by
    have h1 : c ≤ 2*(c-1) := by omega
    exact Nat.le_trans h1 (Nat.mul_le_mul_right (c-1) hs)
  have h2 := Nat.mul_le_mul_right b h
  rw [← hrel, Nat.mul_assoc] at h2
  exact Nat.le_of_mul_le_mul_left h2 (by omega)

theorem betaMarginStrict (c s a b delta : Nat) (hc : 2 ≤ c) (hs : 2 ≤ s)
    (hrel : s*a = c*b) (hd : 0 < delta) : a < (c-1)*(b+delta) := by
  have h := betaMargin c s a b hc hs hrel
  have hpos : 0 < (c-1)*delta := Nat.mul_pos (by omega) hd
  rw [Nat.mul_add]
  omega

def eval : List Int → Int → Int
  | [], _ => 0
  | a::as, x => a + x * eval as x

theorem endpointCongruence (a k : Int) (as : List Int) :
    eval (a::as) (-k) % k = a % k := by
  change (a + (-k)*eval as (-k)) % k = a % k
  rw [Int.add_emod, Int.mul_emod]
  simp

theorem digitSplit (a k : Nat) : a % k + k*(a/k) = a := Nat.mod_add_div a k

theorem listProductPositive (xs : List Nat) (h : ∀ x ∈ xs, 1 ≤ x) : 1 ≤ xs.prod := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have has := ih (fun x hx => h x (by simp [hx]))
    simpa using Nat.mul_le_mul ha has

theorem sublistProductBound {xs ys : List Nat} (h : xs.Sublist ys)
    (hp : ∀ x ∈ ys, 1 ≤ x) : xs.prod ≤ ys.prod := by
  induction h with
  | slnil => simp
  | cons a h ih =>
    have ha := hp a (by simp)
    have ht := ih (fun x hx => hp x (by simp [hx]))
    simp only [List.prod_cons]
    exact Nat.le_trans ht (by simpa using Nat.mul_le_mul_right _ ha)
  | cons_cons a h ih =>
    have ht := ih (fun x hx => hp x (by simp [hx]))
    simpa only [List.prod_cons] using Nat.mul_le_mul_left a ht

end Eroded16
#print axioms Eroded16.betaMargin
#print axioms Eroded16.betaMarginStrict
#print axioms Eroded16.endpointCongruence
#print axioms Eroded16.digitSplit
#print axioms Eroded16.listProductPositive
#print axioms Eroded16.sublistProductBound
