import TwoBasis79
namespace BitSliced79
open TwoBasis79

/-- Three 64-bit planes store 64 independent F5 coefficients. -/
structure Packed where
  a : BitVec 64
  b : BitVec 64
  c : BitVec 64
  deriving DecidableEq

def lane (x : Packed) (i : Fin 64) : Planes :=
  ⟨x.a.getLsbD i.val, x.b.getLsbD i.val, x.c.getLsbD i.val⟩

/-- Bit-for-bit transcription of the C++ R5::add5 carry network. -/
def padd (x y : Packed) : Packed :=
  let a := x.a ^^^ y.a
  let k := x.a &&& y.a
  let b0 := x.b ^^^ y.b
  let l := (x.b &&& y.b) ||| (k &&& b0)
  let c0 := x.c ^^^ y.c
  let m := (x.c &&& y.c) ||| (l &&& c0)
  let b := b0 ^^^ k
  let c := c0 ^^^ l
  let sub := m ||| (c &&& (a ||| b))
  let p := sub &&& ~~~a
  let q := p &&& ~~~b
  ⟨a ^^^ sub, b ^^^ p, c ^^^ sub ^^^ q⟩

/-- Bit-for-bit transcription of the C++ R5::scale5 scalar cases. -/
def pscale (x : Packed) (k : F) : Packed :=
  if k=0 then ⟨0,0,0⟩
  else if k=1 then x
  else if k=2 then padd x x
  else if k=3 then padd (padd x x) x
  else
    let s1 := x.a &&& ~~~x.b
    let s2 := x.b &&& ~~~x.a
    let s3 := x.a &&& x.b
    let s4 := x.c
    ⟨s2 ||| s4,s2 ||| s3,s1⟩

theorem lane_padd (x y : Packed) (i : Fin 64) :
    lane (padd x y) i = planeAdd (lane x i) (lane y i) := by
  cases x with
  | mk xa xb xc =>
    cases y with
    | mk ya yb yc =>
      cases i with
      | mk i hi =>
        apply (Planes.mk.injEq _ _ _ _ _ _).mpr
        constructor <;> simp [padd, lane, hi]

theorem lane_pscale (x : Packed) (k : F) (i : Fin 64) :
    lane (pscale x k) i = planeScale (lane x i) k := by
  have hk : ∀ k : F, k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by decide
  rcases hk k with h|h|h|h|h
  · subst k; simp [pscale, planeScale, lane]
  · subst k; simp [pscale, planeScale, lane]
  · subst k; simp [pscale, planeScale, lane_padd]
  · subst k; simp [pscale, planeScale, lane_padd]
  · subst k
    simp [pscale, planeScale, lane, i.isLt]

/-- Every valid F5 lane is added modulo five, independently of all other lanes. -/
theorem lane_padd_exact (x y : Packed)
    (hx : ∀ i, ∃ a : F, lane x i = bits a)
    (hy : ∀ i, ∃ b : F, lane y i = bits b) :
    ∀ i, ∃ a b : F, lane x i = bits a ∧ lane y i = bits b ∧
      lane (padd x y) i = bits (a+b) := by
  intro i
  obtain ⟨a,ha⟩ := hx i
  obtain ⟨b,hb⟩ := hy i
  refine ⟨a,b,ha,hb,?_⟩
  rw [lane_padd,ha,hb,plane_add_exact]

/-- Every valid F5 lane is scaled modulo five, independently of all other lanes. -/
theorem lane_pscale_exact (x : Packed) (k : F)
    (hx : ∀ i, ∃ a : F, lane x i = bits a) :
    ∀ i, ∃ a : F, lane x i = bits a ∧ lane (pscale x k) i = bits (a*k) := by
  intro i
  obtain ⟨a,ha⟩ := hx i
  exact ⟨a,ha,by rw [lane_pscale,ha,plane_scale_exact]⟩

#print axioms lane_padd
#print axioms lane_pscale
#print axioms lane_padd_exact
#print axioms lane_pscale_exact
end BitSliced79


namespace BitSliced79

def Valid (x : Packed) : Prop := ∀ i, ∃ a : F, lane x i = bits a

theorem valid_padd {x y : Packed} (hx : Valid x) (hy : Valid y) : Valid (padd x y) := by
  intro i
  obtain ⟨a,b,ha,hb,hc⟩ := lane_padd_exact x y hx hy i
  exact ⟨a+b,hc⟩

theorem valid_pscale {x : Packed} (hx : Valid x) (k : F) : Valid (pscale x k) := by
  intro i
  obtain ⟨a,ha,hb⟩ := lane_pscale_exact x k hx i
  exact ⟨a*k,hb⟩

#print axioms valid_padd
#print axioms valid_pscale
end BitSliced79
