import Std

/-! Finite certificate for alternating contracted rank-four hard cycles.
All masks use the actual cyclic labels 0,...,s-1. No native_decide. -/
namespace AlternatingStars53

structure Profile where
  u : Nat
  bad : List Nat
  good : List Nat
  deriving Repr, DecidableEq

def label (s p : Nat) (i : Int) : Nat :=
  ((if p % 2 == 0 then (p : Int) + i else (p : Int) - 1 - i) % (s : Int)).toNat

def mask (xs : List Nat) : Nat := xs.foldl (fun m i => m ||| (1 <<< i)) 0

def pop (s m : Nat) : Nat := ((List.range s).filter fun i => m &&& (1 <<< i) != 0).length

def stable (s a b : Nat) : Bool := a == b || pop s (a &&& b) < 3

def consistent (s : Nat) (a b : Profile) : Bool :=
  a.bad.all (fun f => !(b.good.contains f) && b.bad.all (stable s f)) &&
  b.bad.all (fun f => !(a.good.contains f))

def options (s p : Nat) : List Profile :=
  let l := label s p
  (List.range s).flatMap fun u =>
    if ([l (-3), l (-2), l (-1), l 0, l 1, l 2]).contains u then [] else
    let f := mask [l (-2), l 1, l 2, u]
    let g := mask [l (-1), l 0, l 2, u]
    let x := mask [l 0, l 1, l 2, u]
    let y := mask [l (-1), l 1, l 2, u]
    let js := if u == l 3 then [mask [l 0, l 1, l 2, l 4], mask [l 0, l 1, l 3, l 4]]
              else [mask [l 0, l 1, l 3, u]]
    (js.map fun j => Profile.mk u [f,g,j] [x,y]).filter fun a => consistent s a a

-- The future domain is filtered after each choice. Empty domains refute a branch.
def existsCompletion (s : Nat) : Nat → List (List Profile) → Bool
  | _, [] => true
  | 0, _ :: _ => false
  | fuel+1, d :: ds => d.any fun a =>
    let es := ds.map fun e => e.filter (consistent s a)
    if es.any List.isEmpty then false else existsCompletion s fuel es

-- Soundness of the filtering search for arbitrary domain lists.
inductive Chooses : List (List Profile) → List Profile → Prop where
  | nil : Chooses [] []
  | cons {d ds a as} : a ∈ d → Chooses ds as → Chooses (d :: ds) (a :: as)

theorem filterChoice {s a ds xs} (h : Chooses ds xs)
    (ok : ∀ b ∈ xs, consistent s a b = true) :
    Chooses (ds.map fun d => d.filter (consistent s a)) xs := by
  induction h with
  | nil => exact .nil
  | @cons d ds b bs hb htail ih =>
    apply Chooses.cons
    · exact List.mem_filter.mpr ⟨hb, ok b (by simp)⟩
    · exact ih (fun c hc => ok c (by simp [hc]))

theorem nonemptyDomains {ds xs} (h : Chooses ds xs) :
    ds.any List.isEmpty = false := by
  induction h with
  | nil => rfl
  | @cons d ds a as ha htail ih =>
    have hd : d.isEmpty = false := by
      cases d with
      | nil => simp at ha
      | cons => rfl
    simp [hd, ih]

theorem searchComplete {s ds xs} (h : Chooses ds xs)
    (hp : xs.Pairwise (fun a b => consistent s a b = true))
    (fuel : Nat) (hf : ds.length ≤ fuel) : existsCompletion s fuel ds = true := by
  induction fuel generalizing ds xs with
  | zero =>
    have he : ds = [] := List.length_eq_zero_iff.mp (by omega)
    subst ds
    rfl
  | succ fuel ih =>
    cases h with
    | nil => rfl
    | @cons d ds a as ha ht =>
      have hc := List.pairwise_cons.mp hp
      have hh := filterChoice ht hc.1
      simp only [existsCompletion, List.any_eq_true]
      refine ⟨a, ha, ?_⟩
      have hn : ¬ ∃ x, x ∈ ds.map (fun e => e.filter (consistent s a)) ∧ x.isEmpty = true := by
        intro he
        have ht := List.any_eq_true.mpr he
        rw [nonemptyDomains hh] at ht
        contradiction
      rw [if_neg hn]
      apply ih hh hc.2
      simp only [List.length_map]
      simp only [List.length_cons] at hf
      omega

def blocked (s : Nat) : Bool := existsCompletion s s ((List.range s).map (options s))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no10 : blocked 10 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no12 : blocked 12 = false := by decide

-- A fully consistent blocked-star profile, not a counterexample to distance <= s.
def witness14 : List Nat := [5,6,7,8,10,9,12,11,13,0,1,2,3,4]
def witnessProfiles : List Profile :=
  (witness14.zipIdx).flatMap fun (u,p) => (options 14 p).filter fun a => a.u == u

def witnessOK : Bool := witnessProfiles.length == 14 &&
  witnessProfiles.all fun a => witnessProfiles.all (consistent 14 a)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem obstruction14 : witnessOK = true := by decide

#print axioms searchComplete
#print axioms no10
#print axioms no12
#print axioms obstruction14
end AlternatingStars53
