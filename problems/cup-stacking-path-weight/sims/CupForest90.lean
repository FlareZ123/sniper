import Std

namespace CupForest90
abbrev Support := List Int
abbrev State := Support × Nat

def w (x : Int) : Nat :=
  let d := x.natAbs
  if d = 0 then 0 else if d ≤ 1 then 2 else if d ≤ 3 then 3
  else if d ≤ 8 then 4 else if d ≤ 20 then 5 else if d ≤ 49 then 6 else 7

def phi (a : Support) := (a.map w).sum
def shift (r : Int) (a : Support) := a.map (r + ·)
def apart (a b : Support) : Bool := a.all (fun x => !b.contains x)
def rootState (r : Int) (k : Nat) (s : State) : State := (r :: shift r s.1, s.2 + k)
def joinState (s t : State) : State := (s.1 ++ t.1, s.2+t.2)

/-- Actual recursive integer-line move-forest syntax, with no bound on labels.
    `node` adds a parent edge of length n+1; `join` joins disjoint root groups.
    The common target at coordinate zero is not in the support. -/
inductive Forest : Nat → State → Prop where
  | empty : Forest 0 ([],0)
  | node (n : Nat) (s : State) (r : Int) :
      Forest n s → (r = Int.ofNat (n+1) ∨ r = -Int.ofNat (n+1)) →
      (rootState r (n+1) s).1.contains 0 = false →
      Forest (n+1) (rootState r (n+1) s)
  | join (m n : Nat) (s t : State) :
      0 < m → 0 < n → Forest m s → Forest n t → apart s.1 t.1 = true →
      Forest (m+n) (joinState s t)

def roots (k : Nat) (S : List State) : List State :=
  S.flatMap fun s => [Int.ofNat k, -Int.ofNat k].filterMap fun r =>
    let t := rootState r k s
    if t.1.contains 0 then none else some t

def unions (S T : List State) : List State :=
  S.flatMap fun s => T.filterMap fun t =>
    if apart s.1 t.1 then some (joinState s t) else none

def enum : Nat → Nat → List State
  | _, 0 => [([],0)]
  | 0, _+1 => []
  | f+1, k+1 => roots (k+1) (enum f k) ++
      ((List.range k).flatMap fun j => unions (enum f (j+1)) (enum f (k-j)))

