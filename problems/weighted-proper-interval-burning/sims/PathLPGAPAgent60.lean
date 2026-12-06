import Std

/-! Core certificate for the explicit square-root integrality gap of the
weighted interval-partition burning LP.  No external packages. -/
namespace PathLPGAPAgent60

def bit : Bool → Nat | false => 0 | true => 1

def ones : List Bool → Nat
  | [] => 0
  | a::as => bit a + ones as

def zeroFrom (p : Bool) : List Bool → Nat
  | [] => if p then 0 else 1
  | a::as => (if p || a then 0 else 1) + zeroFrom a as

def twoFrom (p : Bool) : List Bool → Nat
  | [] => 0
  | a::as => (if p && a then 1 else 0) + twoFrom a as

def defectFrom (p : Bool) : List Bool → Nat
  | [] => 0
  | a::as => (if p == a then 1 else 0) + defectFrom a as

def defects : List Bool → Nat
  | [] => 0
  | a::as => defectFrom a as

theorem singleton_balance (p : Bool) (xs : List Bool) :
    zeroFrom p xs + 2*ones xs + bit p = xs.length+1+twoFrom p xs := by
  induction xs generalizing p with
  | nil => cases p <;> decide
  | cons a as ih =>
    have h := ih a
    cases p <;> cases a <;> simp [zeroFrom,ones,bit,twoFrom] at * <;> omega

theorem defect_upper (p : Bool) (xs : List Bool) :
    defectFrom p xs ≤ zeroFrom p xs + twoFrom p xs := by
  induction xs generalizing p with
  | nil => cases p <;> decide
  | cons a as ih =>
    have h := ih a
    cases p <;> cases a <;> simp [defectFrom,zeroFrom,twoFrom] at * <;> omega

theorem defects_le_from (p : Bool) (xs : List Bool) : defects xs ≤ defectFrom p xs := by
  cases xs with
  | nil => simp [defects,defectFrom]
  | cons a as => simp [defects,defectFrom]

abbrev Pair := Bool × Bool
abbrev Block := List Pair

def flat : List Pair → List Bool
  | [] => []
  | (a,b)::ps => a::b::flat ps

def twisted : List Pair → List Bool
  | [] => []
  | (a,b)::ps => a::(!b)::twisted ps

def changesFrom (p : Bool) : List Bool → Nat
  | [] => 0
  | a::as => (if p == a then 0 else 1) + changesFrom a as

def changes : List Bool → Nat
  | [] => 0
  | a::as => changesFrom a as

theorem twist_from (p : Bool) (ps : List Pair) :
    changesFrom (!p) (twisted ps) = defectFrom p (flat ps) := by
  induction ps generalizing p with
  | nil => rfl
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    have h := ih b
    cases p <;> cases a <;> cases b <;>
      simp [twisted,flat,changesFrom,defectFrom] at * <;> omega

theorem twist (ps : List Pair) : changes (twisted ps) = defects (flat ps) := by
  cases ps with
  | nil => rfl
  | cons ab ps =>
    rcases ab with ⟨a,b⟩
    have h := twist_from b ps
    cases a <;> cases b <;> simp [twisted,flat,changes,defects,changesFrom,defectFrom] at * <;> omega

theorem changesFrom_triangle (p q : Bool) (xs : List Bool) :
    changesFrom p xs ≤ (if p == q then 0 else 1) + changesFrom q xs := by
  cases xs with
  | nil => simp [changesFrom]
  | cons a as => cases p <;> cases q <;> cases a <;> simp [changesFrom] <;> omega

theorem changes_le_from (p : Bool) (xs : List Bool) : changes xs ≤ changesFrom p xs := by
  cases xs with
  | nil => simp [changes,changesFrom]
  | cons a as => simp [changes,changesFrom]

theorem changesFrom_sublist {xs ys : List Bool} (h : xs.Sublist ys) (p : Bool) :
    changesFrom p xs ≤ changesFrom p ys := by
  induction h generalizing p with
  | slnil => simp [changesFrom]
  | @cons l1 l2 a h ih =>
    have h1 := ih a
    have h2 := changesFrom_triangle p a l1
    simp only [changesFrom]
    omega
  | cons_cons a h ih =>
    simp only [changesFrom]
    have h1 := ih a
    omega

