import Std

/-! Arbitrary-length failure semantics for a path of single-guess vertices.
The state (x,y) records the consecutive colors before the next guess.
All colors are Fin 4; palette predicates impose the actual 3/4-color domains.
No bound on path length is used. -/
namespace McInnisPath88
abbrev C := Fin 4
abbrev State := C × C

def Two (P : C → Prop) : Prop := ∃ x y, x ≠ y ∧ P x ∧ P y
def Three (P : C → Prop) : Prop :=
  ∃ x y z, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ P x ∧ P y ∧ P z

structure Vertex where
  pal : C → Prop
  guess : C → C → C

def Step (v : Vertex) (p q : State) : Prop :=
  p.2 = q.1 ∧ v.pal p.2 ∧ v.guess p.1 q.2 ≠ p.2

def Reach : List Vertex → State → State → Prop
  | [], p, q => p = q
  | v :: vs, p, q => ∃ r, Step v p r ∧ Reach vs r q

def From (vs : List Vertex) (b : C) (P : C → Prop) (q : State) : Prop :=
  ∃ c, P c ∧ Reach vs (b,c) q

def firstPal (vs : List Vertex) (Q : C → Prop) : C → Prop :=
  match vs with
  | [] => Q
  | v :: _ => v.pal

-- The elementary two-by-three branching lemma, for arbitrary predicates/rules.
theorem branchStep (v : Vertex) (b : C) (P Q : C → Prop)
    (hP : Two (fun c => P c ∧ v.pal c)) (hQ : Three Q) :
    ∃ c, P c ∧ v.pal c ∧ Two (fun d => Q d ∧ v.guess b d ≠ c) := by
  obtain ⟨x,y,hxy,hx,hy⟩ := hP
  obtain ⟨d,e,f,hde,hdf,hef,hd,he,hf⟩ := hQ
  by_cases hdx : v.guess b d = x
  · have hdy : v.guess b d ≠ y := by intro h; exact hxy (hdx.symm.trans h)
    by_cases hex : v.guess b e = x
    · have hey : v.guess b e ≠ y := by intro h; exact hxy (hex.symm.trans h)
      exact ⟨y,hy.1,hy.2,d,e,hde,⟨hd,hdy⟩,⟨he,hey⟩⟩
    · by_cases hfx : v.guess b f = x
      · have hfy : v.guess b f ≠ y := by intro h; exact hxy (hfx.symm.trans h)
        exact ⟨y,hy.1,hy.2,d,f,hdf,⟨hd,hdy⟩,⟨hf,hfy⟩⟩
      · exact ⟨x,hx.1,hx.2,e,f,hef,⟨he,hex⟩,⟨hf,hfx⟩⟩
  · by_cases hex : v.guess b e = x
    · by_cases hfx : v.guess b f = x
      · have hey : v.guess b e ≠ y := by intro h; exact hxy (hex.symm.trans h)
        have hfy : v.guess b f ≠ y := by intro h; exact hxy (hfx.symm.trans h)
        exact ⟨y,hy.1,hy.2,e,f,hef,⟨he,hey⟩,⟨hf,hfy⟩⟩
      · exact ⟨x,hx.1,hx.2,d,f,hdf,⟨hd,hdx⟩,⟨hf,hfx⟩⟩
    · exact ⟨x,hx.1,hx.2,d,e,hde,⟨hd,hdx⟩,⟨he,hex⟩⟩

