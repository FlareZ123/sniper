import Std

/-! Literal nondeterministic failure-only parking. Any existing car may move
left to ANY free site no smaller than its own preference. The entrant must
park at the ordinary first free site as soon as one is available. The
finite exploration has an explicit unresolved leaf, so a fully closed trace
certificate proves completeness for unbounded legal relocation sequences,
without assuming a global bound on repair fuel. -/
namespace OnlineRelocation67
abbrev Car := Nat × Nat
abbrev Queue := List Car
abbrev State := Queue × Nat

def vacancies (n : Nat) (q : Queue) : List Nat :=
  (List.range' 1 n).filter (fun x => !(q.any (fun c => c.2 == x)))

def firstFree (n p : Nat) (q : Queue) : Option Nat :=
  ((vacancies n q).filter (fun x => decide (p ≤ x))).min?

def leftMoves (n : Nat) (q : Queue) : List (Nat × Nat) :=
  (vacancies n q).flatMap (fun f =>
    (q.filter (fun c => decide (c.1 ≤ f ∧ f < c.2))).map (fun c => (f,c.2)))

def move (f g : Nat) (q : Queue) : Queue :=
  q.map (fun c => if c.2 = g then (c.1,f) else c)

/-- The transition relation does not assume any policy or bound on moves. -/
inductive Insert (n p : Nat) : Queue → Queue → Nat → Prop
  | park {q : Queue} {x : Nat} : firstFree n p q = some x →
      Insert n p q ((p,x)::q) 0
  | repair {q out : Queue} {c f g : Nat} : firstFree n p q = none →
      (f,g) ∈ leftMoves n q → Insert n p (move f g q) out c →
      Insert n p q out (c+1)

inductive Run (n t : Nat) : List Nat → Queue → Queue → Nat → Prop
  | nil (q : Queue) : Run n t [] q q 0
  | cons {p : Nat} {ps : List Nat} {q mid out : Queue} {c d : Nat} :
      Insert n p q mid c → Run n t ps (mid.take t) out d →
      Run n t (p::ps) q out (c+d)

def addCost (c : Nat) (z : Option State) : Option State :=
  z.map (fun (q,d) => (q,c+d))

/-- none represents an unresolved branch, not a failed insertion. -/
def explore (n p : Nat) (q : Queue) : Nat → List (Option State)
  | 0 => [none]
  | k+1 =>
    match firstFree n p q with
    | some x => [some ((p,x)::q,0)]
    | none => (leftMoves n q).flatMap (fun (f,g) =>
        (explore n p (move f g q) k).map (addCost 1))

theorem explore_complete {n p : Nat} {q out : Queue} {c : Nat}
    (h : Insert n p q out c) (fuel : Nat) :
    none ∈ explore n p q fuel ∨ some (out,c) ∈ explore n p q fuel := by
  induction fuel generalizing q out c with
  | zero => exact Or.inl (by simp [explore])
  | succ k ih =>
    cases h with
    | park hp =>
      exact Or.inr (by simp [explore,hp])
    | @repair q out c f g hp hm hr =>
      have h' := ih hr
      rcases h' with hh | hh
      · left
        simp only [explore,hp,List.mem_flatMap]
        exact ⟨(f,g),hm,List.mem_map.mpr ⟨none,hh,rfl⟩⟩
      · right
        simp only [explore,hp,List.mem_flatMap]
        refine ⟨(f,g),hm,List.mem_map.mpr ⟨some (out,c),hh,?_⟩⟩
        simp [addCost,Nat.add_comm]

theorem explore_sound {n p fuel : Nat} {q out : Queue} {c : Nat}
    (h : some (out,c) ∈ explore n p q fuel) : Insert n p q out c := by
  induction fuel generalizing q out c with
  | zero => simp [explore] at h
  | succ k ih =>
    cases hp : firstFree n p q with
    | some x =>
      simp [explore,hp] at h
      obtain ⟨hq,hc⟩ := h
      subst out
      subst c
      exact Insert.park hp
    | none =>
      simp only [explore,hp,List.mem_flatMap] at h
      obtain ⟨⟨f,g⟩,hm,hh⟩ := h
      obtain ⟨z,hz,he⟩ := List.mem_map.mp hh
      cases z with
      | none => simp [addCost] at he
      | some a =>
        obtain ⟨out',d⟩ := a
        simp [addCost] at he
        obtain ⟨hout,hc⟩ := he
        subst out
        subst c
        simpa [Nat.add_comm] using Insert.repair hp hm (ih hz)

def exploreWord (n t fuel : Nat) : List Nat → Queue → List (Option State)
  | [],q => [some (q,0)]
  | p::ps,q => (explore n p q fuel).flatMap (fun z =>
      match z with
      | none => [none]
      | some (mid,c) => (exploreWord n t fuel ps (mid.take t)).map (addCost c))

theorem word_complete {n t : Nat} {ps : List Nat} {q out : Queue} {c : Nat}
    (h : Run n t ps q out c) (fuel : Nat) :
    none ∈ exploreWord n t fuel ps q ∨ some (out,c) ∈ exploreWord n t fuel ps q := by
  induction h with
  | nil q => exact Or.inr (by simp [exploreWord])
  | @cons p ps q mid out c d h1 h2 ih =>
    rcases explore_complete h1 fuel with hh | hh
    · left
      simp only [exploreWord,List.mem_flatMap]
      exact ⟨none,hh,by simp⟩
    · rcases ih with hu | hu
      · left
        simp only [exploreWord,List.mem_flatMap]
        exact ⟨some (mid,c),hh,List.mem_map.mpr ⟨none,hu,rfl⟩⟩
      · right
        simp only [exploreWord,List.mem_flatMap]
        exact ⟨some (mid,c),hh,List.mem_map.mpr ⟨some (out,d),hu,rfl⟩⟩

theorem word_sound {n t fuel : Nat} {ps : List Nat} {q out : Queue} {c : Nat}
    (h : some (out,c) ∈ exploreWord n t fuel ps q) : Run n t ps q out c := by
  induction ps generalizing q out c with
  | nil =>
    simp [exploreWord] at h
    obtain ⟨hq,hc⟩ := h
    subst out
    subst c
    exact Run.nil q
  | cons p ps ih =>
    simp only [exploreWord,List.mem_flatMap] at h
    obtain ⟨z,hz,hh⟩ := h
    cases z with
    | none => simp at hh
    | some a =>
      obtain ⟨mid,d⟩ := a
      obtain ⟨z',hz',he⟩ := List.mem_map.mp hh
      cases z' with
      | none => simp [addCost] at he
      | some b =>
        obtain ⟨out',e⟩ := b
        simp [addCost] at he
        obtain ⟨hout,hc⟩ := he
        subst out
        subst c
        exact Run.cons (explore_sound hz) (ih hz')

theorem run_append {n t : Nat} {u v : List Nat} {q out : Queue} {c : Nat} :
    Run n t (u++v) q out c ↔
    ∃ mid d e, Run n t u q mid d ∧ Run n t v mid out e ∧ c = d+e := by
  induction u generalizing q out c with
  | nil =>
    constructor
    · intro h
      exact ⟨q,0,c,Run.nil q,h,by simp⟩
    · rintro ⟨mid,d,e,h1,h2,hc⟩
      cases h1
      subst c
      simpa using h2
  | cons p ps ih =>
    constructor
    · intro h
      cases h with
      | @cons _ _ _ a _ x y h1 h2 =>
        obtain ⟨mid,d,e,hu,hv,he⟩ := ih.mp h2
        exact ⟨mid,x+d,e,Run.cons h1 hu,hv,by omega⟩
    · rintro ⟨mid,d,e,h1,h2,hc⟩
      cases h1 with
      | @cons _ _ _ a _ x y hh hu =>
        have hv : Run n t (ps++v) (a.take t) out (y+e) := ih.mpr ⟨mid,y,e,hu,h2,rfl⟩
        rw [show c=x+(y+e) by omega]
        exact Run.cons hh hv

def P : List Nat := [2,2,2,3]
def C : List Nat := [2,1,1,3,2,2,4]
def D : List Nat := [2,2,4,2,2,1,1,3,2,2,4]
def A : Queue := [(3,4),(2,2)]
def B : Queue := [(3,3),(2,4)]
def X : Queue := [(4,4),(2,2)]
def Y : Queue := [(4,4),(2,3)]

def Unique (w : List Nat) (q out : Queue) (c : Nat) : Prop :=
  ∀ out' c', Run 4 2 w q out' c' ↔ out'=out ∧ c'=c

theorem unique_of_closed {w : List Nat} {q out : Queue} {c : Nat}
    (h : exploreWord 4 2 3 w q = [some (out,c)]) : Unique w q out c := by
  intro out' c'
  constructor
  · intro hr
    rcases word_complete hr 3 with hu | hu
    · simp [h] at hu
    · simpa [h] using hu
  · rintro ⟨rfl,rfl⟩
    apply word_sound (fuel := 3)
    simp [h]

theorem prefix_closed : exploreWord 4 2 3 P [] = [some (A,1),some (B,1)] := by decide

theorem prefix_exact (out : Queue) (c : Nat) :
    Run 4 2 P [] out c ↔ (out=A ∨ out=B) ∧ c=1 := by
  constructor
  · intro hr
    rcases word_complete hr 3 with hu | hu
    · simp [prefix_closed] at hu
    · simp [prefix_closed] at hu
      rcases hu with ⟨hq,hc⟩ | ⟨hq,hc⟩
      · exact ⟨Or.inl hq,hc⟩
      · exact ⟨Or.inr hq,hc⟩
  · rintro ⟨h,rfl⟩
    apply word_sound (fuel := 3)
    rcases h with rfl | rfl <;> simp [prefix_closed]

theorem AC : Unique C A X 1 := unique_of_closed (by decide)
theorem BC : Unique C B Y 0 := unique_of_closed (by decide)
theorem BD : Unique D B X 2 := unique_of_closed (by decide)
theorem AD : Unique D A Y 0 := unique_of_closed (by decide)
theorem XC : Unique C X X 1 := unique_of_closed (by decide)
theorem YC : Unique C Y Y 0 := unique_of_closed (by decide)

def repeatWord (w : List Nat) : Nat → List Nat
  | 0 => []
  | k+1 => w ++ repeatWord w k

theorem unique_nil (q : Queue) : Unique [] q q 0 := by
  intro out c
  constructor
  · intro h; cases h; exact ⟨rfl,rfl⟩
  · rintro ⟨rfl,rfl⟩; exact Run.nil _

theorem unique_append {u v : List Nat} {q mid out : Queue} {c d : Nat}
    (h1 : Unique u q mid c) (h2 : Unique v mid out d) :
    Unique (u++v) q out (c+d) := by
  intro out' c'
  rw [run_append]
  constructor
  · rintro ⟨mid',x,y,hu,hv,hc⟩
    obtain ⟨rfl,rfl⟩ := (h1 mid' x).mp hu
    obtain ⟨rfl,rfl⟩ := (h2 out' y).mp hv
    exact ⟨rfl,hc⟩
  · rintro ⟨rfl,rfl⟩
    exact ⟨mid,c,d,(h1 mid c).mpr ⟨rfl,rfl⟩,(h2 _ _).mpr ⟨rfl,rfl⟩,rfl⟩

theorem repeat_X (k : Nat) : Unique (repeatWord C k) X X k := by
  induction k with
  | zero => exact unique_nil X
  | succ k ih =>
    simpa [repeatWord,Nat.add_comm] using unique_append XC ih

theorem repeat_Y (k : Nat) : Unique (repeatWord C k) Y Y 0 := by
  induction k with
  | zero => exact unique_nil Y
  | succ k ih =>
    simpa [repeatWord] using unique_append YC ih

/-- If the online rule reaches A after the common prefix, the first suffix
forces k+1 additional moves while B permits zero. -/
theorem trap_A (k : Nat) :
    Unique (C ++ repeatWord C k) A X (k+1) ∧
    Unique (C ++ repeatWord C k) B Y 0 := by
  exact ⟨by simpa [Nat.add_comm] using unique_append AC (repeat_X k),
    by simpa using unique_append BC (repeat_Y k)⟩

/-- If it reaches B, the second suffix forces k+2 moves while A permits zero. -/
theorem trap_B (k : Nat) :
    Unique (D ++ repeatWord C k) B X (k+2) ∧
    Unique (D ++ repeatWord C k) A Y 0 := by
  exact ⟨by simpa [Nat.add_comm] using unique_append BD (repeat_X k),
    by simpa using unique_append AD (repeat_Y k)⟩

/-- Both words admit exactly-one-move trajectories, and no zero-move
trajectory: every run's common prefix requires exactly one move. -/
theorem opt_one_A (k : Nat) :
    Run 4 2 (P ++ (C ++ repeatWord C k)) [] Y 1 ∧
    ∀ q c, Run 4 2 (P ++ (C ++ repeatWord C k)) [] q c → 1 ≤ c := by
  constructor
  · apply run_append.mpr
    exact ⟨B,1,0,(prefix_exact B 1).mpr ⟨Or.inr rfl,rfl⟩,
      ((trap_A k).2 Y 0).mpr ⟨rfl,rfl⟩,rfl⟩
  · intro q c h
    obtain ⟨mid,d,e,hp,_,hc⟩ := run_append.mp h
    have hd := ((prefix_exact mid d).mp hp).2
    omega

theorem opt_one_B (k : Nat) :
    Run 4 2 (P ++ (D ++ repeatWord C k)) [] Y 1 ∧
    ∀ q c, Run 4 2 (P ++ (D ++ repeatWord C k)) [] q c → 1 ≤ c := by
  constructor
  · apply run_append.mpr
    exact ⟨A,1,0,(prefix_exact A 1).mpr ⟨Or.inl rfl,rfl⟩,
      ((trap_B k).2 Y 0).mpr ⟨rfl,rfl⟩,rfl⟩
  · intro q c h
    obtain ⟨mid,d,e,hp,_,hc⟩ := run_append.mp h
    have hd := ((prefix_exact mid d).mp hp).2
    omega

#print axioms explore_complete
#print axioms explore_sound
#print axioms word_complete
#print axioms word_sound
#print axioms run_append
#print axioms prefix_exact
#print axioms trap_A
#print axioms trap_B
#print axioms opt_one_A
#print axioms opt_one_B
end OnlineRelocation67
