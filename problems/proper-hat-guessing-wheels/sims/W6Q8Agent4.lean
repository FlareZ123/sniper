import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide
namespace W6Q8Agent4
abbrev Q := Fin 8
abbrev V := Fin 6
abbrev Word := V → Q
abbrev Rule := V → Q → Q → Q → Q

def prev (i : V) : V := i - 1
def next (i : V) : V := i + 1
def proper (w : Word) : Prop := ∀ i, w i ≠ w (next i)
def absent (w : Word) (h : Q) : Prop := ∀ i, w i ≠ h
def hit (g : Rule) (w : Word) (h : Q) (i : V) : Prop :=
  g i h (w (prev i)) (w (next i)) = w i
def Wins (g : Rule) : Prop :=
  ∃ hub : Word → Q, ∀ w, proper w →
    absent w (hub w) ∧ ∀ h, absent w h →
      hub w = h ∨ ∃ i, hit g w h i

theorem exists_absent (w : Word) : ∃ h : Q, absent w h := by
  classical
  by_contra hn
  have hsurj : Function.Surjective w := by
    intro h
    by_contra hnot
    apply hn
    exact ⟨h, by
      intro i hi
      exact hnot ⟨i, hi⟩⟩
  have hcard : Fintype.card Q ≤ Fintype.card V := Fintype.card_le_of_surjective w hsurj
  norm_num [Q, V] at hcard

theorem pairCriterion (g : Rule) : Wins g ↔
    ∀ w h k, proper w → absent w h → absent w k → h ≠ k →
      ∃ i, hit g w h i ∨ hit g w k i := by
  classical
  constructor
  · rintro ⟨hub, hw⟩ w h k hp hh hk hne
    apply Classical.byContradiction
    intro hn
    have H := (hw w hp).2 h hh
    have K := (hw w hp).2 k hk
    rcases H with H | ⟨i,H⟩
    · rcases K with K | ⟨i,K⟩
      · exact hne (H.symm.trans K)
      · exact hn ⟨i,Or.inr K⟩
    · exact hn ⟨i,Or.inl H⟩
  · intro H
    let Bad := fun w h => absent w h ∧ ∀ i, ¬hit g w h i
    let hub := fun w => if ex : ∃ h, Bad w h then Classical.choose ex else Classical.choose (exists_absent w)
    refine ⟨hub,?_⟩
    intro w hp
    by_cases ex : ∃ h, Bad w h
    · have hb : Bad w (Classical.choose ex) := Classical.choose_spec ex
      refine ⟨?_,?_⟩
      · simpa [hub,ex] using hb.1
      · intro h hh
        by_cases heq : h = Classical.choose ex
        · left
          simpa [hub,ex] using heq.symm
        · right
          have hne : Classical.choose ex ≠ h := Ne.symm heq
          obtain ⟨i,hi⟩ := H w (Classical.choose ex) h hp hb.1 hh hne
          rcases hi with hi | hi
          · exact False.elim (hb.2 i hi)
          · exact ⟨i,hi⟩
    · have habs : absent w (Classical.choose (exists_absent w)) := Classical.choose_spec (exists_absent w)
      refine ⟨?_,?_⟩
      · simpa [hub,ex] using habs
      · intro h hh
        by_cases hhit : ∃ i, hit g w h i
        · exact Or.inr hhit
        · exact False.elim (ex ⟨h,hh,fun i hi => hhit ⟨i,hi⟩⟩)

def legal (g : Rule) : Prop :=
  ∀ i h a b, a ≠ h → b ≠ h →
    g i h a b ≠ h ∧ g i h a b ≠ a ∧ g i h a b ≠ b

def atom (i : V) (h a b x : Q) : Nat :=
  ((((i.val*8+h.val)*8+a.val)*8+b.val)*8+x.val)

def assign (g : Rule) (n : Nat) : Bool :=
  decide (g (Fin.ofNat 6 (n/4096)) (Fin.ofNat 8 (n/512))
    (Fin.ofNat 8 (n/64)) (Fin.ofNat 8 (n/8)) = Fin.ofNat 8 n)

theorem assign_atom (g : Rule) (i : V) (h a b x : Q) :
    assign g (atom i h a b x) = decide (g i h a b = x) := by
  have A : Fin.ofNat 6 (atom i h a b x / 4096) = i := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat] <;> omega
  have B : Fin.ofNat 8 (atom i h a b x / 512) = h := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat] <;> omega
  have C : Fin.ofNat 8 (atom i h a b x / 64) = a := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat] <;> omega
  have D : Fin.ofNat 8 (atom i h a b x / 8) = b := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat] <;> omega
  have E : Fin.ofNat 8 (atom i h a b x) = x := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat] <;> omega
  simp [assign,A,B,C,D,E]

