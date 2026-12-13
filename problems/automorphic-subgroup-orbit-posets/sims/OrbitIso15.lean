import Std
import Std.Tactic

set_option maxHeartbeats 10000000
namespace OrbitIso15

-- The exact rank-two label interval from A58, in subgroup-order orientation.
structure Point where
  i : Nat
  h : Nat
  r : Nat
  deriving DecidableEq, Repr

def gap (x y : Nat) : Nat := if x <= y then y-x else x-y

def dist (x y : Point) : Nat :=
  if x.i = y.i then gap x.h y.h else x.h+y.h+gap x.i y.i

def Below (x y : Point) : Prop := x.r + dist x y <= y.r

def Valid (d b : Nat) (x : Point) : Prop :=
  x.i <= d /\ x.h <= b /\ x.i+x.h <= x.r /\
  x.r+x.h <= 2*b+x.i /\ x.r%2 = (x.i+x.h)%2

def bot : Point := ⟨0,0,0⟩
def top (d b : Nat) : Point := ⟨d,0,d+2*b⟩
def atomA : Point := ⟨1,0,1⟩
def atomB : Point := ⟨0,1,1⟩
def high (d b : Nat) : Point := ⟨d,b,d+b⟩
def low (b : Nat) : Point := ⟨0,b,b⟩
def coatA (d b : Nat) : Point := ⟨d-1,0,d+2*b-1⟩
def coatB (d b : Nat) : Point := ⟨d,1,d+2*b-1⟩
def witness : Point := ⟨1,1,2⟩

theorem gap_triangle (a b c : Nat) : gap a c <= gap a b + gap b c := by
  unfold gap
  split <;> split <;> try split <;> omega

theorem gap_le_sum (a b : Nat) : gap a b <= a+b := by
  unfold gap; split <;> omega

theorem le_gap_plus_right (a b : Nat) : a <= gap a b+b := by
  unfold gap; split <;> omega

theorem le_gap_plus_left (a b : Nat) : b <= a+gap a b := by
  unfold gap; split <;> omega

theorem dist_triangle (x y z : Point) : dist x z <= dist x y + dist y z := by
  by_cases X : x.i=z.i
  · by_cases Y : x.i=y.i
    · have Z : y.i=z.i := Y.symm.trans X
      simp only [dist, ite_eq_left X, ite_eq_left Y, ite_eq_left Z]
      exact gap_triangle _ _ _
    · have Z : y.i≠z.i := fun h=>Y (X.trans h.symm)
      simp only [dist, ite_eq_left X, ite_eq_right Y, ite_eq_right Z]
      have H := gap_le_sum x.h z.h
      omega
  · by_cases Y : x.i=y.i
    · have Z : y.i≠z.i := fun h=>X (Y.trans h)
      simp only [dist, ite_eq_right X, ite_eq_left Y, ite_eq_right Z]
      rw [Y]
      have H := le_gap_plus_right x.h y.h
      omega
    · by_cases Z : y.i=z.i
      · simp only [dist, ite_eq_right X, ite_eq_right Y, ite_eq_left Z]
        rw [← Z]
        have H := le_gap_plus_left y.h z.h
        omega
      · simp only [dist, ite_eq_right X, ite_eq_right Y, ite_eq_right Z]
        have H := gap_triangle x.i y.i z.i
        omega

theorem trans {x y z : Point} (h : Below x y) (k : Below y z) : Below x z := by
  unfold Below at *
  have t := dist_triangle x y z
  omega

theorem atomA_iff {d b : Nat} {x : Point} (v : Valid d b x) :
    Below atomA x ↔ 1 <= x.i ∨ x.i+x.h+2 <= x.r := by
  rcases v with ⟨_,_,_,_,_⟩
  unfold Below dist atomA gap
  simp only
  split <;> try split <;> omega

theorem atomB_iff {d b : Nat} {x : Point} (v : Valid d b x) :
    Below atomB x ↔ (x.i=0 ∧ (1 <= x.h ∨ 2 <= x.r)) ∨
      (1 <= x.i ∧ x.i+x.h+2 <= x.r) := by
  rcases v with ⟨_,_,_,_,_⟩
  unfold Below dist atomB gap
  simp only
  split <;> try split <;> omega

theorem onlyA {d b : Nat} {x : Point} (v : Valid d b x) :
    (Below atomA x ∧ ¬ Below atomB x) ↔ 1 <= x.i ∧ x.r=x.i+x.h := by
  rw [atomA_iff v, atomB_iff v]
  rcases v with ⟨_,_,_,_,_⟩
  omega

theorem onlyB {d b : Nat} {x : Point} (v : Valid d b x) :
    (Below atomB x ∧ ¬ Below atomA x) ↔ x.i=0 ∧ 1 <= x.h ∧ x.r=x.h := by
  rw [atomA_iff v, atomB_iff v]
  rcases v with ⟨_,_,_,_,_⟩
  omega