theorem roots_mem {k : Nat} {s : State} {r : Int} {S : List State}
    (hs : s ∈ S) (hr : r = Int.ofNat k ∨ r = -Int.ofNat k)
    (hz : (rootState r k s).1.contains 0 = false) : rootState r k s ∈ roots k S := by
  apply List.mem_flatMap.mpr
  refine ⟨s, hs, ?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨r, ?_, ?_⟩
  · simpa using hr
  · have hz' : 0 ∉ (rootState r k s).1 := by simpa using hz
    simp [hz']

theorem unions_mem {s t : State} {S T : List State}
    (hs : s ∈ S) (ht : t ∈ T) (h : apart s.1 t.1 = true) :
    joinState s t ∈ unions S T := by
  apply List.mem_flatMap.mpr
  refine ⟨s, hs, ?_⟩
  apply List.mem_filterMap.mpr
  exact ⟨t, ht, by simp [h]⟩

theorem enum_complete {n : Nat} {s : State} (h : Forest n s) :
    ∀ f, n ≤ f → s ∈ enum f n := by
  induction h with
  | empty => intro f _; cases f <;> simp [enum]
  | node n s r h hr hz ih =>
      intro f hf
      cases f with
      | zero => omega
      | succ f =>
          simp only [enum, List.mem_append]
          exact Or.inl (roots_mem (ih f (by omega)) hr hz)
  | join m n s t hm hn hs ht ha ihs iht =>
      intro f hf
      cases f with
      | zero => omega
      | succ f =>
          have he : m+n = (m+n-1)+1 := by omega
          rw [he]
          simp only [enum, List.mem_append]
          right
          apply List.mem_flatMap.mpr
          refine ⟨m-1, List.mem_range.mpr (by omega), ?_⟩
          have h1 : m-1+1=m := by omega
          have h2 : m+n-1-(m-1)=n := by omega
          rw [h1,h2]
          exact unions_mem (ihs f (by omega)) (iht f (by omega)) ha

theorem forest_size {n : Nat} {s : State} (h : Forest n s) : s.1.length = n := by
  induction h with
  | empty => rfl
  | node n s r _ _ _ ih => simp [rootState, shift, ih]
  | join m n s t _ _ _ _ _ ihs iht => simp [joinState, ihs, iht]

theorem forest_nozero {n : Nat} {s : State} (h : Forest n s) : 0 ∉ s.1 := by
  induction h with
  | empty => simp
  | node n s r h hr hz ih => simpa using hz
  | join m n s t hm hn hs ht ha ihs iht => simp [joinState, ihs, iht]

theorem forest_nodup {n : Nat} {s : State} (h : Forest n s) : s.1.Nodup := by
  induction h with
  | empty => simp
  | node n s r h hr hz ih =>
      apply List.nodup_cons.mpr
      constructor
      · intro hm
        obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
        have hx0 : x=0 := by omega
        subst x
        exact forest_nozero h hx
      · exact List.Pairwise.map (r + ·) (fun a b hab he => hab (Int.add_left_cancel he)) ih
  | join m n s t hm hn hs ht ha ihs iht =>
      apply List.nodup_append.mpr
      refine ⟨ihs,iht,?_⟩
      intro a ha' b hb' he
      subst b
      have hh := List.all_eq_true.mp ha a ha'
      simp [hb'] at hh

theorem forest_coord_bound {n : Nat} {s : State} (h : Forest n s) :
    ∀ x ∈ s.1, x.natAbs ≤ n*n := by
  induction h with
  | empty => simp
  | node n s r h hr hz ih =>
      intro x hx
      have habs : r.natAbs = n+1 := Int.natAbs_eq_iff.mpr hr
      have hn : n*n+n+1 ≤ (n+1)*(n+1) := by
        simp [Nat.add_mul, Nat.mul_add]
      rcases List.mem_cons.mp hx with hx | hx
      · subst x
        omega
      · obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
        subst x
        have h1 := Int.natAbs_add_le r y
        have h2 := ih y hy
        omega
  | join m n s t hm hn hs ht ha ihs iht =>
      intro x hx
      have h1 : m*m ≤ (m+n)*(m+n) := Nat.mul_le_mul (by omega) (by omega)
      have h2 : n*n ≤ (m+n)*(m+n) := Nat.mul_le_mul (by omega) (by omega)
      rcases List.mem_append.mp hx with hx | hx
      · exact Nat.le_trans (ihs x hx) h1
      · exact Nat.le_trans (iht x hx) h2

def low (k : Nat) (s : State) : Bool :=
  let t := rootState (Int.ofNat k) k s
  !t.1.contains 0 && t.1.any (· < 0) && 2*t.2 ≤ phi t.1 + 4

def finiteMixed : Bool := (List.range 5).all fun j =>
  (enum (j+2) (j+2)).all fun s => !low (j+3) s

#eval (List.range 7).map fun n => (enum n n).length
#eval finiteMixed

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finiteMixed_true : finiteMixed = true := by decide +kernel

theorem no_small_mixed {n : Nat} {s : State} (h : Forest n s)
    (hn : 2 ≤ n ∧ n ≤ 6) : low (n+1) s = false := by
  have jmem : n-2 ∈ List.range 5 := List.mem_range.mpr (by omega)
  have he : n-2+2=n := by omega
  have he' : n-2+3=n+1 := by omega
  have ha := List.all_eq_true.mp finiteMixed_true (n-2) jmem
  rw [he, he'] at ha
  have hb := List.all_eq_true.mp ha s (enum_complete h n (Nat.le_refl n))
  simpa using hb

#print axioms forest_nozero
#print axioms forest_nodup
#print axioms forest_coord_bound
#print axioms enum_complete
#print axioms forest_size
#print axioms finiteMixed_true
#print axioms no_small_mixed

-- Positive-side tight forests within the endpoint-fourteen universe.
def inRange (M : Nat) (a : Support) : Bool := a.all fun x => 0 < x && x ≤ Int.ofNat M
def reflectShift (r : Int) (a : Support) := a.map (r - ·)
def tightRoot (k : Nat) (a b : Support) : Support :=
  let r := Int.ofNat k
  r :: (reflectShift r a ++ shift r b)
def tightTest (M k : Nat) (a : Support) : Bool :=
  inRange M a && phi a == 2*k + phi (shift (-Int.ofNat k) a)

/-- Root groups of a tight forest are entirely on the side of their root;
    at each positive group root, child forests split into reflected left and
    translated right forests.  The integer bound M limits relative distances,
    not the number of moves. -/
inductive Tight (M : Nat) : Nat → Support → Prop where
  | empty : Tight M 0 []
  | node (m n : Nat) (a b : Support) :
      Tight M m a → Tight M n b →
      tightTest M (m+n+1) (tightRoot (m+n+1) a b) = true →
      Tight M (m+n+1) (tightRoot (m+n+1) a b)
  | join (m n : Nat) (a b : Support) :
      0 < m → 0 < n → Tight M m a → Tight M n b → apart a b = true →
      Tight M (m+n) (a ++ b)

def tRoots (M k : Nat) (A B : List Support) : List Support :=
  A.flatMap fun a => B.filterMap fun b =>
    let t := tightRoot k a b
    if tightTest M k t then some t else none

def tUnions (A B : List Support) : List Support :=
  A.flatMap fun a => B.filterMap fun b =>
    if apart a b then some (a ++ b) else none

def tNext (M k : Nat) (T : Array (List Support)) : List Support :=
  ((List.range k).flatMap fun j => tRoots M k T[j]! T[k-1-j]!) ++
  ((List.range (k-1)).flatMap fun j => tUnions T[j+1]! T[k-1-j]!)

def tTable (M : Nat) : Nat → Array (List Support)
  | 0 => #[[[]]]
  | f+1 => let T := tTable M f; T.push (tNext M (f+1) T)

theorem table_size (M f : Nat) : (tTable M f).size = f+1 := by
  induction f with
  | zero => rfl
  | succ f ih => simp [tTable, ih]

theorem push_old {T : Array (List Support)} {a : List Support} {j : Nat}
    (h : j < T.size) : (T.push a)[j]! = T[j]! := by
  have h' : j < (T.push a).size := by rw [Array.size_push]; omega
  rw [getElem!_pos (T.push a) j h', getElem!_pos T j h, Array.getElem_push]
  simp [h]

theorem push_last {T : Array (List Support)} {a : List Support} :
    (T.push a)[T.size]! = a := by
  rw [getElem!_pos _ _ (by simp), Array.getElem_push]
  simp

theorem table_stable (M : Nat) {j f : Nat} (h : j ≤ f) :
    (tTable M f)[j]! = (tTable M j)[j]! := by
  induction f with
  | zero =>
      have he : j=0 := by omega
      subst j
      rfl
  | succ f ih =>
      by_cases hj : j≤f
      · rw [tTable, push_old (by rw [table_size]; omega), ih hj]
      · have he : j=f+1 := by omega
        subst j
        rfl

theorem table_last (M f : Nat) :
    (tTable M (f+1))[f+1]! = tNext M (f+1) (tTable M f) := by
  rw [tTable, ← table_size M f, push_last]

theorem tRoots_mem {M k : Nat} {a b : Support} {A B : List Support}
    (ha : a ∈ A) (hb : b ∈ B) (h : tightTest M k (tightRoot k a b) = true) :
    tightRoot k a b ∈ tRoots M k A B := by
  apply List.mem_flatMap.mpr
  refine ⟨a, ha, ?_⟩
  apply List.mem_filterMap.mpr
  exact ⟨b, hb, by simp [h]⟩

theorem tUnions_mem {a b : Support} {A B : List Support}
    (ha : a ∈ A) (hb : b ∈ B) (h : apart a b = true) : a++b ∈ tUnions A B := by
  apply List.mem_flatMap.mpr
  refine ⟨a, ha, ?_⟩
  apply List.mem_filterMap.mpr
  exact ⟨b, hb, by simp [h]⟩

theorem tEnum_complete {M n : Nat} {a : Support} (h : Tight M n a) :
    a ∈ (tTable M n)[n]! := by
  induction h with
  | empty => simp [tTable]
  | node m n a b ha hb ht iha ihb =>
      rw [table_last]
      simp only [tNext, List.mem_append]
      left
      apply List.mem_flatMap.mpr
      refine ⟨m, List.mem_range.mpr (by omega), ?_⟩
      have he : m+n+1-1-m=n := by omega
      rw [he, table_stable M (by omega : m ≤ m+n), table_stable M (by omega : n ≤ m+n)]
      exact tRoots_mem iha ihb ht
  | join m n a b hm hn ha hb hd iha ihb =>
      have he : m+n = (m+n-1)+1 := by omega
      rw [he, table_last]
      simp only [tNext, List.mem_append]
      right
      apply List.mem_flatMap.mpr
      refine ⟨m-1, List.mem_range.mpr (by omega), ?_⟩
      have h1 : m-1+1=m := by omega
      have h2 : m+n-1+1-1-(m-1)=n := by omega
      rw [h1,h2,table_stable M (by omega : m ≤ m+n-1),table_stable M (by omega : n ≤ m+n-1)]
      exact tUnions_mem iha ihb hd

#eval (tTable 14 14).map List.length

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finiteTight : (tTable 14 14)[14]! = [] := by decide +kernel

theorem no_tight_fourteen (a : Support) : ¬Tight 14 14 a := by
  intro h
  have hm := tEnum_complete h
  rw [finiteTight] at hm
  exact List.not_mem_nil hm

#print axioms tEnum_complete
#print axioms finiteTight
#print axioms no_tight_fourteen
end CupForest90
