
import Std
namespace Multiplicity103

def total (L : List α) (f : α → Nat) : Nat := (L.map f).sum

theorem pointwise_surplus (c m : Nat) (h : c ≤ m) :
    c ≤ 3 + (m-3) := by omega

theorem surplus_count (L : List α) (c m : α → Nat)
    (h : ∀ a ∈ L, c a ≤ m a) :
    total L c ≤ 3*L.length + total L (fun a => m a - 3) := by
  induction L with
  | nil => simp [total]
  | cons a L ih =>
    have ha := pointwise_surplus (c a) (m a) (h a (by simp))
    have hb := ih (by intro b hb; exact h b (by simp [hb]))
    simp only [total, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem leaf_charge (L : List α) (c m : α → Nat) (s q : Nat)
    (hs : L.length = s) (h : ∀ a ∈ L, c a ≤ m a)
    (hc : total L c = q*s) (hq : 4 ≤ q) :
    s ≤ total L (fun a => m a - 3) := by
  have H := surplus_count L c m h
  rw [hc, hs] at H
  have H2 : 4*s ≤ q*s := Nat.mul_le_mul_right s hq
  omega

theorem interior_charge (L : List α) (c m : α → Nat) (s q : Nat)
    (hs : L.length = s) (h : ∀ a ∈ L, c a ≤ m a)
    (hc : total L c = q*s) (hq : 5 ≤ q) :
    2*s ≤ total L (fun a => m a - 3) := by
  have H := surplus_count L c m h
  rw [hc, hs] at H
  have H2 : 5*s ≤ q*s := Nat.mul_le_mul_right s hq
  omega

theorem charged_extreme (s q : Nat)
    (hs : 10 ≤ s) (h : 4 ≤ q) (h' : q+4 ≤ s) :
    10 ≤ s ∧ (q=4 ∨ q+4=s ∨ (5≤q ∧ q+5≤s)) := by omega

theorem charge_budget (W a b v p n rplus rminus d : Nat)
    (h1 : 10*(a+b) ≤ rplus) (h2 : 10*(a+b) ≤ rminus)
    (h3 : 10*a+20*b ≤ p) (h4 : 10*a+20*b ≤ n)
    (h5 : 10*a ≤ v) (hd : d ≤ W+a+b) :
    d ≤ W+rplus/10 ∧ d ≤ W+rminus/10 ∧
    d ≤ W+p/10 ∧ d ≤ W+n/10 ∧
    d ≤ W+(p+v)/20 ∧ d ≤ W+(n+v)/20 := by omega

theorem rank_four_budget (W a b v p n d : Nat)
    (h : b=0) (hp : 10*a+20*b≤p) (hn : 10*a+20*b≤n)
    (hv : 10*a≤v) (hd : d≤W+a+b) :
    d≤W+p/10 ∧ d≤W+n/10 ∧ d≤W+v/10 := by omega

-- In a thin label with two mandatory retained and two mandatory omitted
-- appearances, the mandatory outgoing/incoming add one on each side.
theorem thin_low (c : Nat) (h : 3≤c) (ht : c≤3) :
    c=3 := by omega

theorem thin_high (s c : Nat) (h : c+3≤s) (ht : s≤c+3) :
    c+3=s := by omega

#print axioms surplus_count
#print axioms leaf_charge
#print axioms interior_charge
#print axioms charged_extreme
#print axioms charge_budget
#print axioms rank_four_budget
#print axioms thin_low
#print axioms thin_high
end Multiplicity103
