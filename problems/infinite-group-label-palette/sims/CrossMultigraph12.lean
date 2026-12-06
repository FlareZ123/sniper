import Std

namespace CrossMultigraph12

inductive Color where
  | background | red | blue
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq, Repr
open Color

def R (xs : List Color) : Nat := xs.count red
def B (xs : List Color) : Nat := xs.count blue

def EvenProfile (xs : List Color) : Prop :=
  (R xs = 0 ∧ (B xs = 0 ∨ B xs = 2)) ∨
  (R xs = 2 ∧ B xs % 2 = 0)
def OddProfile (xs : List Color) : Prop :=
  R xs = 1 ∨ (R xs = 0 ∧ B xs = 1)
def Profile (side : Bool) (xs : List Color) : Prop :=
  if side then EvenProfile xs else OddProfile xs

inductive Tree where
  | fork : List Tree → Tree

def arity : Tree → Nat
  | .fork children => children.length

-- The boundary is a literal list of colors of *all* external incidences.
-- Thus a two-edge parallel connector is represented without identifying edges.
mutual
  inductive Good : Bool → Tree → List Color → Prop where
    | fork (side : Bool) (ts : List Tree) (boundary labels : List Color) :
        Profile side (boundary ++ labels) →
        Forest (!side) ts labels → Good side (.fork ts) boundary
  inductive Forest : Bool → List Tree → List Color → Prop where
    | nil (side : Bool) : Forest side [] []
    | cons (side : Bool) (t : Tree) (ts : List Tree) (c : Color) (cs : List Color) :
        Good side t [c] → Forest side ts cs → Forest side (t :: ts) (c :: cs)
end

def OneEdge (t : Tree) : Prop :=
  (arity t % 2 = 0 → Good true t [background]) ∧
  (arity t % 2 = 1 → Good true t [red] ∧ Good true t [blue]) ∧
  Good false t [red] ∧ Good false t [blue]

-- Local words for an E-root. The double boundary is a new case.
theorem evenWords (n : Nat) (hn : n % 2 = 0) :
    ∃ cs : List Color, cs.length = n ∧
      (∀ c ∈ cs, c = red ∨ c = blue) ∧ EvenProfile (background :: cs) := by
  by_cases hz : n = 0
  · subst n
    exact ⟨[], by simp, by simp, by simp [EvenProfile, R, B]⟩
  · have h2 : 2 ≤ n := by omega
    refine ⟨red :: red :: List.replicate (n - 2) blue, ?_, ?_, ?_⟩
    · simp; omega
    · intro c hc
      simp only [List.mem_cons, List.mem_replicate] at hc
      rcases hc with h | h | ⟨_,h⟩ <;> simp_all
    · right
      simp [R, B, List.count_cons, List.count_replicate]; omega

theorem oddRedWords (n : Nat) (hn : n % 2 = 1) :
    ∃ cs : List Color, cs.length = n ∧
      (∀ c ∈ cs, c = red ∨ c = blue) ∧ EvenProfile (red :: cs) := by
  refine ⟨red :: List.replicate (n - 1) blue, ?_, ?_, ?_⟩
  · simp; omega
  · intro c hc
    simp only [List.mem_cons, List.mem_replicate] at hc
    rcases hc with h | ⟨_,h⟩ <;> simp_all
  · right
    simp [R, B, List.count_cons, List.count_replicate]; omega

theorem oddBlueWords (n : Nat) (hn : n % 2 = 1) :
    ∃ cs : List Color, cs.length = n ∧
      (∀ c ∈ cs, c = red ∨ c = blue) ∧ EvenProfile (blue :: cs) := by
  by_cases h1 : n = 1
  · subst n
    exact ⟨[blue], by simp, by simp, by simp [EvenProfile, R, B]⟩
  · refine ⟨red :: red :: List.replicate (n - 2) blue, ?_, ?_, ?_⟩
    · simp; omega
    · intro c hc
      simp only [List.mem_cons, List.mem_replicate] at hc
      rcases hc with h | h | ⟨_,h⟩ <;> simp_all
    · right
      simp [R, B, List.count_cons, List.count_replicate]; omega

