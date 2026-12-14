import Std

namespace SharpInterleaving19

-- All bilinear quantities in the word calculation live in F_2.
def add (a b : Bool) : Bool := xor a b
def mul (a b : Bool) : Bool := a && b

-- Two zero-total cyclic words iX, iY have beta(X)=beta(Y)=beta(i)
-- and gamma(X)=gamma(Y)=gamma(i).  Replacing i in U i V by X Y i
-- preserves its two totals.  Its new internal cross term differs from
-- the old two cyclic cross terms by gamma(i) beta(i).
theorem tripleMergeTotals (b c : Bool) :
    add (add b b) b = b ∧ add (add c c) c = c := by
  cases b <;> cases c <;> decide

theorem tripleMergeDiagonal (b c : Bool) :
    add (add (mul c b) (mul c b))
      (add (mul c b) (mul c (add b b))) = mul c b := by
  cases b <;> cases c <;> decide

-- A finite sum of vectors is represented by XOR of a list.
abbrev Vec (A : Type) := A → Bool

def vsum {A : Type} : List (Vec A) → Vec A
  | [] => fun _ => false
  | v :: vs => fun x => xor (v x) (vsum vs x)

def supported {A : Type} (P : A → Prop) (v : Vec A) : Prop :=
  ∀ x, ¬ P x → v x = false

def disjoint {A : Type} (P : A → Prop) (v : Vec A) : Prop :=
  ∀ x, P x → v x = false

def slice {A : Type} (P : A → Prop) [DecidablePred P] (v : Vec A) : Vec A :=
  fun x => if P x then v x else false

-- If every generator is either supported on a component or vanishes
-- on it, restriction of any sum is again a sum of the same generators.
theorem sliceSum {A : Type} (P : A → Prop) [DecidablePred P]
    (vs : List (Vec A))
    (h : ∀ v ∈ vs, supported P v ∨ disjoint P v) :
    ∃ ws : List (Vec A), (∀ w ∈ ws, w ∈ vs) ∧
      slice P (vsum vs) = vsum ws := by
  induction vs with
  | nil =>
    refine ⟨[], by simp, ?_⟩
    funext x
    by_cases hx : P x <;> simp [slice, vsum, hx]
  | cons v vs ih =>
    obtain ⟨ws, hws, heq⟩ := ih (fun w hw => h w (by simp [hw]))
    rcases h v (by simp) with hs | hd
    · refine ⟨v :: ws, ?_, ?_⟩
      · intro w hw
        simp only [List.mem_cons] at hw ⊢
        exact hw.elim Or.inl (fun h => Or.inr (hws w h))
      · funext x
        have eqx := congrFun heq x
        by_cases hx : P x
        · simpa [slice, vsum, hx] using congrArg (xor (v x)) eqx
        · have hv := hs x hx
          have hw : vsum ws x = false := by simpa [slice, hx] using eqx.symm
          simp [slice, vsum, hx, hv, hw]
    · refine ⟨ws, fun w hw => by simp [hws w hw], ?_⟩
      funext x
      have eqx := congrFun heq x
      by_cases hx : P x
      · have hv := hd x hx
        simpa [slice, vsum, hx, hv] using eqx
      · simpa [slice, hx] using eqx

-- Abstract span closed under finite XOR sums.  This is the exact
-- rank-charge obstruction: a slice of a putatively dependent column
-- equal to a forbidden unit would force that unit into the full span.
theorem forbiddenUnitSlice {A : Type} (P : A → Prop) [DecidablePred P]
    (L : Vec A → Prop) (vs : List (Vec A)) (u : Vec A)
    (hgen : ∀ v ∈ vs, L v)
    (hclosed : ∀ ws : List (Vec A), (∀ w ∈ ws, L w) → L (vsum ws))
    (hsep : ∀ v ∈ vs, supported P v ∨ disjoint P v)
    (hunit : ¬ L u) (hslice : slice P (vsum vs) = u) : False := by
  obtain ⟨ws, hws, heq⟩ := sliceSum P vs hsep
  apply hunit
  rw [← hslice, heq]
  exact hclosed ws (fun w hw => hgen w (hws w hw))

-- All counts are natural numbers; use additions to avoid truncated
-- subtraction in the hypotheses.  j is number of coordinate units,
-- t0 the unit-stage 3-way contractions, c' residual cycle count.
theorem stageZeroBound (n k rho g s j t0 cp p0 c0 : Nat)
    (he : k + c0 = 2*n + 2*s + g)
    (hmerge : p0 + t0 + cp = c0)
    (hmark : cp + j + 2*t0 ≤ 2*s)
    (hforest : rho + p0 ≤ n + g + 2*j) :
    rho + n + t0 ≤ k + j := by omega

theorem fullStageBound (n k rho g s j t0 t1 p c0 : Nat)
    (he : k + c0 = 2*n + 2*s + g)
    (hmerge : p + t0 + t1 = c0)
    (hind : t1 + j ≤ s)
    (hforest : rho + p ≤ n + g + 2*s) :
    rho + n + j ≤ k + t0 + s := by omega

theorem unitBudget (n s delta j t0 t1 p c0 : Nat)
    (hc : c0 + delta = n + s)
    (hmerge : p + t0 + t1 = c0)
    (hsize : p ≤ n) (hind : t1 + j ≤ s) :
    j ≤ delta + t0 := by omega

theorem sharpRatio (n k rho s delta g j t0 : Nat)
    (hexcess : k = n + s + delta + g)
    (h0 : rho + n + t0 ≤ k + j)
    (h1 : rho + n + j ≤ k + t0 + s)
    (hbudget : j ≤ delta + t0) :
    3*rho + 4*n ≤ 4*k := by omega

theorem refinedGap (e rho s delta a : Nat)
    (he : s + delta ≤ e)
    (h0 : rho ≤ e + a)
    (h1 : rho + a ≤ e + s)
    (ha : a ≤ delta) :
    rho ≤ e + delta ∧ 2*rho ≤ 2*e + s ∧ 3*rho ≤ 4*e := by omega

theorem exactSharpFamily (n m rho tmr inv : Nat)
    (hρ : rho = 4*m) (hlower : 3*rho + 4*n ≤ 4*tmr)
    (horder : tmr ≤ inv) (hupper : inv ≤ n + 3*m) :
    tmr = n + 3*m ∧ inv = n + 3*m := by omega

#print axioms tripleMergeTotals
#print axioms tripleMergeDiagonal
#print axioms sliceSum
#print axioms forbiddenUnitSlice
#print axioms stageZeroBound
#print axioms fullStageBound
#print axioms unitBudget
#print axioms sharpRatio
#print axioms refinedGap
#print axioms exactSharpFamily

end SharpInterleaving19
