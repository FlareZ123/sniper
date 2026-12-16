import Lean

/-! Concrete finite certificates for Agent 26's 34-word UD obstruction.
The Sardinas--Patterson closure criterion and greedy completeness are proved
in the accompanying mathematics note. These declarations check the finite
premises and exact stock recursions using kernel reduction, not native_decide. -/
namespace CompensatedCarry26

def C : List String := ["b", "baaa", "baab", "aaaab", "aabab", "babaa", "babab", "babba", "aabaab", "abaaab", "ababab", "babbba", "babbbb", "aaaabab", "aababab", "ababaab", "babbaab", "aababaab", "abaaabab", "babaaaab", "bababaaa", "babbaaaa", "babbaaab", "babbbaab", "bbaaaaab", "bbaabaaa", "babababab", "babbaabab", "babbbaaaa", "babbbaaab", "babbbbaab", "babbaabaab", "babbbaabab", "babbbbaaab"]
def R : List String := ["ab", "aaa", "aab", "aaab", "abaa", "abab", "abba", "abaab", "abbba", "abbbb", "aaaaab", "aaabab", "aabaaa", "abbaab", "abaaaab", "ababaaa", "abbaaaa", "abbaaab", "abbbaab", "baaaaab", "baabaaa", "abababab", "abbaabab", "abbbaaaa", "abbbaaab", "abbbbaab", "abbaabaab", "abbbaabab", "abbbbaaab"]

def diff (u v : String) : Option String :=
  if u.toList.isPrefixOf v.toList then some (String.ofList (v.toList.drop u.length)) else none

def goodDiff (u v : String) : Bool :=
  match diff u v with
  | none => true
  | some w => R.contains w

def closure : Bool :=
  (C.all fun u => C.all fun v => u == v || goodDiff u v) &&
  (R.all fun r => C.all fun c => goodDiff r c && goodDiff c r)

set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem literal_data : C.length = 34 ∧ C.Nodup ∧
    (C.all fun w => w.length > 0 && w.length ≤ 10 && w.toList.contains 'b') = true := by decide

theorem sp_disjoint : (R.contains "") = false ∧
    (C.all fun c => !(R.contains c)) = true := by decide

theorem sp_closed : closure = true := by decide

def rank (w : String) : Nat := w.toList.count 'b'
def demand (k : Nat) (words : List String := C) : List Nat :=
  (List.range (k+1)).map fun j => (words.filter fun w => w.length == k && rank w == j).length

def D : List (List Nat) := (List.range 10).map fun i => demand (i+1)
def grow (h : List Nat) : List Nat := List.zipWith (· + ·) (h ++ [0]) (0 :: h)

def pay : List Nat → List Nat → Nat → List Nat × Nat
  | a::as, d::ds, incoming =>
    let x := min a (d+incoming)
    let r := 2*(d+incoming-x)
    let (h,t) := pay as ds r
    ((a-x)::h,t)
  | _,_,incoming => ([],incoming)

def run : List (List Nat) → List Nat → Option (List Nat)
  | [], h => some h
  | d::ds, h =>
    let (s,r) := pay (grow h) d 0
    if r = 0 then run ds s else none

def merged : List (List Nat) := D.set 7 [0,0,1,5,1,1,0,0,0]

def mass (d : List Nat) : Nat :=
  (d.zipIdx.map fun (x,j) => x*2^(d.length-1-j)).sum

def profile : List Nat := D.map mass

theorem sourcewise_fails : run D [1] = none := by decide

theorem single_merge_succeeds : run merged [1] = some [1,7,18,20,11,4,2,3,1,0,0] := by decide

theorem merge_mass_and_count : merged.map mass = profile ∧ (merged.map List.sum).sum = 33 := by decide

def X : List (List Nat) := [[0,1], [0,0,0], [0,0,0,0], [0,1,1,0,0], [0,2,1,0,0,0], [0,1,0,1,1,1,0], [0,1,0,0,1,0,0,0], [0,1,1,1,1,1,0,0,0], [0,0,0,1,0,1,1,0,0,0], [0,0,0,0,1,0,0,0,0,0,0]]

def valid : List (List Nat) → List Nat → Bool
  | [], h => h.head? == some 1
  | x::xs,h =>
    let a := grow h
    let s := List.zipWith (· - ·) a x
    x.length == a.length && x.head? == some 0 &&
    (List.zipWith (fun u v : Nat => decide (u ≤ v)) x a).all id && valid xs s

theorem optimal_certificate : valid X [1] = true ∧ X.map mass = profile ∧ (X.map List.sum).sum = 21 := by decide

theorem exact_profile : profile = [1,0,0,12,40,46,72,248,88,64] := by decide

#print axioms literal_data
#print axioms sp_disjoint
#print axioms sp_closed
#print axioms sourcewise_fails
#print axioms single_merge_succeeds
#print axioms merge_mass_and_count
#print axioms optimal_certificate
#print axioms exact_profile

end CompensatedCarry26
