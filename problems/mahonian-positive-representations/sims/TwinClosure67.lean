import Std
namespace TwinClosure67

def p (_m a c t : Int) : Int :=
  if t < a then -t else if a < c then
    if t < c then t-a-1 else t-a
  else t-a+1

def h (m a c t : Int) : Int :=
  (if t < a then 2*t-a+1 else 0) - (if c ≤ t then 2*t-m-c else 0)

theorem asc_lo (m a c t : Int) (ha : a<c) (ht : 0≤t) (hl : t<a) :
    p m a c t + h m a c t = p m a c (a-1-t) ∧
    0≤a-1-t ∧ a-1-t<a := by
  have h1 : t<c := by omega
  have h2 : a-1-t<a := by omega
  have h3 : 0≤a-1-t := by omega
  simp [p,h,hl,h2,show ¬c≤t by omega]
  omega

theorem asc_mid (m a c t : Int) (ha : a≤t) (hc : t<c) : h m a c t=0 := by
  simp [h,show ¬t<a by omega,show ¬c≤t by omega]

theorem asc_hi (m a c t : Int) (ha : a<c) (hc : c≤t) (ht : t≤m) :
    p m a c t + h m a c t = p m a c (m+c-t) ∧
    c≤m+c-t ∧ m+c-t≤m := by
  simp [p,h,ha,show ¬t<a by omega,show ¬t<c by omega,
    hc,show ¬m+c-t<a by omega,show ¬m+c-t<c by omega]
  omega

theorem desc_old_lo (m a c t : Int) (ht : t<a) : p m a c t = -t := by simp [p,ht]
theorem desc_old_hi (m a c t : Int) (ha : c<a) (ht : a≤t) :
    p m a c t=t-a+1 := by simp [p,show ¬t<a by omega,show ¬a<c by omega]
theorem desc_new_lo (m a c t : Int) (ha : c<a) (ht : t<c) :
    p m a c t+h m a c t=t-a+1 := by
  simp [p,h,show t<a by omega,show ¬c≤t by omega]; omega
theorem desc_new_hi (m a c t : Int) (ha : c<a) (ht : c≤t) :
    p m a c t+h m a c t=m+c-a+1-t := by
  by_cases hh : t<a
  · simp [p,h,hh,ht]; omega
  · simp [p,h,hh,ht,show ¬a<c by omega]; omega

theorem desc_new_range (m a c t : Int) (ht : 0≤t) (hh : t≤m) :
  (t<c → -a+1≤t-a+1 ∧ t-a+1≤c-a) ∧
  (c≤t → c-a+1≤m+c-a+1-t ∧ m+c-a+1-t≤m-a+1) := by omega

end TwinClosure67
#print axioms TwinClosure67.asc_lo
#print axioms TwinClosure67.asc_mid
#print axioms TwinClosure67.asc_hi
#print axioms TwinClosure67.desc_old_lo
#print axioms TwinClosure67.desc_old_hi
#print axioms TwinClosure67.desc_new_lo
#print axioms TwinClosure67.desc_new_hi
#print axioms TwinClosure67.desc_new_range
