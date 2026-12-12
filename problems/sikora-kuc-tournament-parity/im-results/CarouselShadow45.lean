import Std

/- Literal tournament and list-subset semantics for the lower-shadow separation
in Agent 28's finite carousel uniqueness proof.  The finite analytic proof of
component properties is not replaced by an assumption-free theorem here; the
conditional interface explicitly records exactly those previously proved
properties. -/
namespace CarouselShadow45

structure Tournament (V : Type) where
  arc : V → V → Int
  diagonal : ∀ v, arc v v = 0
  skew : ∀ u v, arc u v = -arc v u
  sign : ∀ u v, u ≠ v → arc u v = 1 ∨ arc u v = -1

variable {V : Type} (T : Tournament V)

def margin (u : V) (s : List V) : Int := (s.map (T.arc u)).sum

def Regular (s : List V) : Prop := ∀ u ∈ s, margin T u s = 0

def Unit (d : Int) : Prop := d = 1 ∨ d = -1

def Far (d : Int) : Prop := d ≥ 3 ∨ d ≤ -3

@[simp] theorem margin_nil (u : V) : margin T u [] = 0 := rfl
@[simp] theorem margin_cons (u v : V) (s : List V) :
    margin T u (v :: s) = T.arc u v + margin T u s := rfl

@[simp] theorem margin_append (u : V) (s t : List V) :
    margin T u (s ++ t) = margin T u s + margin T u t := by
  simp [margin, List.sum_append]

