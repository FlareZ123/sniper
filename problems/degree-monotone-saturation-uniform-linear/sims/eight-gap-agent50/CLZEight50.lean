import Std
namespace CLZEight50
set_option warningAsError true
set_option maxHeartbeats 0

-- (number of cubics, anomaly incidences, singleton incidences,
-- paired incidences, internal edges). These are the exact necessary
-- rows of the independent finite good-block census, not assertions
-- that each row extends to a saturated graph.
structure Row where
  h : Int
  t : Int
  s : Int
  p : Int
  e : Int
  deriving DecidableEq, Repr

def rows : List Row := [
  ⟨1,1,2,0,0⟩,⟨1,2,1,0,0⟩,⟨1,3,0,0,0⟩,
  ⟨2,2,2,0,1⟩,⟨2,3,1,0,1⟩,⟨2,4,0,0,1⟩,
  ⟨3,3,0,0,3⟩,⟨3,3,2,0,2⟩,⟨3,4,1,0,2⟩,⟨3,5,0,0,2⟩,
  ⟨4,4,0,0,4⟩,⟨4,4,0,2,3⟩,⟨4,4,2,0,3⟩,⟨4,5,1,0,3⟩,⟨4,6,0,0,3⟩,
  ⟨5,4,2,1,4⟩,⟨5,5,0,0,5⟩,⟨5,5,2,0,4⟩,⟨5,6,1,0,4⟩,⟨5,7,0,0,4⟩,
  ⟨6,6,0,0,6⟩,⟨6,8,0,0,5⟩]
def cheap : Row := ⟨1,1,2,0,0⟩
def zeroEdge : Row := ⟨2,2,2,0,1⟩
def f (b : Row) : Int := 5*b.h+7*b.t-9*b.s-18*b.p
def slack (b : Row) : Int := f b-3*b.s

def rowCheck (b : Row) : Bool := decide (
  b.h ≤ 6 ∧ b.s ≤ 2 ∧
  3*b.h=2*b.e+b.t+b.s+b.p ∧
  (b=cheap ∧ f b = -6 ∨ b=zeroEdge ∧ slack b = 0 ∨
    b≠cheap ∧ b≠zeroEdge ∧ 7≤slack b))
theorem rows_checked : rows.all rowCheck = true := by decide

theorem row_sound (b : Row) (hb : b∈rows) :
  b.h ≤ 6 ∧ b.s ≤ 2 ∧ 3*b.h=2*b.e+b.t+b.s+b.p ∧
  (b=cheap ∧ f b = -6 ∨ b=zeroEdge ∧ slack b = 0 ∨
    b≠cheap ∧ b≠zeroEdge ∧ 7≤slack b) :=
  of_decide_eq_true (List.all_eq_true.mp rows_checked b hb)

-- The exact charge identity from the literal handshaking and incidence counts.
theorem charge_identity (e n h a delta s sa p pa t ea L F : Int)
    (hn : 2*n = 2*h+2*a+s+sa+2*p+2*pa+2*L)
    (he : 2*e = 3*h+4*a+delta+s+sa+2*p+2*pa+L)
    (ha : 4*a+delta=t+2*ea+sa+pa+L)
    (hf : F=5*h+7*t-9*s-18*p) :
    46*e-64*n = 16*delta+14*ea-2*sa-11*pa-34*L+F := by omega

-- Open components: f_i<=4-deg_Q(i)-b_i; boundary vertices have
-- deg_Q>=1 in a component with at least two vertices. The direct/cheap
-- cap is <=6 on interior slots and <=12 on boundary slots.
theorem large_open_cap (n E B cap : Int)
    (hn : 9≤n) (hE : n-1≤E) (hB : 1≤B)
    (hc : cap≤24*n-12*E+6*B) : cap≤14*(E+B) := by omega

theorem closed_nontree_cap (n E cap : Int)
    (hE : n≤E) (hc : cap≤24*n-12*E) : cap≤12*E := by omega

theorem closed_large_tree_cap (n E leaves cap : Int)
    (hn : 13≤n) (hE : E=n-1) (hl : 4≤leaves)
    (hc : cap≤24*n-12*E-3*leaves) : cap≤13*E := by omega

-- At a higher-degree anomaly with a higher-degree neighbor, pay <=15
-- per degree excess plus <=5 per higher-higher incident edge endpoint.
theorem higher_cap (delta r m s cap : Int)
    (hd : 1≤delta) (hr : 0≤r) (hm : 1≤m) (hs : 0≤s)
    (hc : cap≤5*(4+delta)-4*r-5*m-5*s) : cap≤15*delta+5*m := by
  by_cases h : delta=1 <;> omega

-- Global arithmetic: M is the nonnegative defect including exceptional
-- constant 64. E_A includes E_cl. J is bad-bad liability and R is the
-- nonnegative residual credit. X counts cheap roots, Y zero-slack edges.
-- h,a count cubics and anomalies. The structural counting inequalities
-- are separate graph-theoretic lemmas proved in the companion manuscript.
theorem aggregate_gap (n q M delta E Ecl R J X Y h a : Int)
    (hM : M=q+64) (hd : 0≤delta) (hecl : 0≤Ecl) (hr : 0≤R)
    (hbudget : delta+Ecl+R≤M)
    (hedge : E≤Ecl+535*delta)
    (hj : J≤16*delta+14*E+R-q)
    (hx : 6*X≤J+R+48*E+6*delta)
    (hy : 2*Y≤2*X+R)
    (hh : 7*h≤7*X+14*Y+6*R)
    (ha : 8*a≤12*h+4*E+J+4)
    (hn : n≤4*h+5*a+delta) :
    n≤200000*(q+65) := by omega

-- Literal eventual comparison with the previously proved seven-path upper.
theorem eventual_comparison (n e8 e7 : Int)
    (hn : 1359400000<n)
    (h8 : n≤200000*(46*e8-64*n+65))
    (h7 : 46*e7≤64*n+6732) : e7<e8 := by omega

-- Two finite seed orders 28 (40 edges), 9 (19), 10 (16); parity followed
-- by a modulus-14 choice supplies all residues, for n>=139.
theorem residue_assembly (n : Nat) (hn : 139≤n) :
    ∃ m j k : Nat, j≤1 ∧ k≤13 ∧ n=28*m+9*j+10*k ∧
      7*(40*m+19*j+16*k)≤10*n+199 := by
  let j := n%2
  let b := (n-9*j)/2
  let k := (3*b)%14
  have hj : j≤1 := by dsimp [j]; omega
  have hnj : 9*j≤n := by omega
  have hb : n=9*j+2*b := by dsimp [b,j] at *; omega
  have hk : k≤13 := by dsimp [k]; omega
  have hmod : 5*k%14=b%14 := by dsimp [k]; omega
  have hbnd : 5*k≤b := by omega
  let m := (b-5*k)/14
  have heq : b=14*m+5*k := by dsimp [m]; omega
  exact ⟨m,j,k,hj,hk,by omega,by omega⟩

#print axioms row_sound
#print axioms charge_identity
#print axioms large_open_cap
#print axioms closed_nontree_cap
#print axioms closed_large_tree_cap
#print axioms higher_cap
#print axioms aggregate_gap
#print axioms eventual_comparison
#print axioms residue_assembly
end CLZEight50
