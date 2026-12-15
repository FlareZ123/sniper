import Std

namespace ProfileCollision84

/-- Integer query coordinates are partitioned at floor(crossing)+1. -/
theorem left_of_cut (d z : Int) : z < d / 2 + 1 ↔ 2*z ≤ d := by omega

theorem right_of_cut (d z : Int) : d / 2 + 1 ≤ z ↔ d < 2*z := by omega

/-- With one reference mark, a query's normalized slopes have one sign. -/
theorem normalized_slope (a a₀ : Int) (ha : a = 1 ∨ a = -1)
    (h₀ : a₀ = 1 ∨ a₀ = -1) : a - a₀ = 0 ∨ a - a₀ = -2*a₀ := by
  rcases ha with h | h <;> rcases h₀ with h' | h' <;> omega

/-- Each column may be reflected, making its coefficients binary. -/
theorem signed_binary (a a₀ x : Int) (ha : a = 1 ∨ a = -1)
    (h₀ : a₀ = 1 ∨ a₀ = -1) : ∃ e : Int, (e = 0 ∨ e = 1) ∧
      (a-a₀)*x = 2*(e*(-a₀*x)) := by
  rcases ha with rfl | rfl <;> rcases h₀ with rfl | rfl
  · exact ⟨0, Or.inl rfl, by simp⟩
  · exact ⟨1, Or.inr rfl, by omega⟩
  · exact ⟨1, Or.inr rfl, by omega⟩
  · exact ⟨0, Or.inl rfl, by simp⟩

theorem even_rhs (r u v : Int) : 2*u + 2*v = r ↔ r % 2 = 0 ∧ u+v = r/2 := by omega

def fits (l h x : Int) : Prop := l ≤ x ∧ x ≤ h

theorem reflected_box (l h x : Int) : fits l h x ↔ fits (-h) (-l) (-x) := by
  unfold fits; omega

/-- A sum of two integer intervals is the full integer interval of sums. -/
theorem sum_box (l h L H k : Int) (hl : l ≤ h) (hL : L ≤ H) :
    (∃ x y : Int, fits l h x ∧ fits L H y ∧ x+y=k) ↔ l+L ≤ k ∧ k ≤ h+H := by
  constructor
  · rintro ⟨x,y,hx,hy,he⟩
    unfold fits at hx hy; omega
  · intro hk
    let x := max l (k-H)
    refine ⟨x,k-x,?_,?_,by omega⟩ <;> unfold fits <;> dsimp [x] <;> omega

inductive Kind where
  | zero | left | right | sum
  deriving DecidableEq, Repr

structure Row where
  kind : Kind
  rhs : Int
  deriving Repr

structure State where
  left : Option Int := none
  right : Option Int := none
  sum : Option Int := none
  deriving Repr

def ok (v : Int) (o : Option Int) : Prop := match o with
  | none => True
  | some a => v = a

def accepts (s : State) (x y : Int) : Prop :=
  ok x s.left ∧ ok y s.right ∧ ok (x+y) s.sum

def rowAccepts (r : Row) (x y : Int) : Prop :=
  (match r.kind with
  | .zero => 0
  | .left => x
  | .right => y
  | .sum => x+y) = r.rhs

def put (o : Option Int) (v : Int) : Option (Option Int) := match o with
  | none => some (some v)
  | some a => if a = v then some (some a) else none

def outAccepts (s : Option State) (x y : Int) : Prop := match s with
  | none => False
  | some t => accepts t x y

def step (s : State) (r : Row) : Option State := match r.kind with
  | .zero => if r.rhs = 0 then some s else none
  | .left => (put s.left r.rhs).map (fun p => {s with left := p})
  | .right => (put s.right r.rhs).map (fun p => {s with right := p})
  | .sum => (put s.sum r.rhs).map (fun p => {s with sum := p})

theorem step_correct (s : State) (r : Row) (x y : Int) :
    outAccepts (step s r) x y ↔ accepts s x y ∧ rowAccepts r x y := by
  rcases s with ⟨a,b,c⟩
  rcases r with ⟨k,v⟩
  cases k
  · simp [step, outAccepts, rowAccepts, accepts]
    split <;> simp_all [Eq.comm]
  · cases a with
    | none => simp [step, put, outAccepts, accepts, rowAccepts, ok]; grind
    | some a => by_cases h : a=v <;> simp [step, put, h, outAccepts, accepts, rowAccepts, ok] <;> grind
  · cases b with
    | none => simp [step, put, outAccepts, accepts, rowAccepts, ok]; grind
    | some b => by_cases h : b=v <;> simp [step, put, h, outAccepts, accepts, rowAccepts, ok] <;> grind
  · cases c with
    | none => simp [step, put, outAccepts, accepts, rowAccepts, ok]; grind
    | some c => by_cases h : c=v <;> simp [step, put, h, outAccepts, accepts, rowAccepts, ok] <;> grind

def scan : State → List Row → Option State
  | s, [] => some s
  | s, r::rs => (step s r).bind (fun t => scan t rs)

def allRows (rs : List Row) (x y : Int) : Prop := ∀ r ∈ rs, rowAccepts r x y

