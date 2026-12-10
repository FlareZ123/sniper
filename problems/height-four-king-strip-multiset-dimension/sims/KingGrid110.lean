import Std

set_option linter.unusedSimpArgs false

namespace KingGrid110

abbrev Point := Int × Int

def box (B L : Int) (p : Point) : Prop := 0 ≤ p.1 ∧ p.1 ≤ B ∧ 0 ≤ p.2 ∧ p.2 ≤ L

def absI (x : Int) : Int := max x (-x)

def distance (p q : Point) : Int := max (absI (p.1-q.1)) (absI (p.2-q.2))

def profile (s : List Point) (p : Point) : List Int := s.map (distance p)

def resolves (B L : Int) (s : List Point) : Prop :=
  ∀ p q, box B L p → box B L q → p ≠ q → ¬ (profile s p).Perm (profile s q)

def locallyResolves (B L : Int) (s : List Point) : Prop :=
  ∀ x y z, box B L (x,y) → box B L (x,z) → y ≠ z →
    ¬ (profile s (x,y)).Perm (profile s (x,z))

theorem resolves_local {B L : Int} {s : List Point} (h : resolves B L s) : locallyResolves B L s := by
  intro x y z hp hq hn
  apply h _ _ hp hq
  intro he
  exact hn (congrArg Prod.snd he)

theorem multiset_semantics (s : List Point) (p q : Point) :
  (profile s p).Perm (profile s q) ↔ ∀ r : Int, (profile s p).count r = (profile s q).count r :=
  List.perm_iff_count

theorem distance_nonneg (p q : Point) : 0 ≤ distance p q := by
  rcases p with ⟨x,y⟩
  rcases q with ⟨a,b⟩
  simp [distance,absI,Int.max_def]
  split <;> split <;> split <;> omega

theorem distance_le_iff (p q : Point) (r : Int) :
  distance p q ≤ r ↔ p.1-q.1 ≤ r ∧ q.1-p.1 ≤ r ∧ p.2-q.2 ≤ r ∧ q.2-p.2 ≤ r := by
  rcases p with ⟨x,y⟩
  rcases q with ⟨a,b⟩
  simp only [distance,absI,Int.max_le,Prod.fst,Prod.snd]
  omega

theorem distance_ge_iff (p q : Point) (r : Int) :
  r ≤ distance p q ↔ r ≤ p.1-q.1 ∨ r ≤ q.1-p.1 ∨ r ≤ p.2-q.2 ∨ r ≤ q.2-p.2 := by
  have h := distance_le_iff p q (r-1)
  omega

theorem distance_zero_iff (p q : Point) : distance p q = 0 ↔ p = q := by
  have h := distance_le_iff p q 0
  have hn := distance_nonneg p q
  rcases p with ⟨x,y⟩
  rcases q with ⟨a,b⟩
  simp only [Prod.mk.injEq,Prod.fst,Prod.snd] at *
  omega

theorem distance_comm (p q : Point) : distance p q = distance q p := by
  have h := distance_le_iff p q (distance q p)
  have h' := (distance_le_iff q p (distance q p)).mp (Int.le_refl _)
  have h2 := distance_le_iff q p (distance p q)
  have h2' := (distance_le_iff p q (distance p q)).mp (Int.le_refl _)
  omega

theorem distance_triangle (p q r : Point) : distance p r ≤ distance p q + distance q r := by
  have hp := (distance_le_iff p q (distance p q)).mp (Int.le_refl _)
  have hq := (distance_le_iff q r (distance q r)).mp (Int.le_refl _)
  apply (distance_le_iff p r _).mpr
  omega

-- Literal strong-product adjacency: distinct points; each coordinate changes by at most one.
def kingStep (p q : Point) : Prop := p ≠ q ∧ distance p q ≤ 1

inductive Walk (B L : Int) : Point → Point → Nat → Prop where
| nil (p) : box B L p → Walk B L p p 0
| cons {p q r n} : box B L p → kingStep p q → Walk B L q r n → Walk B L p r (n+1)

theorem walk_lower {B L : Int} {p q : Point} {n : Nat} (h : Walk B L p q n) : distance p q ≤ (n:Int) := by
  induction h with
  | nil p hp => have hz := (distance_zero_iff p p).mpr rfl; omega
  | @cons p q r n hp hs _ ih =>
    have ht := distance_triangle p q r
    have := hs.2
    omega

def nextCoordinate (a b : Int) : Int := if a < b then a+1 else if b < a then a-1 else a

def nextPoint (p q : Point) : Point := (nextCoordinate p.1 q.1, nextCoordinate p.2 q.2)

theorem nextCoordinate_bounds {M a b : Int} (ha : 0 ≤ a ∧ a ≤ M) (hb : 0 ≤ b ∧ b ≤ M) :
    0 ≤ nextCoordinate a b ∧ nextCoordinate a b ≤ M := by
  unfold nextCoordinate
  split <;> (try split) <;> omega

theorem nextCoordinate_step (a b : Int) : absI (a-nextCoordinate a b) ≤ 1 := by
  unfold nextCoordinate absI
  split <;> (try split) <;> omega

theorem nextCoordinate_distance (a b : Int) : absI (nextCoordinate a b-b) = max 0 (absI (a-b)-1) := by
  unfold nextCoordinate absI
  split <;> (try split) <;> omega

theorem nextPoint_dist (p q : Point) : distance (nextPoint p q) q = max 0 (distance p q-1) := by
  unfold distance nextPoint
  simp only [Prod.fst,Prod.snd,nextCoordinate_distance]
  omega

theorem nextPoint_box {B L : Int} {p q : Point} (hp : box B L p) (hq : box B L q) : box B L (nextPoint p q) := by
  have hx := nextCoordinate_bounds (a:=p.1) (b:=q.1) ⟨hp.1,hp.2.1⟩ ⟨hq.1,hq.2.1⟩
  have hy := nextCoordinate_bounds (a:=p.2) (b:=q.2) ⟨hp.2.2.1,hp.2.2.2⟩ ⟨hq.2.2.1,hq.2.2.2⟩
  exact ⟨hx.1,hx.2,hy.1,hy.2⟩

theorem nextPoint_step {p q : Point} (hne : p ≠ q) : kingStep p (nextPoint p q) := by
  have hdist := distance_nonneg p q
  have hnz : distance p q ≠ 0 := fun h => hne ((distance_zero_iff p q).mp h)
  have hd := nextPoint_dist p q
  constructor
  · intro h
    rw [← h] at hd
    omega
  · unfold distance nextPoint
    simp only [Prod.fst,Prod.snd,Int.max_le]
    exact ⟨nextCoordinate_step p.1 q.1,nextCoordinate_step p.2 q.2⟩