theorem nonzero_atom {d b : Nat} {x : Point} (v : Valid d b x) (nz : x ≠ bot) :
    Below atomA x ∨ Below atomB x := by
  rw [atomA_iff v, atomB_iff v]
  rcases x with ⟨i,h,r⟩
  simp [bot, Valid] at nz v
  simp only
  omega

theorem valid_atoms (d b : Nat) (hd : 2 <= d) (hb : 1 <= b) :
    Valid d b atomA ∧ Valid d b atomB := by
  simp [Valid, atomA, atomB]; omega

theorem atomA_ne : atomA ≠ bot := by decide

theorem atomB_ne : atomB ≠ bot := by decide

theorem valid_top (d b : Nat) : Valid d b (top d b) := by
  simp [Valid, top]; omega

theorem valid_coats (d b : Nat) (hd : 2 <= d) (hb : 1 <= b) :
    Valid d b (coatA d b) ∧ Valid d b (coatB d b) := by
  simp [Valid, coatA, coatB]; omega

theorem top_not_below_coats (d b : Nat) (hd : 2 <= d) (hb : 1 <= b) :
    ¬ Below (top d b) (coatA d b) ∧ ¬ Below (top d b) (coatB d b) := by
  constructor <;> unfold Below <;> simp only [top, coatA, coatB] <;> omega

theorem max_onlyA_rank {d b : Nat} (hd : 2 <= d) (_hb : 1 <= b) :
    Valid d b (high d b) ∧ Below atomA (high d b) ∧ ¬ Below atomB (high d b) ∧
    (high d b).r=d+b ∧
    (∀ x, Valid d b x → Below atomA x → ¬ Below atomB x → x.r <= d+b) := by
  have V : Valid d b (high d b) := by simp [Valid, high]; omega
  refine ⟨V, (onlyA V).2 (by simp [high]; omega) |>.1,
    (onlyA V).2 (by simp [high]; omega) |>.2, rfl, ?_⟩
  intro x vx A B
  have h := (onlyA vx).1 ⟨A,B⟩
  rcases vx with ⟨_,_,_,_,_⟩
  omega

theorem max_onlyB_rank {d b : Nat} (_hd : 2 <= d) (hb : 1 <= b) :
    Valid d b (low b) ∧ Below atomB (low b) ∧ ¬ Below atomA (low b) ∧
    (low b).r=b ∧
    (∀ x, Valid d b x → Below atomB x → ¬ Below atomA x → x.r <= b) := by
  have V : Valid d b (low b) := by simp [Valid, low]; omega
  refine ⟨V, (onlyB V).2 (by simp [low]; omega) |>.1,
    (onlyB V).2 (by simp [low]; omega) |>.2, rfl, ?_⟩
  intro x vx A B
  have h := (onlyB vx).1 ⟨A,B⟩
  rcases vx with ⟨_,_,_,_,_⟩
  omega

