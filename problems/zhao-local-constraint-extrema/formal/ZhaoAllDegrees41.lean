import Std

/-! Arithmetic of the rank-one fragment construction. Graph counts and
local-to-global reduction are proved in the accompanying manuscript. -/
namespace ZhaoAllDegrees41

theorem semigroup35 (n : Nat) (hn : 8 ≤ n) :
    ∃ a b : Nat, n = 3*a+5*b := by
  by_cases h0 : n%3=0
  · exact ⟨n/3,0,by omega⟩
  · by_cases h1 : n%3=1
    · exact ⟨(n-10)/3,2,by omega⟩
    · exact ⟨(n-5)/3,1,by omega⟩

theorem odd_matching_coverage (d : Nat) (hd : 13 ≤ d) :
    ∃ t u : Nat, d+2=3*t+5*u ∧ 2≤t := by
  obtain ⟨a,b,h⟩ := semigroup35 (d-4) (by omega)
  exact ⟨a+2,b,by omega,by omega⟩

theorem even_matching_coverage (d : Nat) (hd : 22 ≤ d) (he : d%2=0) :
    ∃ t u : Nat, d+2=3*t+5*u ∧ t%2=1 ∧ u%2=1 := by
  obtain ⟨a,b,h⟩ := semigroup35 ((d-6)/2) (by omega)
  exact ⟨2*a+1,2*b+1,by omega,by omega,by omega⟩

theorem matching_rank_one (t u : Nat) :
    (4*t+6*u)*(t+3*u)=(2*t+6*u)*(2*t+3*u) := by
  have h1 : 4*t+6*u=2*(2*t+3*u) := by omega
  have h2 : 2*t+6*u=2*(t+3*u) := by omega
  rw [h1,h2]
  ac_rfl

theorem matching_vertex_budget (d t u : Nat) (h : d+2=3*t+5*u) (ht : 1≤t) :
    2*(t+u)≤d+1 := by omega

theorem even_deficits (d t u : Nat) (h : d+2=3*t+5*u) (ht : t%2=1)
    (hu : u%2=1) :
    t+2*u≤d-1 ∧ t≤d-1 ∧ (d-1-(t+2*u))%2=0 ∧ (d-1-t)%2=0 := by omega

theorem odd_deficits (d t u : Nat) (h : d+2=3*t+5*u) (ht : 2≤t) :
    t+2*u≤d-1 ∧ t≤d-1 := by omega

def rankOne (a b c d : Nat) : Prop := a*d=b*c

theorem finite_exceptions :
    rankOne 9 3 3 1 ∧ rankOne 10 4 5 2 ∧
    rankOne 15 5 6 2 ∧ rankOne 16 10 8 5 ∧
    rankOne 18 8 9 4 ∧ rankOne 24 16 3 2 ∧
    rankOne 25 20 20 16 := by simp [rankOne]

theorem padding_preserves (a b c d p q r s : Nat) (h : a*d=b*c) :
    (a*p*r)*(d*q*s)=(b*p*s)*(c*q*r) := by
  calc
    (a*p*r)*(d*q*s) = (a*d)*(p*q*r*s) := by ac_rfl
    _ = (b*c)*(p*q*r*s) := by rw [h]
    _ = (b*p*s)*(c*q*r) := by ac_rfl

theorem port_vertex_count (P h d m : Nat) (hP : P=2*m) (hd : 3≤d) :
    P+2*h*m+4*h*((d-3)*m)=(1+(2*d-5)*h)*P := by
  have hD : 2*d-5=1+2*(d-3) := by omega
  rw [hD,hP]
  simp [Nat.add_mul]
  rw [show (4:Nat)=2*2 by decide]
  ac_rfl

#print axioms semigroup35
#print axioms odd_matching_coverage
#print axioms even_matching_coverage
#print axioms matching_rank_one
#print axioms matching_vertex_budget
#print axioms even_deficits
#print axioms odd_deficits
#print axioms finite_exceptions
#print axioms padding_preserves
#print axioms port_vertex_count
end ZhaoAllDegrees41