-- Reach from the left with two possible colors at the next vertex; all
-- intermediate palettes and the selected terminal palette have at least three.
theorem propagate (vs : List Vertex) (Q : C → Prop)
    (hpal : ∀ v ∈ vs, Three v.pal) (hQ : Three Q)
    (b : C) (P : C → Prop)
    (hstart : Two (fun c => P c ∧ firstPal vs Q c)) :
    ∃ p x y, x ≠ y ∧ Q x ∧ Q y ∧ From vs b P (p,x) ∧ From vs b P (p,y) := by
  induction vs generalizing b P with
  | nil =>
    obtain ⟨x,y,hxy,hx,hy⟩ := hstart
    exact ⟨b,x,y,hxy,hx.2,hy.2,⟨x,hx.1,rfl⟩,⟨y,hy.1,rfl⟩⟩
  | cons v vs ih =>
    have ht : ∀ w ∈ vs, Three w.pal := by
      intro w hw; exact hpal w (List.mem_cons_of_mem _ hw)
    have hnext : Three (firstPal vs Q) := by
      cases vs with
      | nil => exact hQ
      | cons w ws => exact ht w (by simp)
    obtain ⟨c,hc,hcp,hbranch⟩ := branchStep v b P (firstPal vs Q) hstart hnext
    have hb : Two (fun d => v.guess b d ≠ c ∧ firstPal vs Q d) := by
      obtain ⟨x,y,hxy,hx,hy⟩ := hbranch
      exact ⟨x,y,hxy,⟨hx.2,hx.1⟩,⟨hy.2,hy.1⟩⟩
    obtain ⟨p,x,y,hxy,hx,hy,hfx,hfy⟩ := ih ht c (fun d => v.guess b d ≠ c) hb
    have lift (z : C) (hz : From vs c (fun d => v.guess b d ≠ c) (p,z)) :
        From (v::vs) b P (p,z) := by
      obtain ⟨d,hd,hr⟩ := hz
      exact ⟨c,hc,(c,d),⟨rfl,hcp,hd⟩,hr⟩
    exact ⟨p,x,y,hxy,hx,hy,lift x hfx,lift y hfy⟩

theorem reachAppend (xs ys : List Vertex) (p q : State) :
    Reach (xs ++ ys) p q ↔ ∃ r, Reach xs p r ∧ Reach ys r q := by
  induction xs generalizing p with
  | nil =>
    constructor
    · intro h; exact ⟨p,rfl,h⟩
    · rintro ⟨r,hr,h⟩; change p = r at hr; subst r; exact h
  | cons v xs ih =>
    constructor
    · rintro ⟨s,hs,h⟩
      obtain ⟨r,hr,hq⟩ := (ih s).mp h
      exact ⟨r,⟨s,hs,hr⟩,hq⟩
    · rintro ⟨r,⟨s,hs,hr⟩,hq⟩
      exact ⟨s,hs,(ih s).mpr ⟨r,hr,hq⟩⟩

def swap (p : State) : State := (p.2,p.1)
def flip (v : Vertex) : Vertex := ⟨v.pal,fun x y => v.guess y x⟩

theorem stepReverse {v : Vertex} {p q : State} (h : Step v p q) :
    Step (flip v) (swap q) (swap p) := by
  rcases h with ⟨he,hp,hg⟩
  simp only [Step,flip,swap] at *
  rw [← he]
  exact ⟨rfl,hp,hg⟩

theorem reachReverse (vs : List Vertex) (p q : State) (h : Reach vs p q) :
    Reach (vs.reverse.map flip) (swap q) (swap p) := by
  induction vs generalizing p with
  | nil => change p = q at h; subst q; rfl
  | cons v vs ih =>
    obtain ⟨r,hs,hr⟩ := h
    rw [List.reverse_cons,List.map_append]
    apply (reachAppend _ _ _ _).mpr
    exact ⟨swap r,ih r hr,swap p,stepReverse hs,rfl⟩

-- Exact failure of all path vertices AND both single-guess endpoint players.
def Fails (vs : List Vertex) (u w : C → C) (b z : C) : Prop :=
  ∃ c y, u c ≠ b ∧ w y ≠ z ∧ Reach vs (b,c) (y,z)

theorem failsReverse (vs : List Vertex) (u w : C → C) (b z : C)
    (h : Fails vs u w b z) : Fails (vs.reverse.map flip) w u z b := by
  obtain ⟨c,y,hc,hy,hr⟩ := h
  exact ⟨y,c,hy,hc,reachReverse vs _ _ hr⟩

