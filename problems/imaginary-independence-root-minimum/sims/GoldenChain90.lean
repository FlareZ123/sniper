import Std

namespace GoldenChain90

structure R where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def zero : R := ⟨0,0,0,0⟩
def inv : R := ⟨-4,6,-3,1⟩
def one : R := ⟨1,0,0,0⟩
def mulY (r : R) : R := ⟨-5*r.d, r.a+10*r.d, r.b-9*r.d, r.c+4*r.d⟩
def subDigit (r : R) (c : Nat) : R := ⟨r.a-c,r.b,r.c,r.d⟩
def divDigit (r : R) (c : Nat) : R :=
  let k := ((c : Int)-r.a)/5
  ⟨r.b-10*k,r.c+9*k,r.d-4*k,k⟩
def congruent (r : R) (c : Nat) : Prop := (c : Int) % 5 = r.a % 5

theorem digit_exact (r : R) (c : Nat) (hc : congruent r c) :
    mulY (divDigit r c) = subDigit r c := by
  cases r with | mk a b d e =>
  simp [mulY,divDigit,subDigit,congruent] at *
  omega

theorem mulY_inj {p q : R} (h : mulY p = mulY q) : p = q := by
  cases p; cases q
  simp [mulY] at h ⊢
  omega

theorem next_necessary (r q : R) (c : Nat) (h : mulY q = subDigit r c) :
    congruent r c ∧ q = divDigit r c := by
  have hc : congruent r c := by
    have ha := congrArg R.a h
    simp [mulY,subDigit,congruent] at *
    omega
  exact ⟨hc, mulY_inj (h.trans (digit_exact r c hc).symm)⟩

def target : Nat → R
| 0 => inv
| n+1 => mulY (target n)

def eval : List Nat → R
| [] => zero
| c::cs => let r := mulY (eval cs); ⟨r.a+c,r.b,r.c,r.d⟩

theorem eval_step (c : Nat) (cs : List Nat) (r : R) (h : eval (c::cs) = r) :
    congruent r c ∧ eval cs = divDigit r c := by
  apply next_necessary
  subst r
  cases he : mulY (eval cs)
  simp [eval,subDigit,he]

def nextJ (h j c : Nat) : Nat := if j=h ∧ c>0 then j+1 else j

theorem prefix_cost_monotone (h j m c t : Nat) :
    2*m+t-j ≤ 2*(m+c)+t-nextJ h j c := by
  unfold nextJ
  split <;> omega

theorem prefix_run_le (h j m c : Nat) (hj : j≤m) : nextJ h j c≤m+c := by
  unfold nextJ
  split <;> omega

theorem inv_identity : subDigit inv 0 = ⟨(mulY inv).a+1,(mulY inv).b,(mulY inv).c,(mulY inv).d⟩ := by decide

def feasible (L t h m j : Nat) (r : R) (c : Nat) : Bool :=
  decide ((h=0 ∨ t≤h) → c>0) &&
  decide (m+c ≤ L/2) &&
  decide (2*(m+c)+t ≤ L+nextJ h j c) &&
  decide ((c : Int) % 5 = r.a % 5)

def candidates (L m : Nat) (r : R) : List Nat :=
  (List.range ((L/2-m)/5+1)).map fun k => (r.a % 5).toNat + 5*k

def search (L t : Nat) : Nat → Nat → Nat → Nat → R → Bool
| 0, _, m, _, r => decide (r=zero ∧ m>0)
| fuel+1, h, m, j, r =>
  if r=zero ∧ m>0 then true
  else (candidates L m r).any fun c =>
    feasible L t h m j r c && search L t fuel (h+1) (m+c) (nextJ h j c) (divDigit r c)

inductive Path (L t : Nat) : Nat → Nat → Nat → Nat → R → Prop where
| stop {fuel h m j} : m>0 → Path L t fuel h m j zero
| step {fuel h m j r c} : feasible L t h m j r c = true →
    Path L t fuel (h+1) (m+c) (nextJ h j c) (divDigit r c) →
    Path L t (fuel+1) h m j r

theorem search_complete (L t fuel h m j : Nat) (r : R)
    (hp : Path L t fuel h m j r) : search L t fuel h m j r = true := by
  induction hp with
  | @stop fuel h m j hm => cases fuel <;> simp [search,hm]
  | @step fuel h m j r c hc hp ih =>
    rw [search]
    split
    · rfl
    · apply List.any_eq_true.mpr
      refine ⟨c, ?_, ?_⟩
      · simp [candidates]
        simp [feasible] at hc
        refine ⟨c/5, ?_, ?_⟩ <;> omega
      · simp [hc,ih]

def noPaths (L : Nat) : Bool :=
  (List.range L).all fun t => t==0 || !(search L t L 0 0 0 (target t))

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem noPaths26 : noPaths 26 = true := by decide

set_option maxHeartbeats 0 in
theorem noPaths127 : noPaths 127 = true := by native_decide

theorem witness : eval [5,15,14,11,0,0,1,11,3] = target 12 := by decide

theorem noPath127 (t : Nat) (ht : 0<t) (ht' : t<127) :
    ¬ Path 127 t 127 0 0 0 (target t) := by
  intro hp
  have h := List.all_eq_true.mp noPaths127 t (List.mem_range.mpr ht')
  simp [Nat.ne_of_gt ht] at h
  have h' := search_complete 127 t 127 0 0 0 (target t) hp
  simp [h'] at h

#print axioms digit_exact
#print axioms search_complete
#print axioms prefix_cost_monotone
#print axioms eval_step
#print axioms inv_identity
#print axioms noPaths26
#print axioms noPath127
#print axioms witness

end GoldenChain90
