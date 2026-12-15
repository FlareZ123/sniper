import RupMask
import AdjacentMask
import DisjointMask

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Packing110

abbrev Pair := Nat × Nat
abbrev Triple := Nat × Nat × Nat

def pairs (xs : List Nat) : List Pair :=
  xs.flatMap fun a => (xs.filter (a < ·)).map fun b => (a,b)

def triples (xs : List Nat) : List Triple :=
  xs.flatMap fun a => ((pairs xs).filter (fun (b,_) => a < b)).map fun (b,c) => (a,b,c)

def supports (missing : List Pair) : List (List Nat) :=
  ((pairs (List.range 6)).filter fun p => !missing.contains p).map fun (a,b) =>
    (List.range 6).filter fun c => c != a && c != b

def support (ss : List (List Nat)) (i : Nat) : List Nat := ss[i]?.getD []

def var (ss : List (List Nat)) (i a b : Nat) : Nat :=
  i*6 + (pairs (support ss i)).idxOf (a,b) + 1

def varPair (ss : List (List Nat)) (i : Nat) (p : Pair) : Nat := var ss i p.1 p.2

def pos (p : Nat) : Nat := 2*p
def neg (p : Nat) : Nat := 2*p+1

def clause (ls : List Nat) : Clause := ls.foldr (fun l m => 2^l ||| m) 0

def signs : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (signs n).map (false :: ·) ++ (signs n).map (true :: ·)

def lit (p : Nat) (s : Bool) : Nat := if s then pos p else neg p

def cycVars (ss : List (List Nat)) : List Triple :=
  (List.range ss.length).flatMap fun i => (triples (support ss i)).map fun (a,b,c) =>
    (var ss i a b, var ss i b c, var ss i a c)

def shared (ss : List (List Nat)) (i j : Nat) : List Pair :=
  (pairs ((support ss i).filter fun a => (support ss j).contains a)).map fun p =>
    (varPair ss i p, varPair ss j p)

def commonVars (ss : List (List Nat)) : List (List Pair) :=
  (pairs (List.range ss.length)).map fun (i,j) => shared ss i j

def cycClauses (t : Triple) : List Clause :=
  [clause [neg t.1,neg t.2.1,pos t.2.2], clause [pos t.1,pos t.2.1,neg t.2.2]]

def conflictClause (ps : List Pair) (bs : List Bool) : Clause :=
  clause ((ps.zip bs).flatMap fun ((p,q),s) => [lit p s,lit q s])

def conflictClauses (ps : List Pair) : List Clause :=
  (signs ps.length).map (conflictClause ps)

def packingCNF (ss : List (List Nat)) : CNF :=
  (cycVars ss).flatMap cycClauses ++ (commonVars ss).flatMap conflictClauses

/-- Boolean orientations of the actual pairs in each support must be transitive,
and on each pair of distinct supports must reverse at least one shared comparison. -/
def valid (ss : List (List Nat)) (v : Val) : Prop :=
  (∀ t ∈ cycVars ss, (v t.1 = true → v t.2.1 = true → v t.2.2 = true) ∧
    (v t.1 = false → v t.2.1 = false → v t.2.2 = false)) ∧
  (∀ ps ∈ commonVars ss, ∃ p ∈ ps, v p.1 ≠ v p.2)