-- For an arbitrary prefix followed by its last interior vertex, a good
-- left endpoint forces all right labels except at most two into F.
theorem rowBound (vs : List Vertex) (v : Vertex) (u w : C → C) (b : C)
    (hpal : ∀ q ∈ vs, Three q.pal) (hv : Three v.pal)
    (hgood : Two (fun c => u c ≠ b ∧ firstPal vs v.pal c)) :
    ∃ e f, ∀ z, z ≠ e → z ≠ f → Fails (vs ++ [v]) u w b z := by
  obtain ⟨p,x,y,hxy,hx,hy,hfx,hfy⟩ := propagate vs v.pal hpal hv b (fun c => u c ≠ b) hgood
  refine ⟨w x,w y,?_⟩
  intro z hzx hzy
  have finish (d : C) (hd : v.pal d) (hwd : w d ≠ z)
      (hg : v.guess p z ≠ d) (hf : From vs b (fun c => u c ≠ b) (p,d)) :
      Fails (vs ++ [v]) u w b z := by
    obtain ⟨c,hc,hr⟩ := hf
    exact ⟨c,d,hc,hwd,(reachAppend vs [v] _ _).mpr ⟨(p,d),hr,(d,z),⟨rfl,hd,hg⟩,rfl⟩⟩
  by_cases hg : v.guess p z = x
  · exact finish y hy (Ne.symm hzy) (by intro h; exact hxy (hg.symm.trans h)) hfy
  · exact finish x hx (Ne.symm hzx) hg hfx

-- Strong right endpoint: restrict only the last interior palette to its
-- at least three allowed colors and propagate. Prefix must be nonempty so
-- the first and last interior vertices are distinct.
theorem goodStrong (q : Vertex) (vs : List Vertex) (v : Vertex)
    (u w : C → C) (b z : C)
    (hpal : ∀ a ∈ q::vs, Three a.pal)
    (hgood : Two (fun c => u c ≠ b ∧ q.pal c))
    (hstrong : Three (fun y => v.pal y ∧ w y ≠ z)) :
    Fails ((q::vs) ++ [v]) u w b z := by
  obtain ⟨p,x,y,hxy,hx,hy,hfx,hfy⟩ :=
    propagate (q::vs) (fun d => v.pal d ∧ w d ≠ z) hpal hstrong b (fun c => u c ≠ b) hgood
  have finish (d : C) (hd : v.pal d ∧ w d ≠ z)
      (hg : v.guess p z ≠ d) (hf : From (q::vs) b (fun c => u c ≠ b) (p,d)) :
      Fails ((q::vs) ++ [v]) u w b z := by
    obtain ⟨c,hc,hr⟩ := hf
    exact ⟨c,d,hc,hd.2,(reachAppend (q::vs) [v] _ _).mpr ⟨(p,d),hr,(d,z),⟨rfl,hd.1,hg⟩,rfl⟩⟩
  by_cases hg : v.guess p z = x
  · exact finish y hy (by intro h; exact hxy (hg.symm.trans h)) hfy
  · exact finish x hx hg hfx

-- Shared interior: an intersection of two distinct allowed colors is enough.
theorem sharedInterior (v : Vertex) (u w : C → C) (b z : C)
    (h : Two (fun c => v.pal c ∧ u c ≠ b ∧ w c ≠ z)) :
    Fails [v] u w b z := by
  obtain ⟨x,y,hxy,hx,hy⟩ := h
  by_cases hg : v.guess b z = x
  · exact ⟨y,y,hy.2.1,hy.2.2,(y,z),⟨rfl,hy.1,by intro h; exact hxy (hg.symm.trans h)⟩,rfl⟩
  · exact ⟨x,x,hx.2.1,hx.2.2,(x,z),⟨rfl,hx.1,hg⟩,rfl⟩

