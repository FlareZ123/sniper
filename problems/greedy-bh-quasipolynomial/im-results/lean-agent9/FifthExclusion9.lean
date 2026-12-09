import Std
import Lean

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

def H (n : Int) (r : Nat) : Int := 6*n + r
def A (n : Int) (r : Nat) : Int := 3*n + ((r+3)/2 : Nat)
def B (n : Int) (r : Nat) : Int := 3*n + ((r+1)/2 : Nat)
def C (n : Int) (r : Nat) : Int := 3*n + (r/2 : Nat)
def qoff : Nat → Int
  | 0 => 0 | 1 => 0 | 2 => 1 | 3 => 2 | 4 => 3 | _ => 3
def ioff : Nat → Int
  | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 0 | 4 => 0 | _ => 1
def joff : Nat → Int
  | 0 => 0 | 1 => 0 | 2 => 0 | _ => 1
def kslope : Nat → Int
  | 0 => 1 | 1 => 5 | 2 => 1 | 3 => 5 | 4 => 1 | _ => 5
def koff : Nat → Int
  | 0 => 1 | 1 => 2 | 2 => 1 | 3 => 3 | 4 => 2 | _ => 5
def Q (n : Int) (r : Nat) : Int := 4*n + qoff r
def I (n : Int) (r : Nat) : Int := n + ioff r
def J (n : Int) (r : Nat) : Int := n + joff r
def K (n : Int) (r : Nat) : Int := kslope r*n + koff r

-- All affine forms use (slope, constant). The relaxed budget inequalities
-- do not assume the sign of the leading signed coefficient Q+s.
abbrev Aff := Int × Int
def av (l : Aff) (n : Int) : Int := l.1*n+l.2
def plus (l m : Aff) : Aff := (l.1+m.1,l.2+m.2)
def minus (l m : Aff) : Aff := (l.1-m.1,l.2-m.2)
def opp (l : Aff) : Aff := (-l.1,-l.2)
def subsets3 (e f g : Aff) : List Aff := [e,f,g,plus e f,plus e g,plus f g,plus (plus e f) g]
def forms (r : Nat) (s u v : Int) : List Aff :=
  let e : Aff := (1-3*s, ioff r-((r+3)/2 : Nat)*s+u)
  let f : Aff := (1+3*s-6*u, joff r+((r+1)/2 : Nat)*s-(r:Int)*u+v)
  let g : Aff := (kslope r-3*s-6*v, koff r-(r/2 : Nat)*s-u-((r:Int)+1)*v)
  let p : Aff := (2, (r:Int)-qoff r-s)
  let m : Aff := (6, (r:Int)-1)
  let ss := subsets3 e f g
  ss.map (fun x => minus x p) ++ ss.map (fun x => minus (opp x) m)

def risingViolation (l : Aff) : Bool := decide (0 ≤ l.1 ∧ 0 < l.1+l.2)
def checkCarry (r : Nat) (s u v : Int) : Bool := (forms r s u v).any risingViolation

def smallCarries (k : Nat) : List Int := (List.range (2*k+1)).map (fun (i : Nat) => (i:Int)-(k:Int))
def checkSlice (r : Nat) (s : Int) : Bool :=
  (smallCarries 5).all fun u => (smallCarries 4).all fun v => checkCarry r s u v
def checkResidue (r : Nat) : Bool := (smallCarries 5).all (checkSlice r)

-- Each of the 6 * 11 * 11 * 9 triples is tested exactly, with no numerical solver.
theorem residue0 : checkResidue 0 = true := by decide
theorem residue1 : checkResidue 1 = true := by decide
theorem residue2 : checkResidue 2 = true := by decide
theorem residue3 : checkResidue 3 = true := by decide
theorem residue4 : checkResidue 4 = true := by decide
theorem residue5 : checkResidue 5 = true := by decide

theorem mem_smallCarries (k : Nat) (s : Int) (hs : -(k:Int) ≤ s ∧ s ≤ k) : s ∈ smallCarries k := by
  have hn : 0 ≤ s+(k:Int) := by omega
  have hcast := Int.toNat_of_nonneg hn
  unfold smallCarries
  apply List.mem_map.mpr
  have hlt : (s+(k:Int)).toNat < 2*k+1 := by omega
  refine ⟨(s+(k:Int)).toNat, List.mem_range.mpr hlt, ?_⟩
  omega