theorem bitClause (ls : List Nat) (l : Nat) (h : l ∈ ls) : (clause ls).testBit l = true := by
  induction ls with
  | nil => simp at h
  | cons a as ih =>
    simp only [clause, List.foldr_cons, Nat.testBit_or, Nat.testBit_two_pow]
    rcases List.mem_cons.mp h with he | hm
    · subst a; simp
    · have h' := ih hm
      unfold clause at h'
      simp [h']

theorem satClause (v : Val) (ls : List Nat) (l : Nat) (h : l ∈ ls) (hv : litVal v l = true) : sat v (clause ls) :=
  ⟨l,bitClause ls l h,hv⟩

@[simp] theorem evalPos (v : Val) (p : Nat) : litVal v (pos p) = v p := by simp [litVal,pos]
@[simp] theorem evalNeg (v : Val) (p : Nat) : litVal v (neg p) = !v p := by
  have h : (2*p+1)/2=p := by omega
  simp [litVal,neg,h]

theorem satCyc (v : Val) (t : Triple)
    (h : (v t.1 = true → v t.2.1 = true → v t.2.2 = true) ∧
    (v t.1 = false → v t.2.1 = false → v t.2.2 = false)) :
    ∀ c ∈ cycClauses t, sat v c := by
  intro c hc
  rcases t with ⟨p,q,r⟩
  simp only [cycClauses,List.mem_cons,List.mem_nil_iff,or_false] at hc
  rcases hc with rfl | rfl
  · by_cases hp : v p = true
    · by_cases hq : v q = true
      · exact satClause v _ (pos r) (by simp) (by simpa using h.1 hp hq)
      · exact satClause v _ (neg q) (by simp) (by simp [Bool.eq_false_iff.mpr hq])
    · exact satClause v _ (neg p) (by simp) (by simp [Bool.eq_false_iff.mpr hp])
  · by_cases hp : v p = false
    · by_cases hq : v q = false
      · exact satClause v _ (neg r) (by simp) (by simp [h.2 hp hq])
      · exact satClause v _ (pos q) (by simp) (by simp_all)
    · exact satClause v _ (pos p) (by simp) (by simp_all)

theorem signsLength (n : Nat) (bs : List Bool) (h : bs ∈ signs n) : bs.length = n := by
  induction n generalizing bs with
  | zero => simp [signs] at h; simp [h]
  | succ n ih =>
    simp only [signs,List.mem_append,List.mem_map] at h
    rcases h with ⟨cs,hcs,rfl⟩ | ⟨cs,hcs,rfl⟩ <;> simp [ih cs hcs]

theorem zipMem {α β : Type} (ps : List α) (bs : List β) (p : α)
    (hp : p ∈ ps) (hlen : ps.length = bs.length) : ∃ b, (p,b) ∈ ps.zip bs := by
  induction ps generalizing bs with
  | nil => simp at hp
  | cons a as ih =>
    cases bs with
    | nil => simp at hlen
    | cons b bs =>
      rcases List.mem_cons.mp hp with he | hm
      · subst a; exact ⟨b,by simp⟩
      · obtain ⟨b',hb'⟩ := ih bs hm (by simpa using hlen)
        exact ⟨b',by simp [hb']⟩

theorem satConflict (v : Val) (ps : List Pair) (h : ∃ p ∈ ps, v p.1 ≠ v p.2) :
    ∀ c ∈ conflictClauses ps, sat v c := by
  intro c hc
  obtain ⟨p,hp,hneq⟩ := h
  rcases p with ⟨a,b⟩
  obtain ⟨bs,hbs,rfl⟩ := List.mem_map.mp hc
  obtain ⟨s,hs⟩ := zipMem ps bs (a,b) hp (signsLength ps.length bs hbs).symm
  have ha : lit a s ∈ (ps.zip bs).flatMap (fun ((p,q),s) => [lit p s,lit q s]) :=
    List.mem_flatMap.mpr ⟨((a,b),s),hs,by simp⟩
  have hb : lit b s ∈ (ps.zip bs).flatMap (fun ((p,q),s) => [lit p s,lit q s]) :=
    List.mem_flatMap.mpr ⟨((a,b),s),hs,by simp⟩
  unfold conflictClause
  have hv : litVal v (lit a s) = true ∨ litVal v (lit b s) = true := by
    cases s <;> cases hva : v a <;> cases hvb : v b <;> simp_all [lit]
  rcases hv with hva | hvb
  · exact satClause v _ _ ha hva
  · exact satClause v _ _ hb hvb

theorem validModels (ss : List (List Nat)) (v : Val) (h : valid ss v) : models v (packingCNF ss) := by
  intro i
  have hi := List.getElem_mem (l:=packingCNF ss) (n:=i.val) (by exact i.isLt)
  simp only [packingCNF,List.mem_append,List.mem_flatMap] at hi
  rcases hi with ⟨t,ht,hc⟩ | ⟨ps,hps,hc⟩
  · exact satCyc v t (h.1 t ht) _ hc
  · exact satConflict v ps (h.2 ps hps) _ hc

/-- The two input clause lists are exactly the generated encoding of the two
canonical support families, not unconnected opaque UNSAT instances. -/
theorem adjacentInput : adjacent.input = packingCNF (supports [(0,1),(0,2)]) := by rfl

theorem disjointInput : disjoint.input = packingCNF (supports [(0,1),(2,3)]) := by rfl

theorem adjacentImpossible (v : Val) : ¬ valid (supports [(0,1),(0,2)]) v := by
  intro h; apply adjacent.unsat v; rw [adjacentInput]; exact validModels _ _ h

theorem disjointImpossible (v : Val) : ¬ valid (supports [(0,1),(2,3)]) v := by
  intro h; apply disjoint.unsat v; rw [disjointInput]; exact validModels _ _ h

#print axioms adjacentImpossible
#print axioms disjointImpossible
end Packing110
