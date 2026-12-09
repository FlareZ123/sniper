import Std

namespace TangMarkerCritic
abbrev W := List Nat

-- Literal order-preserving interleavings. Equal labels are permitted in the
-- definition; all witness-transport theorems use pairwise distinct letters.
def shuffles : W → W → List W
  | [], v => [v]
  | u, [] => [u]
  | x::u, y::v =>
    (shuffles u (y::v)).map (x::·) ++ (shuffles (x::u) v).map (y::·)
termination_by u v => u.length + v.length

def score (h : W → Int) (u v : W) : Int := ((shuffles u v).map h).sum

private theorem sumZero (l : List W) (f : W → Int)
    (h : ∀ w ∈ l, f w = 0) : (l.map f).sum = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [h a (by simp), ih (fun w hw => h w (by simp [hw]))]

-- Every enumerated interleaving contains both inputs as subsequences and
-- has exactly the multiset of letters in their concatenation.
theorem shuffleSound (u v w : W) (h : w ∈ shuffles u v) :
    u.Sublist w ∧ v.Sublist w ∧ w.Perm (u++v) := by
  match u,v with
  | [], v =>
    simp [shuffles] at h
    subst w
    simp
  | x::u, [] =>
    simp [shuffles] at h
    subst w
    simp
  | x::u, y::v =>
    rw [shuffles, List.mem_append] at h
    cases h with
    | inl h =>
      obtain ⟨z,hz,rfl⟩ := List.mem_map.mp h
      obtain ⟨hl,hr,hp⟩ := shuffleSound u (y::v) z hz
      exact ⟨hl.cons_cons x, hr.cons x, hp.cons x⟩
    | inr h =>
      obtain ⟨z,hz,rfl⟩ := List.mem_map.mp h
      obtain ⟨hl,hr,hp⟩ := shuffleSound (x::u) v z hz
      exact ⟨hl.cons y, hr.cons_cons y, (hp.cons y).trans List.perm_middle.symm⟩
termination_by u.length + v.length

private theorem idxLe {u v : W} (s : u.Sublist v) (nd : v.Nodup) {b : Nat} (hb : b ∈ u) :
    u.idxOf b ≤ v.idxOf b := by
  induction s with
  | slnil => simp at hb
  | @cons u v x s ih =>
    obtain ⟨hn,nd'⟩ := List.nodup_cons.mp nd
    have hne : x ≠ b := by intro he; subst x; exact hn (s.subset hb)
    rw [List.idxOf_cons]
    simp [hne]
    have hh := ih nd' hb
    omega
  | @cons_cons u v x s ih =>
    obtain ⟨_,nd'⟩ := List.nodup_cons.mp nd
    by_cases he : x = b
    · subst x; simp
    · rw [List.idxOf_cons, List.idxOf_cons]
      simp only [beq_iff_eq, he, ↓reduceIte]
      have hb' : b ∈ u := by simpa [List.mem_cons, Ne.symm he] using hb
      exact Nat.add_le_add_right (ih nd' hb') 1

-- Monotonicity of the distance between two retained letters, not merely
-- the separate monotonicity of their positions.
theorem gapMono {u v : W} (s : u.Sublist v) (nd : v.Nodup) {a b : Nat}
    (ha : a ∈ u) (hb : b ∈ u) (hab : u.idxOf a < u.idxOf b) :
    u.idxOf b - u.idxOf a ≤ v.idxOf b - v.idxOf a := by
  induction s with
  | slnil => simp at ha
  | @cons u v x s ih =>
    obtain ⟨hn,nd'⟩ := List.nodup_cons.mp nd
    have hxa : x ≠ a := by intro he; subst x; exact hn (s.subset ha)
    have hxb : x ≠ b := by intro he; subst x; exact hn (s.subset hb)
    rw [List.idxOf_cons, List.idxOf_cons]
    simp only [beq_iff_eq, hxa, hxb, ↓reduceIte]
    have hh := ih nd' ha hb hab
    omega
  | @cons_cons u v x s ih =>
    obtain ⟨_,nd'⟩ := List.nodup_cons.mp nd
    by_cases hxa : x = a
    · subst x
      have hne : a ≠ b := by intro he; subst b; omega
      have hb' : b ∈ u := by simpa [List.mem_cons, Ne.symm hne] using hb
      have hh := idxLe s nd' hb'
      simp [List.idxOf_cons, hne]; omega
    · have hxb : x ≠ b := by
        intro he; subst x
        simp [List.idxOf_cons] at hab
      have ha' : a ∈ u := by simpa [List.mem_cons, Ne.symm hxa] using ha
      have hb' : b ∈ u := by simpa [List.mem_cons, Ne.symm hxb] using hb
      simp only [List.idxOf_cons, beq_iff_eq, hxa, hxb, ↓reduceIte] at hab ⊢
      have hh := ih nd' ha' hb' (by omega)
      omega

