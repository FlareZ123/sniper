import Std

namespace ForestThinStar

-- A proper normalized mass cannot have two coprime scale denominators.
theorem no_coprime_overlap (L R a b : Nat) (hc : L.Coprime R)
    (ha : 0 < a) (haL : a < L) (heq : a*R = b*L) : False := by
  have hd : L ∣ a*R := by
    rw [heq]
    exact Nat.dvd_mul_left L b
  have haD := hc.dvd_of_dvd_mul_right hd
  have := Nat.le_of_dvd ha haD
  omega

-- Coprime prime-power scales remain coprime.
theorem no_prime_power_overlap (l p a b j k : Nat) (hc : l.Coprime p)
    (ha : 0 < a) (haL : a < l^j) (heq : a*p^k = b*l^j) : False := by
  apply no_coprime_overlap (l^j) (p^k) a b _ ha haL heq
  exact Nat.Coprime.pow _ _ hc

-- One branch's exact activation tail (finite valuation weights, cleared).
def geo (l : Int) : Nat → Int
  | 0 => 0
  | m+1 => geo l m + l^m

theorem tail_identity (l : Int) (m : Nat) : (l-1)*geo l m + 1 = l^m := by
  induction m with
  | zero => simp [geo]
  | succ m ih =>
    rw [geo, Int.mul_add, Int.pow_succ]
    grind

-- Scaling removes rational denominators; one mass can fund only its tagged witness.
def tagged (i : Nat) : List (Nat × Int) → Int
  | [] => 0
  | (j,w)::xs => (if i = j then w else 0) + tagged i xs

def total : List (Nat × Int) → Int
  | [] => 0
  | (_,w)::xs => w + total xs

def budget (is : List Nat) (xs : List (Nat × Int)) : Int :=
  (is.map fun i => tagged i xs).sum

theorem one_tag (is : List Nat) (hn : is.Nodup) (j : Nat) (w : Int) (hw : 0 ≤ w) :
    (is.map (fun i => if i = j then w else 0)).sum ≤ w := by
  induction is with
  | nil => simpa using hw
  | cons i is ih =>
    have hd := List.nodup_cons.mp hn
    simp only [List.map_cons, List.sum_cons]
    by_cases h : i = j
    · subst j
      have hz : (is.map (fun x => if x = i then w else 0)).sum = 0 := by
        have ha : ∀ x ∈ is, (if x = i then w else 0) = 0 := by
          intro x hx
          have hxi : x ≠ i := fun e => hd.1 (e ▸ hx)
          simp [hxi]
        have aux : ∀ (ys : List Nat), (∀ x ∈ ys, (if x = i then w else 0) = 0) → (ys.map (fun x => if x = i then w else 0)).sum = 0 := by
          intro ys
          induction ys with
          | nil => simp
          | cons a as ih =>
            intro hh
            rw [List.map_cons, List.sum_cons, hh a (by simp), ih (by intro x hx; exact hh x (by simp [hx]))]
            simp
        exact aux is ha
      simp [hz]
    · simp [h, ih hd.2]

theorem split_budget (is : List Nat) (j : Nat) (w : Int) (xs : List (Nat × Int)) :
    budget is ((j,w)::xs) = (is.map (fun i => if i = j then w else 0)).sum + budget is xs := by
  induction is with
  | nil => simp [budget]
  | cons i is ih => simp only [budget, List.map_cons, List.sum_cons, tagged] at *; grind

theorem disjoint_budget (is : List Nat) (hn : is.Nodup) (xs : List (Nat × Int))
    (hp : ∀ x ∈ xs, 0 ≤ x.2) : budget is xs ≤ total xs := by
  induction xs with
  | nil =>
    have hz : budget is [] = 0 := by
      induction is with
      | nil => simp [budget]
      | cons i is ih => simp [budget, tagged] at *; exact ih hn.2
    simp [hz, total]
  | cons x xs ih =>
    obtain ⟨j,w⟩ := x
    rw [split_budget, total]
    have h1 := one_tag is hn j w (hp (j,w) (by simp))
    have h2 := ih (by intro x hx; exact hp x (by simp [hx]))
    omega

-- Integer-valued demands at any two distinct odd primes each cost at least 2/3.
theorem two_odd_demands (l p : Int) (hl : 3 ≤ l) (hp : 3 ≤ p) :
    3*((l-1)*p+(p-1)*l) > 3*l*p := by
  have h1 : 0 ≤ (l-3)*(p-3) := Int.mul_nonneg (by omega) (by omega)
  grind

-- A single primitive witness at rank >= 3 has gamma >= 2.
theorem one_large_rank (l gamma : Int) (hl : 3 ≤ l) (hg : 2 ≤ gamma) :
    l < (l-1)*gamma := by
  have h1 : 0 ≤ (l-1)*(gamma-2) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Exceptional witnesses (the inequalities are after clearing denominators).
theorem q2_g3_exception : (6 : Int)*3 + 7 > 7*3 := by decide
theorem q2_g6_exception : (12 : Int)*3 + 13 > 13*3 := by decide
theorem odd_g2_pair (l : Int) (hl : 5 ≤ l) : l*2 < l+2*(l-1) := by omega
theorem odd_rank_two (B : Int) (hB : 1 ≤ B) : 2 ≤ 2*B := by omega
theorem q2_graded : (2 : Int)*2 > 3 := by decide
theorem q2_rank3_g2 : (2 : Int)*3 = 3*2 := by decide

end ForestThinStar

#print axioms ForestThinStar.no_coprime_overlap
#print axioms ForestThinStar.no_prime_power_overlap
#print axioms ForestThinStar.tail_identity
#print axioms ForestThinStar.one_tag
#print axioms ForestThinStar.split_budget
#print axioms ForestThinStar.disjoint_budget
#print axioms ForestThinStar.two_odd_demands
#print axioms ForestThinStar.one_large_rank
#print axioms ForestThinStar.q2_g3_exception
#print axioms ForestThinStar.q2_g6_exception
#print axioms ForestThinStar.odd_g2_pair
#print axioms ForestThinStar.odd_rank_two
#print axioms ForestThinStar.q2_graded
#print axioms ForestThinStar.q2_rank3_g2
