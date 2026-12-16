import Std
namespace SingletonResolution24
abbrev Clause := List Int

def LitTrue (a : Nat → Bool) (l : Int) : Prop := a l.natAbs = decide (l > 0)
def Sat (a : Nat → Bool) (c : Clause) : Prop := ∃ l ∈ c, LitTrue a l
def subset (c d : Clause) : Bool := c.all (fun l => d.contains l)
def resolvent (p : Int) (c d : Clause) : Clause :=
  c.filter (· != p) ++ d.filter (· != -p)

theorem weaken {a : Nat → Bool} {c d : Clause} (h : subset c d = true) (hc : Sat a c) : Sat a d := by
  obtain ⟨l, hl, hval⟩ := hc
  have h' : d.contains l = true := (List.all_eq_true.mp h) l hl
  exact ⟨l, List.contains_iff_mem.mp h', hval⟩

theorem opposite {a : Nat → Bool} {p : Int} (hp : p ≠ 0) (h1 : LitTrue a p) (h2 : LitTrue a (-p)) : False := by
  unfold LitTrue at h1 h2
  rw [Int.natAbs_neg] at h2
  by_cases h : p > 0
  · have hn : ¬ p < 0 := by omega
    simp [h, hn] at h1 h2
    rw [h1] at h2
    contradiction
  · have hn : p < 0 := by omega
    simp [h, hn] at h1 h2
    rw [h1] at h2
    contradiction

theorem resolve {a : Nat → Bool} {p : Int} {c d : Clause} (hp : p ≠ 0) (hc : Sat a c) (hd : Sat a d) : Sat a (resolvent p c d) := by
  obtain ⟨l, hl, hval⟩ := hc
  by_cases he : l = p
  · subst l
    obtain ⟨l, hl, hval'⟩ := hd
    by_cases he' : l = -p
    · subst l
      exact False.elim (opposite hp hval hval')
    · exact ⟨l, by simp [resolvent, List.mem_filter, hl, he'], hval'⟩
  · exact ⟨l, by simp [resolvent, List.mem_filter, hl, he], hval⟩

theorem resolve_to {a : Nat → Bool} {p : Int} {c d e : Clause}
    (hp : p ≠ 0) (hs : subset (resolvent p c d) e = true) (hc : Sat a c) (hd : Sat a d) : Sat a e :=
  weaken hs (resolve hp hc hd)

theorem empty_false {a : Nat → Bool} (h : Sat a []) : False := by
  obtain ⟨l, hl, _⟩ := h
  simp at hl

def DBSat (a : Nat → Bool) (db : List Clause) : Prop := ∀ c ∈ db, Sat a c

structure Step where
  start : Nat
  links : List (Nat × Int)
  target : Clause

def chain (db : List Clause) (acc : Clause) : List (Nat × Int) → Option Clause
  | [] => some acc
  | (i,p)::rest =>
    match db[i]? with
    | none => none
    | some c => if p = 0 then none else chain db ((resolvent p acc c).eraseDups) rest

def extend (db : List Clause) (s : Step) : Option (List Clause) :=
  match db[s.start]? with
  | none => none
  | some first => match chain db first s.links with
    | none => none
    | some c => if subset c s.target then some (db ++ [s.target]) else none

def replay (db : List Clause) : List Step → Option (List Clause)
  | [] => some db
  | s::rest => match extend db s with
    | none => none
    | some db' => replay db' rest

theorem chain_sound {a : Nat → Bool} {db : List Clause} (hdb : DBSat a db) (acc : Clause) (ha : Sat a acc) (links : List (Nat × Int)) {out : Clause} (h : chain db acc links = some out) : Sat a out := by
  induction links generalizing acc with
  | nil => simp [chain] at h; simpa [← h] using ha
  | cons link rest ih =>
    obtain ⟨i,p⟩ := link
    simp only [chain] at h
    split at h
    · contradiction
    · rename_i c hc
      split at h
      · contradiction
      · rename_i hp
        apply ih _ _ h
        obtain ⟨l,hl,hv⟩ := resolve hp ha (hdb c (List.mem_of_getElem? hc))
        exact ⟨l, List.mem_eraseDups.mpr hl, hv⟩

theorem extend_sound {a : Nat → Bool} {db out : List Clause} (hdb : DBSat a db) (s : Step) (h : extend db s = some out) : DBSat a out := by
  unfold extend at h
  cases hstart : db[s.start]? with
  | none => simp [hstart] at h
  | some first =>
    cases hc : chain db first s.links with
    | none => simp [hstart,hc] at h
    | some c =>
      simp only [hstart, hc] at h
      split at h
      · rename_i hs
        simp only [Option.some.injEq] at h
        subst out
        intro d hd
        rcases List.mem_append.mp hd with hd | hd
        · exact hdb d hd
        · have : d = s.target := by simpa using hd
          subst d
          exact weaken hs (chain_sound hdb first (hdb first (List.mem_of_getElem? hstart)) s.links hc)
      · contradiction

theorem replay_sound {a : Nat → Bool} {db out : List Clause} (hdb : DBSat a db) (steps : List Step) (h : replay db steps = some out) : DBSat a out := by
  induction steps generalizing db with
  | nil => simp [replay] at h; simpa [← h] using hdb
  | cons s rest ih =>
    simp only [replay] at h
    split at h
    · contradiction
    · rename_i db' hdb'
      exact ih (extend_sound hdb s hdb') h

def verify (db : List Clause) (steps : List Step) : Bool :=
  match replay db steps with
  | none => false
  | some out => out.contains []

theorem unsat_of_verify {db : List Clause} {steps : List Step} (h : verify db steps = true) : ∀ a : Nat → Bool, ¬ DBSat a db := by
  intro a ha
  unfold verify at h
  split at h
  · contradiction
  · rename_i out hout
    exact empty_false (replay_sound ha steps hout [] (List.contains_iff_mem.mp h))

#print axioms unsat_of_verify
end SingletonResolution24