theorem changes_sublist {xs ys : List Bool} (h : xs.Sublist ys) : changes xs ≤ changes ys := by
  induction h with
  | slnil => simp [changes]
  | cons a h ih => exact Nat.le_trans ih (changes_le_from a _)
  | cons_cons a h ih => exact changesFrom_sublist h a

theorem twisted_append (ps qs : List Pair) : twisted (ps++qs)=twisted ps++twisted qs := by
  induction ps with
  | nil => rfl
  | cons ab ps ih => rcases ab with ⟨a,b⟩; simp [twisted,ih]

def alternating (p : Bool) : Nat → List Bool
  | 0 => []
  | n+1 => p :: alternating (!p) n

theorem alt_from (p : Bool) (n : Nat) : changesFrom (!p) (alternating p n) = n := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih =>
    have h := ih (!p)
    cases p <;> simp [alternating,changesFrom] at * <;> omega

theorem alt_changes (p : Bool) (n : Nat) : changes (alternating p (n+1)) = n := by
  have h := alt_from (!p) n
  cases p <;> simpa [alternating,changes] using h

def low (p : Bool) (ab : Pair) : Bool := if p then ab.1 else ab.2

def high (p : Bool) (ab : Pair) : Bool := if p then ab.2 else ab.1

def lowCount (p : Bool) : Block → Nat
  | [] => 0
  | ab::ps => bit (low p ab) + lowCount p ps

def highCount (p : Bool) : Block → Nat
  | [] => 0
  | ab::ps => bit (high p ab) + highCount p ps

def missing : List Pair → Nat
  | [] => 0
  | (a,b)::ps => (if a || b then 0 else 1)+missing ps

theorem missing_bound (p : Bool) (ps : List Pair) : missing ps ≤ zeroFrom p (flat ps) := by
  induction ps generalizing p with
  | nil => cases p <;> decide
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    have h := ih b
    cases p <;> cases a <;> cases b <;> simp [missing,flat,zeroFrom] at * <;> omega

theorem block_pair_bound (ps : List Pair) : ps.length ≤ ones (flat ps)+missing ps := by
  induction ps with
  | nil => decide
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    cases a <;> cases b <;> simp [flat,ones,missing,bit] at * <;> omega

theorem low_high (p : Bool) (ps : List Pair) : lowCount p ps + highCount p ps = ones (flat ps) := by
  induction ps with
  | nil => rfl
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    cases p <;> cases a <;> cases b <;> simp [lowCount,highCount,low,high,flat,ones,bit] at * <;> omega

theorem low_mem_twisted (p : Bool) (ps : List Pair) (h : 0 < lowCount p ps) : p ∈ twisted ps := by
  induction ps with
  | nil => simp [lowCount] at h
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    cases p <;> cases a <;> cases b <;> simp [lowCount,low,bit,twisted] at * <;> first | trivial | exact ih (by omega)

def allLow : Bool → List Block → Prop
  | _, [] => True
  | p, b::bs => 0 < lowCount p b ∧ allLow (!p) bs

theorem select_alternating (p : Bool) (bs : List Block) (h : allLow p bs) :
    (alternating p bs.length).Sublist (twisted bs.flatten) := by
  induction bs generalizing p with
  | nil => exact List.Sublist.slnil
  | cons b bs ih =>
    have h1 : [p].Sublist (twisted b) := List.singleton_sublist.mpr (low_mem_twisted p b h.1)
    have h2 := ih (!p) h.2
    have hh := h1.append h2
    simpa [alternating,twisted_append] using hh

theorem alternation_defects (p : Bool) (bs : List Block) (h : allLow p bs) :
    bs.length ≤ defects (flat bs.flatten)+1 := by
  cases bs with
  | nil => simp
  | cons b bs =>
    have h1 := changes_sublist (select_alternating p (b::bs) h)
    rw [twist, List.length_cons, alt_changes] at h1
    simp only [List.length_cons]
    omega

