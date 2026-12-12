import Std

/-! Deletion-contraction arithmetic, using coefficient functions on Nat.
`H m i` is the homogeneous degree-i dimension in m variables, defined by
Pascal recurrence. Circuit degrees are |C|-1. No matroid/CM axiom is used:
the matroid-to-recurrence and circuit injection are the elementary paper
lemmas. -/
namespace DW38

def H : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | m + 1, i + 1 => H m (i + 1) + H (m + 1) i
termination_by m i => m + i

theorem H_nonneg (m i : Nat) : 0 ≤ H m i := by
  fun_induction H m i
  case case1 => decide
  case case2 => decide
  case case3 => decide
  case case4 m i h1 h2 => omega

def shift (f : Nat → Int) : Nat → Int
  | 0 => 0
  | i + 1 => f i

def term (m i d : Nat) : Int := if d ≤ i then H m (i - d) else 0

def mass (m i : Nat) (degrees : List Nat) : Int :=
  (degrees.map (term m i)).sum

def lower (m : Nat) (ds : List Nat) (i : Nat) : Int := H m i - mass m i ds

theorem term_nonneg (m i d : Nat) : 0 ≤ term m i d := by
  unfold term
  split <;> simp [H_nonneg]

theorem mass_nonneg (m i : Nat) (ds : List Nat) : 0 ≤ mass m i ds := by
  induction ds with
  | nil => simp [mass]
  | cons d ds ih =>
    simp [mass] at ih ⊢
    have := term_nonneg m i d
    omega

theorem H_pascal (m i : Nat) : H (m+1) i = H m i + shift (H (m+1)) i := by
  cases i with
  | zero => cases m <;> simp [H,shift]
  | succ i => simp [H,shift]

theorem term_succ (m i d : Nat) : term m i (d+1) = shift (fun i => term m i d) i := by
  cases i with
  | zero => simp [term,shift]
  | succ i =>
    simp only [term,shift,Nat.succ_le_succ_iff]
    split <;> simp_all <;> omega