-- A color trace lists the successive newly assigned colors after the
-- initial consecutive pair. Its length is exactly the number of interior
-- vertices, with no hidden distinctness or proper-coloring restriction.
def Trace : List Vertex → State → List C → State → Prop
  | [], p, [], q => p = q
  | v::vs, p, d::ds, q =>
      v.pal p.2 ∧ v.guess p.1 d ≠ p.2 ∧ Trace vs (p.2,d) ds q
  | _, _, _, _ => False

theorem reachTrace (vs : List Vertex) (p q : State) :
    Reach vs p q ↔ ∃ ds, ds.length = vs.length ∧ Trace vs p ds q := by
  induction vs generalizing p with
  | nil =>
    constructor
    · intro h; exact ⟨[],rfl,h⟩
    · rintro ⟨ds,hl,ht⟩; cases ds with
      | nil => exact ht
      | cons d ds => simp at hl
  | cons v vs ih =>
    constructor
    · rintro ⟨r,⟨he,hp,hg⟩,hr⟩
      obtain ⟨ds,hl,ht⟩ := (ih r).mp hr
      have heq : r = (p.2,r.2) := Prod.ext he.symm rfl
      exact ⟨r.2::ds,by simp [hl],hp,hg,heq ▸ ht⟩
    · rintro ⟨ds,hl,ht⟩
      cases ds with
      | nil => simp at hl
      | cons d ds =>
        obtain ⟨hp,hg,ht⟩ := ht
        have hl' : ds.length = vs.length := by simpa using hl
        exact ⟨(p.2,d),⟨rfl,hp,hg⟩,(ih _).mpr ⟨ds,hl',ht⟩⟩

theorem flipInvol (v : Vertex) : flip (flip v) = v := by cases v; rfl

theorem reverseInvol (vs : List Vertex) :
    ((vs.reverse.map flip).reverse.map flip) = vs := by
  rw [← List.map_reverse, List.reverse_reverse,List.map_map]
  simp [Function.comp_def,flipInvol]

theorem failsReverseIff (vs : List Vertex) (u w : C → C) (b z : C) :
    Fails (vs.reverse.map flip) w u z b ↔ Fails vs u w b z := by
  constructor
  · intro h; simpa only [reverseInvol] using failsReverse _ _ _ _ _ h
  · exact failsReverse _ _ _ _ _

theorem strongGood (q : Vertex) (vs : List Vertex) (v : Vertex)
    (u w : C → C) (b z : C)
    (hpal : ∀ a ∈ vs ++ [v], Three a.pal)
    (hstrong : Three (fun c => q.pal c ∧ u c ≠ b))
    (hgood : Two (fun y => w y ≠ z ∧ v.pal y)) :
    Fails ((q::vs) ++ [v]) u w b z := by
  have ht : ∀ a ∈ flip v :: vs.reverse.map flip, Three a.pal := by
    intro a ha
    simp only [List.mem_cons,List.mem_map,List.mem_reverse] at ha
    rcases ha with h | ⟨x,hx,h⟩
    · subst a; exact hpal v (by simp)
    · subst a; exact hpal x (List.mem_append_left _ hx)
  have hf := goodStrong (flip v) (vs.reverse.map flip) (flip q) w u z b ht hgood hstrong
  apply (failsReverseIff ((q::vs) ++ [v]) u w b z).mp
  simpa only [List.reverse_append,List.reverse_cons,List.reverse_singleton,List.map_append,List.map_cons,List.map_nil,List.singleton_append,List.cons_append,List.reverse_nil,List.nil_append] using hf

#print axioms branchStep
#print axioms propagate
#print axioms reachAppend
#print axioms reachReverse
#print axioms failsReverse
#print axioms rowBound
#print axioms goodStrong
#print axioms sharedInterior
#print axioms reachTrace
#print axioms strongGood
end McInnisPath88
