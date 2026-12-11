import Std

/- Actual finite edge-incidence lists, with loops counted twice.  The finite
   planar capacity theorem is the only graph-theoretic premise in the repair
   theorem below.  A finite even edge set may be disconnected, as in Javaheri.
   Empty occurrences are allowed as padding of an indexed cover. -/
namespace FiniteRepairIncidence79

abbrev W := Nat → Nat
structure Gph where
  src : Nat → Nat
  dst : Nat → Nat
  inc : Nat → List Nat
  inc_spec : ∀ v e, (inc v).count e =
    (if src e = v then 1 else 0) + (if dst e = v then 1 else 0)

def indicator (C : List Nat) : W := fun e => if e ∈ C then 1 else 0

def deg (G : Gph) (w : W) (v : Nat) : Nat := ((G.inc v).map w).sum

def Eulerian (G : Gph) (w : W) : Prop := ∀ v, deg G w v % 2 = 0

def EvenSet (G : Gph) (C : List Nat) : Prop := C.Nodup ∧ Eulerian G (indicator C)

def Fits (w : W) (C : List Nat) : Prop := ∀ e ∈ C, 0 < w e

def Safe (G : Gph) (w : W) : Prop :=
  ∀ e, 0 < w e → ∃ C : List Nat, EvenSet G C ∧ e ∈ C ∧ Fits w C

def Finite (w : W) : Prop := ∃ L : List Nat, ∀ e, 0 < w e → e ∈ L

def Admissible (G : Gph) (w : W) : Prop :=
  (∀ e, w e ≤ 2) ∧ Eulerian G w ∧ Safe G w

structure Cover (G : Gph) (w : W) (I : Type) where
  cycles : I → List Nat
  even : ∀ i, EvenSet G (cycles i)
  hits : Nat → List I
  nd : ∀ e, (hits e).Nodup
  hit : ∀ e i, i ∈ hits e ↔ e ∈ cycles i
  count : ∀ e, (hits e).length = w e

def Coverable (G : Gph) (w : W) : Prop := ∃ I : Type, Nonempty (Cover G w I)

def FiniteCapacity (G : Gph) : Prop :=
  ∀ w, Admissible G w → Finite w → Coverable G w

private theorem sumAdd (L : List Nat) (a b : W) :
    (L.map (fun e => a e + b e)).sum = (L.map a).sum + (L.map b).sum := by
  induction L with
  | nil => simp
  | cons e L ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem degAdd (G : Gph) (a b : W) (v : Nat) :
    deg G (fun e => a e + b e) v = deg G a v + deg G b v :=
  sumAdd (G.inc v) a b

theorem evenAdd {G : Gph} {a b : W} (ha : Eulerian G a) (hb : Eulerian G b) :
    Eulerian G (fun e => a e + b e) := by
  intro v
  rw [degAdd]
  have := ha v
  have := hb v
  omega

theorem evenCorrection {G : Gph} {a b u w : W} (ha : Eulerian G a)
    (hu : Eulerian G u) (hw : Eulerian G w)
    (h : ∀ e, b e + w e = a e + u e) : Eulerian G b := by
  intro v
  have hh : (fun e => b e + w e) = (fun e => a e + u e) := funext h
  have hd := congrArg (fun x => deg G x v) hh
  rw [degAdd, degAdd] at hd
  have := ha v
  have := hu v
  have := hw v
  omega

private def uniq {I : Type} [DecidableEq I] : List I → List I
  | [] => []
  | i :: l => if i ∈ l then uniq l else i :: uniq l

private theorem memUniq {I : Type} [DecidableEq I] (L : List I) (i : I) :
    i ∈ uniq L ↔ i ∈ L := by
  induction L with
  | nil => simp [uniq]
  | cons j L ih =>
    simp only [uniq]
    split <;> rename_i h
    · rw [ih, List.mem_cons]; constructor
      · exact Or.inr
      · intro hh; rcases hh with hh | hh
        · simpa [hh] using h
        · exact hh
    · simp [ih]

