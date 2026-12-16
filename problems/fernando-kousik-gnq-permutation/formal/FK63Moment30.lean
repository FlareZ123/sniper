import Std
open Lean.Grind
namespace FK63Review30
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/- Encode each Laurent monomial x^u y^v by bit (2v-u)+64v.
   Each base monomial has 0<=2v-u<=5 and 1<=v<=3.
   For total power at most 9, no aliasing can occur. -/
abbrev Term := Int × Int
abbrev Poly := List Term

def L : Poly := [(2,1),(1,3),(0,1),(1,1),(0,2),(1,2)]
def LQ : Poly := L.map fun (u,v) => (2-v,1+u)
def shifts (p : Poly) : List Nat := p.map fun (u,v) => (2*v-u+64*v).toNat

def mulBits (bits : Nat) (ds : List Nat) : Nat :=
  ds.foldl (fun r d => r ^^^ (bits <<< d)) 0
def powBits (ds : List Nat) (bits : Nat) : Nat → Nat
  | 0 => bits
  | n+1 => mulBits (powBits ds bits n) ds
def encode (a b : Nat) : Nat := powBits (shifts LQ) (powBits (shifts L) 1 a) b
def supp (a b : Nat) : Poly :=
  let bits := encode a b
  (List.range 28).flatMap fun v => (List.range 46).filterMap fun d =>
    if bits.testBit (d+64*v) then some (2*(Int.ofNat v)-(Int.ofNat d),Int.ofNat v) else none

def c (s : Nat) (j : Int) : Bool :=
  (s &&& ((j-1)%16).toNat) == 0

def t0 (q inv : Int) (uv : Term) : Int := (-(uv.1+uv.2*q)*inv) % (q*q+1)
def hit (s : Nat) (q inv : Int) (uv : Term) : Bool :=
  let t := t0 q inv uv
  c s (t/q+1) && c s (t%q)
def hits (a b : Nat) (q inv : Int) : Nat := (supp a b).countP (hit (a+b) q inv)

def ell (r d : Int) : Int :=
  let inv := if r=1 then 2 else if r=2 then 4 else 1
  1+((-d*inv-1)%5)

def delta (d v e : Int) : Int :=
  if e≤2 then -1 else if e≤4 then -2 else if 1-2*(d/5)-v≥0 then -2 else -3

def stableHit (s : Nat) (r : Int) (uv : Term) : Bool :=
  let d := uv.1-2*uv.2
  let e := ell r d
  let n0 := 13*(d+2*e)
  c s (n0+delta d uv.2 e+1) && c s (-2*n0+e-uv.2)
def stableHits (a b : Nat) (r : Int) : Nat := (supp a b).countP (stableHit (a+b) r)

theorem supportUniform : (supp 3 6).length = 150 ∧
  (supp 3 6).all (fun (u,v) => decide (-45 ≤ u-2*v ∧ u-2*v ≤ -6 ∧ 9 ≤ v ∧ v ≤ 27)) = true := by decide

theorem inverses : (16+2 : Int)*100 % (16*16+1) = 1 ∧
    (32+2 : Int)*814 % (32*32+1) = 1 ∧ (64+2 : Int)*807 % (64*64+1) = 1 := by decide

theorem uniformSmall : [hits 3 6 16 100, hits 3 6 32 814,hits 3 6 64 807] = [15,9,11] := by decide

theorem uniformStable : [stableHits 3 6 1,stableHits 3 6 2,stableHits 3 6 4] = [15,9,11] := by decide

theorem originalSmall : [hits 3 3 16 100,hits 7 1 32 814,hits 5 3 64 807].map (· % 2) = [1,1,1] := by decide

theorem originalStable : [stableHits 3 3 1,stableHits 7 1 2,stableHits 5 3 4] = [3,23,25] := by decide

theorem ell_correct (r d : Int) (hr : r=1 ∨ r=2 ∨ r=4) :
    1 ≤ ell r d ∧ ell r d ≤ 5 ∧ (d+ell r d*(r+2))%5=0 := by
  rcases hr with h|h|h <;> subst r <;> simp [ell] <;> omega

theorem delta_cases (d v e : Int) : delta d v e = -1 ∨ delta d v e = -2 ∨ delta d v e = -3 := by
  unfold delta
  split <;> try (first | exact Or.inl rfl | split <;> try (exact Or.inr (Or.inl rfl)) | skip)
  all_goals split <;> decide

theorem digitBounds (q d v e n : Int) (hq : 256 ≤ q)
    (hd : -45 ≤ d ∧ d ≤ -6) (hv : 9 ≤ v ∧ v ≤ 27)
    (he : 1 ≤ e ∧ e ≤ 5) (hn : 5*n = d+e*(q+2)) :
    let T := n+delta d v e
    let U := -2*n+e-v-delta d v e*q
    0 ≤ T ∧ T < q ∧ 0 ≤ U ∧ U < q := by
  have hcase : e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 := by omega
  rcases hcase with h|h|h|h|h
  · subst e; simp [delta] at *; omega
  · subst e; simp [delta] at *; omega
  · subst e; simp [delta] at *; omega
  · subst e; simp [delta] at *; omega
  · subst e; dsimp [delta]; by_cases h : v ≤ 1-2*(d/5)
    · simp [h]; omega
    · simp [h]; omega

theorem modular_n (q d e n : Int) (hq : q%16=0)
    (he : 1 ≤ e ∧ e ≤ 5) (hn : 5*n=d+e*(q+2)) :
    n%16=(13*(d+2*e))%16 := by
  have hcase : e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 := by omega
  rcases hcase with h|h|h|h|h <;> subst e <;> omega

theorem modular_digits (q d v e n : Int) (hq : q%16=0)
    (he : 1 ≤ e ∧ e ≤ 5) (hn : 5*n=d+e*(q+2)) :
    let de := delta d v e
    let n0 := 13*(d+2*e)
    (n+de+1)%16=(n0+de+1)%16 ∧
      (-2*n+e-v-de*q)%16=(-2*n0+e-v)%16 := by
  have hm := modular_n q d e n hq he hn
  dsimp
  rcases delta_cases d v e with h|h|h <;> rw [h] <;> omega

theorem representative (q u v e n : Int) (hrel : 5*n = u-2*v+e*(q+2)) :
    (q+2)*(n*(q-2)+e-v)+u+v*q = n*(q*q+1) := by grind

theorem digitDecompose (q e v n de : Int) :
    (n+de)*q+(-2*n+e-v-de*q)=n*(q-2)+e-v := by grind

end FK63Review30
#print axioms FK63Review30.supportUniform
#print axioms FK63Review30.inverses
#print axioms FK63Review30.uniformSmall
#print axioms FK63Review30.uniformStable
#print axioms FK63Review30.originalSmall
#print axioms FK63Review30.originalStable
#print axioms FK63Review30.ell_correct
#print axioms FK63Review30.digitBounds
#print axioms FK63Review30.modular_n
#print axioms FK63Review30.modular_digits
#print axioms FK63Review30.representative
#print axioms FK63Review30.digitDecompose
