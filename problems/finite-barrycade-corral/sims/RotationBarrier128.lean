import Std

namespace RotationBarrier128

/-- One step tile with a low/high width pair. The two extreme ordinary
    displacements force slots 1 or h-1 and endpoints 0 or h. -/
theorem extreme (h p q : Nat) (hh : 3 ≤ h)
    (hp : 1 ≤ p ∧ p < h) (hq : q ≤ h)
    (hd : max p q - min p q = h-1) :
    (p=1 ∧ q=h) ∨ (p=h-1 ∧ q=0) := by
  rcases Nat.le_total p q with he | he <;>
    simp only [Nat.max_eq_right he, Nat.min_eq_left he, Nat.max_eq_left he, Nat.min_eq_right he] at hd <;> omega

/-- Next extreme displacement: after the forced endpoint and slot for
    distance h-1, only the opposite extreme slot remains. -/
theorem next_high (h p q : Nat) (hh : 4 ≤ h)
    (hp : 1 ≤ p ∧ p < h) (hq : q < h) (hp' : p ≠ h-1) (hq' : q ≠ 0)
    (hd : max p q - min p q = h-2) : p=1 ∧ q=h-1 := by
  rcases Nat.le_total p q with he | he <;>
    simp only [Nat.max_eq_right he, Nat.min_eq_left he, Nat.max_eq_left he, Nat.min_eq_right he] at hd <;> omega

theorem next_low (h p q : Nat) (hh : 4 ≤ h)
    (hp : 1 ≤ p ∧ p < h) (hq : 0 < q ∧ q ≤ h) (hp' : p ≠ 1) (hq' : q ≠ h)
    (hd : max p q - min p q = h-2) : p=h-1 ∧ q=1 := by
  rcases Nat.le_total p q with he | he <;>
    simp only [Nat.max_eq_right he, Nat.min_eq_left he, Nat.max_eq_left he, Nat.min_eq_right he] at hd <;> omega

/-- Exact rowwise count of type 2 forces period two of the special orientations. -/
theorem period_two (a b : Bool)
    (h : (if a then 0 else 1 : Nat)+(if b then 1 else 0 : Nat)=1) : a=b := by
  cases a <;> cases b <;> simp_all

/-- If the orientation is constant, neither ordered cross-complement
    of the special pair and type 2 can occur. -/
theorem no_first_pair_constant (e : Bool) :
    ¬ ((e=true ∧ e=false) ∨ (e=false ∧ e=true)) := by simp

/-- Under alternating orientations, types 2 and 3 lie immediately on
    opposite sides of the special tile, at distinct nonadjacent times. -/
theorem no_second_pair (h t : Nat) (hh : 4 ≤ h) (ht : t < h) :
    let a := (t+h-1)%h
    let b := (t+1)%h
    (a+1)%h ≠ b ∧ (b+1)%h ≠ a := by
  dsimp
  by_cases ht0 : t=0
  · subst t
    have a : (h-1)%h=h-1 := Nat.mod_eq_of_lt (by omega)
    rw [Nat.zero_add,a]
    have b : 1%h=1 := Nat.mod_eq_of_lt (by omega)
    rw [b]
    have c : h-1+1=h := by omega
    rw [c,Nat.mod_self,Nat.mod_eq_of_lt (show 2<h by omega)]
    omega
  · have a : (t+h-1)%h=t-1 := by
      have he : t+h-1=(t-1)+h := by omega
      rw [he,Nat.add_mod_right,Nat.mod_eq_of_lt (by omega)]
    rw [a]
    by_cases htlast : t+1=h
    · rw [htlast,Nat.mod_self]
      have c : t-1+1=t := by omega
      rw [c,Nat.mod_eq_of_lt ht,Nat.mod_eq_of_lt (show 0+1<h by omega)]
      omega
    · have hlt : t+1<h := by omega
      rw [Nat.mod_eq_of_lt hlt]
      have c : t-1+1=t := by omega
      rw [c,Nat.mod_eq_of_lt ht]
      constructor
      · omega
      · by_cases ht2 : t+1+1=h
        · rw [ht2,Nat.mod_self]; omega
        · rw [Nat.mod_eq_of_lt (show t+1+1<h by omega)]; omega

