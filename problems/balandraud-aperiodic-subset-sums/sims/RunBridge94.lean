import GroupBridge94

/- The two invariant-run extraction lemmas. They prove actual subset-sum
   membership for every integer in the relevant interval, not numerical bounds
   on the endpoints alone. -/
namespace RunBridge94
open Reserve94 GroupBridge94

def odds : Nat → List Int
  | 0 => []
  | n+1 => (2*(n:Int)+1) :: odds n

def positives : Nat → List Int
  | 0 => []
  | n+1 => ((n:Int)+1) :: positives n

theorem odds_four (x : Int) (h1 : 3≤x) (h2 : x≤13) : x∈subsetSums (odds 4) := by
  have h : x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 ∨ x=8 ∨ x=9 ∨ x=10 ∨ x=11 ∨ x=12 ∨ x=13 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem odd_interval (n : Nat) (hn : 4≤n) (x : Int)
    (hx : 3≤x) (hy : x≤(n:Int)*(n:Int)-3) : x∈subsetSums (odds n) := by
  induction n generalizing x with
  | zero => omega
  | succ n ih =>
    by_cases h : n=3
    · subst n
      exact odds_four x hx (by omega)
    have hn' : 4≤n := by omega
    have hc : (4:Int)≤(n:Int) := by omega
    have hsq := Int.mul_le_mul_of_nonneg_right hc (show 0≤(n:Int) by omega)
    have hsq' : (n:Int)*(n:Int) ≥ 4*(n:Int) := by omega
    rw [odds,mem_support_cons]
    by_cases hsmall : x≤(n:Int)*(n:Int)-3
    · exact Or.inl (ih hn' x hx hsmall)
    · right
      refine ⟨x-(2*(n:Int)+1),ih hn' _ (by omega) ?_,by omega⟩
      have he : ((n:Int)+1)*((n:Int)+1) = (n:Int)*(n:Int)+2*(n:Int)+1 := by grind
      rw [Int.natCast_succ,he] at hy
      omega

theorem positive_interval (n : Nat) (x : Int) (hx : 0≤x)
    (hy : 2*x≤(n:Int)*((n:Int)+1)) : x∈subsetSums (positives n) := by
  induction n generalizing x with
  | zero =>
    have he : x=0 := by omega
    subst x
    decide
  | succ n ih =>
    have he : ((n:Int)+1)*((n:Int)+1+1)=(n:Int)*((n:Int)+1)+2*((n:Int)+1) := by grind
    rw [Int.natCast_succ,he] at hy
    rw [positives,mem_support_cons]
    by_cases hsmall : 2*x≤(n:Int)*((n:Int)+1)
    · exact Or.inl (ih x hx hsmall)
    · right
      have hn : 0≤(n:Int) := by omega
      have hsq := Int.mul_nonneg hn hn
      have hsq' : (n:Int)*((n:Int)+1)=(n:Int)*(n:Int)+(n:Int) := by grind
      refine ⟨x-((n:Int)+1),ih _ ?_ (by omega),by omega⟩
      by_cases h : n=0
      · subst n
        omega
      · have hn1 : 1≤(n:Int) := by omega
        have hs := Int.mul_le_mul_of_nonneg_right hn1 hn
        rw [Int.one_mul] at hs
        omega

#print axioms odds_four
#print axioms odd_interval
#print axioms positive_interval
end RunBridge94
