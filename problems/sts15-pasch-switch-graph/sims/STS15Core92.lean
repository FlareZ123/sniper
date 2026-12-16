import Std

namespace STS15Core92

abbrev Table := Nat
abbrev Point := Nat

def pts : List Nat := List.range 15

def pairs : List (Nat × Nat) := (List.range 15).flatMap (fun j => (List.range j).map (fun i => (i,j)))

def tri (i j : Nat) : Nat := let a := min i j; let b := max i j; b*(b-1)/2+a

def nibble (t i : Nat) : Nat := (t >>> (4*i)) &&& 15

def q (t : Table) (i j : Nat) : Nat := if i=j then i else nibble t (tri i j)

def valid (t : Table) : Bool :=
  t < 2^420 && pairs.all (fun ij => let i := ij.1; let j := ij.2; let k := q t i j;
    k < 15 && q t i k == j && q t j k == i)

def ins {α : Type} (le : α → α → Bool) (x : α) : List α → List α
  | [] => [x]
  | y::ys => if le x y then x::y::ys else y::ins le x ys

def sort {α : Type} (le : α → α → Bool) : List α → List α
  | [] => []
  | x::xs => ins le x (sort le xs)

def sortNat (xs : List Nat) : List Nat := sort (fun a b => a ≤ b) xs

structure Trade where
  p : Nat
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  deriving Repr, DecidableEq, BEq, Inhabited

def Trade.points (t : Trade) : List Nat := [t.p,t.a,t.b,t.c,t.d,t.e]

def Trade.old (t : Trade) : List (List Nat) := [[t.p,t.a,t.b],[t.p,t.c,t.d],[t.e,t.a,t.c],[t.e,t.b,t.d]]

def Trade.new (t : Trade) : List (List Nat) := [[t.p,t.a,t.c],[t.p,t.b,t.d],[t.e,t.a,t.b],[t.e,t.c,t.d]]

def pairMultiplicity (bs : List (List Nat)) (i j : Nat) : Nat := bs.countP (fun b => b.contains i && b.contains j)

theorem tradePatternPairs : ∀ i j : Fin 6, i ≠ j →
    pairMultiplicity (Trade.old ⟨0,1,2,3,4,5⟩) i.val j.val =
    pairMultiplicity (Trade.new ⟨0,1,2,3,4,5⟩) i.val j.val := by decide

/-- Enumerate each Pasch at its least point, with the two blocks through
that point ordered by their smaller noncentral point. -/
def cornersAt (t : Table) (p : Nat) : List Trade :=
  pts.flatMap fun a =>
    let b := q t p a
    if p < a && a < b then
      pts.flatMap fun c =>
        let d := q t p c
        if a < c && c < d && c != b then
          [(c,d),(d,c)].filterMap fun cd =>
            let x := cd.1; let y := cd.2; let e := q t a x
            if p < e && e != a && e != b && e != x && e != y && q t b y == e then
              some ⟨p,a,b,x,y,e⟩
            else none
        else []
    else []

def corners (t : Table) : List Trade := pts.flatMap (cornersAt t)

def setPair (t : Table) (a b c : Nat) : Table :=
  let k := tri a b; let shift := 4*k
  t - (nibble t k <<< shift) + (c <<< shift)

def setBlock (t : Table) (a b c : Nat) : Table :=
  setPair (setPair (setPair t a b c) a c b) b c a

def switched (t : Table) (x : Trade) : Table :=
  setBlock (setBlock (setBlock (setBlock t x.p x.a x.c) x.p x.b x.d) x.e x.a x.b) x.e x.c x.d

def goodTrade (t : Table) (x : Trade) : Bool :=
  x.points.all (· < 15) && x.points.eraseDups.length == 6 &&
  q t x.p x.a == x.b && q t x.p x.c == x.d && q t x.e x.a == x.c && q t x.e x.b == x.d

def rowFrom (trades : List Trade) (i : Nat) : List Nat :=
  let cnt := fun j => trades.countP (fun t => t.points.contains i && t.points.contains j)
  cnt i :: sortNat ((pts.filter (· != i)).map cnt)