theorem exact_walk_aux (B L : Int) (n : Nat) (p q : Point)
    (hp : box B L p) (hq : box B L q) (hd : distance p q = (n:Int)) : Walk B L p q n := by
  induction n generalizing p with
  | zero =>
    have he := (distance_zero_iff p q).mp (by simpa using hd)
    subst q
    exact Walk.nil p hp
  | succ n ih =>
    have hne : p ≠ q := by
      intro he
      subst q
      have hz := (distance_zero_iff p p).mpr rfl
      omega
    have hnext := nextPoint_dist p q
    have hd' : distance (nextPoint p q) q = (n:Int) := by omega
    exact Walk.cons hp (nextPoint_step hne) (ih _ (nextPoint_box hp hq) hd')

theorem exact_walk {B L : Int} {p q : Point} (hp : box B L p) (hq : box B L q) :
    Walk B L p q (distance p q).toNat := by
  apply exact_walk_aux B L _ p q hp hq
  exact (Int.toNat_of_nonneg (distance_nonneg p q)).symm

-- Common blind contributions can be cancelled exactly, not ordered-vector resolution.
theorem blind_distance {B L x y a b : Int} (hp : box B L (x,y)) (hm : box B L (a,b))
    (h : L ≤ absI (x-a)) : distance (x,y) (a,b) = absI (x-a) := by
  unfold distance absI at *
  simp only [box,Prod.fst,Prod.snd] at *
  omega

theorem row_blind {B L x y z : Int} {s : List Point}
    (hy : box B L (x,y)) (hz : box B L (x,z))
    (hs : ∀ p ∈ s, box B L p ∧ L ≤ absI (x-p.1)) :
    profile s (x,y) = profile s (x,z) := by
  unfold profile
  apply List.map_inj_left.mpr
  intro p hmem
  have hb := hs p hmem
  rcases p with ⟨a,b⟩
  exact (blind_distance hy hb.1 hb.2).trans (blind_distance hz hb.1 hb.2).symm

theorem append_collision {s t : List Point} {p q : Point}
    (h : (profile s p).Perm (profile s q)) (ht : profile t p = profile t q) :
    (profile (s++t) p).Perm (profile (s++t) q) := by
  simp only [profile,List.map_append] at *
  rw [ht]
  exact h.append_right _

-- Translation preserves the literal distance and hence all profiles.
theorem translate_distance (x y a b c : Int) :
  distance (x+c,y) (a+c,b) = distance (x,y) (a,b) := by
  simp only [distance,absI,Prod.fst,Prod.snd]
  have h : x+c-(a+c)=x-a := by omega
  rw [h]

-- Three local marks in a 4x4 square can never separate every row at every column.
-- This is a direct literal finite certificate, not a transfer-state computation.
def idPoint (i : Nat) : Point := ((i/4 : Nat), (i%4 : Nat))

def tripleCollision (i j k : Nat) : Bool :=
  (List.range 4).any fun x =>
    (List.range 4).any fun y =>
      (List.range 4).any fun z =>
        y < z && (profile [idPoint i,idPoint j,idPoint k] (x,y)).isPerm
                    (profile [idPoint i,idPoint j,idPoint k] (x,z))

def allTriplesCollide : Bool :=
  (List.range 16).all fun i => (List.range 16).all fun j =>
    (List.range 16).all fun k => !(i<j && j<k) || tripleCollision i j k

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem allTriplesCollide_true : allTriplesCollide = true := by decide

theorem literal_triple_collision {i j k : Nat} (hi : i<j) (hj : j<k) (hk : k<16) :
    ∃ x y z : Nat, x<4 ∧ y<z ∧ z<4 ∧
      (profile [idPoint i,idPoint j,idPoint k] (x,y)).Perm
      (profile [idPoint i,idPoint j,idPoint k] (x,z)) := by
  have h0 := allTriplesCollide_true
  unfold allTriplesCollide at h0
  have h1 := List.all_eq_true.mp h0 i (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 j (List.mem_range.mpr (by omega))
  have h3 := List.all_eq_true.mp h2 k (List.mem_range.mpr hk)
  have h4 : tripleCollision i j k = true := by simpa [hi,hj] using h3
  unfold tripleCollision at h4
  obtain ⟨x,hx,hx'⟩ := List.any_eq_true.mp h4
  obtain ⟨y,hy,hy'⟩ := List.any_eq_true.mp hx'
  obtain ⟨z,hz,hz'⟩ := List.any_eq_true.mp hy'
  have hh := Bool.and_eq_true_iff.mp hz'
  exact ⟨x,y,z,List.mem_range.mp hx,of_decide_eq_true hh.1,List.mem_range.mp hz,List.isPerm_iff.mp hh.2⟩

-- Bridge the finite enumeration to literal arbitrary integer coordinates.
def pointId (p : Point) : Nat := (4*p.1+p.2).toNat

theorem pointId_lt {p : Point} (hp : box 3 3 p) : pointId p < 16 := by
  rcases p with ⟨x,y⟩
  simp [pointId,box] at *
  omega

theorem idPoint_pointId {p : Point} (hp : box 3 3 p) : idPoint (pointId p) = p := by
  rcases p with ⟨x,y⟩
  simp only [pointId,box,Prod.fst,Prod.snd] at *
  unfold idPoint
  simp only [Prod.mk.injEq,Int.natCast_ediv,Int.natCast_emod]
  rw [Int.toNat_of_nonneg (by omega : 0 ≤ 4*x+y)]
  constructor <;> omega

theorem perm_collision {s t : List Point} {p q : Point} (hst : s.Perm t)
    (h : (profile t p).Perm (profile t q)) : (profile s p).Perm (profile s q) :=
  (hst.map (distance p)).trans (h.trans (hst.map (distance q)).symm)

theorem sorted_triple_collision {p q r : Point}
    (hp : box 3 3 p) (hq : box 3 3 q) (hr : box 3 3 r)
    (h1 : pointId p < pointId q) (h2 : pointId q < pointId r) :
    ∃ x y z : Int, box 3 3 (x,y) ∧ box 3 3 (x,z) ∧ y < z ∧
      (profile [p,q,r] (x,y)).Perm (profile [p,q,r] (x,z)) := by
  obtain ⟨x,y,z,hx,hy,hz,h⟩ := literal_triple_collision h1 h2 (pointId_lt hr)
  rw [idPoint_pointId hp,idPoint_pointId hq,idPoint_pointId hr] at h
  exact ⟨x,y,z,by simp [box]; omega,by simp [box]; omega,by omega,h⟩

theorem arbitrary_triple_collision {p q r : Point}
    (hp : box 3 3 p) (hq : box 3 3 q) (hr : box 3 3 r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
    ∃ x y z : Int, box 3 3 (x,y) ∧ box 3 3 (x,z) ∧ y < z ∧
      (profile [p,q,r] (x,y)).Perm (profile [p,q,r] (x,z)) := by
  have d1 : pointId p ≠ pointId q := by
    intro h
    apply hpq
    rw [← idPoint_pointId hp, ← idPoint_pointId hq,h]
  have d2 : pointId p ≠ pointId r := by
    intro h
    apply hpr
    rw [← idPoint_pointId hp, ← idPoint_pointId hr,h]
  have d3 : pointId q ≠ pointId r := by
    intro h
    apply hqr
    rw [← idPoint_pointId hq, ← idPoint_pointId hr,h]
  have transport (t : List Point) (hperm : [p,q,r].Perm t)
      (h : ∃ x y z : Int, box 3 3 (x,y) ∧ box 3 3 (x,z) ∧ y < z ∧
        (profile t (x,y)).Perm (profile t (x,z))) :
      ∃ x y z : Int, box 3 3 (x,y) ∧ box 3 3 (x,z) ∧ y < z ∧
        (profile [p,q,r] (x,y)).Perm (profile [p,q,r] (x,z)) := by
    obtain ⟨x,y,z,hx,hz,hy,h⟩ := h
    exact ⟨x,y,z,hx,hz,hy,perm_collision hperm h⟩
  by_cases a : pointId p < pointId q
  · by_cases b : pointId q < pointId r
    · exact sorted_triple_collision hp hq hr a b
    · by_cases c : pointId p < pointId r
      · exact transport [p,r,q] (.cons p (.swap r q []))
          (sorted_triple_collision hp hr hq c (by omega))
      · exact transport [r,p,q] ((List.Perm.cons p (.swap r q [])).trans (.swap r p [q]))
          (sorted_triple_collision hr hp hq (by omega) a)
  · by_cases b : pointId p < pointId r
    · exact transport [q,p,r] (.swap q p [r])
        (sorted_triple_collision hq hp hr (by omega) b)
    · by_cases c : pointId q < pointId r
      · exact transport [q,r,p] ((List.Perm.swap q p [r]).trans (.cons q (.swap r p [])))
          (sorted_triple_collision hq hr hp c (by omega))
      · exact transport [r,q,p]
          ((List.Perm.swap q p [r]).trans ((List.Perm.cons q (.swap r p [])).trans (.swap r q [p])))
          (sorted_triple_collision hr hq hp (by omega) (by omega))

-- A horizontal block with three distinct landmarks and all other marks blind
-- on that block cannot resolve even locally, at arbitrary width.
theorem isolated_triple {B c : Int} {p q r : Point} {s : List Point}
    (hc : 0 ≤ c ∧ c+3 ≤ B)
    (hp : box 3 3 p) (hq : box 3 3 q) (hr : box 3 3 r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (hs : ∀ a ∈ s, box B 3 a ∧ (a.1 ≤ c-3 ∨ c+6 ≤ a.1)) :
    ¬ locallyResolves B 3 ([(p.1+c,p.2),(q.1+c,q.2),(r.1+c,r.2)] ++ s) := by
  obtain ⟨x,y,z,hy,hz,hn,h⟩ := arbitrary_triple_collision hp hq hr hpq hpr hqr
  have hxy : box B 3 (x+c,y) := by simp [box] at *; omega
  have hxz : box B 3 (x+c,z) := by simp [box] at *; omega
  have ht := row_blind hxy hxz (s:=s) (by
    intro a ha
    obtain ⟨hab,had⟩ := hs a ha
    refine ⟨hab,?_⟩
    simp [absI,box] at *
    omega)
  have h' : (profile [(p.1+c,p.2),(q.1+c,q.2),(r.1+c,r.2)] (x+c,y)).Perm
      (profile [(p.1+c,p.2),(q.1+c,q.2),(r.1+c,r.2)] (x+c,z)) := by
    simpa only [profile,List.map_cons,List.map_nil,translate_distance] using h
  intro hres
  exact hres (x+c) y z hxy hxz (by omega) (append_collision h' ht)

-- Use arbitrary finite index sets to isolate a local collision from the other marks.
def indexedMarks (m : Nat) (p : Nat → Point) : List Point := (List.range m).map p

def remaining (m : Nat) (p : Nat → Point) (t : List Nat) : List Point :=
  ((List.range m).filter fun i => !t.contains i).map p

theorem indexed_partition {m : Nat} {p : Nat → Point} {t : List Nat}
    (hn : t.Nodup) (ht : ∀ i ∈ t, i<m) :
    (indexedMarks m p).Perm (t.map p ++ remaining m p t) := by
  have hnd : ((List.range m).filter fun i => !t.contains i).Nodup :=
    List.Pairwise.filter _ List.nodup_range
  have hnd' : (t ++ (List.range m).filter (fun i => !t.contains i)).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hn,hnd,?_⟩
    intro a ha b hb he
    subst b
    have hb' := (List.mem_filter.mp hb).2
    simp at hb'
    exact hb' ha
  have he : (List.range m).Perm (t ++ (List.range m).filter fun i => !t.contains i) := by
    apply (List.perm_ext_iff_of_nodup List.nodup_range hnd').mpr
    intro i
    simp only [List.mem_range,List.mem_append,List.mem_filter]
    by_cases h : i ∈ t
    · simp [h,ht i h]
    · simp [h]
  simpa only [indexedMarks,remaining,List.map_append] using he.map p

theorem remaining_mem {m : Nat} {p : Nat → Point} {t : List Nat} {a : Point}
    (h : a ∈ remaining m p t) : ∃ i<m, i ∉ t ∧ p i = a := by
  obtain ⟨i,hi,he⟩ := List.mem_map.mp h
  have hh := List.mem_filter.mp hi
  exact ⟨i,List.mem_range.mp hh.1,by simpa using hh.2,he⟩

theorem indexed_local_collision {B L : Int} {m : Nat} {p : Nat → Point} {t : List Nat}
    (hn : t.Nodup) (ht : ∀ i ∈ t, i<m)
    (hbox : ∀ i<m, box B L (p i))
    {x y z : Int} (hy : box B L (x,y)) (hz : box B L (x,z)) (hne : y ≠ z)
    (hblind : ∀ i<m, i ∉ t → L ≤ absI (x-(p i).1))
    (hcol : (profile (t.map p) (x,y)).Perm (profile (t.map p) (x,z))) :
    ¬ locallyResolves B L (indexedMarks m p) := by
  have hb : profile (remaining m p t) (x,y) = profile (remaining m p t) (x,z) := by
    apply row_blind hy hz
    intro a ha
    obtain ⟨i,hi,hit,he⟩ := remaining_mem ha
    subst a
    exact ⟨hbox i hi,hblind i hi hit⟩
  intro hres
  exact hres x y z hy hz hne (perm_collision (indexed_partition hn ht) (append_collision hcol hb))

-- Height four: both central rows are indistinguishable from horizontal
-- distances at least two, even though the full-row blindness radius is three.
theorem central_coverage {B x : Int} {m : Nat} {p : Nat → Point}
    (hx : 0 ≤ x ∧ x ≤ B) (hbox : ∀ i<m, box B 3 (p i))
    (hres : locallyResolves B 3 (indexedMarks m p)) :
    ∃ i<m, absI (x-(p i).1) ≤ 1 := by
  classical
  by_cases h : ∃ i<m, absI (x-(p i).1) ≤ 1
  · exact h
  exfalso
  apply hres x 1 2 (by simp [box,hx]) (by simp [box,hx]) (by decide)
  apply List.Perm.of_eq
  unfold profile indexedMarks
  simp only [List.map_map]
  apply List.map_inj_left.mpr
  intro i hi
  have hi' := List.mem_range.mp hi
  have hh := hbox i hi'
  have hf : ¬ absI (x-(p i).1) ≤ 1 := fun hle => h ⟨i,hi',hle⟩
  simp [Function.comp_def,distance,absI,box] at *
  omega

-- A single mark with horizontal displacement one cannot distinguish its
-- own row from a neighbouring row.
theorem single_mark_collision {x a b : Int} (hb : 0 ≤ b ∧ b ≤ 3)
    (ha : absI (x-a) = 1) :
    ∃ y z : Int, 0 ≤ y ∧ y ≤ 3 ∧ 0 ≤ z ∧ z ≤ 3 ∧ y ≠ z ∧
      (profile [(a,b)] (x,y)).Perm (profile [(a,b)] (x,z)) := by
  let z := if b=0 then 1 else b-1
  have hz : 0 ≤ z ∧ z ≤ 3 ∧ b ≠ z := by dsimp [z]; split <;> omega
  refine ⟨b,z,hb.1,hb.2,hz.1,hz.2.1,hz.2.2,?_⟩
  apply List.Perm.of_eq
  simp only [profile,List.map_cons,List.map_nil,List.cons.injEq,distance,Prod.fst,Prod.snd,ha]
  simp [absI,z]
  split <;> omega

-- Two distinct marks with equal horizontal displacements 0 or 1 collide
-- on their own rows (or adjacent rows when their rows coincide).
theorem equal_displacement_collision {x a b c d : Int}
    (hb : 0 ≤ b ∧ b ≤ 3) (hd : 0 ≤ d ∧ d ≤ 3)
    (he : absI (x-a) = absI (x-c)) (hh : absI (x-a) ≤ 1)
    (hne : (a,b) ≠ (c,d)) :
    ∃ y z : Int, 0 ≤ y ∧ y ≤ 3 ∧ 0 ≤ z ∧ z ≤ 3 ∧ y ≠ z ∧
      (profile [(a,b),(c,d)] (x,y)).Perm (profile [(a,b),(c,d)] (x,z)) := by
  by_cases h : b=d
  · subst d
    have hpos : absI (x-a) = 1 := by
      have hn : a ≠ c := fun hc => hne (by simp [hc])
      unfold absI at *
      omega
    obtain ⟨y,z,hy,hy',hz,hz',hyz,hp⟩ := single_mark_collision hb hpos
    have hq : (profile [(c,b)] (x,y)) = (profile [(c,b)] (x,z)) := by
      have hpr : profile [(a,b)] (x,y) = profile [(a,b)] (x,z) := by
        simpa [profile] using hp
      simpa [profile,distance,← he] using hpr
    exact ⟨y,z,hy,hy',hz,hz',hyz,append_collision hp hq⟩
  · refine ⟨b,d,hb.1,hb.2,hd.1,hd.2,h,?_⟩
    have hb' : absI (b-b)=0 := by simp [absI]
    have hd' : absI (d-d)=0 := by simp [absI]
    have hbd : absI (b-d)=absI (d-b) := by unfold absI; omega
    have hn0 : 0 ≤ absI (x-a) := by unfold absI; omega
    simp only [profile,List.map_cons,List.map_nil,distance,Prod.fst,Prod.snd,← he,hb',hd',← hbd,Int.max_eq_left hn0]
    exact List.Perm.swap _ _ []

-- The endpoint two-mark obstruction is a 4x4 literal enumeration, checked
-- independently of the three-mark enumeration and arbitrary-width transfer.
def boundaryPairCollision (a b t : Nat) : Bool :=
  (List.range 2).any fun x => (List.range 4).any fun y => (List.range 4).any fun z =>
    y<z && (profile [(1,a),(t,b)] (x,y)).isPerm (profile [(1,a),(t,b)] (x,z))

def allBoundaryPairsCollide : Bool :=
  (List.range 4).all fun a => (List.range 4).all fun b =>
    (List.range 3).all fun t => !(1≤t && (t≠1 || a≠b)) || boundaryPairCollision a b t

theorem allBoundaryPairsCollide_true : allBoundaryPairsCollide=true := by decide

theorem boundary_pair_collision {a b t : Int} (ha : 0≤a ∧ a≤3) (hb : 0≤b ∧ b≤3)
    (ht : 1≤t ∧ t≤2) (hne : (1,a) ≠ (t,b)) :
    ∃ x y z : Int, 0≤x ∧ x≤1 ∧ 0≤y ∧ y≤3 ∧ 0≤z ∧ z≤3 ∧ y≠z ∧
      (profile [(1,a),(t,b)] (x,y)).Perm (profile [(1,a),(t,b)] (x,z)) := by
  have ha' : a.toNat<4 := by omega
  have hb' : b.toNat<4 := by omega
  have ht' : t.toNat<3 := by omega
  have hne' : t.toNat≠1 ∨ a.toNat≠b.toNat := by
    by_cases h : t.toNat=1
    · right
      intro hab
      apply hne
      simp only [Prod.mk.injEq]
      omega
    · exact Or.inl h
  have h1 := List.all_eq_true.mp allBoundaryPairsCollide_true a.toNat (List.mem_range.mpr ha')
  have h2 := List.all_eq_true.mp h1 b.toNat (List.mem_range.mpr hb')
  have h3 := List.all_eq_true.mp h2 t.toNat (List.mem_range.mpr ht')
  have h4 : boundaryPairCollision a.toNat b.toNat t.toNat=true := by
    simp [show 1≤t.toNat by omega] at h3
    rcases h3 with h | h
    · omega
    · exact h
  obtain ⟨x,hx,hx'⟩ := List.any_eq_true.mp h4
  obtain ⟨y,hy,hy'⟩ := List.any_eq_true.mp hx'
  obtain ⟨z,hz,hz'⟩ := List.any_eq_true.mp hy'
  have hh := Bool.and_eq_true_iff.mp hz'
  have hperm := List.isPerm_iff.mp hh.2
  rw [Int.toNat_of_nonneg ha.1,Int.toNat_of_nonneg hb.1,Int.toNat_of_nonneg (by omega : 0≤t)] at hperm
  have hx0 := List.mem_range.mp hx
  have hy0 := List.mem_range.mp hy
  have hz0 := List.mem_range.mp hz
  have hyz := of_decide_eq_true hh.1
  exact ⟨x,y,z,by omega,by omega,by omega,by omega,by omega,by omega,by omega,hperm⟩

-- Sorted, distinct finite landmarks. Sorting is justified below, so this
-- is not a restriction on the literal multiset-dimension statement.
structure StripData (B : Int) (m : Nat) (p : Nat → Point) : Prop where
  boxes : ∀ i<m, box B 3 (p i)
  distinct : ∀ i j, i<m → j<m → i≠j → p i ≠ p j
  sorted : ∀ i j, i≤j → j<m → (p i).1 ≤ (p j).1
  locally : locallyResolves B 3 (indexedMarks m p)

abbrev col (p : Nat → Point) (i : Nat) : Int := (p i).1

theorem local_of_perm {B L : Int} {s t : List Point} (h : s.Perm t)
    (hr : locallyResolves B L s) : locallyResolves B L t := by
  intro x y z hy hz hne hcol
  exact hr x y z hy hz hne (perm_collision h hcol)

def reflectX (B : Int) (p : Point) : Point := (B-p.1,p.2)

theorem reflect_distance (B : Int) (p q : Point) :
    distance (reflectX B p) (reflectX B q) = distance p q := by
  simp [reflectX,distance,absI]
  omega

theorem reflect_profile (B : Int) (s : List Point) (p : Point) :
    profile (s.map (reflectX B)) (reflectX B p) = profile s p := by
  unfold profile
  simp only [List.map_map]
  apply List.map_inj_left.mpr
  intro q hq
  exact reflect_distance B p q

theorem reflect_involution (B : Int) (p : Point) : reflectX B (reflectX B p)=p := by
  rcases p with ⟨x,y⟩
  simp [reflectX]
  omega

theorem reflect_box {B L : Int} {p : Point} (hp : box B L p) : box B L (reflectX B p) := by
  simp [box,reflectX] at *
  omega

theorem reflect_local {B L : Int} {s : List Point} (h : locallyResolves B L s) :
    locallyResolves B L (s.map (reflectX B)) := by
  intro x y z hy hz hne hc
  have hy' := reflect_box hy
  have hz' := reflect_box hz
  have hh1 := reflect_profile B s (reflectX B (x,y))
  have hh2 := reflect_profile B s (reflectX B (x,z))
  rw [reflect_involution] at hh1 hh2
  rw [hh1,hh2] at hc
  exact h (B-x) y z hy' hz' hne hc

def reverseReflect (B : Int) (m : Nat) (p : Nat → Point) (i : Nat) := reflectX B (p (m-1-i))

theorem reversed_indexed (B : Int) (m : Nat) (p : Nat → Point) :
    (indexedMarks m (reverseReflect B m p)).Perm ((indexedMarks m p).map (reflectX B)) := by
  have h : (List.range m).reverse = (List.range m).map (fun i => m-1-i) := by
    simpa [← List.range_eq_range'] using (List.reverse_range' (s:=0) (n:=m))
  have hp := (List.reverse_perm (List.range m)).map (reflectX B ∘ p)
  rw [h] at hp
  change ((List.range m).map (fun i => reflectX B (p (m-1-i)))).Perm _
  simpa [indexedMarks,List.map_map,Function.comp_def] using hp

theorem StripData.reflect {B : Int} {m : Nat} {p : Nat → Point} (h : StripData B m p) :
    StripData B m (reverseReflect B m p) := by
  constructor
  · intro i hi
    exact reflect_box (h.boxes (m-1-i) (by omega))
  · intro i j hi hj hij he
    apply h.distinct (m-1-i) (m-1-j) (by omega) (by omega) (by omega)
    have hh := congrArg (reflectX B) he
    unfold reverseReflect at hh
    simpa only [reflect_involution] using hh
  · intro i j hij hj
    have hh := h.sorted (m-1-j) (m-1-i) (by omega) (by omega)
    simp [reverseReflect,reflectX]
    omega
  · exact local_of_perm (reversed_indexed B m p).symm (reflect_local h.locally)

theorem StripData.left_margin {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 0≤B) : 0<m ∧ 0≤col p 0 ∧ col p 0≤1 := by
  obtain ⟨i,hi,hx⟩ := central_coverage (x:=0) ⟨by omega,hB⟩ h.boxes h.locally
  have hs := h.sorted 0 i (by omega) hi
  have hb := h.boxes 0 (by omega : 0<m)
  simp [absI,box,col] at *
  omega

theorem StripData.right_margin {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 0≤B) : 0≤B-col p (m-1) ∧ B-col p (m-1)≤1 := by
  have hh := h.reflect.left_margin hB
  simpa [col,reverseReflect,reflectX] using hh.2

theorem StripData.gap {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) {i : Nat} (hi : i+1<m) : 0≤col p (i+1)-col p i ∧ col p (i+1)-col p i≤3 := by
  have hs := h.sorted i (i+1) (by omega) hi
  by_cases hg : col p (i+1)-col p i≤3
  · simp [col] at *; omega
  exfalso
  have hb1 := h.boxes i (by omega : i<m)
  have hb2 := h.boxes (i+1) hi
  obtain ⟨j,hj,hj'⟩ := central_coverage (x:=col p i+2) (by simp [box,col] at *; omega) h.boxes h.locally
  by_cases hji : j≤i
  · have hh := h.sorted j i hji (by omega)
    simp [absI,col] at *
    omega
  · have hh := h.sorted (i+1) j (by omega) hj
    simp [absI,col] at *
    omega

theorem StripData.left_second {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hm : 2≤m) (ha : col p 0=1) : col p 1≤2 := by
  by_cases hc : col p 1≤2
  · exact hc
  exfalso
  have hb := h.boxes 0 (by omega : 0<m)
  obtain ⟨y,z,hy1,hy2,hz1,hz2,hn,hc'⟩ := single_mark_collision (x:=0) (a:=col p 0)
    (b:=(p 0).2) ⟨hb.2.2.1,hb.2.2.2⟩ (by simp [absI,ha]; omega)
  exact indexed_local_collision (m:=m) (p:=p) (t:=[0]) (by decide)
    (by intro i hi; simp at hi; omega) h.boxes (x:=0) (y:=y) (z:=z) (by simp [box,col] at *; omega) (by simp [box,col] at *; omega) hn
    (by intro i hi hit; simp at hit; have hh := h.sorted 1 i (by omega) hi; simp [absI,col] at *; omega)
    (by simpa using hc') h.locally

theorem StripData.right_second {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hm : 2≤m) (hb : B-col p (m-1)=1) : B-2≤col p (m-2) := by
  have hh := h.reflect.left_second hm (by simpa [col,reverseReflect,reflectX] using hb)
  simp [col,reverseReflect,reflectX] at hh
  have he : m-1-1=m-2 := by omega
  rw [he] at hh
  simp [col] at *
  omega

theorem StripData.left_third {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hm : 3≤m) (ha : col p 0=1) : col p 2≤3 := by
  by_cases hc : col p 2≤3
  · exact hc
  exfalso
  have hs := h.left_second (by omega : 2≤m) ha
  have hs' := h.sorted 0 1 (by omega) (by omega)
  have h0 := h.boxes 0 (by omega : 0<m)
  have h1 := h.boxes 1 (by omega : 1<m)
  have h2 := h.boxes 2 (by omega : 2<m)
  have hne := h.distinct 0 1 (by omega) (by omega) (by omega)
  obtain ⟨x,y,z,hx1,hx2,hy1,hy2,hz1,hz2,hn,hc'⟩ := boundary_pair_collision
    (a:=(p 0).2) (b:=(p 1).2) (t:=col p 1)
    ⟨h0.2.2.1,h0.2.2.2⟩ ⟨h1.2.2.1,h1.2.2.2⟩ (by simp [col] at *; omega) (by rw [← ha]; exact hne)
  exact indexed_local_collision (m:=m) (p:=p) (t:=[0,1]) (by decide)
    (by intro i hi; simp at hi; omega) h.boxes (x:=x) (y:=y) (z:=z) (by simp [box,col] at *; omega) (by simp [box,col] at *; omega) hn
    (by intro i hi hit; simp at hit; have hh := h.sorted 2 i (by omega) hi; simp [absI,col] at *; omega)
    (by simpa [← ha] using hc') h.locally

theorem StripData.right_third {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hm : 3≤m) (hb : B-col p (m-1)=1) : B-3≤col p (m-3) := by
  have hh := h.reflect.left_third hm (by simpa [col,reverseReflect,reflectX] using hb)
  simp [col,reverseReflect,reflectX] at hh
  have he : m-1-2=m-3 := by omega
  rw [he] at hh
  simp [col] at *
  omega

-- Isolate any equally distant pair from the other marks.
theorem StripData.no_isolated_pair {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) {i j : Nat} (hi : i<m) (hj : j<m) (hn : i≠j)
    {x : Int} (hx : 0≤x ∧ x≤B)
    (he : absI (x-col p i)=absI (x-col p j)) (hd : absI (x-col p i)≤1)
    (hblind : ∀ k<m, k≠i → k≠j → 3≤absI (x-col p k)) : False := by
  have hb := h.boxes i hi
  have hc := h.boxes j hj
  obtain ⟨y,z,hy1,hy2,hz1,hz2,hyz,hc'⟩ := equal_displacement_collision
    (a:=col p i) (b:=(p i).2) (c:=col p j) (d:=(p j).2)
    ⟨hb.2.2.1,hb.2.2.2⟩ ⟨hc.2.2.1,hc.2.2.2⟩ he hd (h.distinct i j hi hj hn)
  exact indexed_local_collision (m:=m) (p:=p) (t:=[i,j]) (by simp [hn])
    (by intro k hk; simp at hk; omega) h.boxes (x:=x) (y:=y) (z:=z) (by simp [box,hx,hy1,hy2]) (by simp [box,hx,hz1,hz2]) hyz
    (by intro k hk hmem; simp at hmem; exact hblind k hk hmem.1 hmem.2)
    (by simpa using hc') h.locally

theorem StripData.no_isolated_triple {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) {i : Nat} (hi : i+2<m) {c : Int}
    (hc : 0≤c ∧ c+3≤B)
    (h1 : c≤col p i ∧ col p i≤c+3)
    (h2 : c≤col p (i+1) ∧ col p (i+1)≤c+3)
    (h3 : c≤col p (i+2) ∧ col p (i+2)≤c+3)
    (hblind : ∀ k<m, k≠i → k≠i+1 → k≠i+2 → col p k≤c-3 ∨ c+6≤col p k) : False := by
  let a := (col p i-c,(p i).2)
  let b := (col p (i+1)-c,(p (i+1)).2)
  let d := (col p (i+2)-c,(p (i+2)).2)
  have hb1 := h.boxes i (by omega : i<m)
  have hb2 := h.boxes (i+1) (by omega : i+1<m)
  have hb3 := h.boxes (i+2) hi
  have ha : box 3 3 a := by simp [a,box] at *; omega
  have hb : box 3 3 b := by simp [b,box] at *; omega
  have hd : box 3 3 d := by simp [d,box] at *; omega
  have lift_ne {u v : Nat} (hu : u<m) (hv : v<m) (hn : u≠v) :
      (col p u-c,(p u).2) ≠ (col p v-c,(p v).2) := by
    intro he
    apply h.distinct u v hu hv hn
    simp only [Prod.mk.injEq] at he
    apply Prod.ext
    · simp [col] at he; omega
    · exact he.2
  obtain ⟨x,y,z,hxy,hxz,hyz,hcol⟩ := arbitrary_triple_collision ha hb hd
    (lift_ne (by omega) (by omega) (by omega : i≠i+1))
    (lift_ne (by omega) (by omega) (by omega : i≠i+2))
    (lift_ne (by omega) (by omega) (by omega : i+1≠i+2))
  have hcol' : (profile [p i,p (i+1),p (i+2)] (x+c,y)).Perm
      (profile [p i,p (i+1),p (i+2)] (x+c,z)) := by
    have ha' : p i = (a.1+c,a.2) := by simp [a]
    have hb' : p (i+1) = (b.1+c,b.2) := by simp [b]
    have hd' : p (i+2) = (d.1+c,d.2) := by simp [d]
    rw [ha',hb',hd']
    simpa only [profile,List.map_cons,List.map_nil,translate_distance] using hcol
  exact indexed_local_collision (m:=m) (p:=p) (t:=[i,i+1,i+2])
    (by simp) (by intro k hk; simp at hk; omega) h.boxes
    (x:=x+c) (y:=y) (z:=z) (by simp [box,col] at *; omega) (by simp [box,col] at *; omega) (by omega)
    (by intro k hk hmem; simp at hmem; have hh := hblind k hk hmem.1 hmem.2.1 hmem.2.2; simp [absI,box,col] at *; omega)
    (by simpa using hcol') h.locally

-- Defect potential avoids summation over gap sequences. Its total span
-- controls all local clusters at once.
def defect (p : Nat → Point) (i : Nat) : Int := 3*(i:Int)-col p i

def totalDefect (B : Int) (m : Nat) : Int := 3*((m-1:Nat):Int)-B

theorem StripData.defect_mono {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) {i j : Nat} (hij : i≤j) (hj : j<m) : defect p i≤defect p j := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    subst i
    exact Int.le_refl _
  | succ j ih =>
    by_cases he : i=j+1
    · subst i; exact Int.le_refl _
    · have hp := ih (by omega) (by omega)
      have hg := h.gap hj
      simp [defect] at *
      omega

theorem StripData.m_ge_four {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 8≤B) : 4≤m := by
  have h0 := h.left_margin (by omega : 0≤B)
  have h1 := h.right_margin (by omega : 0≤B)
  have hm := h.defect_mono (i:=0) (j:=m-1) (by omega) (by omega)
  simp [defect] at hm
  have h3 : 3≤m := by omega
  by_cases hh : 4≤m
  · exact hh
  · have he : m=3 := by omega
    subst m
    have g0 := h.gap (i:=0) (by decide : 0+1<3)
    have g1 := h.gap (i:=1) (by decide : 1+1<3)
    simp at h0 h1 hm g0 g1
    have hpos : col p 0=1 := by omega
    have hs := h.left_second (by decide : 2≤3) hpos
    omega

theorem StripData.interior_defect {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 8≤B) {i : Nat} (hi : 1≤i ∧ i≤m-2) :
    0≤defect p i ∧ defect p i≤totalDefect B m := by
  have hm := h.m_ge_four hB
  have h0 := h.left_margin (by omega : 0≤B)
  have h1 := h.right_margin (by omega : 0≤B)
  have lbound : 0≤defect p 1 := by
    by_cases ha : col p 0=0
    · have hh := h.gap (i:=0) (by omega)
      simp [defect] at *; omega
    · have hh := h.left_second (by omega) (by omega)
      simp [defect]; omega
  have rbound : defect p (m-2)≤totalDefect B m := by
    by_cases hb : B-col p (m-1)=0
    · have hh := h.defect_mono (i:=m-2) (j:=m-1) (by omega) (by omega)
      simp [defect,totalDefect] at *
      omega
    · have hh := h.right_second (by omega) (by omega)
      simp [defect,totalDefect] at *
      omega
  have hlow := h.defect_mono (i:=1) (j:=i) hi.1 (by omega)
  have hhigh := h.defect_mono (i:=i) (j:=m-2) hi.2 (by omega)
  omega

theorem StripData.capacity {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 8≤B) : 0≤totalDefect B m := by
  have hm := h.m_ge_four hB
  have hh := h.interior_defect hB (i:=1) (by omega)
  omega

-- A positive left margin is incompatible with total defect <=3 whenever
-- the defect is small enough to have at least five landmarks, or <=2.
theorem StripData.left_zero_small {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 8≤B) (hD : totalDefect B m≤3) (hm' : totalDefect B m≤2 ∨ 5≤m) :
    col p 0=0 := by
  have hm := h.m_ge_four hB
  have h0 := h.left_margin (by omega : 0≤B)
  have h1 := h.right_margin (by omega : 0≤B)
  by_cases ha : col p 0=0
  · exact ha
  exfalso
  have hpos : col p 0=1 := by omega
  have hthird := h.left_third (by omega) hpos
  have hdef := h.interior_defect hB (i:=2) (by omega)
  have hD3 : totalDefect B m=3 := by simp [defect] at hdef; omega
  have hm5 : 5≤m := by omega
  have h2 : col p 2=3 := by simp [defect] at hdef; omega
  have hrz : B-col p (m-1)=0 := by
    by_cases he : B-col p (m-1)=0
    · exact he
    exfalso
    have hh := h.right_second (by omega) (by omega)
    have hmon := h.defect_mono (i:=2) (j:=m-2) (by omega) (by omega)
    simp [defect,totalDefect] at *
    omega
  have hfinal : defect p (m-1)=3 := by simp [totalDefect] at hD3; simp [defect]; omega
  apply h.no_isolated_triple (i:=0) (c:=0) (by omega) (by omega)
  · omega
  · have hs := h.sorted 0 1 (by omega) (by omega)
    have hs' := h.sorted 1 2 (by omega) (by omega)
    simp [col] at *; omega
  · simp; omega
  · intro j hj hne0 hne1 hne2
    right
    have hj3 : 3≤j := by omega
    have hmon := h.defect_mono (i:=j) (j:=m-1) (by omega) (by omega)
    simp [defect] at *
    omega

theorem StripData.right_zero_small {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 8≤B) (hD : totalDefect B m≤3) (hm' : totalDefect B m≤2 ∨ 5≤m) :
    B-col p (m-1)=0 := by
  have hh := h.reflect.left_zero_small hB hD hm'
  simpa [col,reverseReflect,reflectX] using hh

-- At zero margins, defects lie between 0 and D, and monotonicity makes
-- a spent defect budget automatically enforce spacing three elsewhere.
theorem StripData.defect_bounds {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (ha : col p 0=0) (hb : B-col p (m-1)=0)
    {i : Nat} (hi : i<m) : 0≤defect p i ∧ defect p i≤totalDefect B m := by
  have hlow := h.defect_mono (i:=0) (j:=i) (by omega) hi
  have hhigh := h.defect_mono (i:=i) (j:=m-1) (by omega) (by omega)
  simp [defect,totalDefect] at *
  omega

theorem StripData.no_gap_two_isolated {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) {i : Nat} (hi : i+1<m) (hg : col p (i+1)-col p i=2)
    (hleft : 0<i → 2≤col p i-col p (i-1))
    (hright : i+2<m → 2≤col p (i+2)-col p (i+1)) : False := by
  have hb := h.boxes i (by omega : i<m)
  have hb' := h.boxes (i+1) hi
  apply h.no_isolated_pair (i:=i) (j:=i+1) (x:=col p i+1) (by omega) hi (by omega)
  · simp [box,col] at *; omega
  · simp [absI]; omega
  · simp [absI]; omega
  · intro j hj hne1 hne2
    by_cases hjl : j<i
    · have hs := h.sorted j (i-1) (by omega) (by omega)
      have hh := hleft (by omega)
      simp [absI,col] at *; omega
    · have hs := h.sorted (i+2) j (by omega) hj
      have hh := hright (by omega)
      simp [absI,col] at *; omega

theorem StripData.no_gap_zero_isolated {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) {i : Nat} (hi : i+1<m) (hg : col p (i+1)=col p i)
    (hleft : 0<i → 3≤col p i-col p (i-1))
    (hright : i+2<m → 3≤col p (i+2)-col p (i+1)) : False := by
  have hb := h.boxes i (by omega : i<m)
  apply h.no_isolated_pair (i:=i) (j:=i+1) (x:=col p i) (by omega) hi (by omega)
  · simp [box,col] at *; omega
  · simp [hg]
  · simp [absI]
  · intro j hj hne1 hne2
    by_cases hjl : j<i
    · have hs := h.sorted j (i-1) (by omega) (by omega)
      have hh := hleft (by omega)
      simp [absI,col] at *; omega
    · have hs := h.sorted (i+2) j (by omega) hj
      have hh := hright (by omega)
      simp [absI,col] at *; omega

theorem StripData.no_two_gap_cluster {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) {i : Nat} (hi : i+2<m) (hg : col p (i+2)-col p i=3)
    (hleft : 0<i → 3≤col p i-col p (i-1))
    (hright : i+3<m → 3≤col p (i+3)-col p (i+2)) : False := by
  have hb := h.boxes i (by omega : i<m)
  have hb' := h.boxes (i+2) hi
  have hs := h.sorted i (i+1) (by omega) (by omega)
  have hs' := h.sorted (i+1) (i+2) (by omega) hi
  apply h.no_isolated_triple (i:=i) (c:=col p i) hi
  · simp [box,col] at *; omega
  · omega
  · simp [col] at *; omega
  · omega
  · intro j hj hn1 hn2 hn3
    by_cases hjl : j<i
    · left
      have hs := h.sorted j (i-1) (by omega) (by omega)
      have hh := hleft (by omega)
      simp [col] at *; omega
    · right
      have hs := h.sorted (i+3) j (by omega) hj
      have hh := hright (by omega)
      simp [col] at *; omega

-- Odd total defect implies an even gap when both endpoints are occupied.
theorem exists_even_gap {B : Int} {m : Nat} {p : Nat → Point}
    (hm : 0<m) (ha : col p 0=0) (hb : B-col p (m-1)=0)
    (hodd : totalDefect B m % 2 = 1) : ∃ i, i+1<m ∧ (col p (i+1)-col p i)%2=0 := by
  classical
  by_cases hex : ∃ i, i+1<m ∧ (col p (i+1)-col p i)%2=0
  · exact hex
  exfalso
  have hpar (i : Nat) (hi : i<m) : defect p i % 2 = 0 := by
    induction i with
    | zero => simp [defect,ha]
    | succ i ih =>
      have h := ih (by omega)
      have hh : (col p (i+1)-col p i)%2≠0 := fun he => hex ⟨i,hi,he⟩
      simp [defect] at *
      omega
  have h := hpar (m-1) (by omega)
  simp [defect,totalDefect] at *
  omega

-- The exact missing defect values are ruled out for all widths >=9.
theorem StripData.no_defect_one_or_three {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 8≤B) : totalDefect B m≠1 ∧ totalDefect B m≠3 := by
  have hm := h.m_ge_four hB
  have main (D : Int) (hD : D=1 ∨ D=3) (he : totalDefect B m=D) : False := by
    have hm' : totalDefect B m≤2 ∨ 5≤m := by
      have he' := he
      simp [totalDefect] at he'
      omega
    have ha := h.left_zero_small hB (by omega) hm'
    have hb := h.right_zero_small hB (by omega) hm'
    have bd (i : Nat) (hi : i<m) := h.defect_bounds ha hb hi
    obtain ⟨i,hi,hpar⟩ := exists_even_gap (by omega : 0<m) ha hb (by omega)
    have hg := h.gap hi
    have hcases : col p (i+1)-col p i=0 ∨ col p (i+1)-col p i=2 := by omega
    have bdi := bd i (by omega)
    have bdj := bd (i+1) hi
    rcases hcases with hzero | htwo
    · apply h.no_gap_zero_isolated hi (by omega)
      · intro hp
        have hl := bd (i-1) (by omega)
        have hlm := h.defect_mono (i:=i-1) (j:=i) (by omega) (by omega)
        simp [defect] at *; omega
      · intro hp
        have hr := bd (i+2) hp
        have hrm := h.defect_mono (i:=i+1) (j:=i+2) (by omega) hp
        simp [defect] at *; omega
    · by_cases hl : 0<i ∧ col p i-col p (i-1)<2
      · have hlb := bd (i-1) (by omega)
        have hgap := h.gap (i:=i-1) (by omega : i-1+1<m)
        have hidx : i-1+1=i := by omega
        rw [hidx] at hgap
        have hsum : col p (i+1)-col p (i-1)=3 := by simp [defect] at *; omega
        apply h.no_two_gap_cluster (i:=i-1) (by omega) (by
          have he' : i-1+2=i+1 := by omega
          rwa [he'])
        · intro hp
          have hpre := bd (i-1-1) (by omega)
          have hmon := h.defect_mono (i:=i-1-1) (j:=i-1) (by omega) (by omega)
          simp [defect] at *; omega
        · intro hp
          have he1 : i-1+3=i+2 := by omega
          have he2 : i-1+2=i+1 := by omega
          rw [he1,he2]
          rw [he1] at hp
          have hnext := bd (i+2) hp
          have hmon := h.defect_mono (i:=i+1) (j:=i+2) (by omega) hp
          simp [defect] at *; omega
      · by_cases hr : i+2<m ∧ col p (i+2)-col p (i+1)<2
        · have hrb := bd (i+2) hr.1
          have hgap := h.gap (i:=i+1) hr.1
          have hsum : col p (i+2)-col p i=3 := by simp [defect] at *; omega
          apply h.no_two_gap_cluster hr.1 hsum
          · intro hp
            have hpre := bd (i-1) (by omega)
            have hmon := h.defect_mono (i:=i-1) (j:=i) (by omega) (by omega)
            simp [defect] at *; omega
          · intro hp
            have hnext := bd (i+3) hp
            have hmon := h.defect_mono (i:=i+2) (j:=i+3) (by omega) hp
            simp [defect] at *; omega
        · exact h.no_gap_two_isolated hi htwo (by omega) (by omega)
  exact ⟨fun h1 => main 1 (Or.inl rfl) h1,fun h3 => main 3 (Or.inr rfl) h3⟩

-- Defect zero is locally attainable but cannot distinguish the two ends.
theorem StripData.no_defect_zero {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 8≤B) (hr : resolves B 3 (indexedMarks m p)) : totalDefect B m≠0 := by
  intro hD
  have hm := h.m_ge_four hB
  have ha := h.left_zero_small hB (by omega) (by omega)
  have hb := h.right_zero_small hB (by omega) (by omega)
  have hcol (i : Nat) (hi : i<m) : col p i=3*(i:Int) := by
    have hh := h.defect_bounds ha hb hi
    simp [defect] at hh
    omega
  have hp0 := h.boxes 0 (by omega : 0<m)
  have hpm := h.boxes (m-1) (by omega : m-1<m)
  have hfirst : profile (indexedMarks m p) (p 0) = (List.range m).map (fun i : Nat => 3*(i:Int)) := by
    simp only [profile,indexedMarks,List.map_map]
    apply List.map_inj_left.mpr
    intro i hi
    have hi' := List.mem_range.mp hi
    by_cases hz : i=0
    · subst i
      simp [Function.comp_def,(distance_zero_iff (p 0) (p 0)).mpr rfl]
    · have hpi := h.boxes i hi'
      have hc := hcol i hi'
      simp [Function.comp_def,distance,absI,box,col] at *
      omega
  have hlast : profile (indexedMarks m p) (p (m-1)) = (List.range m).map (fun i => 3*((m-1-i:Nat):Int)) := by
    simp only [profile,indexedMarks,List.map_map]
    apply List.map_inj_left.mpr
    intro i hi
    have hi' := List.mem_range.mp hi
    by_cases hz : i=m-1
    · subst i
      simp [Function.comp_def,(distance_zero_iff (p (m-1)) (p (m-1))).mpr rfl]
    · have hpi := h.boxes i hi'
      have hc := hcol i hi'
      have hc' := hcol (m-1) (by omega)
      simp [Function.comp_def,distance,absI,box,col] at *
      omega
  apply hr (p 0) (p (m-1)) hp0 hpm (h.distinct 0 (m-1) (by omega) (by omega) (by omega))
  rw [hfirst,hlast]
  have hrev : (List.range m).reverse = (List.range m).map (fun i => m-1-i) := by
    simpa [← List.range_eq_range'] using (List.reverse_range' (s:=0) (n:=m))
  have hperm := (List.reverse_perm (List.range m)).map (fun i : Nat => 3*(i:Int))
  rw [hrev,List.map_map] at hperm
  exact hperm.symm

def heightFourFormula (B : Int) : Int := (B+1)/3+2+(if (B+1)%3=1 then 1 else 0)

theorem height_four_lower_indexed {B : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B m p) (hB : 8≤B) (hr : resolves B 3 (indexedMarks m p)) :
    heightFourFormula B ≤ (m:Int) := by
  have hm := h.m_ge_four hB
  have cap := h.capacity hB
  have h1 := h.no_defect_one_or_three hB
  have h0 := h.no_defect_zero hB hr
  unfold heightFourFormula totalDefect at *
  split <;> omega

-- The arbitrary-list bridge makes the quantification range exactly all
-- distinct landmark sets, rather than specially ordered configurations.
theorem indexed_list (s : List Point) : indexedMarks s.length (fun i => s[i]!) = s := by
  apply List.ext_getElem (by simp [indexedMarks])
  intro i hi hj
  have hget : (List.range s.length)[i]'(by simpa [indexedMarks] using hi) = i := List.getElem_range _
  simp only [indexedMarks,List.getElem_map,hget]
  exact List.getElem!_of_getElem? (by simp [List.getElem?_eq_getElem,hj])

theorem resolves_of_perm {B L : Int} {s t : List Point} (h : s.Perm t)
    (hr : resolves B L s) : resolves B L t := by
  intro p q hp hq hne hcol
  exact hr p q hp hq hne (perm_collision h hcol)

theorem height_four_lower {B : Int} {s : List Point} (hB : 8≤B) (hnd : s.Nodup)
    (hbox : ∀ a ∈ s, box B 3 a) (hr : resolves B 3 s) : heightFourFormula B ≤ (s.length:Int) := by
  let t := s.mergeSort (fun a b => decide (a.1≤b.1))
  have hperm : t.Perm s := List.mergeSort_perm _ _
  have hlen : t.length=s.length := hperm.length_eq
  have hnd' : t.Nodup := hperm.symm.nodup hnd
  have hsort : t.Pairwise (fun a b => a.1≤b.1) := by
    have h := List.pairwise_mergeSort (le:=fun (a b : Point) => decide (a.1≤b.1))
      (by intro a b c hab hbc; simp at *; omega)
      (by intro a b; simp; omega) s
    simpa [t] using h
  let p := fun i : Nat => t[i]!
  have hind : indexedMarks t.length p=t := indexed_list t
  have hres : resolves B 3 (indexedMarks t.length p) := by
    rw [hind]
    exact resolves_of_perm hperm.symm hr
  have get (i : Nat) (hi : i<t.length) : p i=t[i] :=
    List.getElem!_of_getElem? (by simp [List.getElem?_eq_getElem,hi])
  have hd : StripData B t.length p := by
    constructor
    · intro i hi
      rw [get i hi]
      exact hbox _ (hperm.mem_iff.mp (List.getElem_mem hi))
    · intro i j hi hj hne
      rw [get i hi,get j hj]
      have hp := List.pairwise_iff_getElem.mp (List.nodup_iff_pairwise_ne.mp hnd')
      by_cases hh : i<j
      · exact hp i j hi hj hh
      · exact Ne.symm (hp j i hj hi (by omega))
    · intro i j hij hj
      have hi : i<t.length := by omega
      rw [get i hi,get j hj]
      by_cases he : i=j
      · subst j; exact Int.le_refl _
      · exact List.pairwise_iff_getElem.mp hsort i j hi hj (by omega)
    · exact resolves_local hres
  have h := height_four_lower_indexed hd hB hres
  rw [hlen] at h
  exact h

#print axioms resolves_local
#print axioms multiset_semantics
#print axioms walk_lower
#print axioms exact_walk
#print axioms row_blind
#print axioms append_collision
#print axioms translate_distance
#print axioms allTriplesCollide_true
#print axioms literal_triple_collision
#print axioms arbitrary_triple_collision
#print axioms isolated_triple
#print axioms indexed_local_collision
#print axioms central_coverage
#print axioms single_mark_collision
#print axioms equal_displacement_collision
#print axioms boundary_pair_collision
#print axioms StripData.no_isolated_triple
#print axioms StripData.right_third
#print axioms StripData.gap
#print axioms StripData.capacity
#print axioms StripData.no_defect_one_or_three
#print axioms height_four_lower

end KingGrid110