/-- At each ordinary slot u within a group of size k, the chosen-side
    offset is no larger than r-1 minus the nearer slot-end distance. -/
theorem offset_bound (k u r : Nat) (hu : u < k) (hr : 1 ≤ r ∧ r ≤ k)
    (small : Bool) (hc : if small then k ≤ u+r else u+1 ≤ r) :
    (if small then u+r-k else r-u-1)+min u (k-1-u) ≤ r-1 := by
  cases small <;> simp at hc ⊢ <;>
    have h1 := Nat.min_le_left u (k-1-u) <;>
    have h2 := Nat.min_le_right u (k-1-u) <;> omega

/-- Sum of the maximal group budgets is too small for the h distinct
    middle positions whenever both cyclic-shift groups have size >=2.
    We state the scaled integral inequality, avoiding divisions/floors. -/
theorem interior_rotation_budget (a b : Int) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hh : 5 ≤ a+b) : a*a+b*b < (a+b)*(a+b)-2*(a+b) := by
  have h : 0 < (a-1)*(b-1)-1 := by
    by_cases h' : 3 ≤ a
    · have h1 : 0 ≤ (a-3)*(b-1) := Int.mul_nonneg (by omega) (by omega)
      grind
    · have h1 : 0 ≤ (b-3)*(a-1) := Int.mul_nonneg (by omega) (by omega)
      grind
  grind

/-- In a mixed plus/minus one scheme, a consecutive run of m plus moves
    assigns odd pairs to both possible type-2 slots at its second move.
    Here the odd rows are exactly those with original index >=m. -/
theorem mixed_type_two_block (m : Nat) (hm : 3 ≤ m) :
    m ≤ (0+2*m-1)%(2*m) ∧ m ≤ ((2*m-2)+2*m-1)%(2*m) := by
  have e1 : 0+2*m-1<2*m := by omega
  rw [Nat.mod_eq_of_lt e1]
  have e2 : (2*m-2)+2*m-1=(2*m-3)+2*m := by omega
  rw [e2,Nat.add_mod_right,Nat.mod_eq_of_lt (by omega)]
  omega

#print axioms extreme
#print axioms next_high
#print axioms next_low
#print axioms period_two
#print axioms no_second_pair
#print axioms offset_bound
#print axioms interior_rotation_budget
#print axioms mixed_type_two_block
end RotationBarrier128

namespace PairedFence128

def check (h : Nat) (ts : List Nat) (ds : List (List Int)) : Bool :=
  let W := h*(2*h-1)
  let rows := (List.range h).map fun i =>
    let t := ts[i]?.getD 0
    let row := ds[i]?.getD []
    let widths := row.flatMap fun d => [((h : Int)+d).toNat,((h : Int)-d).toNat]
    let widths := widths.take (2*t) ++ [h] ++ widths.drop (2*t)
    let joints := (widths.foldl (fun (x,xs) w => (x+w,xs++[x%W])) (i,[])).2
    (widths,joints)
  ts.length == h && ds.length == h &&
  rows.all (fun r => r.1.isPerm ((List.range (2*h-1)).map (·+1))) &&
  (rows.flatMap Prod.snd).isPerm (List.range W)

def t5 := [2,1,2,3,4]
def d5 : List (List Int) := [[2,4,1,3],[2,-4,-3,1],[-1,4,-3,-2],[1,-3,2,-4],[-4,-1,3,2]]
def t9 := [2,1,2,3,4,5,6,7,8]
def d9 : List (List Int) := [[8,7,-4,-2,-1,3,5,6],[6,-8,-7,-5,-1,-3,2,4],[4,8,-7,-5,-6,-3,-1,2],[2,5,7,-8,-6,-3,-1,4],[-1,2,7,8,-6,-3,-4,-5],[-1,-2,3,5,7,-8,-6,-4],[-4,-1,3,2,5,7,-8,-6],[-7,-3,-1,2,6,4,8,-5],[-7,-8,-1,3,2,6,5,4]]

theorem paired5 : check 5 t5 d5 = true := by decide
theorem paired9 : check 9 t9 d9 = true := by decide
#print axioms paired5
#print axioms paired9
end PairedFence128