-- If every earlier insertion has value zero, the only surviving term
-- in the literal shuffle sum is the concatenation u++a::v.
theorem latestTerm (u v : W) (a : Nat) (h : W → Int) (ha : a ∉ u)
    (hz : ∀ w ∈ shuffles u (a::v), w.idxOf a < u.length → h w = 0) :
    score h u (a::v) = h (u++a::v) := by
  induction u generalizing h with
  | nil => simp [score, shuffles]
  | cons x u ih =>
    have hxa : x ≠ a := by intro he; subst x; exact ha (by simp)
    have ha' : a ∉ u := fun hh => ha (by simp [hh])
    have hl : ∀ w ∈ shuffles u (a::v), w.idxOf a < u.length → h (x::w) = 0 := by
      intro w hw hi
      apply hz (x::w)
      · rw [shuffles, List.mem_append]
        exact Or.inl (List.mem_map.mpr ⟨w,hw,rfl⟩)
      · simp [List.idxOf_cons, hxa]; omega
    have hr : ∀ w ∈ shuffles (x::u) v, h (a::w) = 0 := by
      intro w hw
      apply hz (a::w)
      · rw [shuffles, List.mem_append]
        exact Or.inr (List.mem_map.mpr ⟨w,hw,rfl⟩)
      · simp
    have he := ih (fun w => h (x::w)) ha' hl
    unfold score at he ⊢
    rw [shuffles, List.map_append, List.sum_append, List.map_map, List.map_map]
    rw [show (h ∘ (x::·)) = (fun w => h (x::w)) from rfl, he]
    rw [show (h ∘ (a::·)) = (fun w => h (a::w)) from rfl, sumZero _ _ hr]
    simp

-- A nonzero concatenation and a vanishing shuffle sum force a genuinely
-- earlier occurrence of the first right-hand letter with nonzero value.
theorem earlierWitness (u v : W) (a : Nat) (h : W → Int) (ha : a ∉ u)
    (hn : h (u++a::v) ≠ 0) (hs : score h u (a::v) = 0) :
    ∃ w ∈ shuffles u (a::v), w.idxOf a < u.length ∧ h w ≠ 0 := by
  apply Classical.byContradiction
  intro hc
  have hz : ∀ w ∈ shuffles u (a::v), w.idxOf a < u.length → h w = 0 := by
    intro w hw hi
    by_cases he : h w = 0
    · exact he
    · exact False.elim (hc ⟨w,hw,hi,he⟩)
  exact hn ((latestTerm u v a h ha hz).symm.trans hs)

