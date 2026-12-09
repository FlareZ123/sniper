import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide
namespace Repair
abbrev Q := Fin 8
abbrev V := Fin 7
abbrev Word := V → Q
abbrev Rule := V → Q → Q → Q → Q
abbrev Lit := Nat × Bool

def prev (i : V) : V := i - 1
def next (i : V) : V := i + 1
def proper (w : Word) : Prop := ∀ i, w i ≠ w (next i)
def absent (w : Word) (h : Q) : Prop := ∀ i, w i ≠ h
def hit (g : Rule) (w : Word) (h : Q) (i : V) : Prop := g i h (w (prev i)) (w (next i)) = w i
def Wins (g : Rule) : Prop := ∃ hub : Word → Q, ∀ w h, proper w → absent w h → hub w = h ∨ ∃ i, hit g w h i

theorem pairCriterion (g : Rule) : Wins g ↔ ∀ w h k, proper w → absent w h → absent w k → h ≠ k → ∃ i, hit g w h i ∨ hit g w k i := by
  classical
  constructor
  · rintro ⟨hub, hw⟩ w h k hp hh hk hne
    apply Classical.byContradiction
    intro hn
    have H := hw w h hp hh
    have K := hw w k hp hk
    rcases H with H | ⟨i,H⟩
    · rcases K with K | ⟨i,K⟩
      · exact hne (H.symm.trans K)
      · exact hn ⟨i,Or.inr K⟩
    · exact hn ⟨i,Or.inl H⟩
  · intro H
    let Bad := fun w h => absent w h ∧ ∀ i, ¬hit g w h i
    let hub := fun w => if ex : ∃ h, Bad w h then Classical.choose ex else (0 : Q)
    refine ⟨hub,?_⟩
    intro w h hp ha
    by_cases ex : ∃ i, hit g w h i
    · exact Or.inr ex
    · left
      have hb : Bad w h := ⟨ha,fun i hi => ex ⟨i,hi⟩⟩
      have hex : ∃ h, Bad w h := ⟨h,hb⟩
      simp only [hub,dite_eq_left hex]
      apply Classical.byContradiction
      intro hn
      have hk := Classical.choose_spec hex
      obtain ⟨i,hi⟩ := H w (Classical.choose hex) h hp hk.1 ha hn
      exact hi.elim (hk.2 i) (hb.2 i)

def legal (g : Rule) : Prop := ∀ i h a b, a ≠ h → b ≠ h → g i h a b ≠ h ∧ g i h a b ≠ a ∧ g i h a b ≠ b

def xor8 (x y : Q) : Q := Fin.ofNat 8 (Nat.xor x.val y.val)
theorem xor_inv : ∀ x y : Q, xor8 (xor8 x y) y = x := by decide
theorem xor_zero : ∀ x : Q, xor8 x 0 = x := by decide
theorem xor_self : ∀ x : Q, xor8 x x = 0 := by decide
def Equiv (g : Rule) : Prop := ∀ i h a b, g i h a b = xor8 (g i 0 (xor8 a h) (xor8 b h)) h

def atom (i : V) (h a b x : Q) : Nat := (((i.val*8+h.val)*8+a.val)*8+b.val)*8+x.val
def assign (g : Rule) (n : Nat) : Bool := decide (g (Fin.ofNat 7 (n/4096)) (Fin.ofNat 8 (n/512)) (Fin.ofNat 8 (n/64)) (Fin.ofNat 8 (n/8)) = Fin.ofNat 8 n)
theorem assign_atom (g : Rule) (i : V) (h a b x : Q) : assign g (atom i h a b x) = decide (g i h a b = x) := by
  have A : Fin.ofNat 7 (atom i h a b x / 4096) = i := by apply Fin.ext; simp [atom,Fin.val_ofNat] <;> omega
  have B : Fin.ofNat 8 (atom i h a b x / 512) = h := by apply Fin.ext; simp [atom,Fin.val_ofNat] <;> omega
  have C : Fin.ofNat 8 (atom i h a b x / 64) = a := by apply Fin.ext; simp [atom,Fin.val_ofNat] <;> omega
  have D : Fin.ofNat 8 (atom i h a b x / 8) = b := by apply Fin.ext; simp [atom,Fin.val_ofNat] <;> omega
  have E : Fin.ofNat 8 (atom i h a b x) = x := by apply Fin.ext; simp [atom,Fin.val_ofNat] <;> omega
  simp [assign,A,B,C,D,E]

def num (eqv : Bool) (i : V) (h a b x : Q) : Nat := if eqv then atom i 0 (xor8 a h) (xor8 b h) (xor8 x h) else atom i h a b x