theorem margin_perm (u : V) {s t : List V} (h : s.Perm t) :
    margin T u s = margin T u t := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap _ _ _ => simp only [margin_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem regular_two (q : List V) (a b : V)
    (hq : Regular T q) (hs : Regular T (a :: b :: q)) (hab : a ≠ b) :
    margin T a q = -T.arc a b ∧ margin T b q = T.arc a b ∧
    Unit (margin T a q) ∧ Unit (margin T b q) ∧
    (∀ v ∈ q, T.arc a v = -T.arc b v) := by
  have ha := hs a (by simp)
  have hb := hs b (by simp)
  simp [T.diagonal] at ha hb
  have sk := T.skew b a
  have hma : margin T a q = -T.arc a b := by omega
  have hmb : margin T b q = T.arc a b := by omega
  refine ⟨hma, hmb, ?_, ?_, ?_⟩
  · rw [hma]
    rcases T.sign a b hab with h | h <;> simp [Unit, h]
  · rw [hmb]
    exact T.sign a b hab
  · intro v hv
    have h := hs v (by simp [hv])
    have h0 := hq v hv
    simp only [margin_cons] at h
    have h1 := T.skew a v
    have h2 := T.skew b v
    omega

theorem far_plus (d a b : Int) (ha : Unit a) (hb : Unit b)
    (hd : Far (d + a + b)) (h : d = 1) : a = 1 ∧ b = 1 := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> simp [Far, h, ha, hb] at hd ⊢

theorem far_minus (d a b : Int) (ha : Unit a) (hb : Unit b)
    (hd : Far (d + a + b)) (h : d = -1) : a = -1 ∧ b = -1 := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> simp [Far, h, ha, hb] at hd ⊢

-- A swap certificate consists of an actual split of the old list and a clone
-- equality on the common retained vertices; no arbitrary margin value is fed
-- to the argument.
structure Swap (s : List V) (y : V) where
  removed : V
  retained : List V
  perm : s.Perm (removed :: retained)
  clone : ∀ v ∈ retained, T.arc y v = T.arc removed v

def Subset (s : List V) (U : V → Prop) : Prop := ∀ v ∈ s, U v

structure Component (qsize : Nat) where
  copies : List V → Prop
  vertices : V → Prop
  regular : ∀ s, copies s → Regular T s
  nodup : ∀ s, copies s → s.Nodup
  contained : ∀ s, copies s → Subset s vertices
  far : ∀ s, copies s → ∀ v, ¬ vertices v → Far (margin T v s)
  enter : ∀ s, copies s → ∀ v, v ∉ s → Unit (margin T v s) → vertices v
  swap : ∀ s, copies s → ∀ v, vertices v → v ∉ s →
    ∃ sw : Swap T s v, copies (v :: sw.retained)
  complete : ∀ s, s.length = qsize → s.Nodup → Regular T s → Subset s vertices → copies s

-- The actual proof also needs the fact that the compared lists consist of
-- distinct vertices.  We make this explicit rather than using a multiset.
private theorem neq_of_notmem_cons {a b : V} {s : List V} (h : a ∉ b :: s) : a ≠ b := by
  intro e; subst b; exact h (by simp)

private theorem notmem_tail {a b : V} {s : List V} (h : a ∉ b :: s) : a ∉ s := by
  intro e; exact h (by simp [e])

private theorem perm_mem {s t : List V} (h : s.Perm t) (v : V) : v ∈ s ↔ v ∈ t := h.mem_iff

-- The shared lower-shadow regularity forces the two extension rows to be
-- opposite on every shared vertex, and their margins are literal +/-1.
-- This is the both-outside half of Section 7, without a numerical-only oracle.
theorem both_outside (q : List V) (a b x y : V)
    (A B : Component T (q.length+2))
    (hq : Regular T q) (ha : A.copies (a::b::q)) (hb : B.copies (x::y::q))
    (hab : a ≠ b) (hxy : x ≠ y)
    (hax : a ≠ x) (hay : a ≠ y) (hbx : b ≠ x) (hby : b ≠ y)
    (haq : a ∉ q) (hbq : b ∉ q)
    (hx : ¬ A.vertices x) (hy : ¬ A.vertices y) :
    B.copies (a::b::q) := by
  obtain ⟨_, _, hua, hub, _⟩ := regular_two T q a b hq (A.regular _ ha) hab
  obtain ⟨hmx, hmy, hux, huy, _⟩ := regular_two T q x y hq (B.regular _ hb) hxy
  have opp : margin T y q = -margin T x q := by omega
  have fx := A.far _ ha x hx
  have fy := A.far _ ha y hy
  simp only [margin_cons] at fx fy
  have sx : Unit (T.arc x a) := T.sign x a (Ne.symm hax)
  have tx : Unit (T.arc x b) := T.sign x b (Ne.symm hbx)
  have sy : Unit (T.arc y a) := T.sign y a (Ne.symm hay)
  have ty : Unit (T.arc y b) := T.sign y b (Ne.symm hby)
  have cancelA : T.arc a x + T.arc a y = 0 := by
    have sk1 := T.skew a x
    have sk2 := T.skew a y
    rcases hux with hp | hn
    · have hp' : margin T y q = -1 := by omega
      have xx := far_plus (margin T x q) (T.arc x a) (T.arc x b) sx tx (by simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fx) hp
      have yy := far_minus (margin T y q) (T.arc y a) (T.arc y b) sy ty (by simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fy) hp'
      omega
    · have hn' : margin T y q = 1 := by omega
      have xx := far_minus (margin T x q) (T.arc x a) (T.arc x b) sx tx (by simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fx) hn
      have yy := far_plus (margin T y q) (T.arc y a) (T.arc y b) sy ty (by simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fy) hn'
      omega
  have cancelB : T.arc b x + T.arc b y = 0 := by
    have sk1 := T.skew b x
    have sk2 := T.skew b y
    rcases hux with hp | hn
    · have hp' : margin T y q = -1 := by omega
      have xx := far_plus (margin T x q) (T.arc x a) (T.arc x b) sx tx (by simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fx) hp
      have yy := far_minus (margin T y q) (T.arc y a) (T.arc y b) sy ty (by simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fy) hp'
      omega
    · have hn' : margin T y q = 1 := by omega
      have xx := far_minus (margin T x q) (T.arc x a) (T.arc x b) sx tx (by simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fx) hn
      have yy := far_plus (margin T y q) (T.arc y a) (T.arc y b) sy ty (by simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fy) hn'
      omega
  have am : margin T a (x::y::q) = margin T a q := by simp only [margin_cons]; omega
  have bm : margin T b (x::y::q) = margin T b q := by simp only [margin_cons]; omega
  have ua : B.vertices a := B.enter _ hb a (by simp [hax, hay, haq]) (by rw [am]; exact hua)
  have ub : B.vertices b := B.enter _ hb b (by simp [hbx, hby, hbq]) (by rw [bm]; exact hub)
  apply B.complete _ (by simp) (A.nodup _ ha) (A.regular _ ha)
  intro v hv
  simp only [List.mem_cons] at hv
  rcases hv with rfl | rfl | hv
  · exact ua
  · exact ub
  · exact B.contained _ hb v (by simp [hv])

-- A clone of a vertex in a regular Q has margin on Q exactly its arc
-- to that removed vertex. This uses the literal sum, not a local oracle.
theorem clone_margin (q : List V) (i y : V) (hq : Regular T q)
    (hn : q.Nodup) (hi : i ∈ q)
    (h : ∀ v ∈ q, v ≠ i → T.arc y v = T.arc i v) :
    margin T y q = T.arc y i := by
  classical
  have p := List.perm_cons_erase hi
  have hm := margin_perm T y p
  have hm' := margin_perm T i p
  have he : margin T y (q.erase i) = margin T i (q.erase i) := by
    unfold margin
    rw [List.map_congr_left (fun v hv => h v (hn.mem_erase_iff.mp hv).2 (hn.mem_erase_iff.mp hv).1)]
  simp only [margin_cons, T.diagonal] at hm hm'
  have hz := hq i hi
  omega

-- Exactly one of the extension vertices outside the first component is
-- impossible. This proof includes both signs of its lower-shadow margin,
-- so no appeal to an unspecified reversal invariance is needed.
theorem one_outside (q : List V) (a b x y : V)
    (A B : Component T (q.length+2))
    (hq : Regular T q) (ha : A.copies (a::b::q)) (hb : B.copies (x::y::q))
    (hxy : x ≠ y) (hax : a ≠ x) (hbx : b ≠ x)
    (hay : a ≠ y) (hby : b ≠ y) (_hxq : x ∉ q) (hyq : y ∉ q)
    (hx : ¬ A.vertices x) (hy : A.vertices y) : False := by
  obtain ⟨hmx, hmy, hux, _, opp⟩ := regular_two T q x y hq (B.regular _ hb) hxy
  let d := margin T x q
  have hdu : Unit d := hux
  have ym : margin T y q = -d := by dsimp [d]; omega
  have xyar : T.arc x y = -d := by dsimp [d]; omega
  have fx := A.far _ ha x hx
  simp only [margin_cons] at fx
  have sa : Unit (T.arc x a) := T.sign x a (Ne.symm hax)
  have sb : Unit (T.arc x b) := T.sign x b (Ne.symm hbx)
  have ab : T.arc x a = d ∧ T.arc x b = d := by
    rcases hdu with hp | hn
    · have h := far_plus d (T.arc x a) (T.arc x b) sa sb (by dsimp [d]; simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fx) hp
      exact ⟨h.1.trans hp.symm, h.2.trans hp.symm⟩
    · have h := far_minus d (T.arc x a) (T.arc x b) sa sb (by dsimp [d]; simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using fx) hn
      exact ⟨h.1.trans hn.symm, h.2.trans hn.symm⟩
  obtain ⟨sw, hs⟩ := A.swap _ ha y hy (by simp [Ne.symm hay, Ne.symm hby, hyq])
  have hi : sw.removed ∈ a::b::q := sw.perm.mem_iff.mpr (by simp)
  have hn := A.nodup _ ha
  have hqn : q.Nodup := (List.nodup_cons.mp (List.nodup_cons.mp hn).2).2
  have arcI : T.arc x sw.removed = d := by
    simp only [List.mem_cons] at hi
    rcases hi with e | e | hi
    · rw [e]; exact ab.1
    · rw [e]; exact ab.2
    · have yc := clone_margin T q sw.removed y hq hqn hi (fun v hv hn => by
        apply sw.clone v
        have hv' : v ∈ sw.removed::sw.retained := sw.perm.mem_iff.mp (by simp [hv])
        exact (List.mem_cons.mp hv').resolve_left hn)
      have xo := opp sw.removed hi
      omega
  have oldm : margin T x (a::b::q) = 3*d := by simp only [margin_cons]; dsimp [d] at ab ⊢; omega
  have pm := margin_perm T x sw.perm
  simp only [margin_cons] at pm
  have newm : margin T x (y::sw.retained) = d := by
    simp only [margin_cons]
    omega
  have xnot : x ∉ y::sw.retained := by
    intro h
    rcases List.mem_cons.mp h with e | h
    · exact hxy e
    · have vmem : x ∈ a::b::q := sw.perm.mem_iff.mpr (by simp [h])
      exact hx (A.contained _ ha x vmem)
  exact hx (A.enter _ hs x xnot (newm ▸ hdu))

-- If two components have the same regular lower shadow then, under the
-- established component hypotheses, the first contains a member of the
-- second or conversely. This is the actual graph-level separation conclusion.
theorem shadow_intersection (q : List V) (a b x y : V)
    (A B : Component T (q.length+2))
    (hq : Regular T q) (ha : A.copies (a::b::q)) (hb : B.copies (x::y::q))
    (hab : a ≠ b) (hxy : x ≠ y)
    (hax : a ≠ x) (hay : a ≠ y) (hbx : b ≠ x) (hby : b ≠ y)
    (haq : a ∉ q) (hbq : b ∉ q) (hxq : x ∉ q) (hyq : y ∉ q)
    (permB : ∀ s t, s.Perm t → B.copies s → B.copies t) :
    B.copies (a::b::q) ∨ A.copies (x::y::q) := by
  classical
  by_cases hx : A.vertices x <;> by_cases hy : A.vertices y
  · right
    apply A.complete _ (by simp) (B.nodup _ hb) (B.regular _ hb)
    intro v hv
    simp only [List.mem_cons] at hv
    rcases hv with rfl | rfl | hv
    · exact hx
    · exact hy
    · exact A.contained _ ha v (by simp [hv])
  · exfalso
    exact one_outside T q a b y x A B hq ha
      (permB _ _ (List.Perm.swap y x q) hb)
      (Ne.symm hxy) hay hby hax hbx hyq hxq hy hx
  · exfalso
    exact one_outside T q a b x y A B hq ha hb hxy hax hbx hay hby hxq hyq hx hy
  · left
    exact both_outside T q a b x y A B hq ha hb hab hxy hax hay hbx hby haq hbq hx hy

#print axioms regular_two
#print axioms margin_perm
#print axioms clone_margin
#print axioms both_outside
#print axioms one_outside
#print axioms shadow_intersection

end CarouselShadow45
