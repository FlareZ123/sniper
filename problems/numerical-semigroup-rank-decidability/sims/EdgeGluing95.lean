import Std

namespace EdgeGluing95

structure M2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def det (M : M2) : Int := M.a * M.d - M.b * M.c

def mul (M N : M2) : M2 :=
  ⟨M.a*N.a+M.b*N.c, M.a*N.b+M.b*N.d,
   M.c*N.a+M.d*N.c, M.c*N.b+M.d*N.d⟩

def shear (k : Int) : M2 := ⟨1,0,k,1⟩

def applyM (M : M2) (v : Int × Int) : Int × Int :=
  (M.a*v.1+M.b*v.2, M.c*v.1+M.d*v.2)

def subV (v w : Int × Int) : Int × Int := (v.1-w.1,v.2-w.2)

def wedge (v w : Int × Int) : Int := v.1*w.2-w.1*v.2

theorem det_mul (M N : M2) : det (mul M N) = det M * det N := by
  cases M; cases N; simp [det,mul]; grind

theorem apply_mul (M N : M2) (v : Int × Int) :
    applyM (mul M N) v = applyM M (applyM N v) := by
  cases M; cases N; cases v; simp [applyM,mul]; constructor <;> grind

theorem apply_sub (M : M2) (v w : Int × Int) :
    applyM M (subV v w) = subV (applyM M v) (applyM M w) := by
  cases M; cases v; cases w; simp [applyM,subV]; constructor <;> grind

-- A nonzero first-row off-diagonal entry divides every minor of the
-- two bounded first-coordinate rows on a shared vertex group.
theorem first_row_minor (M : M2) (v w : Int × Int) :
    v.1*(applyM M w).1-w.1*(applyM M v).1 = M.b*wedge v w := by
  cases M; cases v; cases w; simp [applyM,wedge]; grind

theorem first_row_divides (M : M2) (v w : Int × Int) :
    M.b ∣ v.1*(applyM M w).1-w.1*(applyM M v).1 := by
  exact ⟨wedge v w,first_row_minor M v w⟩

theorem dependent_rows_rank_one (M : M2) (v w : Int × Int)
    (hb : M.b ≠ 0) (h : v.1*(applyM M w).1-w.1*(applyM M v).1=0) :
    wedge v w = 0 := by
  rw [first_row_minor] at h
  exact (Int.mul_eq_zero.mp h).resolve_left hb