def word (n : Nat) : Word := fun i => Fin.ofNat 8 (n / 8^i.val)
def worldOK (n : Nat) (h k : Q) : Prop :=
  proper (word n) ∧ absent (word n) h ∧ absent (word n) k ∧ h ≠ k

def nums (n : Nat) (h k : Q) : List Nat :=
  (List.finRange 6).flatMap fun i =>
    [atom i h (word n (prev i)) (word n (next i)) (word n i),
     atom i k (word n (prev i)) (word n (next i)) (word n i)]

def worldClause (n : Nat) (h k : Q) : CNF.Clause Nat :=
  CNF.Clause.ofLiterals ((nums n h k).mergeSort.eraseDups.map fun x => (x,true))

def legalColors (h a b : Q) : List Q :=
  (List.finRange 8).filter fun x => x != h && x != a && x != b

def domainClause (i : V) (h a b : Q) : CNF.Clause Nat :=
  CNF.Clause.ofLiterals ((legalColors h a b).map fun x => (atom i h a b x,true))

def mutexClause (i : V) (h a b x y : Q) : CNF.Clause Nat :=
  CNF.Clause.ofLiterals [(atom i h a b y,false),(atom i h a b x,false)]

theorem world_sat (n : Nat) (h k : Q) (g : Rule)
    (hw : Wins g) (hv : worldOK n h k) :
    CNF.Clause.Sat (assign g) (worldClause n h k) := by
  obtain ⟨hp,hh,hk,hn⟩ := hv
  obtain ⟨i,hi⟩ := (pairCriterion g).mp hw (word n) h k hp hh hk hn
  rw [CNF.Clause.sat_iff_exists_mem_eq]
  rcases hi with hi | hi
  · refine ⟨(atom i h (word n (prev i)) (word n (next i)) (word n i),true),?_,?_⟩
    · change _ ∈ (worldClause n h k).literals
      rw [worldClause,CNF.Clause.literals_ofLiterals,List.mem_map]
      refine ⟨_,?_,rfl⟩
      rw [List.mem_eraseDups,List.mem_mergeSort,nums,List.mem_flatMap]
      exact ⟨i,List.mem_finRange i,by simp⟩
    · simp [assign_atom,hit] at hi ⊢
      exact hi
  · refine ⟨(atom i k (word n (prev i)) (word n (next i)) (word n i),true),?_,?_⟩
    · change _ ∈ (worldClause n h k).literals
      rw [worldClause,CNF.Clause.literals_ofLiterals,List.mem_map]
      refine ⟨_,?_,rfl⟩
      rw [List.mem_eraseDups,List.mem_mergeSort,nums,List.mem_flatMap]
      exact ⟨i,List.mem_finRange i,by simp⟩
    · simp [assign_atom,hit] at hi ⊢
      exact hi

theorem domain_sat (g : Rule) (hl : legal g) (i : V) (h a b : Q)
    (ah : a ≠ h) (bh : b ≠ h) :
    CNF.Clause.Sat (assign g) (domainClause i h a b) := by
  rw [CNF.Clause.sat_iff_exists_mem_eq]
  refine ⟨(atom i h a b (g i h a b),true),?_,?_⟩
  · change _ ∈ (domainClause i h a b).literals
    rw [domainClause,CNF.Clause.literals_ofLiterals,List.mem_map]
    refine ⟨g i h a b,?_,rfl⟩
    obtain ⟨h1,h2,h3⟩ := hl i h a b ah bh
    simp [legalColors,h1,h2,h3]
  · simp [assign_atom]

theorem mutex_sat (g : Rule) (i : V) (h a b x y : Q)
    (hne : x ≠ y) :
    CNF.Clause.Sat (assign g) (mutexClause i h a b x y) := by
  rw [CNF.Clause.sat_iff_exists_mem_eq]
  by_cases hx : g i h a b = x
  · refine ⟨(atom i h a b y,false),?_,?_⟩
    · change _ ∈ (mutexClause i h a b x y).literals
      simp [mutexClause]
    · simp [assign_atom,hx,hne]
  · refine ⟨(atom i h a b x,false),?_,?_⟩
    · change _ ∈ (mutexClause i h a b x y).literals
      simp [mutexClause]
    · simp [assign_atom,hx]