theorem doubleWords (n : Nat) (hn : n % 2 = 0) (hpos : 2 ≤ n) :
    ∃ cs : List Color, cs.length = n ∧
      (∀ c ∈ cs, c = red ∨ c = blue) ∧ EvenProfile (red :: blue :: cs) := by
  refine ⟨red :: List.replicate (n - 1) blue, ?_, ?_, ?_⟩
  · simp; omega
  · intro c hc
    simp only [List.mem_cons, List.mem_replicate] at hc
    rcases hc with h | ⟨_,h⟩ <;> simp_all
  · right
    simp [R, B, List.count_cons, List.count_replicate]; omega

-- Any literal marker word on the O-children is feasible.
theorem allOddChildren (ts : List Tree) (cs : List Color)
    (ht : ∀ t ∈ ts, OneEdge t) (hlen : ts.length = cs.length)
    (hc : ∀ c ∈ cs, c = red ∨ c = blue) : Forest false ts cs := by
  induction ts generalizing cs with
  | nil =>
    cases cs with
    | nil => exact Forest.nil false
    | cons c cs => simp at hlen
  | cons t ts ih =>
    cases cs with
    | nil => simp at hlen
    | cons c cs =>
      apply Forest.cons
      · have h := ht t (by simp)
        rcases hc c (by simp) with rfl | rfl
        · exact h.2.2.1
        · exact h.2.2.2
      · apply ih cs
        · intro u hu; exact ht u (by simp [hu])
        · simpa using hlen
        · intro d hd; exact hc d (by simp [hd])

-- One all-blue-or-background word, and if nonempty markers occur a
-- second word with exactly one red. This handles both O interfaces.
theorem evenChildren (ts : List Tree) (ht : ∀ t ∈ ts, OneEdge t) :
    ∃ cs : List Color, Forest true ts cs ∧ R cs = 0 ∧
      (B cs = 0 ∨ ∃ ds : List Color, Forest true ts ds ∧ R ds = 1) := by
  induction ts with
  | nil => exact ⟨[], Forest.nil true, by decide, Or.inl (by decide)⟩
  | cons t ts ih =>
    have h := ht t (by simp)
    obtain ⟨cs, hv, hr, hrest⟩ := ih (fun u hu => ht u (by simp [hu]))
    by_cases he : arity t % 2 = 0
    · have hbg := h.1 he
      refine ⟨background :: cs, Forest.cons true t ts background cs hbg hv, ?_, ?_⟩
      · simpa [R, List.count_cons] using hr
      · rcases hrest with h0 | ⟨ds, hd, h1⟩
        · left; simpa [B, List.count_cons] using h0
        · right
          refine ⟨background :: ds, Forest.cons true t ts background ds hbg hd, ?_⟩
          simpa [R, List.count_cons] using h1
    · have hodd : arity t % 2 = 1 := by omega
      have hb := (h.2.1 hodd).2
      have hred := (h.2.1 hodd).1
      refine ⟨blue :: cs, Forest.cons true t ts blue cs hb hv, ?_, ?_⟩
      · simpa [R, List.count_cons] using hr
      · right
        refine ⟨red :: cs, Forest.cons true t ts red cs hred hv, ?_⟩
        simp [R, List.count_cons] at hr ⊢
        omega