theorem assign_num (g : Rule) (eqv : Bool) (he : eqv = true → Equiv g) (i : V) (h a b x : Q) : assign g (num eqv i h a b x) = decide (g i h a b = x) := by
  cases eqv
  · simp [num,assign_atom]
  · simp only [num, ite_true, assign_atom]
    have he := he rfl i h a b
    rw [he]
    congr 1
    apply propext
    constructor <;> intro H
    · rw [H,xor_inv]
    · have h' := congrArg (fun z => xor8 z h) H
      simpa only [xor_inv] using h'

def row (i : V) : String := (#["6666636666765455472526677233664723444472346646234","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5555444511113141111413363331212223221233313422232"] : Array String)[i.val]!
def seed (i : V) (h a b : Q) : Q := xor8 (Fin.ofNat 8 (((row i).toList[7*((xor8 a h).val-1)+((xor8 b h).val-1)]!).toNat - 48)) h

def free (mask : Nat) (i : V) : Bool := mask.testBit i.val
def Agrees (g : Rule) (mask : Nat) : Prop := ∀ i h a b, a ≠ h → b ≠ h → free mask i = false → g i h a b = seed i h a b

def word (n : Nat) : Word := fun i => Fin.ofNat 8 (n / 8^i.val)
def worldOK (mask n : Nat) (h k : Q) : Prop := proper (word n) ∧ absent (word n) h ∧ absent (word n) k ∧ h ≠ k ∧ ∀ i, free mask i = false → ¬hit seed (word n) h i ∧ ¬hit seed (word n) k i

def nums (eqv : Bool) (mask n : Nat) (h k : Q) : List Nat :=
  ((List.finRange 7).filter (free mask)).flatMap fun i => [num eqv i h (word n (prev i)) (word n (next i)) (word n i),num eqv i k (word n (prev i)) (word n (next i)) (word n i)]
def worldClause (eqv : Bool) (mask n : Nat) (h k : Q) : CNF.Clause Nat := CNF.Clause.ofLiterals (((nums eqv mask n h k).mergeSort.eraseDups).map fun x => (x,true))

theorem world_sat (eqv : Bool) (mask n : Nat) (h k : Q) (g : Rule) (hw : Wins g) (ha : Agrees g mask) (he : eqv = true → Equiv g) (hv : worldOK mask n h k) : CNF.Clause.Sat (assign g) (worldClause eqv mask n h k) := by
  obtain ⟨hp,hh,hk,hn,hfix⟩ := hv
  obtain ⟨i,hi⟩ := (pairCriterion g).mp hw (word n) h k hp hh hk hn
  have hf : free mask i = true := by
    cases e : free mask i
    · exfalso
      have hh' := ha i h (word n (prev i)) (word n (next i)) (hh _) (hh _) e
      have hk' := ha i k (word n (prev i)) (word n (next i)) (hk _) (hk _) e
      simp only [hit,hh',hk'] at hi
      exact hi.elim (hfix i e).1 (hfix i e).2
    · rfl
  rw [CNF.Clause.sat_iff_exists_mem_eq]
  have mm : i ∈ (List.finRange 7).filter (free mask) := by simp [hf]
  rcases hi with hi | hi
  · refine ⟨(num eqv i h (word n (prev i)) (word n (next i)) (word n i),true),?_,?_⟩
    · change _ ∈ (worldClause eqv mask n h k).literals
      rw [worldClause,CNF.Clause.literals_ofLiterals,List.mem_map]
      refine ⟨_,?_,rfl⟩
      rw [List.mem_eraseDups,List.mem_mergeSort,nums,List.mem_flatMap]
      exact ⟨i,mm,by simp⟩
    · simp [assign_num g eqv he,hit] at hi ⊢; exact hi
  · refine ⟨(num eqv i k (word n (prev i)) (word n (next i)) (word n i),true),?_,?_⟩
    · change _ ∈ (worldClause eqv mask n h k).literals
      rw [worldClause,CNF.Clause.literals_ofLiterals,List.mem_map]
      refine ⟨_,?_,rfl⟩
      rw [List.mem_eraseDups,List.mem_mergeSort,nums,List.mem_flatMap]
      exact ⟨i,mm,by simp⟩
    · simp [assign_num g eqv he,hit] at hi ⊢; exact hi


def normFallback (a b : Q) : Q := if a ≠ 1 ∧ b ≠ 1 then 1 else if a ≠ 2 ∧ b ≠ 2 then 2 else 3
def fallback (h a b : Q) : Q := xor8 (normFallback (xor8 a h) (xor8 b h)) h
def fix (h a b x : Q) : Q := if x = h ∨ x = a ∨ x = b then fallback h a b else x

theorem fix_legal : ∀ h a b x : Q, fix h a b x ≠ h ∧ fix h a b x ≠ a ∧ fix h a b x ≠ b := by decide
theorem fix_equiv : ∀ h a b x : Q, fix h a b (xor8 x h) = xor8 (fix 0 (xor8 a h) (xor8 b h) x) h := by decide
theorem fix_keep (h a b x : Q) (hx : x ≠ h ∧ x ≠ a ∧ x ≠ b) : fix h a b x = x := by simp [fix,hx.1,hx.2.1,hx.2.2]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem seed_legal : legal seed := by unfold legal; decide

def legalize (g : Rule) : Rule := fun i h a b => fix h a b (g i h a b)
theorem legalize_legal (g : Rule) : legal (legalize g) := fun i h a b _ _ => fix_legal h a b (g i h a b)
theorem legalize_agrees (g : Rule) (m : Nat) (ha : Agrees g m) : Agrees (legalize g) m := by
  intro i h a b ah bh hf
  rw [legalize,ha i h a b ah bh hf]
  exact fix_keep h a b _ (seed_legal i h a b ah bh)
theorem legalize_equiv (g : Rule) (he : Equiv g) : Equiv (legalize g) := by
  intro i h a b
  unfold legalize
  rw [he i h a b,fix_equiv]
theorem prev_next : ∀ i : V, next (prev i) = i := by decide
theorem legalize_wins (g : Rule) (hw : Wins g) : Wins (legalize g) := by
  obtain ⟨hub,H⟩ := hw
  refine ⟨hub,?_⟩
  intro w h hp hh
  rcases H w h hp hh with H | ⟨i,H⟩
  · exact Or.inl H
  · refine Or.inr ⟨i,?_⟩
    unfold hit at H ⊢
    rw [legalize,H]
    apply fix_keep
    refine ⟨hh i,?_,hp i⟩
    have hp' := hp (prev i)
    rw [prev_next] at hp'
    exact Ne.symm hp'

def legalColors (h a b : Q) : List Q := (List.finRange 8).filter fun x => x != h && x != a && x != b

def domainClause (eqv : Bool) (i : V) (h a b : Q) : CNF.Clause Nat := CNF.Clause.ofLiterals ((legalColors h a b).map fun x => (num eqv i h a b x,true))
def mutexClause (eqv : Bool) (i : V) (h a b x y : Q) : CNF.Clause Nat := CNF.Clause.ofLiterals [(num eqv i h a b y,false),(num eqv i h a b x,false)]
theorem domain_sat (eqv : Bool) (g : Rule) (he : eqv = true → Equiv g) (hl : legal g) (i : V) (h a b : Q) (ah : a ≠ h) (bh : b ≠ h) : CNF.Clause.Sat (assign g) (domainClause eqv i h a b) := by
  rw [CNF.Clause.sat_iff_exists_mem_eq]
  refine ⟨(num eqv i h a b (g i h a b),true),?_,?_⟩
  · change _ ∈ (domainClause eqv i h a b).literals
    rw [domainClause,CNF.Clause.literals_ofLiterals,List.mem_map]
    refine ⟨g i h a b,?_,rfl⟩
    obtain ⟨h1,h2,h3⟩ := hl i h a b ah bh
    simp [legalColors,h1,h2,h3]
  · simp [assign_num g eqv he]
theorem mutex_sat (eqv : Bool) (g : Rule) (he : eqv = true → Equiv g) (i : V) (h a b x y : Q) (hne : x ≠ y) : CNF.Clause.Sat (assign g) (mutexClause eqv i h a b x y) := by
  rw [CNF.Clause.sat_iff_exists_mem_eq]
  by_cases hx : g i h a b = x
  · refine ⟨(num eqv i h a b y,false),?_,?_⟩
    · change _ ∈ (mutexClause eqv i h a b x y).literals; simp [mutexClause]
    · simp [assign_num g eqv he,hx,hne]
  · refine ⟨(num eqv i h a b x,false),?_,?_⟩
    · change _ ∈ (mutexClause eqv i h a b x y).literals; simp [mutexClause]
    · simp [assign_num g eqv he,hx]

inductive Witness where
  | world (h k : Q) (n : Nat)
  | domain (i : V) (h a b : Q)
  | mutex (i : V) (h a b x y : Q)
  deriving Inhabited

def Witness.valid (m : Nat) : Witness → Prop
  | .world h k n => worldOK m n h k
  | .domain _ h a b => a ≠ h ∧ b ≠ h
  | .mutex _ _ _ _ x y => x ≠ y

def Witness.clause (eqv : Bool) (m : Nat) : Witness → CNF.Clause Nat
  | .world h k n => worldClause eqv m n h k
  | .domain i h a b => domainClause eqv i h a b
  | .mutex i h a b x y => mutexClause eqv i h a b x y

instance (m : Nat) (w : Witness) : Decidable (w.valid m) := by
  cases w with
  | world h k n => unfold Witness.valid worldOK proper absent hit; infer_instance
  | domain => unfold Witness.valid; infer_instance
  | mutex => unfold Witness.valid; infer_instance

theorem Witness.sat (eqv : Bool) (m : Nat) (g : Rule) (hw : Wins g) (ha : Agrees g m) (he : eqv = true → Equiv g) (hl : legal g) (w : Witness) (hv : w.valid m) : CNF.Clause.Sat (assign g) (w.clause eqv m) := by
  cases w with
  | world h k n => exact world_sat eqv m n h k g hw ha he hv
  | domain i h a b => exact domain_sat eqv g he hl i h a b hv.1 hv.2
  | mutex i h a b x y => exact mutex_sat eqv g he i h a b x y hv

def formula (eqv : Bool) (m : Nat) (ws : Array Witness) : CNF Nat := ⟨ws.map (Witness.clause eqv m)⟩
def checked (eqv : Bool) (m : Nat) (ws : Array Witness) (p : Array LRAT.IntAction) : Bool := ws.all (fun w => decide (w.valid m)) && LRAT.check p (formula eqv m ws)

theorem noRepair (eqv : Bool) (m : Nat) (ws : Array Witness) (p : Array LRAT.IntAction) (hc : checked eqv m ws p = true) : ¬∃ g : Rule, Wins g ∧ Agrees g m ∧ (eqv = true → Equiv g) := by
  rintro ⟨g,hw,ha,he⟩
  let g' := legalize g
  have hw' : Wins g' := legalize_wins g hw
  have ha' : Agrees g' m := legalize_agrees g m ha
  have he' : eqv = true → Equiv g' := fun h => legalize_equiv g (he h)
  have hl' : legal g' := legalize_legal g
  unfold checked at hc
  have H := Bool.and_eq_true_iff.mp hc
  have hu := LRAT.check_sound p (formula eqv m ws) H.2
  apply CNF.unsat_iff_not_sat.mp hu (assign g')
  rw [CNF.sat_iff_all_mem_sat]
  intro c hm
  change c ∈ (ws.map (Witness.clause eqv m)) at hm
  have hm : c ∈ (ws.map (Witness.clause eqv m)).toList := by simpa using hm
  rw [Array.toList_map,List.mem_map] at hm
  obtain ⟨w,hwmem,rfl⟩ := hm
  have hv : w.valid m := of_decide_eq_true (Array.all_eq_true_iff_forall_mem.mp H.1 w (by simpa using hwmem))
  exact Witness.sat eqv m g' hw' ha' he' hl' w hv

#print axioms pairCriterion
#print axioms noRepair

def parseWitness (line : String) : Except String Witness := do
  let (kind::rest) := (line.splitOn " ").filter (· != "") | throw "empty witness"
  let ns ← rest.mapM fun w => match w.toNat? with | some n => pure n | none => throw s!"bad natural {w}"
  match kind,ns with
  | "w",[h,k,n] => pure (.world (Fin.ofNat 8 h) (Fin.ofNat 8 k) n)
  | "d",[i,h,a,b] => pure (.domain (Fin.ofNat 7 i) (Fin.ofNat 8 h) (Fin.ofNat 8 a) (Fin.ofNat 8 b))
  | "m",[i,h,a,b,x,y] => pure (.mutex (Fin.ofNat 7 i) (Fin.ofNat 8 h) (Fin.ofNat 8 a) (Fin.ofNat 8 b) (Fin.ofNat 8 x) (Fin.ofNat 8 y))
  | _,_ => throw s!"bad witness: {line}"

def run (eqv : Bool) (m : Nat) (stem : String) : IO Unit := do
  let ws ← IO.ofExcept (((← IO.FS.readFile (stem ++ ".wit")).splitOn "\n").filter (· != "") |>.mapM parseWitness)
  let p ← LRAT.loadLRATProof (stem ++ ".lrat")
  unless checked eqv m ws.toArray p do throw (IO.userError s!"witnessed LRAT rejected {stem}")
  IO.println s!"literal theorem certificate accepted: {stem}, {ws.length} witnesses, {p.size} proof actions"
end Repair

def main (args : List String) : IO Unit := do
  for stem in args do
    let [_,mode,mask] := stem.splitOn "-" | throw (IO.userError "expected cert-MODE-MASK")
    let some m := mask.toNat? | throw (IO.userError "bad mask")
    unless mode == "1" || mode == "255" do throw (IO.userError "bad mode")
    Repair.run (mode == "255") m stem