def profileFrom (trades : List Trade) : List Nat :=
  let rows := pts.map (rowFrom trades)
  (sort (fun a b => a == b || a.lex b) rows).flatten

def hashRow (r : List Nat) : Nat := r.foldl (fun h x => (113*h+x+1)%1000000007) 0

def hashProfile (hs : List Nat) : Nat := hashRow (sortNat hs)

def checkIso (t u : Table) (p : Nat) : Bool :=
  p < 2^60 && sortNat (pts.map (nibble p)) == pts &&
  pairs.all (fun ij => let i := ij.1; let j := ij.2; q u (nibble p i) (nibble p j) == nibble p (q t i j))

structure Witness where
  target : Nat
  perm : Nat
  deriving Inhabited

def verifyOne (t : Table) (ts : Array Table) (x : Trade) (w : Witness) : Bool :=
  w.target < ts.size && goodTrade t x && checkIso (switched t x) ts[w.target]! w.perm

def verifyHeader (t : Table) (w : List Witness) (i : Nat) (nb : List Nat) (count : Nat) : Bool :=
  let z := corners t
  valid t && z.length == count && w.length == count &&
  sortNat (((w.map (·.target)).filter (· != i)).eraseDups) == nb

def verifyRangeFrom (t : Table) (ts : Array Table) (zz : List Trade) (w : List Witness) (lo len : Nat) : Bool :=
  let z := zz.toArray
  let wa := w.toArray
  lo+len <= z.size && lo+len <= wa.size && (List.range len).all (fun k => verifyOne t ts z[lo+k]! wa[lo+k]!)

theorem ins_perm {α : Type} (le : α → α → Bool) (x : α) (xs : List α) :
    (ins le x xs).Perm (x::xs) := by
  induction xs with
  | nil => simp [ins]
  | cons y ys ih =>
    simp only [ins]
    split
    · exact List.Perm.refl _
    · exact (ih.cons y).trans (List.Perm.swap x y ys)

theorem sort_perm {α : Type} (le : α → α → Bool) (xs : List α) :
    (sort le xs).Perm xs := by
  induction xs with
  | nil => simp [sort]
  | cons x xs ih => exact (ins_perm le x (sort le xs)).trans (ih.cons x)

theorem q_symm (t : Table) (i j : Nat) : q t i j = q t j i := by
  by_cases h : i=j
  · subst j; rfl
  · simp [q, h, Ne.symm h, tri, Nat.min_comm, Nat.max_comm]

theorem pair_mem (i j : Nat) (h : i<j) (hj : j<15) : (i,j) ∈ pairs := by
  unfold pairs
  apply List.mem_flatMap.mpr
  refine ⟨j, List.mem_range.mpr hj, List.mem_map.mpr ?_⟩
  exact ⟨i, List.mem_range.mpr h, rfl⟩

/-- The explicit point image list is a permutation of all 15 points, and
preserves multiplication on every ordered pair of original points. -/
def IsIso (t u : Table) (p : Nat) : Prop :=
  (pts.map (nibble p)).Perm pts ∧
  ∀ i j : Nat, i<15 → j<15 → q u (nibble p i) (nibble p j) = nibble p (q t i j)

theorem checkIso_sound (t u : Table) (p : Nat) (h : checkIso t u p = true) : IsIso t u p := by
  unfold checkIso at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨_,hs⟩,hp⟩ := h
  constructor
  · have H := sort_perm (fun a b : Nat => a ≤ b) (pts.map (nibble p))
    change (sortNat (pts.map (nibble p))).Perm (pts.map (nibble p)) at H
    rw [hs] at H
    exact H.symm
  · intro i j hi hj
    rcases Nat.lt_trichotomy i j with hij | hij | hij
    · have h' := (List.all_eq_true.mp hp) (i,j) (pair_mem i j hij hj)
      exact beq_iff_eq.mp h'
    · subst j; simp [q]
    · have h' := (List.all_eq_true.mp hp) (j,i) (pair_mem j i hij hi)
      have e : q u (nibble p j) (nibble p i) = nibble p (q t j i) := beq_iff_eq.mp h'
      rw [q_symm u (nibble p j) (nibble p i), q_symm t j i] at e
      exact e

