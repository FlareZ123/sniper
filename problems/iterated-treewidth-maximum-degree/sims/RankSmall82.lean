import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace RankObstructions82

def vertices (n m : Nat) : List Nat := (List.range n).filter m.testBit

def submask (a b : Nat) : Bool := (a &&& b) == a

def neighbors (g : List Nat) (m : Nat) : Nat :=
  (vertices g.length m).foldl (fun x v => x ||| g[v]!) 0

def flood (g : List Nat) (allowed : Nat) : Nat → Nat → Nat
  | 0, m => m
  | k+1, m => flood g allowed k (m ||| (neighbors g m &&& allowed))

def fillBag (g : List Nat) (whole rem v : Nat) : Nat :=
  let old := whole ^^^ rem
  let reachable := flood g old g.length (g[v]! &&& old)
  (2^v) ||| ((g[v]! ||| neighbors g reachable) &&& rem)

def hole (g : List Nat) (h : Nat) : Bool :=
  let vs := vertices g.length h
  vs.length >= 4 && vs.all (fun v => (vertices g.length (g[v]! &&& h)).length == 2) &&
    flood g h g.length (2^vs.head!) == h

def trap (g : List Nat) (whole : Nat) (states bad : List Nat) : Bool :=
  states.contains whole && !states.contains 0 && states.all (fun r =>
    submask r whole && (vertices g.length r).all (fun v =>
      states.contains (r ^^^ (2^v)) || bad.any (fun b => submask b (fillBag g whole r v))))

def simple (g : List Nat) : Bool :=
  (List.range g.length).all (fun u => g[u]! < 2^g.length && !g[u]!.testBit u &&
    (List.range g.length).all (fun v => g[u]!.testBit v == g[v]!.testBit u))

inductive Elim (g : List Nat) (whole : Nat) (Good : Nat → Prop) : Nat → Prop
  | done : Elim g whole Good 0
  | step {r v : Nat} : v ∈ vertices g.length r → Good (fillBag g whole r v) →
      Elim g whole Good (r ^^^ (2^v)) → Elim g whole Good r

theorem trap_no_elim (g : List Nat) (whole : Nat) (states bad : List Nat)
    (Good : Nat → Prop) (h : trap g whole states bad = true)
    (reject : ∀ b ∈ bad, ∀ m, submask b m = true → ¬ Good m) :
    ¬ Elim g whole Good whole := by
  have h' : states.contains whole = true ∧ states.contains 0 = false ∧
      states.all (fun r => submask r whole && (vertices g.length r).all (fun v =>
        states.contains (r ^^^ (2^v)) || bad.any (fun b => submask b (fillBag g whole r v)))) = true := by
    simpa [trap, Bool.and_eq_true, Bool.not_eq_true, and_assoc] using h
  have haux : ∀ {r}, Elim g whole Good r → states.contains r = true → False := by
    intro r he
    induction he with
    | done => intro hr; rw [h'.2.1] at hr; contradiction
    | @step r v hv hg ht ih =>
      intro hr
      have hm : r ∈ states := List.contains_iff_mem.mp hr
      have hh := List.all_eq_true.mp h'.2.2 r hm
      have hh2 : (vertices g.length r).all (fun v => states.contains (r ^^^ (2^v)) || bad.any (fun b => submask b (fillBag g whole r v))) = true := by
        simp only [Bool.and_eq_true] at hh
        exact hh.2
      have hh3 := List.all_eq_true.mp hh2 v hv
      rcases Bool.or_eq_true_iff.mp hh3 with hnext | hbad
      · exact ih hnext
      · obtain ⟨b, hb, hbsub⟩ := List.any_eq_true.mp hbad
        exact reject b hb _ hbsub hg
  intro he
  exact haux he h'.1


def g1 : List Nat := [158, 85, 43, 117, 43, 156, 138, 97]
def holes1 : List Nat := [30, 53, 75, 165, 169, 201]
theorem simple1 : simple g1 = true := by decide
theorem holes1_valid : holes1.all (hole g1) = true := by decide
def states1 : List Nat := [107, 111, 123, 125, 127, 159, 171, 175, 187, 191, 221, 223, 235, 239, 251, 253, 255]
theorem cert1 : trap g1 255 states1 holes1 = true := by decide
theorem degenerate1 : (List.range g1.length).all (fun v => (vertices g1.length (g1[v]! &&& (2^v-1))).length <= 3) = true := by decide

#print axioms trap_no_elim
#print axioms cert1
end RankObstructions82
