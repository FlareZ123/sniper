import Std

namespace Agent48

theorem floor_third (c : Nat) (hc : 3 <= c) : c <= 3 * (c / 2) := by omega

theorem floor_third_eq (c : Nat) (hc : 3 <= c) (he : c = 3 * (c / 2)) : c = 3 := by omega

theorem floor_two_fifths (c : Nat) (hc : 4 <= c) : 2*c <= 5*(c/2) := by omega

theorem floor_two_fifths_eq (c : Nat) (hc : 4 <= c) (he : 2*c = 5*(c/2)) : c = 5 := by omega

def totalSize : List Nat -> Nat
  | [] => 0
  | c :: cs => c + totalSize cs

def matchingCost : List Nat -> Nat
  | [] => 0
  | c :: cs => c / 2 + matchingCost cs

theorem list_third (cs : List Nat) (hc : forall c, c ∈ cs -> 3 <= c) : totalSize cs <= 3*matchingCost cs := by
  induction cs with
  | nil => simp [totalSize, matchingCost]
  | cons c cs ih =>
    have h1 := floor_third c (hc c (by simp))
    have h2 := ih (fun d hd => hc d (by simp [hd]))
    simp [totalSize, matchingCost]
    omega

theorem list_two_fifths (cs : List Nat) (hc : forall c, c ∈ cs -> 4 <= c) : 2*totalSize cs <= 5*matchingCost cs := by
  induction cs with
  | nil => simp [totalSize, matchingCost]
  | cons c cs ih =>
    have h1 := floor_two_fifths c (hc c (by simp))
    have h2 := ih (fun d hd => hc d (by simp [hd]))
    simp [totalSize, matchingCost]
    omega

theorem list_two_fifths_eq (cs : List Nat) (hc : forall c, c ∈ cs -> 4 <= c)
    (he : 2*totalSize cs = 5*matchingCost cs) : forall c, c ∈ cs -> c=5 := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have h1 := floor_two_fifths c (hc c (by simp))
    have hct : forall d, d ∈ cs -> 4 <= d := fun d hd => hc d (by simp [hd])
    have h2 := list_two_fifths cs hct
    have he' : 2*c = 5*(c/2) := by simp [totalSize, matchingCost] at he; omega
    have he'' : 2*totalSize cs = 5*matchingCost cs := by simp [totalSize, matchingCost] at he; omega
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with h | h
    · subst d; exact floor_two_fifths_eq c (hc c (by simp)) he'
    · exact ih hct he'' d h

theorem shifted_bound (n k s N t : Nat) (hn : n=N+s) (hk : k=t+s)
  (h : N+3 <= 3*t) : n+2*s+3 <= 3*k := by omega

theorem shifted_second_bound (n k s N t : Nat) (hn : n=N+s) (hk : k=t+s)
  (h : 2*N+5 <= 5*t) : 2*n+3*s+5 <= 5*k := by omega

theorem binary_diagonal (l c a b : Nat) (hl : 2<=l) (hc : 1<=c) (hN : c<2*l)
  (ha : 1<=a) (hb : 1<=b) (ha' : 2*a<=c/2+1) (hb' : 2*b<=c/2+1)
  (h : a+b=c) : c=2 ∧ a=1 ∧ b=1 := by omega

theorem binary_one_above (l c a b : Nat) (hl : 2<=l) (hc : 1<=c) (hN : c<2*l)
  (ha : 1<=a) (hb : 1<=b) (ha' : 2*a<=c/2+1) (hb' : 2*b<=c/2+1)
  (h : a+b+1=c) : c=3 ∧ a=1 ∧ b=1 := by omega

#print axioms floor_third
#print axioms floor_third_eq
#print axioms floor_two_fifths
#print axioms floor_two_fifths_eq
#print axioms list_third
#print axioms list_two_fifths
#print axioms list_two_fifths_eq
#print axioms shifted_bound
#print axioms shifted_second_bound
#print axioms binary_diagonal
#print axioms binary_one_above
end Agent48

namespace Agent48

theorem no_positive_slack (t q c o : Nat) (hq : 0<q) (ht : q+3<t)
    (hc : t<=c+q) (ho : q+2<=o) (hN : o*c<=2*t+q) : False := by
  let h := t-(q+3)
  have he : t=q+3+h := by omega
  have hh : 0<h := by omega
  have hc' : h+3<=c := by omega
  have hm := Nat.mul_le_mul ho hc'
  have hp : 0<q*h := Nat.mul_pos hq hh
  have hex : (q+2)*(h+3) = q*h+3*q+2*h+6 := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm q 3]
    omega
  rw [hex] at hm
  omega

theorem perfect_two_components (t c o : Nat) (ht : 0<t) (hc : t<=c)
    (ho : 2<=o) (hN : o*c<=2*t) : c=t ∧ o=2 := by
  have hm : 2*c <= o*c := Nat.mul_le_mul_right c ho
  have hct : c=t := by omega
  subst c
  constructor
  · rfl
  · by_cases hn : o=2
    · exact hn
    · have ho' : 3<=o := by omega
      have hm' : 3*t<=o*t := Nat.mul_le_mul_right t ho'
      omega

#print axioms no_positive_slack
#print axioms perfect_two_components
end Agent48
