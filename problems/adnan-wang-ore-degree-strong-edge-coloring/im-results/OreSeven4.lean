import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace OreSeven4
def cl (d m : Nat) : Nat := 12 - (d-m)*(7-d)
theorem oneArm (d : Fin 6) (h : 1 <= d.val) : 3 <= cl d.val 1 := by
  have h' : (∀ x : Fin 6, 1 <= x.val → 3 <= cl x.val 1) := by decide
  exact h' d h
theorem fiveEnd : cl 5 1 = 4 := by decide
theorem multiArm (d m : Fin 6) (hm : 2 <= m.val) (hd : m.val <= d.val) :
    2*m.val+2 <= cl d.val m.val := by
  have h : (∀ d m : Fin 6, 2 <= m.val → m.val <= d.val → 2*m.val+2 <= cl d.val m.val) := by decide
  exact h d m hm hd
theorem twoGroups (a b : Nat) (ha : 1 <= a) (hb : 1 <= b) (h : a+b=5) :
    (2*a+1)+(2*b+1)+1 > 12 := by omega
theorem manyGroups (n s : Nat) (h : s=5) (hn : 3 <= n) : 2*s+n > 12 := by omega
theorem starCapacity (a b c d : Nat) (ha : 4 <= a) (hb : 4 <= b)
    (hc : 4 <= c) (hd : 4 <= d) : 12 < a+b+c+d := by omega
theorem triangleCapacity (u a b c d e : Nat) (ha : 4 <= a) (hb : 4 <= b)
    (hc : 4 <= c) (hd : 4 <= d) (he : 4 <= e) (h : a+b+c <= 2*u) :
    12 < u+d+e := by omega
theorem outerFour (d m : Fin 6) (hm : 1 <= m.val) (hd : m.val <= d.val) :
    4 <= 12 - (4+(d.val-m.val)) := by
  have h : (∀ d m : Fin 6, 1 <= m.val → m.val <= d.val → 4 <= 12-(4+(d.val-m.val))) := by decide
  exact h d m hm hd
theorem outerFive (d m : Fin 6) (hm : 1 <= m.val) (hd : m.val <= d.val)
    (h : m.val >= 2 ∨ d.val <= 4) : 5 <= 12-(4+(d.val-m.val)) := by
  have hh : (∀ d m : Fin 6, 1 <= m.val → m.val <= d.val →
      (m.val >= 2 ∨ d.val <= 4) → 5 <= 12-(4+(d.val-m.val))) := by decide
  exact hh d m hm hd h
theorem outerThree (d m : Fin 6) (hm : 1 <= m.val) (hd : m.val <= d.val) :
    5 <= 12-(3+(d.val-m.val)) := by
  have h : (∀ d m : Fin 6, 1 <= m.val → m.val <= d.val → 5 <= 12-(3+(d.val-m.val))) := by decide
  exact h d m hm hd
theorem eightArm (d m : Fin 7) (hm : 1 <= m.val) (hd : m.val <= d.val) :
    16-(d.val-m.val)*(8-d.val) >= 2*m.val+2 := by
  have h : (∀ d m : Fin 7, 1 <= m.val → m.val <= d.val →
      16-(d.val-m.val)*(8-d.val) >= 2*m.val+2) := by decide
  exact h d m hm hd
theorem eightTwo (a b : Fin 7) (ha : 1 <= a.val) (hb : 1 <= b.val)
    (h : a.val+b.val=6) (da db : Fin 7) (hda : a.val <= da.val) (hdb : b.val <= db.val) :
    16 < (16-(da.val-a.val)*(8-da.val)) + (16-(db.val-b.val)*(8-db.val)) := by
  have hh : (∀ a b da db : Fin 7, 1 <= a.val → 1 <= b.val → a.val+b.val=6 →
      a.val <= da.val → b.val <= db.val →
      16 < (16-(da.val-a.val)*(8-da.val))+(16-(db.val-b.val)*(8-db.val))) := by decide
  exact hh a b da db ha hb h hda hdb
theorem eightOuter (d m : Fin 7) (hm : 1 <= m.val) (hd : m.val <= d.val) :
    6 <= 16-(5+(d.val-m.val)) := by
  have h : (∀ d m : Fin 7, 1 <= m.val → m.val <= d.val → 6 <= 16-(5+(d.val-m.val))) := by decide
  exact h d m hm hd
end OreSeven4
#print axioms OreSeven4.oneArm
#print axioms OreSeven4.fiveEnd
#print axioms OreSeven4.multiArm
#print axioms OreSeven4.twoGroups
#print axioms OreSeven4.manyGroups
#print axioms OreSeven4.starCapacity
#print axioms OreSeven4.triangleCapacity
#print axioms OreSeven4.outerFour
#print axioms OreSeven4.outerFive
#print axioms OreSeven4.outerThree
#print axioms OreSeven4.eightArm
#print axioms OreSeven4.eightTwo
#print axioms OreSeven4.eightOuter