private theorem ndUniq {I : Type} [DecidableEq I] (L : List I) : (uniq L).Nodup := by
  induction L with
  | nil => simp [uniq]
  | cons i L ih =>
    simp only [uniq]
    split <;> rename_i h
    · exact ih
    · exact List.nodup_cons.mpr ⟨fun hm => h ((memUniq L i).mp hm), ih⟩

def mass {G : Gph} {w : W} {I : Type} (P : Cover G w I) (L : List I) : W :=
  fun e => (L.filter (fun i => (P.cycles i).contains e)).length

theorem massLe {G : Gph} {w : W} {I : Type} (P : Cover G w I)
    {L : List I} (hn : L.Nodup) (e : Nat) : mass P L e ≤ w e := by
  rw [← P.count e]
  apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist hn)
  intro i hi
  exact (P.hit e i).mpr (List.contains_iff_mem.mp (List.mem_filter.mp hi).2)

theorem massSat {G : Gph} {w : W} {I : Type} (P : Cover G w I)
    {L : List I} (hn : L.Nodup) (e : Nat) (hh : ∀ i ∈ P.hits e, i ∈ L) :
    mass P L e = w e := by
  apply Nat.le_antisymm (massLe P hn e)
  rw [← P.count e]
  apply List.Nodup.length_le_of_subset (P.nd e)
  intro i hi
  exact List.mem_filter.mpr ⟨hh i hi, List.contains_iff_mem.mpr ((P.hit e i).mp hi)⟩

theorem massMono {G : Gph} {w : W} {I : Type} (P : Cover G w I)
    {L M : List I} (hn : L.Nodup) (hs : L ⊆ M) (e : Nat) : mass P L e ≤ mass P M e := by
  apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist hn)
  intro i hi
  have hh := List.mem_filter.mp hi
  exact List.mem_filter.mpr ⟨hs hh.1, hh.2⟩

theorem massPos {G : Gph} {w : W} {I : Type} (P : Cover G w I)
    (L : List I) (e : Nat) : 0 < mass P L e ↔ ∃ i ∈ L, e ∈ P.cycles i := by
  simp only [mass, ← List.countP_eq_length_filter, List.countP_pos_iff, List.contains_iff_mem]

private theorem massCons {G : Gph} {w : W} {I : Type} (P : Cover G w I)
    (i : I) (L : List I) : mass P (i :: L) = fun e => indicator (P.cycles i) e + mass P L e := by
  funext e
  by_cases h : e ∈ P.cycles i
  · simp [mass, indicator, h, Nat.add_comm]
  · simp [mass, indicator, h]

theorem zeroEven (G : Gph) : Eulerian G (fun _ => 0) := by
  intro v
  unfold deg
  induction G.inc v with
  | nil => simp
  | cons e l ih => simp [ih]

theorem massEven {G : Gph} {w : W} {I : Type} (P : Cover G w I) (L : List I) :
    Eulerian G (mass P L) := by
  induction L with
  | nil => exact zeroEven G
  | cons i L ih => rw [massCons]; exact evenAdd (P.even i).2 ih

private theorem lenPartition {I : Type} (l : List I) (p : I → Bool) :
    (l.filter p).length + (l.filter (fun i => !p i)).length = l.length := by
  induction l with
  | nil => simp
  | cons i l ih => cases h : p i <;> simp [h] at * <;> omega

