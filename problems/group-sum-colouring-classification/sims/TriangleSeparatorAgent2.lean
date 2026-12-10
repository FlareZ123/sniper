import Lean
namespace TriangleSeparatorAgent2
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem universal_T (t k : Int) :
  2*(-(t-1)*(t-k)+t*(t-1+k)) = 2*(2*t-1)*k := by grind

theorem marked_y_same (m : Int) : 2*(m-3)-m=m-6 := by omega
theorem marked_y_mixed (m : Int) : (m-2)*1+(m-1)*0=m-2 := by grind
theorem final_factor (m c : Int) :
  (m-2)*c*(m-6)-m*(m-2)=(m-2)*(c*(m-6)-m) := by grind

theorem palette16 : (8:Int)-6=2 ∧ 4*(8-6: Int)=8 := by decide
theorem palette18 : 3*(9-6: Int)=9 := by decide
theorem palette24 : 2*(12-6: Int)=12 := by decide

def bit (x : Nat) : Nat → Bool
  | 0 => x%2==1
  | i+1 => bit (x/2) i

def countSame (E mask i : Nat) : Nat :=
  (List.range i).foldl (fun c a => if bit E a && bit mask a == bit mask i then c+1 else c) 0

def pureWeight (m mask : Nat) (i : Nat) : List Nat → Int
  | [] => 1
  | E::Es => ((m:Int)-countSame E mask i) * pureWeight m mask (i+1) Es

def pureZ (g : List Nat) (m marks : Nat) : Int :=
  (List.range (2^g.length)).foldl (fun z mask =>
    z + (if ((List.range g.length).foldl (fun c i => if bit mask i && bit marks i then c+1 else c) 0)%2==0 then 1 else -1) * pureWeight m mask 0 g) 0

theorem h12_marked : pureZ [0,1,3,7,14,18,48,3,5] 6 456 = 0 := by native_decide
theorem h12_all : pureZ [0,1,3,7,14,18,48,3,5,4] 6 1023 = 0 := by native_decide
theorem h18_marked : pureZ [0,1,3,7,14,18,48,7,3] 9 461 = 0 := by native_decide
theorem h18_all : pureZ [0,1,3,7,14,18,48,7,3,2] 9 1023 = 0 := by native_decide
theorem h16_all : pureZ [0,1,3,7,14,18,48,7,129,384,7,1025,3072,3] 8 16383 = 0 := by native_decide
theorem h24_all : pureZ [0,1,3,7,14,18,48,7,129,384,3,2] 12 4095 = 0 := by native_decide

#print axioms universal_T
#print axioms marked_y_same
#print axioms marked_y_mixed
#print axioms final_factor
#print axioms palette16
#print axioms palette18
#print axioms palette24
#print axioms h12_marked
#print axioms h12_all
#print axioms h18_marked
#print axioms h18_all
#print axioms h16_all
#print axioms h24_all
end TriangleSeparatorAgent2