theorem check_all_carries (r : Nat) (hr : r < 6) (s u v : Int)
    (hs : -5 ≤ s ∧ s ≤ 5) (hu : -5 ≤ u ∧ u ≤ 5) (hv : -4 ≤ v ∧ v ≤ 4) :
    checkCarry r s u v = true := by
  have hres : checkResidue r = true := by
    rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
    · exact residue0
    · exact residue1
    · exact residue2
    · exact residue3
    · exact residue4
    · exact residue5
  have hs' : s ∈ smallCarries 5 := mem_smallCarries 5 s hs
  have hu' : u ∈ smallCarries 5 := mem_smallCarries 5 u hu
  have hv' : v ∈ smallCarries 4 := mem_smallCarries 4 v hv
  unfold checkResidue at hres
  have h1 := List.all_eq_true.mp hres s hs'
  unfold checkSlice at h1
  exact List.all_eq_true.mp (List.all_eq_true.mp h1 u hu') v hv'

theorem av_plus (l m : Aff) (n : Int) : av (plus l m) n = av l n + av m n := by
  unfold av plus; grind

theorem av_minus (l m : Aff) (n : Int) : av (minus l m) n = av l n - av m n := by
  unfold av minus; grind

theorem av_opp (l : Aff) (n : Int) : av (opp l) n = -av l n := by
  unfold av opp; grind

def Relaxed (h d e f g : Int) : Prop :=
  let p := h-d
  let m := h-1
  e ≤ p ∧ f ≤ p ∧ g ≤ p ∧ e+f ≤ p ∧ e+g ≤ p ∧ f+g ≤ p ∧ e+f+g ≤ p ∧
  -e ≤ m ∧ -f ≤ m ∧ -g ≤ m ∧ -(e+f) ≤ m ∧ -(e+g) ≤ m ∧ -(f+g) ≤ m ∧ -(e+f+g) ≤ m

theorem av_forms (r : Nat) (n s u v : Int) :
    (forms r s u v).map (fun l => av l n) =
      let e := I n r-A n r*s+u
      let f := J n r+B n r*s-H n r*u+v
      let g := K n r-C n r*s-u-(H n r+1)*v
      let p := H n r-Q n r-s
      let m := H n r-1
      let ss := [e,f,g,e+f,e+g,f+g,e+f+g]
      ss.map (fun x => x-p) ++ ss.map (fun x => -x-m) := by
  simp only [forms,subsets3,List.map_append,List.map_map,List.map_cons,List.map_nil,
    Function.comp_def,av_minus,av_opp,av_plus]
  simp only [av,H,A,B,C,Q,I,J,K]
  grind

theorem relaxed_no_carry (r : Nat) (hr : r < 6) (n s u v : Int) (hn : 1 ≤ n)
    (hs : -5 ≤ s ∧ s ≤ 5) (hu : -5 ≤ u ∧ u ≤ 5) (hv : -4 ≤ v ∧ v ≤ 4) :
    ¬ Relaxed (H n r) (Q n r+s) (I n r-A n r*s+u)
        (J n r+B n r*s-H n r*u+v) (K n r-C n r*s-u-(H n r+1)*v) := by
  intro hrel
  have hc := check_all_carries r hr s u v hs hu hv
  unfold checkCarry at hc
  obtain ⟨l,hl,hbad⟩ := List.any_eq_true.mp hc
  have hbad' : 0 ≤ l.1 ∧ 0 < l.1+l.2 := of_decide_eq_true hbad
  have hprod := Int.mul_nonneg hbad'.1 (show 0 ≤ n-1 by omega)
  have hpos : 0 < av l n := by unfold av; rw [Int.mul_sub,Int.mul_one] at hprod; omega
  have hm : av l n ∈ (forms r s u v).map (fun l => av l n) := List.mem_map.mpr ⟨l,hl,rfl⟩
  rw [av_forms] at hm
  simp only [List.map_cons,List.map_nil,List.cons_append,List.nil_append,List.mem_cons,List.not_mem_nil,or_false] at hm
  unfold Relaxed at hrel
  omega

#print axioms residue0
#print axioms residue1
#print axioms residue2
#print axioms residue3
#print axioms residue4
#print axioms residue5
#print axioms relaxed_no_carry

end GreedyBh9