theorem flat_append (ps qs : List Pair) : flat (ps++qs)=flat ps++flat qs := by
  induction ps with
  | nil => rfl
  | cons ab ps ih => rcases ab with ⟨a,b⟩; simp [flat,ih]

theorem ones_append (xs ys : List Bool) : ones (xs++ys)=ones xs+ones ys := by
  induction xs with
  | nil => simp [ones]
  | cons x xs ih => simp [ones,ih,Nat.add_assoc]

theorem missing_append (ps qs : List Pair) : missing (ps++qs)=missing ps+missing qs := by
  induction ps with
  | nil => simp [missing]
  | cons ab ps ih => rcases ab with ⟨a,b⟩; simp [missing,ih,Nat.add_assoc]

theorem flat_length (ps : List Pair) : (flat ps).length=2*ps.length := by
  induction ps with
  | nil => rfl
  | cons ab ps ih => rcases ab with ⟨a,b⟩; simp [flat,ih]; omega

theorem blocks_length (R : Nat) (bs : List Block) (h : ∀ b ∈ bs, b.length=R) :
    bs.flatten.length=R*bs.length := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp [hb,ht,Nat.mul_succ,Nat.add_comm]

-- The high-slot inequality for each suffix is written without subtraction:
-- at block j, high bits there plus ALL active bits in later blocks must fit
-- R*(remaining blocks)-R/2+C distinct slots.  R=4C+4 is even.
def suffixOK (R C : Nat) : Bool → List Block → Prop
  | _, [] => True
  | p,b::bs => highCount p b + ones (flat bs.flatten) + R/2 ≤ R*(bs.length+1)+C ∧
      suffixOK R C (!p) bs

theorem suffix_forces_low (R C : Nat) (p : Bool) (bs : List Block)
    (hR : 2*C+1 < R/2) (hl : ∀ b ∈ bs, b.length=R)
    (hm : missing bs.flatten ≤ C+1) (hs : suffixOK R C p bs) : allLow p bs := by
  induction bs generalizing p with
  | nil => trivial
  | cons b bs ih =>
    have hb := hl b (by simp)
    have ht : ∀ b ∈ bs, b.length=R := fun b hb => hl b (by simp [hb])
    have hlen := blocks_length R bs ht
    have hmiss : missing b + missing bs.flatten ≤ C+1 := by
      simpa only [List.flatten_cons,missing_append] using hm
    have h1 := block_pair_bound b
    have h2 := block_pair_bound bs.flatten
    have h3 := low_high p b
    have hcap := hs.1
    rw [Nat.mul_add,Nat.mul_one] at hcap
    refine ⟨?_,ih (!p) ht (by omega) hs.2⟩
    by_cases h : 0 < lowCount p b
    · exact h
    · omega

-- Main no-budget certificate for arbitrary bit assignments.  The graph
-- forces these three hypotheses on every cover at horizon B+C.
theorem explicit_gap_no_cover (C : Nat) (bs : List Block)
    (hM : bs.length=4*C+3) (hR : ∀ b ∈ bs, b.length=4*C+4)
    (hP : zeroFrom false (flat bs.flatten)≤1+C)
    (hA : ones (flat bs.flatten)≤bs.flatten.length+C)
    (hs : suffixOK (4*C+4) C true bs) : False := by
  have hbal := singleton_balance false (flat bs.flatten)
  rw [flat_length] at hbal
  simp only [bit,Nat.add_zero] at hbal
  have hz : twoFrom false (flat bs.flatten)≤3*C := by omega
  have hd := Nat.le_trans (defects_le_from false (flat bs.flatten)) (defect_upper false (flat bs.flatten))
  have hm : missing bs.flatten ≤ C+1 := by
    have h := Nat.le_trans (missing_bound false bs.flatten) hP
    omega
  have hlo := suffix_forces_low (4*C+4) C true bs (by omega) hR hm hs
  have halt := alternation_defects true bs hlo
  omega