theorem scan_correct (rs : List Row) (s : State) (x y : Int) :
    outAccepts (scan s rs) x y ↔ accepts s x y ∧ allRows rs x y := by
  induction rs generalizing s with
  | nil => simp [scan, outAccepts, allRows]
  | cons r rs ih =>
    have hstep := step_correct s r x y
    cases hs : step s r with
    | none =>
      have hn : False ↔ accepts s x y ∧ rowAccepts r x y := by simpa [hs, outAccepts] using hstep
      simp only [scan, hs, Option.bind_none, outAccepts, allRows, List.mem_cons]
      constructor
      · exact False.elim
      · rintro ⟨ha,hr⟩
        exact hn.mpr ⟨ha, hr r (Or.inl rfl)⟩
    | some t =>
      have ht : accepts t x y ↔ accepts s x y ∧ rowAccepts r x y := by simpa [hs, outAccepts] using hstep
      simp only [scan, hs, Option.bind_some, ih, ht, allRows, List.mem_cons]
      constructor
      · rintro ⟨⟨ha,hr⟩,hrs⟩
        refine ⟨ha,?_⟩
        intro q hq
        rcases hq with hq | hq
        · subst q; exact hr
        · exact hrs q hq
      · rintro ⟨ha,hrs⟩
        exact ⟨⟨ha,hrs r (Or.inl rfl)⟩,fun q hq => hrs q (Or.inr hq)⟩

/-- Constant-size box feasibility after consistency of the three row kinds. -/
def boxOK (s : State) (l h L H : Int) : Prop :=
  match s.left,s.right,s.sum with
  | none,none,none => True
  | none,none,some k => l+L ≤ k ∧ k ≤ h+H
  | none,some b,none => fits L H b
  | none,some b,some k => fits L H b ∧ fits l h (k-b)
  | some a,none,none => fits l h a
  | some a,none,some k => fits l h a ∧ fits L H (k-a)
  | some a,some b,none => fits l h a ∧ fits L H b
  | some a,some b,some k => fits l h a ∧ fits L H b ∧ a+b=k

theorem boxOK_correct (s : State) (l h L H : Int) (hl : l≤h) (hL : L≤H) :
    (∃ x y : Int, fits l h x ∧ fits L H y ∧ accepts s x y) ↔ boxOK s l h L H := by
  rcases s with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> simp only [boxOK, accepts, ok, true_and, and_true]
  · exact ⟨fun _ => trivial, fun _ => ⟨l,L,⟨Int.le_refl _,hl⟩,⟨Int.le_refl _,hL⟩⟩⟩
  · exact sum_box l h L H _ hl hL
  · constructor
    · rintro ⟨x,y,hx,hy,rfl⟩; exact hy
    · intro hy; exact ⟨l,_,⟨Int.le_refl _,hl⟩,hy,rfl⟩
  · constructor
    · rintro ⟨x,y,hx,hy,rfl,hxy⟩; exact ⟨hy,by unfold fits at *; omega⟩
    · rintro ⟨hy,hx⟩; exact ⟨_,_,hx,hy,rfl,by omega⟩
  · constructor
    · rintro ⟨x,y,hx,hy,rfl⟩; exact hx
    · intro hx; exact ⟨_,L,hx,⟨Int.le_refl _,hL⟩,rfl⟩
  · constructor
    · rintro ⟨x,y,hx,hy,rfl,hxy⟩; exact ⟨hx,by unfold fits at *; omega⟩
    · rintro ⟨hx,hy⟩; exact ⟨_,_,hx,hy,rfl,by omega⟩
  · constructor
    · rintro ⟨x,y,hx,hy,rfl,rfl⟩; exact ⟨hx,hy⟩
    · rintro ⟨hx,hy⟩; exact ⟨_,_,hx,hy,rfl,rfl⟩
  · constructor
    · rintro ⟨x,y,hx,hy,rfl,rfl,hxy⟩; exact ⟨hx,hy,hxy⟩
    · rintro ⟨hx,hy,hxy⟩; exact ⟨_,_,hx,hy,rfl,rfl,hxy⟩

/-- Full collision certificate for an arbitrary number of binary rows. -/
theorem collision_iff (rs : List Row) (l h L H : Int) (hl : l≤h) (hL : L≤H) :
    (∃ x y : Int, fits l h x ∧ fits L H y ∧ allRows rs x y) ↔
      match scan {} rs with
      | none => False
      | some s => boxOK s l h L H := by
  have hscan (x y : Int) := scan_correct rs {} x y
  simp [accepts, ok] at hscan
  cases hs : scan {} rs with
  | none =>
    simp [hs, outAccepts] at hscan
    constructor
    · rintro ⟨x,y,_,_,hr⟩; exact hscan x y hr
    · exact False.elim
  | some s =>
    simp [hs, outAccepts] at hscan
    change (∃ x y : Int, fits l h x ∧ fits L H y ∧ allRows rs x y) ↔ boxOK s l h L H
    rw [← boxOK_correct s l h L H hl hL]
    simp only [hscan]

#print axioms left_of_cut
#print axioms right_of_cut
#print axioms normalized_slope
#print axioms signed_binary
#print axioms even_rhs
#print axioms reflected_box
#print axioms sum_box
#print axioms step_correct
#print axioms scan_correct
#print axioms boxOK_correct
#print axioms collision_iff
end ProfileCollision84