noncomputable def remaining {G : Gph} {w : W} {I : Type} (P : Cover G w I)
    (L : List I) (hn : L.Nodup) : Cover G (fun e => w e - mass P L e) I := by
  classical
  let pred : I → Bool := fun i => decide (i ∈ L)
  refine { cycles := fun i => if i ∈ L then [] else P.cycles i,
           even := ?_, hits := fun e => (P.hits e).filter (fun i => !pred i),
           nd := ?_, hit := ?_, count := ?_ }
  · intro i
    split <;> rename_i h
    · refine ⟨by simp, ?_⟩
      have hz : indicator [] = fun _ => 0 := by funext e; simp [indicator]
      rw [hz]; exact zeroEven G
    · exact P.even i
  · intro e; exact List.Nodup.sublist List.filter_sublist (P.nd e)
  · intro e i
    by_cases h : i ∈ L <;> simp [pred, h, P.hit]
  · intro e
    have hlen : ((P.hits e).filter pred).length = mass P L e := by
      apply Nat.le_antisymm
      · apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist (P.nd e))
        intro i hi
        have hh := List.mem_filter.mp hi
        exact List.mem_filter.mpr ⟨by simpa [pred] using hh.2, List.contains_iff_mem.mpr ((P.hit e i).mp hh.1)⟩
      · apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist hn)
        intro i hi
        have hh := List.mem_filter.mp hi
        exact List.mem_filter.mpr ⟨(P.hit e i).mpr (List.contains_iff_mem.mp hh.2), by simpa [pred] using hh.1⟩
    have hp := lenPartition (P.hits e) pred
    rw [hlen, P.count] at hp
    omega

private theorem ndMap {I J : Type} (f : I → J) (hf : ∀ a b, f a = f b → a = b)
    (L : List I) (h : L.Nodup) : (L.map f).Nodup := by
  rw [List.Nodup, List.pairwise_map]
  exact h.imp (fun hn he => hn (hf _ _ he))

def combine {G : Gph} {a b : W} {I J : Type} (P : Cover G a I) (Q : Cover G b J) :
    Cover G (fun e => a e + b e) (Sum I J) := by
  refine {
    cycles := Sum.elim P.cycles Q.cycles
    even := ?_
    hits := fun e => (P.hits e).map Sum.inl ++ (Q.hits e).map Sum.inr
    nd := ?_
    hit := ?_
    count := ?_ }
  · intro i; cases i with | inl i => exact P.even i | inr j => exact Q.even j
  · intro e
    apply List.nodup_append.mpr
    refine ⟨ndMap Sum.inl (by intro a b h; injection h) _ (P.nd e),
      ndMap Sum.inr (by intro a b h; injection h) _ (Q.nd e), ?_⟩
    intro x hx y hy he
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨j, _, rfl⟩ := List.mem_map.mp hy
    contradiction
  · intro e i; cases i <;> simp [P.hit, Q.hit, List.mem_map]
  · intro e; simp [P.count, Q.count]

theorem coveredSafe {G : Gph} {w : W} {I : Type} (P : Cover G w I) : Safe G w := by
  intro e he
  have hh : (P.hits e).length > 0 := by rw [P.count]; exact he
  cases h : P.hits e with
  | nil => simp [h] at hh
  | cons i L =>
    have hi : i ∈ P.hits e := by simp [h]
    refine ⟨P.cycles i, P.even i, (P.hit e i).mp hi, ?_⟩
    intro f hf
    have hm : i ∈ P.hits f := (P.hit f i).mpr hf
    rw [← P.count f]
    exact List.length_pos_iff.mpr (fun hn => by simp [hn] at hm)

/-- Independent finite-repair proof using actual even-subgraph incidence
    and indexed occurrences.  The only conditional premise is finite capacity. -/