theorem term_pascal (m i d : Nat) :
    term (m+1) i d = term m i d + term (m+1) i (d+1) := by
  unfold term
  by_cases h : d ≤ i
  · simp only [h,ite_true]
    by_cases h' : d+1 ≤ i
    · simp only [h',ite_true]
      obtain ⟨j,hj⟩ : ∃ j, i-d=j+1 := ⟨i-(d+1),by omega⟩
      have hh : i-(d+1)=j := by omega
      rw [hj,hh]
      exact H_pascal m (j+1)
    · have h0 : i-d=0 := by omega
      simp [h',h0,H_pascal,shift]
  · have h' : ¬d+1 ≤ i := by omega
    simp [h,h']

theorem mass_append (m i : Nat) (a b : List Nat) :
    mass m i (a++b) = mass m i a + mass m i b := by
  simp [mass,List.sum_append]

theorem mass_perm (m i : Nat) {a b : List Nat} (h : a.Perm b) :
    mass m i a = mass m i b := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [mass] at ih ⊢; omega
  | swap x y l => simp [mass]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem mass_pascal (m i : Nat) (ds : List Nat) :
    mass (m+1) i ds = mass m i ds + mass (m+1) i (ds.map (·+1)) := by
  induction ds with
  | nil => simp [mass]
  | cons d ds ih =>
    simp [mass] at ih ⊢
    have h := term_pascal m i d
    omega

theorem mass_shift (m i : Nat) (ds : List Nat) :
    mass m i (ds.map (·+1)) = shift (fun i => mass m i ds) i := by
  cases i with
  | zero => induction ds <;> simp_all [mass,term,shift]
  | succ i =>
    induction ds with
    | nil => simp [mass,shift]
    | cons d ds ih =>
      simp [mass,shift] at ih ⊢
      have h := term_succ m (i+1) d
      simp [shift] at h
      omega

-- The exact correction is the homogeneous mass of UNUSED lifted circuits.
-- hperm is the graded multiset injection supplied by contraction's circuit
-- lifting. cd = degrees of circuits not containing e; ce = those containing
-- e; cc = degrees of circuits of M/e. m+1 is the parent nullity.
theorem lower_step (m i : Nat) (cd ce cc extra : List Nat)
    (hperm : (ce ++ cd.map (·+1)).Perm (cc.map (·+1) ++ extra)) :
    lower m cd i + shift (lower (m+1) cc) i - lower (m+1) (cd++ce) i =
      mass (m+1) i extra := by
  have hp := H_pascal m i
  have hm := mass_pascal m i cd
  have he := mass_perm (m+1) i hperm
  rw [mass_append,mass_append] at he
  have hs := mass_shift (m+1) i cc
  have hsh : shift (lower (m+1) cc) i = shift (H (m+1)) i - shift (fun i => mass (m+1) i cc) i := by
    cases i <;> simp [shift,lower]
  rw [hsh]
  unfold lower
  rw [mass_append]
  omega

theorem lower_step_le (m i : Nat) (cd ce cc extra : List Nat)
    (hp : (ce ++ cd.map (·+1)).Perm (cc.map (·+1) ++ extra)) :
    lower (m+1) (cd++ce) i ≤ lower m cd i + shift (lower (m+1) cc) i := by
  have h := lower_step m i cd ce cc extra hp
  have hn := mass_nonneg (m+1) i extra
  omega

theorem loop_bound (m i : Nat) (ds : List Nat) : lower m (0::ds) i ≤ 0 := by
  simp [lower,mass,term]
  have := mass_nonneg m i ds
  simp [mass] at this
  omega

theorem shift_mono {f g : Nat → Int} (h : ∀ i, f i ≤ g i) (i : Nat) : shift f i ≤ shift g i := by
  cases i <;> simp [shift,h]

-- A finite deletion-contraction certificate with explicit coefficient and
-- circuit-degree data. These constructors impose exactly the recurrence
-- hypotheses; they do not smuggle the desired lower bound into the model.
inductive DCTree : Nat → List Nat → (Nat → Int) → Type
  | free : DCTree 0 [] (H 0)
  | loop (m : Nat) (ds : List Nat) : DCTree m (0::ds) (fun _ => 0)
  | coloop {m ds h} : DCTree m ds h → DCTree m ds h
  | ordinary {m cd ce cc extra hd hc} :
      (ce ++ cd.map (·+1)).Perm (cc.map (·+1) ++ extra) →
      DCTree m cd hd → DCTree (m+1) cc hc →
      DCTree (m+1) (cd++ce) (fun i => hd i + shift hc i)

theorem tree_bound {m ds h} (tr : DCTree m ds h) (i : Nat) : lower m ds i ≤ h i := by
  induction tr generalizing i with
  | free => simp [lower,mass]
  | loop m ds => exact loop_bound m i ds
  | coloop _ ih => exact ih i
  | @ordinary m cd ce cc extra hd hc hp td tc ihd ihc =>
    have hh := lower_step_le m i cd ce cc extra hp
    have hdc := ihd i
    have hc' := shift_mono ihc i
    change lower (m+1) (cd++ce) i ≤ hd i + shift hc i
    omega

theorem tree_nonnegative {m ds h} (tr : DCTree m ds h) (i : Nat) : 0 ≤ h i := by
  induction tr generalizing i with
  | free => exact H_nonneg 0 i
  | loop => simp
  | coloop _ ih => exact ih i
  | ordinary _ _ _ ihd ihc =>
    have hd := ihd i
    cases i with
    | zero => simpa [shift] using hd
    | succ j => simp [shift]; have hc := ihc j; omega

-- Exact nonnegative expansion as shifted Hilbert functions, without CM.
-- A pair (m,d) denotes the series z^d/(1-z)^m.
def termSum (i : Nat) (terms : List (Nat × Nat)) : Int :=
  (terms.map (fun p => term p.1 i p.2)).sum

def shifted (ts : List (Nat × Nat)) : List (Nat × Nat) :=
  ts.map (fun p => (p.1,p.2+1))

def correctionTerms {m ds h} : DCTree m ds h → List (Nat × Nat)
  | .free => []
  | .loop m ds => ds.map (fun d => (m,d))
  | .coloop t => correctionTerms t
  | @DCTree.ordinary m _ _ _ extra _ _ _ td tc =>
    correctionTerms td ++ shifted (correctionTerms tc) ++ extra.map (fun d => (m+1,d))

theorem termSum_append (i : Nat) (a b : List (Nat × Nat)) :
    termSum i (a++b) = termSum i a + termSum i b := by
  simp [termSum,List.sum_append]

theorem termSum_mass (m i : Nat) (ds : List Nat) :
    termSum i (ds.map (fun d => (m,d))) = mass m i ds := by
  simp [termSum,mass,List.map_map,Function.comp_def]

theorem termSum_shift (i : Nat) (ts : List (Nat × Nat)) :
    termSum i (shifted ts) = shift (fun i => termSum i ts) i := by
  cases i with
  | zero => induction ts <;> simp_all [termSum,shifted,term,shift]
  | succ i =>
    induction ts with
    | nil => simp [termSum,shifted,shift]
    | cons p ps ih =>
      simp [termSum,shifted,shift] at ih ⊢
      have h := term_succ p.1 (i+1) p.2
      simp [shift] at h
      omega

theorem exact_correction {m ds h} (tr : DCTree m ds h) (i : Nat) :
    h i - lower m ds i = termSum i (correctionTerms tr) := by
  induction tr generalizing i with
  | free => simp [lower,mass,termSum,correctionTerms]
  | loop m ds =>
    rw [correctionTerms,termSum_mass]
    have he := mass_append m i [0] ds
    have hz : mass m i [0] = H m i := by simp [mass,term]
    change 0 - (H m i - mass m i (0::ds)) = mass m i ds
    change mass m i (0::ds) = mass m i [0] + mass m i ds at he
    omega
  | coloop _ ih => exact ih i
  | @ordinary m cd ce cc extra hd hc hp td tc ihd ihc =>
    rw [correctionTerms,termSum_append,termSum_append,termSum_shift,termSum_mass]
    have he := lower_step m i cd ce cc extra hp
    have hd' := ihd i
    have hc' : shift hc i - shift (lower (m+1) cc) i =
        shift (fun i => termSum i (correctionTerms tc)) i := by
      cases i with
      | zero => simp [shift]
      | succ j => simp [shift]; exact ihc j
    change hd i + shift hc i - lower (m+1) (cd++ce) i = _
    omega

#print axioms exact_correction
#print axioms H_nonneg
#print axioms term_pascal
#print axioms mass_pascal
#print axioms mass_shift
#print axioms lower_step
#print axioms lower_step_le
#print axioms loop_bound
#print axioms tree_bound
#print axioms tree_nonnegative
end DW38