inductive Witness where
  | world (h k : Q) (n : Nat)
  | domain (i : V) (h a b : Q)
  | mutex (i : V) (h a b x y : Q)
  deriving Inhabited

def Witness.valid : Witness → Prop
  | .world h k n => worldOK n h k
  | .domain _ h a b => a ≠ h ∧ b ≠ h
  | .mutex _ _ _ _ x y => x ≠ y

instance (w : Witness) : Decidable (w.valid) := by
  cases w with
  | world h k n => unfold Witness.valid worldOK proper absent; infer_instance
  | domain => unfold Witness.valid; infer_instance
  | mutex => unfold Witness.valid; infer_instance

def Witness.clause : Witness → CNF.Clause Nat
  | .world h k n => worldClause n h k
  | .domain i h a b => domainClause i h a b
  | .mutex i h a b x y => mutexClause i h a b x y

theorem Witness.sat (g : Rule) (hw : Wins g) (hl : legal g)
    (w : Witness) (hv : w.valid) :
    CNF.Clause.Sat (assign g) (w.clause) := by
  cases w with
  | world h k n => exact world_sat n h k g hw hv
  | domain i h a b => exact domain_sat g hl i h a b hv.1 hv.2
  | mutex i h a b x y => exact mutex_sat g i h a b x y hv

def clauseOf (w : Witness) : CNF.Clause Nat := w.clause
def formula (ws : Array Witness) : CNF Nat := ⟨ws.map clauseOf⟩
def checked (ws : Array Witness) (p : Array LRAT.IntAction) : Bool :=
  ws.all (fun w => decide w.valid) && LRAT.check p (formula ws)

theorem noStrategy (ws : Array Witness) (p : Array LRAT.IntAction)
    (hc : checked ws p = true) : ¬∃ g : Rule, Wins g ∧ legal g := by
  rintro ⟨g,hw,hl⟩
  unfold checked at hc
  have H := Bool.and_eq_true_iff.mp hc
  have hu := LRAT.check_sound p (formula ws) H.2
  apply CNF.unsat_iff_not_sat.mp hu (assign g)
  rw [CNF.sat_iff_all_mem_sat]
  intro c hm
  change c ∈ (ws.map clauseOf) at hm
  have hm' : c ∈ (ws.map clauseOf).toList := by simpa using hm
  rw [Array.toList_map,List.mem_map] at hm'
  obtain ⟨w,hwmem,rfl⟩ := hm'
  have hv : w.valid := of_decide_eq_true (Array.all_eq_true_iff_forall_mem.mp H.1 w (by simpa using hwmem))
  exact Witness.sat g hw hl w hv

#print axioms pairCriterion
#print axioms noStrategy

def parseWitness (line : String) : Except String Witness := do
  let (kind::rest) := (line.splitOn " ").filter (· != "") | throw "empty witness"
  let ns ← rest.mapM fun w => match w.toNat? with
    | some n => pure n
    | none => throw s!"bad natural {w}"
  match kind,ns with
  | "w",[h,k,n] => pure (.world (Fin.ofNat 8 h) (Fin.ofNat 8 k) n)
  | "d",[i,h,a,b] => pure (.domain (Fin.ofNat 6 i) (Fin.ofNat 8 h) (Fin.ofNat 8 a) (Fin.ofNat 8 b))
  | "m",[i,h,a,b,x,y] => pure (.mutex (Fin.ofNat 6 i) (Fin.ofNat 8 h) (Fin.ofNat 8 a) (Fin.ofNat 8 b) (Fin.ofNat 8 x) (Fin.ofNat 8 y))
  | _,_ => throw s!"bad witness: {line}"

def run (stem : String) : IO Unit := do
  let ws ← IO.ofExcept (((← IO.FS.readFile (stem ++ ".wit")).splitOn "\n").filter (· != "") |>.mapM parseWitness)
  let p ← LRAT.loadLRATProof (stem ++ ".lrat")
  unless checked ws.toArray p do
    throw (IO.userError s!"witnessed LRAT rejected {stem}")
  IO.println s!"literal theorem certificate accepted: {stem}, {ws.length} witnesses, {p.size} proof actions"
end W6Q8Agent4

def main (args : List String) : IO Unit := do
  for stem in args do W6Q8Agent4.run stem