theorem both_first_rows_zero (M : M2) (v : Int × Int)
    (hb : M.b ≠ 0) (hx : v.1 = 0) (hx' : (applyM M v).1=0) : v=(0,0) := by
  cases v with
  | mk x y =>
    simp [applyM] at hx hx'
    subst x
    have hy : M.b * y = 0 := by simpa using hx'
    have := (Int.mul_eq_zero.mp hy).resolve_left hb
    simp [this]

-- If beta is nonzero, a bounded double-shear core is determined by
-- its top-left, bottom-right residues, beta and determinant.
theorem m2_ext (M N : M2) (ha : M.a=N.a) (hb : M.b=N.b)
    (hc : M.c=N.c) (hd : M.d=N.d) : M=N := by
  cases M; cases N; simp_all

theorem shear_core_exact (M C : M2) (k l : Int)
    (hb : M.b ≠ 0) (hB : M.b=C.b)
    (hA : M.a=C.a+C.b*k) (hD : M.d=C.d+C.b*l)
    (hdet : det M=det C) : M=mul (mul (shear l) C) (shear k) := by
  let N := mul (mul (shear l) C) (shear k)
  have na : N.a=C.a+C.b*k := by simp [N,mul,shear]
  have nb : N.b=C.b := by simp [N,mul,shear]
  have nd : N.d=C.d+C.b*l := by simp [N,mul,shear,Int.mul_comm,Int.add_comm]
  have nDet : det N=det C := by
    dsimp [N]
    rw [det_mul,det_mul]
    simp [det,shear]
  have ha : M.a=N.a := hA.trans na.symm
  have hb' : M.b=N.b := hB.trans nb.symm
  have hd : M.d=N.d := hD.trans nd.symm
  have hc' : M.b*M.c=M.b*N.c := by
    have hh : det M=det N := hdet.trans nDet.symm
    unfold det at hh
    rw [← ha,← hb',← hd] at hh
    omega
  have hc : M.c=N.c := Int.eq_of_mul_eq_mul_left hb hc'
  change M=N
  exact m2_ext M N ha hb' hc hd

-- Euclidean residues are valid even when beta is negative. The core
-- entry c0 is integral because it is obtained by actual shearing.
theorem residue_core (M : M2) (hb : M.b ≠ 0) :
    ∃ (C : M2) (k l : Int),
      C.b=M.b ∧ det C=det M ∧
      0 ≤ C.a ∧ C.a < (Int.ofNat M.b.natAbs) ∧
      0 ≤ C.d ∧ C.d < (Int.ofNat M.b.natAbs) ∧
      M=mul (mul (shear l) C) (shear k) := by
  let k := M.a/M.b
  let l := M.d/M.b
  let C := mul (mul (shear (-l)) M) (shear (-k))
  have hcb : C.b=M.b := by simp [C,mul,shear]
  have hca : C.a=M.a%M.b := by
    simp [C,mul,shear,k]
    have he := Int.emod_add_mul_ediv M.a M.b
    grind
  have hcd : C.d=M.d%M.b := by
    simp [C,mul,shear,l]
    have he := Int.emod_add_mul_ediv M.d M.b
    grind
  have hdet : det C=det M := by
    dsimp [C]
    rw [det_mul,det_mul]
    simp [det,shear]
  refine ⟨C,k,l,hcb,hdet,?_,?_,?_,?_,?_⟩
  · rw [hca]; exact Int.emod_nonneg _ hb
  · rw [hca]; exact Int.emod_lt _ hb
  · rw [hcd]; exact Int.emod_nonneg _ hb
  · rw [hcd]; exact Int.emod_lt _ hb
  · apply shear_core_exact M C k l hb hcb.symm
    · rw [hca,hcb]; exact (Int.emod_add_mul_ediv _ _).symm
    · rw [hcd,hcb]; exact (Int.emod_add_mul_ediv _ _).symm
    · exact hdet.symm

-- The stabilizer of the first primitive basis vector in GL2(Z) has
-- a single unbounded shear parameter and a finite sign.
theorem stabilizer_first_basis (M : M2)
    (h : applyM M (1,0)=(1,0)) (hd : det M=1 ∨ det M=(-1)) :
    ∃ (n e : Int), (e=1 ∨ e=(-1)) ∧ M=⟨1,n,0,e⟩ := by
  have h' : M.a=1 ∧ M.c=0 := by simpa [applyM] using h
  obtain ⟨ha,hc⟩ := h'
  have hs : M.d=1 ∨ M.d=(-1) := by simpa [det,ha,hc] using hd
  exact ⟨M.b,M.d,hs,m2_ext M _ ha rfl hc rfl⟩

-- The equation S(-l) D' = C S(k) D is linear in y,y',k,l
-- when the two x rows and C are fixed.
theorem linearized_transition (C : M2) (k l x y x' y' : Int) :
    applyM (mul (mul (shear l) C) (shear k)) (x,y)=(x',y') ↔
      x'=C.a*x+C.b*(y+k*x) ∧
      y'-l*x'=C.c*x+C.d*(y+k*x) := by
  rw [apply_mul,apply_mul]
  simp [applyM,shear]
  constructor
  · intro h
    obtain ⟨h1,h2⟩ := h
    constructor <;> grind
  · intro h
    obtain ⟨h1,h2⟩ := h
    constructor <;> grind

-- Congruence of anchors and exact matching of difference vectors imply
-- that the whole shared group differs by one common translation.
theorem anchor_glue (M : M2) (a b v w : Int × Int)
    (h : applyM M (subV v a)=subV w b) :
    subV w (applyM M v)=subV b (applyM M a) := by
  rw [apply_sub] at h
  cases a; cases b; cases v; cases w; simp [subV,applyM] at h ⊢
  constructor <;> omega

-- Nonzero minors yield a numerical bound for the off-diagonal entry.
theorem divisor_bound (b m q : Int) (hm : m ≠ 0) (h : m=b*q) :
    b.natAbs ≤ m.natAbs := by
  have hq : q ≠ 0 := by intro hz; subst q; simp at h; contradiction
  have hq' : 1 ≤ q.natAbs := by omega
  rw [h,Int.natAbs_mul]
  exact Nat.le_mul_of_pos_right _ (by omega)

#print axioms det_mul
#print axioms apply_mul
#print axioms apply_sub
#print axioms first_row_divides
#print axioms dependent_rows_rank_one
#print axioms both_first_rows_zero
#print axioms shear_core_exact
#print axioms residue_core
#print axioms stabilizer_first_basis
#print axioms linearized_transition
#print axioms anchor_glue
#print axioms divisor_bound

end EdgeGluing95