-- Maximal-distance transport. The general function h is the rank-swap
-- difference f(w)-f(swap(a,b)w); its zero shuffle-sum and global distance
-- cap are the precise hypotheses provided by the analytic proof.
-- The conclusion keeps the same ordered letters, alphabet and gap and moves
-- the first marker all the way to the initial position.
theorem moveToFront (h : W → Int) (a b d : Nat) (alphabet : W)
    (nd : alphabet.Nodup) (hab : a ≠ b)
    (zero : ∀ u v : W, u ≠ [] → v ≠ [] → (u++v).Perm alphabet → score h u v = 0)
    (cap : ∀ w : W, w.Perm alphabet → h w ≠ 0 →
      w.idxOf a < w.idxOf b → w.idxOf b - w.idxOf a ≤ d)
    (w : W) (hw : w.Perm alphabet) (ha : a ∈ w) (hb : b ∈ w)
    (hn : h w ≠ 0) (horder : w.idxOf a < w.idxOf b)
    (hg : w.idxOf b - w.idxOf a = d) :
    ∃ z : W, z.Perm alphabet ∧ h z ≠ 0 ∧ z.head? = some a ∧
      z.idxOf b - z.idxOf a = d := by
  -- induction on the number of letters before a
  generalize hp : w.idxOf a = i
  induction i using Nat.strongRecOn generalizing w with
  | ind i ih =>
    by_cases hi : i = 0
    · have hh : w.head? = some a := by
        cases w with
        | nil => simp at ha
        | cons x xs =>
          by_cases he : x = a
          · subst x; rfl
          · simp [List.idxOf_cons, he, hi] at hp
      exact ⟨w,hw,hn,hh,hg⟩
    · have hnd := hw.nodup_iff.mpr nd
      obtain ⟨u,v,he,hu⟩ := List.eq_append_cons_of_mem ha
      have hiu : u.length = i := by
        rw [he, List.idxOf_append] at hp
        simp [hu] at hp
        omega
      have hun : u ≠ [] := by intro hu0; simp [hu0] at hiu; omega
      have hpa : (u++a::v).Perm alphabet := he ▸ hw
      have hnh : h (u++a::v) ≠ 0 := he ▸ hn
      have hscore := zero u (a::v) hun (by simp) hpa
      obtain ⟨z,hz,hzi,hzn⟩ := earlierWitness u v a h hu hnh hscore
      obtain ⟨_,hsub,hperm⟩ := shuffleSound u (a::v) z hz
      have hzp := hperm.trans hpa
      have hznd := hzp.nodup_iff.mpr nd
      have hbu : b ∉ u := by
        intro hbu
        have hl := List.idxOf_lt_length_of_mem hbu
        rw [hp, he, List.idxOf_append] at horder
        simp [hbu] at horder
        omega
      have hbv : b ∈ v := by
        rw [he, List.mem_append, List.mem_cons] at hb
        exact (hb.resolve_left hbu).resolve_left (Ne.symm hab)
      have hvord : (a::v).idxOf a < (a::v).idxOf b := by simp [List.idxOf_cons, hab]
      have hgap : (a::v).idxOf b - (a::v).idxOf a = d := by
        rw [hp, he, List.idxOf_append] at hg
        simp [hbu, hiu, List.idxOf_cons, hab] at hg
        simp [List.idxOf_cons, hab]; omega
      have hgaple := gapMono hsub hznd (by simp : a ∈ a::v) (by simp [hbv] : b ∈ a::v) hvord
      have hpos : z.idxOf a < z.idxOf b := by omega
      have hzg : z.idxOf b - z.idxOf a = d := by
        have hc := cap z hzp hzn hpos
        omega
      have hza : a ∈ z := hsub.subset (by simp)
      have hzb : b ∈ z := hsub.subset (by simp [hbv])
      exact ih (z.idxOf a) (by omega) z hzp hza hzb hzn hpos hzg rfl


-- Relabeling commutes with the literal shuffle enumeration, including
-- multiplicities.  No order-preserving assumption on the map is needed.
theorem shuffleMap (g : Nat → Nat) (u v : W) :
    shuffles (u.map g) (v.map g) = (shuffles u v).map (List.map g) := by
  match u,v with
  | [], v => simp [shuffles]
  | x::u, [] => simp [shuffles]
  | x::u, y::v =>
    simp only [List.map_cons, shuffles, List.map_append, List.map_map]
    have hL := shuffleMap g u (y::v)
    have hR := shuffleMap g (x::u) v
    simp only [List.map_cons] at hL hR
    rw [hL,hR]
    simp [List.map_map, Function.comp_def]
termination_by u.length + v.length

private theorem sumSub (l : List W) (f g : W → Int) :
    (l.map (fun w => f w - g w)).sum = (l.map f).sum - (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons, List.sum_cons, ih]; omega

-- Exactly the cancellation used for a consecutive-rank transposition.
-- For any label map g, equal f-shuffle sums before and after the map imply
-- that the difference h=f-f∘g has zero shuffle sum.
theorem relabelDifference (f : W → Int) (g : Nat → Nat) (u v : W)
    (he : score f u v = score f (u.map g) (v.map g)) :
    score (fun w => f w - f (w.map g)) u v = 0 := by
  unfold score at he ⊢
  rw [shuffleMap, List.map_map] at he
  rw [sumSub]
  exact Int.sub_eq_zero_of_eq he