-- If e supports only the spine atom, f only the branch atom, and their
-- join is the top, then the two explicit longest cyclic labels are forced.
theorem force_pair {d b : Nat} (hd : 2 <= d) (hb : 1 <= b)
    {e f : Point} (ve : Valid d b e) (vf : Valid d b f)
    (ea : Below atomA e) (enb : ¬ Below atomB e)
    (fb : Below atomB f) (fna : ¬ Below atomA f)
    (J : ∀ u, Valid d b u → Below e u → Below f u → Below (top d b) u) :
    e=high d b ∧ f=low b := by
  have E := (onlyA ve).1 ⟨ea,enb⟩
  have F := (onlyB vf).1 ⟨fb,fna⟩
  have C := valid_coats d b hd hb
  have N := top_not_below_coats d b hd hb
  rcases ve with ⟨ei,eh,er,_,_⟩
  rcases vf with ⟨fi,fh,fr,_,_⟩
  have fA : Below f (coatA d b) := by
    have H : f.i ≠ d-1 := by omega
    have K : f.i ≤ d-1 := by omega
    simp [Below,dist,coatA,H,gap,K]
    omega
  have ei' : e.i=d := by
    apply Classical.byContradiction
    intro H
    have eA : Below e (coatA d b) := by
      by_cases K : e.i = d-1
      · have G : gap e.h 0 = e.h := by unfold gap; split <;> omega
        simp [Below,dist,coatA,K,G]
        omega
      · have L : e.i ≤ d-1 := by omega
        simp [Below,dist,coatA,K,gap,L]
        omega
    exact N.1 (J _ C.1 eA fA)
  have eh' : e.h=b := by
    apply Classical.byContradiction
    intro H
    have eA : Below e (coatA d b) := by
      have K : e.i ≠ d-1 := by omega
      have L : ¬ e.i ≤ d-1 := by omega
      simp [Below,dist,coatA,K,gap,L]
      omega
    exact N.1 (J _ C.1 eA fA)
  have fh' : f.h=b := by
    apply Classical.byContradiction
    intro H
    have eB : Below e (coatB d b) := by
      have G : gap e.h 1 = e.h-1 := by unfold gap; split <;> omega
      simp [Below,dist,coatB,ei',G]
      omega
    have fB : Below f (coatB d b) := by
      have K : f.i ≠ d := by omega
      simp [Below,dist,coatB,K,gap,fi]
      omega
    exact N.2 (J _ C.2 eB fB)
  rcases e with ⟨i,h,r⟩
  rcases f with ⟨j,k,s⟩
  simp [high,low] at *
  omega

theorem witness_properties {d b : Nat} (hd : 2 <= d) (hb : 1 <= b) :
    Valid d b witness ∧ Below atomA witness ∧ ¬ Below atomB witness ∧
    ¬ Below witness (high d b) := by
  have V : Valid d b witness := by simp [Valid,witness]; omega
  have E := (onlyA V).2 (by decide)
  refine ⟨V,E.1,E.2,?_⟩
  unfold Below dist gap witness high
  simp only
  have H : 1 ≠ d := by omega
  simp only [H, ↓reduceIte]
  split <;> omega

-- This property is necessary for every nontrivial direct product
-- decomposition of a bounded lattice, with e=(1,0), f=(0,1).
def Split (d b : Nat) (e f : Point) : Prop :=
  Valid d b e ∧ Valid d b f ∧ e ≠ bot ∧ f ≠ bot ∧
  (∀ x, Valid d b x → Below x e → Below x f → x=bot) ∧
  (∀ x, Valid d b x → ∃ y z, Valid d b y ∧ Valid d b z ∧
    Below y e ∧ Below y x ∧ Below z f ∧ Below z x ∧
    (∀ u, Valid d b u → Below y u → Below z u → Below x u))

theorem split_symm {d b : Nat} {e f : Point} (S : Split d b e f) : Split d b f e := by
  rcases S with ⟨ve,vf,ne,nf,dis,span⟩
  refine ⟨vf,ve,nf,ne,?_,?_⟩
  · intro x vx xf xe; exact dis x vx xe xf
  · intro x vx
    rcases span x vx with ⟨y,z,vy,vz,ye,yx,zf,zx,J⟩
    exact ⟨z,y,vz,vy,zf,zx,ye,yx,fun u vu zu yu=>J u vu yu zu⟩

theorem no_split_oriented {d b : Nat} (hd : 2 <= d) (hb : 1 <= b)
    {e f : Point} (S : Split d b e f) (ea : Below atomA e) (fb : Below atomB f) : False := by
  rcases S with ⟨ve,vf,ne,nf,dis,span⟩
  have av := valid_atoms d b hd hb
  have enb : ¬ Below atomB e := fun h=>atomB_ne (dis atomB av.2 h fb)
  have fna : ¬ Below atomA f := fun h=>atomA_ne (dis atomA av.1 ea h)
  have J : ∀ u, Valid d b u → Below e u → Below f u → Below (top d b) u := by
    intro u vu eu fu
    rcases span (top d b) (valid_top d b) with ⟨y,z,vy,vz,ye,yx,zf,zx,j⟩
    exact j u vu (trans ye eu) (trans zf fu)
  have P := force_pair hd hb ve vf ea enb fb fna J
  have W := witness_properties hd hb
  rcases span witness W.1 with ⟨y,z,vy,vz,ye,yx,zf,zx,j⟩
  have Z : z=bot := by
    apply Classical.byContradiction
    intro nz
    rcases nonzero_atom vz nz with A|B
    · exact fna (trans A zf)
    · exact W.2.2.1 (trans B zx)
  have ze : Below z e := by
    rw [Z]
    rcases ve with ⟨_,_,v,_,_⟩
    unfold Below dist gap bot
    simp only
    split <;> try split <;> omega
  have we := j e ve ye ze
  rw [P.1] at we
  exact W.2.2.2 we

theorem rank_two_no_split {d b : Nat} (hd : 2 <= d) (hb : 1 <= b) :
    ∀ e f, ¬ Split d b e f := by
  intro e f S
  have av := valid_atoms d b hd hb
  rcases nonzero_atom S.1 S.2.2.1 with EA|EB
  · rcases nonzero_atom S.2.1 S.2.2.2.1 with FA|FB
    · exact atomA_ne (S.2.2.2.2.1 atomA av.1 EA FA)
    · exact no_split_oriented hd hb S EA FB
  · rcases nonzero_atom S.2.1 S.2.2.2.1 with FA|FB
    · exact no_split_oriented hd hb (split_symm S) FA EB
    · exact atomB_ne (S.2.2.2.2.1 atomB av.2 EB FB)

#print axioms dist_triangle
#print axioms onlyA
#print axioms onlyB
#print axioms max_onlyA_rank
#print axioms max_onlyB_rank
#print axioms force_pair
#print axioms rank_two_no_split
end OrbitIso15
