import Std
namespace ConePole2_57

-- The actual graph argument uses the two local patterns in each active component.
theorem full_pattern (x y z : Int) (s : Bool)
    (hr : (x+y+z)%23=0)
    (h : (x+y+(if s then z else 0))%23=9) :
    s=false ∧ z%23=14 := by
  cases s <;> simp_all <;> omega

theorem independent_pattern (z : Int) (s : Bool)
    (h : (if s then z else 0)%23=9) : s=true ∧ z%23=9 := by
  cases s <;> simp_all

theorem no_mixed_patterns (x y z : Int) (s t : Bool)
    (hr : (x+y+z)%23=0)
    (hf : (x+y+(if s then z else 0))%23=9)
    (hi : (if t then z else 0)%23=9) : False := by
  have h1 := (full_pattern x y z s hr hf).2
  have h2 := (independent_pattern z t hi).2
  omega

theorem three_active_impossible (x y z : Int) (s : Bool)
    (hr : (x+y+z)%23=0)
    (h : (if s then x+y+z else 0)%23=9) : False := by
  cases s <;> simp_all

theorem active_subset (x y z : Int)
    (hx : x%23≠0) (hy : y%23≠0) (hz : z%23≠0)
    (hr : (x+y+z)%23=0) (sx sy sz : Bool)
    (hs : ((if sx then x else 0)+(if sy then y else 0)+(if sz then z else 0))%23=0) :
    sx=sy ∧ sy=sz := by
  cases sx <;> cases sy <;> cases sz <;> simp_all <;> omega

theorem constants :
    (395646862495121665402391563245628120974715 : Nat) < 105095122541158311366507094191381558653918976 ∧
    88*(704689945267010316339180912124222551925090413 : Nat) < 100*626690924351662016631598074208616624886171461 ∧
    100*(40801722583369921170078631826515342564867 : Nat) < 41*100620932228579051954433145793901666229155 ∧
    (9*9 : Nat)%23=13*8%23 ∧ 9≠14 := by decide

#print axioms full_pattern
#print axioms independent_pattern
#print axioms no_mixed_patterns
#print axioms three_active_impossible
#print axioms active_subset
#print axioms constants
end ConePole2_57