theorem verifyOne_sound (t : Table) (ts : Array Table) (x : Trade) (w : Witness)
    (h : verifyOne t ts x w = true) : w.target < ts.size ∧ goodTrade t x = true ∧ IsIso (switched t x) ts[w.target]! w.perm := by
  unfold verifyOne at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1,h.1.2,checkIso_sound _ _ _ h.2⟩

/-- Literal Steiner quasigroup laws on the 15 point labels. -/
def IsSTS (t : Table) : Prop :=
  ∀ i j : Nat, i<15 → j<15 → q t i j < 15 ∧
    q t i (q t i j) = j ∧ q t j (q t i j) = i

theorem valid_sound (t : Table) (h : valid t = true) : IsSTS t := by
  unfold valid at h
  simp only [Bool.and_eq_true] at h
  intro i j hi hj
  rcases Nat.lt_trichotomy i j with hij | hij | hij
  · have H := (List.all_eq_true.mp h.2) (i,j) (pair_mem i j hij hj)
    simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at H
    exact ⟨H.1.1,H.1.2,H.2⟩
  · subst j; simpa [q] using hi
  · have H := (List.all_eq_true.mp h.2) (j,i) (pair_mem j i hij hi)
    simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at H
    rw [q_symm t j i] at H
    exact ⟨H.1.1,H.2,H.1.2⟩

/-- A checked chunk gives literal isomorphisms for every indexed switch
in that chunk, not merely a count of successful tests. -/
theorem verifyRangeFrom_sound (t : Table) (ts : Array Table) (z : List Trade) (w : List Witness)
    (lo len : Nat) (h : verifyRangeFrom t ts z w lo len = true) :
    ∀ k, k < len → let x := z.toArray[lo+k]!; let v := w.toArray[lo+k]!;
      v.target < ts.size ∧ goodTrade t x = true ∧ IsIso (switched t x) ts[v.target]! v.perm := by
  intro k hk
  unfold verifyRangeFrom at h
  dsimp only at h
  simp only [Bool.and_eq_true] at h
  exact verifyOne_sound _ _ _ _ ((List.all_eq_true.mp h.2) k (List.mem_range.mpr hk))

/-- Every Pasch in minimum-point, ordered-first-block form is enumerated;
its two possible matchings are both present. The usual relabelling of a
six-point Pasch into this form is the elementary combinatorial bridge. -/
theorem canonical_mem (t : Table) (p a b c d e : Nat)
    (hp : p < 15) (ha : a < 15) (hc : c < 15) (hd : d < 15)
    (hpa : p < a) (hab : a < b) (hac : a < c) (had : a < d)
    (hcb : c ≠ b) (hdb : d ≠ b) (hcd : c ≠ d)
    (hpe : p < e) (hea : e ≠ a) (heb : e ≠ b) (hec : e ≠ c) (hed : e ≠ d)
    (qpa : q t p a = b) (qpc : q t p c = d) (qpd : q t p d = c)
    (qac : q t a c = e) (qbd : q t b d = e) : ⟨p,a,b,c,d,e⟩ ∈ corners t := by
  unfold corners
  apply List.mem_flatMap.mpr
  refine ⟨p, List.mem_range.mpr hp, ?_⟩
  unfold cornersAt
  apply List.mem_flatMap.mpr
  refine ⟨a, List.mem_range.mpr ha, ?_⟩
  simp only [qpa, hpa, hab, decide_true, Bool.true_and, if_true]
  rcases Nat.lt_or_gt_of_ne hcd with h | h
  · apply List.mem_flatMap.mpr
    refine ⟨c, List.mem_range.mpr hc, ?_⟩
    simp [qpc,hac,h,hcb,qac,qbd,hpe,hea,heb,hec,hed]
  · apply List.mem_flatMap.mpr
    refine ⟨d, List.mem_range.mpr hd, ?_⟩
    simp [qpd,had,h,hdb,qac,qbd,hpe,hea,heb,hec,hed]

#print axioms canonical_mem
#print axioms tradePatternPairs
#print axioms valid_sound
#print axioms verifyRangeFrom_sound
#print axioms checkIso_sound
#print axioms verifyOne_sound
end STS15Core92