-- Completeness and injectivity of the enumeration on disjoint words.
-- This is needed to identify the literal sum with the source's shuffle SET.
theorem shuffleComplete (u v w : W) (nd : w.Nodup) (hl : u.Sublist w)
    (hr : v.Sublist w) (hp : w.Perm (u++v)) : w ∈ shuffles u v := by
  match u,v with
  | [], v =>
    have he : v = w := hr.eq_of_length_le (by have h := hp.length_eq; simp at h; omega)
    subst w
    simp [shuffles]
  | x::u, [] =>
    have he : x::u = w := hl.eq_of_length_le (by have h := hp.length_eq; simp at h; simp; omega)
    subst w
    simp [shuffles]
  | x::u, y::v =>
    cases w with
    | nil => simp at hp
    | cons z zs =>
      have hz : z ∈ (x::u) ++ (y::v) := hp.mem_iff.mp (by simp)
      have hnd := hp.nodup_iff.mp nd
      have hnot := (List.nodup_cons.mp nd).1
      have htail := (List.nodup_cons.mp nd).2
      -- The first output must be the first letter of an input.
      have he : z = x ∨ z = y := by
        by_cases hx : z = x
        · exact Or.inl hx
        · by_cases hy : z = y
          · exact Or.inr hy
          · have hls : (x::u).Sublist zs := by
                cases hl with
                | cons _ s => exact s
                | cons_cons _ s => contradiction
            have hrs : (y::v).Sublist zs := by
                cases hr with
                | cons _ s => exact s
                | cons_cons _ s => contradiction
            rw [List.mem_append] at hz
            cases hz with
            | inl h => exact False.elim (hnot (hls.subset h))
            | inr h => exact False.elim (hnot (hrs.subset h))
      cases he with
      | inl hx =>
        subst z
        have hs : u.Sublist zs := by
          cases hl with
          | cons _ s => exact (List.sublist_cons_self x u).trans s
          | cons_cons _ s => exact s
        have hys : (y::v).Sublist zs := by
          cases hr with
          | cons _ s => exact s
          | cons_cons _ s =>
            exfalso
            exact (List.nodup_cons.mp hnd).1 (by simp)
        have hperm : zs.Perm (u++y::v) := List.Perm.cons_inv hp
        rw [shuffles, List.mem_append]
        exact Or.inl (List.mem_map.mpr ⟨zs,shuffleComplete u (y::v) zs htail hs hys hperm,rfl⟩)
      | inr hy =>
        subst z
        have hxs : (x::u).Sublist zs := by
          cases hl with
          | cons _ s => exact s
          | cons_cons _ s =>
            exfalso
            exact (List.nodup_cons.mp hnd).1 (by simp)
        have hs : v.Sublist zs := by
          cases hr with
          | cons _ s => exact (List.sublist_cons_self y v).trans s
          | cons_cons _ s => exact s
        have hperm : zs.Perm ((x::u)++v) := List.Perm.cons_inv (hp.trans List.perm_middle)
        rw [shuffles, List.mem_append]
        exact Or.inr (List.mem_map.mpr ⟨zs,shuffleComplete (x::u) v zs htail hxs hs hperm,rfl⟩)
termination_by u.length + v.length

-- Each distinct-letter shuffle is enumerated exactly once.
theorem shuffleNodup (u v : W) (nd : (u++v).Nodup) : (shuffles u v).Nodup := by
  match u,v with
  | [], v => simp [shuffles]
  | x::u, [] => simp [shuffles]
  | x::u, y::v =>
    have ndL : (u++y::v).Nodup := (List.nodup_cons.mp nd).2
    have ndR : ((x::u)++v).Nodup := (List.nodup_cons.mp (List.perm_middle.nodup_iff.mp nd)).2
    have hxy : x ≠ y := by
      intro he; subst y
      exact (List.nodup_cons.mp nd).1 (by simp)
    rw [shuffles,List.nodup_append]
    refine ⟨?_,?_,?_⟩
    · unfold List.Nodup
      rw [List.pairwise_map]
      exact List.Pairwise.imp (fun hn he => hn (List.cons.inj he).2) (shuffleNodup u (y::v) ndL)
    · unfold List.Nodup
      rw [List.pairwise_map]
      exact List.Pairwise.imp (fun hn he => hn (List.cons.inj he).2) (shuffleNodup (x::u) v ndR)
    · intro p hp q hq he
      obtain ⟨p',_,rfl⟩ := List.mem_map.mp hp
      obtain ⟨q',_,rfl⟩ := List.mem_map.mp hq
      exact hxy (List.cons.inj he).1
termination_by u.length + v.length

#print axioms shuffleSound
#print axioms gapMono
#print axioms latestTerm
#print axioms earlierWitness
#print axioms moveToFront
#print axioms shuffleMap
#print axioms relabelDifference
#print axioms shuffleComplete
#print axioms shuffleNodup
end TangMarkerCritic