theorem oneNode (ts : List Tree) (ht : ∀ t ∈ ts, OneEdge t) : OneEdge (.fork ts) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro he
    obtain ⟨cs, hl, hc, hp⟩ := evenWords ts.length he
    exact Good.fork true ts [background] cs (by simpa [Profile] using hp)
      (allOddChildren ts cs ht hl.symm hc)
  · intro ho
    constructor
    · obtain ⟨cs, hl, hc, hp⟩ := oddRedWords ts.length ho
      exact Good.fork true ts [red] cs (by simpa [Profile] using hp)
        (allOddChildren ts cs ht hl.symm hc)
    · obtain ⟨cs, hl, hc, hp⟩ := oddBlueWords ts.length ho
      exact Good.fork true ts [blue] cs (by simpa [Profile] using hp)
        (allOddChildren ts cs ht hl.symm hc)
  · obtain ⟨cs, hv, hr, _⟩ := evenChildren ts ht
    apply Good.fork false ts [red] cs ?_ hv
    unfold Profile OddProfile
    simp [R, List.count_cons] at hr ⊢
    omega
  · obtain ⟨cs, hv, hr, hrest⟩ := evenChildren ts ht
    rcases hrest with h0 | ⟨ds,hd,h1⟩
    · apply Good.fork false ts [blue] cs ?_ hv
      unfold Profile OddProfile
      simp [R, B, List.count_cons] at hr h0 ⊢
      omega
    · apply Good.fork false ts [blue] ds ?_ hd
      unfold Profile OddProfile
      simp [R, List.count_cons] at h1 ⊢
      omega

theorem oneEdge (t : Tree) : OneEdge t :=
  Tree.rec (motive_1 := OneEdge) (motive_2 := fun ts => ∀ u ∈ ts, OneEdge u)
    oneNode (by simp)
    (fun h ts hh ht u hu => by
      simp only [List.mem_cons] at hu
      rcases hu with rfl | hu
      · exact hh
      · exact ht u hu) t

theorem evenRoot (t : Tree) (he : arity t % 2 = 0) : Good true t [] := by
  cases t with
  | fork ts =>
    obtain ⟨cs, hl, hc, hp⟩ := evenWords ts.length he
    apply Good.fork true ts [] cs ?_ (allOddChildren ts cs (fun t _ => oneEdge t) hl.symm hc)
    simpa [Profile, EvenProfile, R, B, List.count_cons] using hp

-- NEW: two actual external incidences, not a fictitious parent edge.
theorem evenDouble (t : Tree) (he : arity t % 2 = 0) (hp : 2 ≤ arity t) :
    Good true t [red, blue] := by
  cases t with
  | fork ts =>
    obtain ⟨cs, hl, hc, hprof⟩ := doubleWords ts.length he hp
    exact Good.fork true ts [red,blue] cs (by simpa [Profile] using hprof)
      (allOddChildren ts cs (fun t _ => oneEdge t) hl.symm hc)

theorem oddDouble (t : Tree) : Good false t [red, blue] := by
  cases t with
  | fork ts =>
    obtain ⟨cs, hv, hr, _⟩ := evenChildren ts (fun t _ => oneEdge t)
    apply Good.fork false ts [red,blue] cs ?_ hv
    unfold Profile OddProfile
    simp [R, List.count_cons] at hr ⊢
    omega

-- The same two labels are used at BOTH ends of the parallel connector.
theorem parallelSplice (a b : Tree) (he : arity a % 2 = 0) (hp : 2 ≤ arity a) :
    ∃ connector : List Color, connector.length = 2 ∧
      Good true a connector ∧ Good false b connector :=
  ⟨[red, blue], by decide, evenDouble a he hp, oddDouble b⟩

-- Primitive means no common integer divisor >1, equivalently gcd=1.
def Primitive (x y : Int) : Prop := ∀ p : Int, 1 < p → ¬ (p ∣ x ∧ p ∣ y)

theorem unit (x y : Int) (h : x = 1 ∨ x = -1) : Primitive x y := by
  intro p hp hxy
  have hunit : x.natAbs = 1 := by rcases h with rfl | rfl <;> decide
  have hn := Int.natAbs_dvd_natAbs.mpr hxy.1
  rw [hunit] at hn
  have hle := Nat.le_of_dvd (by decide : 0 < (1:Nat)) hn
  omega

theorem swapped (x y : Int) (h : Primitive x y) : Primitive y x := by
  intro p hp hh
  exact h p hp ⟨hh.2,hh.1⟩

