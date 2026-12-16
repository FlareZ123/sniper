import Std

namespace TripleDesign12

/-- A positive multiple of p no larger than 3p is p, 2p, or 3p. -/
theorem three_multiples (p x : Nat) (hp : 0 < p) (hx : 0 < x)
    (hmax : x <= 3*p) (hdiv : p ∣ x) :
    x = p ∨ x = 2*p ∨ x = 3*p := by
  obtain ⟨j,hj⟩ := hdiv
  have jpos : 0 < j := by
    by_cases hz : j = 0
    · simp [hz] at hj
      omega
    · omega
  have jmax : j <= 3 := by
    by_cases hj4 : 3 < j
    · have h := Nat.mul_lt_mul_of_pos_right hj4 hp
      rw [Nat.mul_comm j p, ← hj] at h
      omega
    · omega
  have : j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases this with rfl | rfl | rfl <;> simp [hj, Nat.mul_comm]

/-- Literal coefficient tuples for {0,e,2e}, with representatives 1,...,p.
    The two congruences are exactly total degree divisible by p and weighted
    vector sum zero. No field computations are hidden in the tuple predicate. -/
def Collinear (p a b c : Nat) : Prop :=
  1 <= a ∧ a <= p ∧ 1 <= b ∧ b <= p ∧ 1 <= c ∧ c <= p ∧
  p ∣ a+b+c ∧ p ∣ b+2*c

theorem collinear_exact (p a b c : Nat) (hp : 3 <= p) (hodd : p % 2 = 1) :
    Collinear p a b c ↔
    (a=p ∧ b=p ∧ c=p) ∨
    (a=c ∧ 1<=c ∧ 2*c<p ∧ b=p-2*c) ∨
    (a=c ∧ p<2*c ∧ c<p ∧ b=2*p-2*c) := by
  constructor
  · rintro ⟨ha,ha',hb,hb',hc,hc',h₁,h₂⟩
    have ht := three_multiples p (a+b+c) (by omega) (by omega) (by omega) h₁
    have hw := three_multiples p (b+2*c) (by omega) (by omega) (by omega) h₂
    rcases ht with ht | ht | ht <;> rcases hw with hw | hw | hw <;> omega
  · intro h
    rcases h with h | h | h
    · rcases h with ⟨rfl,rfl,rfl⟩
      refine ⟨by omega,by omega,by omega,by omega,by omega,by omega,?_,?_⟩
      · exact ⟨3,by omega⟩
      · exact ⟨3,by omega⟩
    · rcases h with ⟨rfl,hc,hcp,rfl⟩
      refine ⟨hc,by omega,by omega,by omega,hc,by omega,?_,?_⟩
      · exact ⟨1,by omega⟩
      · exact ⟨1,by omega⟩
    · rcases h with ⟨rfl,hcp,hc,rfl⟩
      refine ⟨by omega,by omega,by omega,by omega,by omega,by omega,?_,?_⟩
      · exact ⟨2,by omega⟩
      · exact ⟨2,by omega⟩

/-- Literal independent triple {0,e,f}: e,f independent makes the last two
    residues vanish; total degree divisible by p forces the first to vanish. -/
theorem independent_exact (p a b c : Nat) (hp : 0<p)
    (ha : 1<=a) (ha' : a<=p) (hb : 1<=b) (hb' : b<=p)
    (hc : 1<=c) (hc' : c<=p) (hd : p ∣ a+b+c)
    (hdb : p ∣ b) (hdc : p ∣ c) : a=p ∧ b=p ∧ c=p := by
  have eb : b=p := by have := Nat.le_of_dvd (by omega : 0<b) hdb; omega
  have ec : c=p := by have := Nat.le_of_dvd (by omega : 0<c) hdc; omega
  have ht := three_multiples p (a+b+c) hp (by omega) (by omega) hd
  omega

/-- The nonzero collinear solutions form two exact half-intervals in c.
    For degree p they are c=1,...,floor(p/2); for degree 2p they are
    c=floor(p/2)+1,...,p-1. Thus each interval has (p-1)/2 entries. -/
theorem collinear_half_intervals (p a b c : Nat) (hp : 3<=p) (hodd : p%2=1) :
    (Collinear p a b c ∧ a+b+c=p ↔
      a=c ∧ 1<=c ∧ c<=p/2 ∧ b=p-2*c) ∧
    (Collinear p a b c ∧ a+b+c=2*p ↔
      a=c ∧ p/2<c ∧ c<p ∧ b=2*p-2*c) := by
  rw [collinear_exact p a b c hp hodd]
  omega

theorem half_interval_cardinality (p : Nat) (hodd : p%2=1) :
    (List.range (p/2)).length=(p-1)/2 ∧
    (List.range (p-1-p/2)).length=(p-1)/2 := by
  simp only [List.length_range]
  omega

#print axioms three_multiples
#print axioms collinear_exact
#print axioms independent_exact
#print axioms collinear_half_intervals
#print axioms half_interval_cardinality
end TripleDesign12