theorem repairForward (G : Gph) (fc : FiniteCapacity G) (w u : W)
    (hw : Admissible G w) (hu : Admissible G u) (D : List Nat)
    (hd : ∀ e, e ∉ D → w e = u e) (cov : Coverable G w) : Coverable G u := by
  classical
  obtain ⟨I, ⟨P⟩⟩ := cov
  let L0 := uniq (D.flatMap P.hits)
  have nd0 : L0.Nodup := ndUniq _
  have hit0 : ∀ e ∈ D, ∀ i ∈ P.hits e, i ∈ L0 := by
    intro e he i hi
    exact (memUniq _ _).mpr (List.mem_flatMap.mpr ⟨e, he, hi⟩)
  let a0 := mass P L0
  let b0 : W := fun e => if e ∈ D then u e else a0 e
  let F := D ++ L0.flatMap P.cycles
  have Fsupport : ∀ e, 0 < b0 e → e ∈ F := by
    intro e he
    by_cases h : e ∈ D
    · exact List.mem_append.mpr (Or.inl h)
    · have hp : 0 < a0 e := by simpa [b0, h] using he
      obtain ⟨i, hi, he⟩ := (massPos P L0 e).mp hp
      exact List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr ⟨i, hi, he⟩))
  have b0le : ∀ e, b0 e ≤ u e := by
    intro e
    by_cases h : e ∈ D
    · simp [b0, h]
    · simpa [b0, h, ← hd e h] using massLe P nd0 e
  let K : Nat → List Nat := fun e => if h : 0 < b0 e then
    Classical.choose (hu.2.2 e (Nat.lt_of_lt_of_le h (b0le e))) else []
  have Kspec : ∀ e, 0 < b0 e → EvenSet G (K e) ∧ e ∈ K e ∧ Fits u (K e) := by
    intro e he
    simp only [K, dite_eq_left he]
    exact Classical.choose_spec (hu.2.2 e (Nat.lt_of_lt_of_le he (b0le e)))
  let T := F.flatMap K
  let L1 := uniq (L0 ++ T.flatMap P.hits)
  have nd1 : L1.Nodup := ndUniq _
  have incl : L0 ⊆ L1 := by
    intro i hi; exact (memUniq _ _).mpr (List.mem_append.mpr (Or.inl hi))
  have hit1 : ∀ e ∈ T, ∀ i ∈ P.hits e, i ∈ L1 := by
    intro e he i hi
    exact (memUniq _ _).mpr (List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr ⟨e, he, hi⟩)))
  let a1 := mass P L1
  let b1 : W := fun e => if e ∈ D then u e else a1 e
  have a1sat : ∀ e ∈ D, a1 e = w e := by
    intro e he; exact massSat P nd1 e (fun i hi => incl (hit0 e he i hi))
  have b1le : ∀ e, b1 e ≤ u e := by
    intro e
    by_cases h : e ∈ D
    · simp [b1, h]
    · simpa [b1, h, ← hd e h] using massLe P nd1 e
  have identity : ∀ e, b1 e + w e = a1 e + u e := by
    intro e; by_cases h : e ∈ D
    · simp [b1, h, a1sat e h, Nat.add_comm]
    · simp [b1, h, hd e h]
  have b1safe : Safe G b1 := by
    intro e he
    by_cases h0 : 0 < b0 e
    · have hs := Kspec e h0
      refine ⟨K e, hs.1, hs.2.1, ?_⟩
      intro f hf
      by_cases h : f ∈ D
      · simpa [b1, h] using hs.2.2 f hf
      · have ht : f ∈ T := List.mem_flatMap.mpr ⟨e, Fsupport e h0, hf⟩
        have hsat := massSat P nd1 f (hit1 f ht)
        simpa [b1, h, a1, hsat, hd f h] using hs.2.2 f hf
    · have hout : e ∉ D := by
        intro h
        have : b0 e = b1 e := by simp [b0, b1, h]
        omega
      have hp : 0 < a1 e := by simpa [b1, hout] using he
      obtain ⟨i, hi, he⟩ := (massPos P L1 e).mp hp
      have hnew : i ∉ L0 := by
        intro h
        have hm : 0 < a0 e := (massPos P L0 e).mpr ⟨i, h, he⟩
        have : 0 < b0 e := by simpa [b0, hout] using hm
        exact h0 this
      refine ⟨P.cycles i, P.even i, he, ?_⟩
      intro f hf
      have hn : f ∉ D := by
        intro hd'; exact hnew (hit0 f hd' i ((P.hit f i).mpr hf))
      have hp : 0 < a1 f := (massPos P L1 f).mpr ⟨i, hi, hf⟩
      simpa [b1, hn] using hp
  have b1fin : Finite b1 := by
    refine ⟨D ++ L1.flatMap P.cycles, ?_⟩
    intro e he
    by_cases h : e ∈ D
    · exact List.mem_append.mpr (Or.inl h)
    · have hp : 0 < a1 e := by simpa [b1, h] using he
      obtain ⟨i, hi, he⟩ := (massPos P L1 e).mp hp
      exact List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr ⟨i, hi, he⟩))
  have badm : Admissible G b1 := ⟨fun e => Nat.le_trans (b1le e) (hu.1 e),
    evenCorrection (massEven P L1) hu.2.1 hw.2.1 identity, b1safe⟩
  obtain ⟨J, ⟨Q⟩⟩ := fc b1 badm b1fin
  have heq : (fun e => (w e - a1 e) + b1 e) = u := by
    funext e
    have hh := identity e
    have hle := massLe P nd1 e
    change a1 e ≤ w e at hle
    omega
  rw [← heq]
  exact ⟨Sum I J, ⟨combine (remaining P L1 nd1) Q⟩⟩