theorem twoOdd (k : Int) : Primitive 2 (2*k-1) := by
  intro p hp hh
  have hn : p.natAbs ∣ (2 : Nat) := by
    have h := Int.natAbs_dvd_natAbs.mpr hh.1
    simpa using h
  have hle : p.natAbs ≤ 2 := Nat.le_of_dvd (by decide) hn
  have hp2 : p = 2 := by omega
  rw [hp2, Int.dvd_iff_emod_eq_zero] at hh
  omega

theorem primitiveProfiles (a b : List Color) (ha : EvenProfile a) (hb : OddProfile b) :
    Primitive ((R a : Int) - R b) ((B a : Int) - B b) := by
  rcases hb with hr | ⟨hr,hb⟩
  · rcases ha with ⟨h0,_⟩ | ⟨h2,_⟩ <;> apply unit <;> omega
  · rcases ha with ⟨h0,hb0|hb2⟩ | ⟨h2,he⟩
    · apply swapped; apply unit; omega
    · apply swapped; apply unit; omega
    · have hR : (R a : Int) - R b = 2 := by omega
      have hB : (B a : Int) - B b = 2 * (B a / 2 : Nat) - 1 := by omega
      rw [hR,hB]
      exact twoOdd (B a / 2)

-- Background padding does not change either marker count. This is the
-- literal preservation needed for unused parallel edges.
theorem backgroundPadding (xs : List Color) (n : Nat) :
    R (xs ++ List.replicate n background) = R xs ∧
    B (xs ++ List.replicate n background) = B xs := by
  simp [R, B, List.count_append, List.count_replicate]

theorem paddingProfiles (a b : List Color) (i j : Nat)
    (ha : EvenProfile a) (hb : OddProfile b) :
    Primitive ((R (a ++ List.replicate i background) : Int) - R (b ++ List.replicate j background))
      ((B (a ++ List.replicate i background) : Int) - B (b ++ List.replicate j background)) := by
  rw [(backgroundPadding a i).1, (backgroundPadding b j).1,
      (backgroundPadding a i).2, (backgroundPadding b j).2]
  exact primitiveProfiles a b ha hb

-- A doubled E-leaf cannot supply red: its red count is either 0 or 2,
-- while its unique O-neighbor has red count at most 1.
theorem leafBundle (xs : List Color) (he : EvenProfile xs) (bound : R xs ≤ 1) :
    R xs = 0 ∧ B xs % 2 = 0 := by
  rcases he with ⟨hr,hb|hb⟩ | ⟨hr,hb⟩ <;> omega

-- A sum of blue-even, red-free leaf bundles cannot satisfy an O-vertex.
theorem leafBundlesNotOdd (r b : Nat) (hr : r = 0) (hb : b % 2 = 0) :
    ¬ (r = 1 ∨ (r = 0 ∧ b = 1)) := by omega

-- For an odd ordinary degree, an even marker degree is at most degree-1.
theorem capacity (ds : List (Nat × Nat))
    (h : ∀ p ∈ ds, p.1 % 2 = 1 ∧ p.2 % 2 = 0 ∧ p.2 ≤ p.1) :
    (ds.map Prod.snd).sum + ds.length ≤ (ds.map Prod.fst).sum := by
  induction ds with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

-- Supply bound plus the bipartite-tree degree identity rules out covering
-- every O vertex by an edge from a nonleaf E vertex.
theorem treeCapacityObstruction (ds : List (Nat × Nat)) (nO : Nat)
    (h : ∀ p ∈ ds, p.1 % 2 = 1 ∧ p.2 % 2 = 0 ∧ p.2 ≤ p.1)
    (hTree : (ds.map Prod.fst).sum + 1 = ds.length + nO)
    (hCover : nO ≤ (ds.map Prod.snd).sum) : False := by
  have hc := capacity ds h
  omega

#print axioms oneEdge
#print axioms evenRoot
#print axioms evenDouble
#print axioms oddDouble
#print axioms parallelSplice
#print axioms primitiveProfiles
#print axioms paddingProfiles
#print axioms leafBundle
#print axioms leafBundlesNotOdd
#print axioms treeCapacityObstruction
end CrossMultigraph12
