import Lean
namespace LerayFourBudget63
theorem tetra_surplus (n e t q p chi : Int)
    (he : n-e+t-q+p=chi)
    (hv : 2*e-3*t+4*q-5*p <= n)
    (hl : 3*t-6*q+10*p <= e) :
    q >= 3*p+n-3*chi := by omega

theorem free_tetra_budget (n e t q p chi b : Int)
    (he : n-e+t-q+p=chi)
    (hv : 2*e-3*t+4*q-5*p <= n)
    (hl : 3*t-6*q+10*p <= e)
    (hi : 2*q-b <= 5*p) :
    b >= p+2*n-6*chi := by omega

theorem local_pair_budget (s : Nat) (hs : s <= 5) :
    2*s <= s*(s-1)+2 := by
  have h : s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 ∨ s=5 := by omega
  rcases h with h|h|h|h|h|h <;> subst s <;> decide

theorem sum_pair_budget (l : List Nat) (h : ∀ s ∈ l, s <= 5) :
    2*l.sum <= (l.map (fun s => s*(s-1))).sum+2*l.length := by
  induction l with
  | nil => simp
  | cons s l ih =>
    have hs : s <= 5 := h s (by simp)
    have ht : ∀ u ∈ l, u <= 5 := fun u hu => h u (by simp [hu])
    have h1 := local_pair_budget s hs
    have h2 := ih ht
    simp only [List.sum_cons, List.map_cons, List.length_cons]
    omega

theorem isolated_edge_budget (n e t q p chi b i : Int)
    (he : n-e+t-q+p=chi)
    (hv : 2*e-3*t+4*q-5*p <= n)
    (hl : 3*t-6*q+10*p <= e)
    (hi : 2*q-b <= 5*p)
    (hp : i >= b-p) :
    i >= 2*n-6*chi := by omega

theorem positive_budget (n chi i : Int)
    (hn : n >= 5) (hc : chi <= 1) (hi : i >= 2*n-6*chi) : i >= 4 := by omega

#print axioms tetra_surplus
#print axioms free_tetra_budget
#print axioms local_pair_budget
#print axioms sum_pair_budget
#print axioms isolated_edge_budget
#print axioms positive_budget
end LerayFourBudget63