-- Half-integral load certificate: a block of R slots with R/2 high slots
-- receives R low-threshold and R high-threshold jobs over the two globally
-- alternating partitions. At an offset s its expected suffix demand is
-- R (s=0), R/2 (1<=s<=R/2), or zero. The following is the doubled load.
def doubledBlockLoad (R s : Nat) : Nat := if s=0 then 2*R else if s≤R/2 then R else 0

theorem half_load (R s : Nat) (hs : s<R) : doubledBlockLoad R s + 2*s ≤ 2*R := by
  unfold doubledBlockLoad
  split <;> rename_i h
  · omega
  · split <;> omega

theorem half_suffix (R later s : Nat) (hs : s<R) :
    2*R*later + doubledBlockLoad R s + 2*s ≤ 2*(R*(later+1)) := by
  have h := half_load R s hs
  rw [Nat.mul_succ,Nat.mul_add]
  rw [← Nat.mul_assoc]
  omega

-- At radius r less than every heavy weight, a path walk cannot leave a
-- heavy vertex; starting at a connector it can take at most one edge.
def adj (u v : Nat) : Prop := u+1=v ∨ v+1=u

def heavy (v : Nat) : Prop := v%2=0

def delay (W : Nat) (d : Nat → Nat) (v : Nat) : Nat := if v%2=0 then W else d v

inductive WalkCost (W : Nat) (d : Nat → Nat) : Nat → Nat → Nat → Prop where
  | nil (u) : WalkCost W d u u 0
  | cons {u v z c} : adj u v → WalkCost W d v z c → WalkCost W d u z (delay W d u+c)

theorem heavy_walk {W : Nat} {d : Nat → Nat} {u z c : Nat}
    (hw : heavy u) (hp : WalkCost W d u z c) (hc : c<W) : u=z := by
  cases hp with
  | nil => rfl
  | cons ha hp => unfold heavy at hw; simp [delay,hw] at hc; omega

theorem ball_exact {W : Nat} {d : Nat → Nat} {u z r : Nat} (hr : r<W) :
    (∃ c≤r, WalkCost W d u z c) ↔ u=z ∨ (¬heavy u ∧ adj u z ∧ d u≤r) := by
  constructor
  · rintro ⟨c,hc,hp⟩
    cases hp with
    | nil => exact Or.inl rfl
    | @cons u v z c ha hp =>
      have hn : ¬heavy u := by
        intro hh; unfold heavy at hh; simp [delay,hh] at hc; omega
      have hv : heavy v := by
        unfold heavy at *; unfold adj at ha; omega
      have ht : c<W := by omega
      have he := heavy_walk hv hp ht
      subst z
      refine Or.inr ⟨hn,ha,?_⟩
      unfold heavy at hn
      simp [delay,hn] at hc
      omega
  · rintro (rfl | ⟨hn,ha,hd⟩)
    · exact ⟨0,by omega,WalkCost.nil _⟩
    · unfold heavy at hn
      refine ⟨delay W d u,?_,?_⟩
      · simpa [delay,hn] using hd
      · simpa using WalkCost.cons ha (WalkCost.nil z)

theorem square_size (C : Nat) : 4*((4*C+3)*(4*C+4))+1=(8*C+7)^2 := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_add, Nat.add_mul,
    Nat.mul_assoc, Nat.mul_left_comm C 4 C, Nat.mul_left_comm C 8 C]
  omega

-- A rational mixture is represented by nonnegative integer multiplicities
-- and a common positive denominator.  The scaled balances forbid b<B.
theorem no_smaller_fractional (T s D P A Z : Nat) (hs : 0<s) (hD : 0<D)
    (hp : P+D*s≤D) (ha : A+D*s≤D*T)
    (hb : P+2*A=D*(2*T+1)+Z) : False := by
  have hpos : 0<D*s := Nat.mul_pos hD hs
  simp only [Nat.mul_add,Nat.mul_one] at hb
  have he : D*(2*T)=2*(D*T) := by simp [Nat.mul_left_comm]
  rw [he] at hb
  omega

#print axioms square_size
#print axioms no_smaller_fractional
#print axioms explicit_gap_no_cover
#print axioms half_suffix
#print axioms ball_exact
#print axioms alternation_defects

end PathLPGAPAgent60