theorem finiteRepair (G : Gph) (fc : FiniteCapacity G) (w u : W)
    (hw : Admissible G w) (hu : Admissible G u) (D : List Nat)
    (hd : ∀ e, e ∉ D → w e = u e) : Coverable G w ↔ Coverable G u :=
  ⟨repairForward G fc w u hw hu D hd,
   repairForward G fc u w hu hw D (fun e he => (hd e he).symm)⟩

/-- Each vertex sees only finitely many indexed occurrences of a cover. -/
theorem coveredEven {G : Gph} {w : W} {I : Type} (P : Cover G w I) : Eulerian G w := by
  classical
  intro v
  let L := uniq ((G.inc v).flatMap P.hits)
  have hs : ∀ e ∈ G.inc v, mass P L e = w e := by
    intro e he
    apply massSat P (ndUniq _) e
    intro i hi
    exact (memUniq _ _).mpr (List.mem_flatMap.mpr ⟨e, he, hi⟩)
  have hdeg : deg G w v = deg G (mass P L) v := by
    unfold deg
    rw [List.map_congr_left (fun e he => (hs e he).symm)]
  rw [hdeg]
  exact massEven P L v

/-- Finite overlapping prescribed occurrences (including repetitions) extend
    precisely when their unsaturated residual is safe.  No planarity premise
    other than finite capacity and the existence of the initial double cover. -/
theorem finiteOverlappingExtension (G : Gph) (fc : FiniteCapacity G)
    (base : Coverable G (fun _ => 2)) (p : W)
    (prescribed : Coverable G p) (hp : ∀ e, p e ≤ 2) (fin : Finite p) :
    Coverable G (fun e => 2 - p e) ↔ Safe G (fun e => 2 - p e) := by
  constructor
  · rintro ⟨I, ⟨P⟩⟩
    exact coveredSafe P
  · intro hs
    obtain ⟨I, ⟨P⟩⟩ := prescribed
    obtain ⟨J, ⟨B⟩⟩ := base
    obtain ⟨D, hD⟩ := fin
    let w : W := fun _ => 2
    let u : W := fun e => 2 - p e
    have hw : Admissible G w := ⟨by intro e; exact Nat.le_refl _, coveredEven B, coveredSafe B⟩
    have he : Eulerian G u := by
      intro v
      have hh : (fun e => u e + p e) = w := by
        funext e
        change 2 - p e + p e = 2
        have := hp e
        omega
      have hd := congrArg (fun x => deg G x v) hh
      rw [degAdd] at hd
      have := coveredEven P v
      have := hw.2.1 v
      omega
    have hu : Admissible G u := ⟨by intro e; exact Nat.sub_le 2 (p e), he, hs⟩
    have hd : ∀ e, e ∉ D → w e = u e := by
      intro e hn
      have hz : p e = 0 := by
        apply Nat.eq_zero_of_not_pos
        exact fun h => hn (hD e h)
      simp [w, u, hz]
    exact repairForward G fc w u hw hu D hd ⟨J, ⟨B⟩⟩

#print axioms coveredEven
#print axioms finiteOverlappingExtension
#print axioms degAdd
#print axioms evenCorrection
#print axioms coveredSafe
#print axioms repairForward
#print axioms finiteRepair
end FiniteRepairIncidence79
