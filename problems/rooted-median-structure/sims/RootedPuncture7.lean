import Std

/-!
# Pair feasibility and literal punctures in rooted almost-median families

The declarations use finite Boolean labels. FirstStep is equivalent to
isometry of the induced cube graph by induction on Hamming distance.
AM requires this property also on both sides of each coordinate-edge
boundary. PairViable includes repeated coordinates (unary feasibility).
NoBad forbids literal three-dimensional faces with exactly one missing
vertex that agrees with the proposed root in at least two free coordinates.
Medico is membership and closure under coordinatewise majority with the root.

Main theorem: rooted_pair_puncture_iff, with an existing arbitrary medico
vertex s, not assuming membership of the candidate r. The independent
present_puncture_medico theorem does not require an existing second root.
The unrestricted membership problem without an existing medico is not proved.
-/
namespace RootedPuncture7

abbrev Bits (n : Nat) := Fin n → Bool
abbrev Family (n : Nat) := Bits n → Prop

def zero {n : Nat} : Bits n := fun _ => false
def incl {n} (x y : Bits n) : Prop := ∀ i, x i = true → y i = true
def inter {n} (x y : Bits n) : Bits n := fun i => x i && y i
def union {n} (x y : Bits n) : Bits n := fun i => x i || y i
def flip {n} (x : Bits n) (i : Fin n) : Bits n := fun j => if j = i then !x j else x j
def singleton {n} (i : Fin n) : Bits n := fun j => decide (j = i)
def pair {n} (i j : Fin n) : Bits n := union (singleton i) (singleton j)

def FirstStep {n} (F : Family n) : Prop := ∀ x y, F x → F y → x ≠ y → ∃ i, x i ≠ y i ∧ F (flip x i)
def MeetClosed {n} (F : Family n) : Prop := ∀ x y, F x → F y → F (inter x y)
def Boundary {n} (F : Family n) (i : Fin n) (b : Bool) : Family n := fun x => F x ∧ x i = b ∧ F (flip x i)
def AM {n} (F : Family n) : Prop := FirstStep F ∧ ∀ i b, FirstStep (Boundary F i b)
def PairViable {n} (F : Family n) (r : Bits n) : Prop := ∀ i j, ∃ x, F x ∧ x i = r i ∧ x j = r j
-- Repeated i,j in PairViable supply unary viability as well.
def Face {n} (z : Bits n) (D : List (Fin n)) (x : Bits n) : Prop := ∀ i, i ∉ D → x i = z i
def NoBad {n} (F : Family n) (r : Bits n) : Prop := ∀ z i j k, i ≠ j → i ≠ k → j ≠ k → z i = r i → z j = r j → (∀ w, Face z [i,j,k] w → w ≠ z → F w) → F z
def NoPuncture {n} (F : Family n) : Prop := ∀ z i j k, i ≠ j → i ≠ k → j ≠ k → (∀ w, Face z [i,j,k] w → w ≠ z → F w) → F z

theorem incl_refl {n} (x : Bits n) : incl x x := by intro i h; exact h
theorem incl_trans {n} {x y z : Bits n} (h : incl x y) (h' : incl y z) : incl x z := by intro i hi; exact h' i (h i hi)
theorem incl_antisymm {n} {x y : Bits n} (h : incl x y) (h' : incl y x) : x = y := by
  funext i; specialize h i; specialize h' i; cases hx : x i <;> cases hy : y i <;> simp_all

theorem zero_incl {n} (x : Bits n) : incl zero x := by intro i h; simp [zero] at h

theorem inter_left {n} (x y : Bits n) : incl (inter x y) x := by intro i h; simp [inter] at h; exact h.1
theorem inter_right {n} (x y : Bits n) : incl (inter x y) y := by intro i h; simp [inter] at h; exact h.2
theorem incl_inter {n} {x y z : Bits n} (h : incl x y) (h' : incl x z) : incl x (inter y z) := by intro i hi; simp [inter, h i hi, h' i hi]
theorem inter_comm {n} (x y : Bits n) : inter x y = inter y x := by funext i; exact Bool.and_comm _ _
theorem incl_union_left {n} (x y : Bits n) : incl x (union x y) := by intro i hi; simp [union,hi]
theorem incl_union_right {n} (x y : Bits n) : incl y (union x y) := by intro i hi; simp [union,hi]
theorem incl_union {n} {x y z : Bits n} (h : incl x z) (h' : incl y z) : incl (union x y) z := by intro i hi; simp [union] at hi; rcases hi with a|b; exact h i a; exact h' i b

theorem flip_at {n} (x : Bits n) (i : Fin n) : flip x i i = !x i := by simp [flip]
theorem flip_other {n} (x : Bits n) (i j : Fin n) (h : j ≠ i) : flip x i j = x j := by simp [flip,h]
theorem flip_ne {n} (x : Bits n) (i : Fin n) : flip x i ≠ x := by intro h; have h' := congrFun h i; cases x i <;> simp_all [flip]
theorem flip_twice {n} (x : Bits n) (i : Fin n) : flip (flip x i) i = x := by funext j; by_cases h : j=i <;> simp [flip,h]
theorem flip_comm {n} (x : Bits n) {i j : Fin n} (h : i ≠ j) : flip (flip x i) j = flip (flip x j) i := by
  funext k; by_cases hi : k=i
  · subst k; simp [flip,h]
  · by_cases hj : k=j
    · subst k; simp [flip,hi]
    · simp [flip,hi,hj]

theorem flip_down {n} {x : Bits n} {i : Fin n} (h : x i = true) : incl (flip x i) x := by
  intro j hj; by_cases he : j=i
  · subst j; simp [flip,h] at hj
  · simpa [flip,he] using hj

theorem flip_incl {n} {x y : Bits n} {i : Fin n} (h : incl x y) (hi : x i ≠ y i) : incl x (flip y i) ∧ incl (flip y i) y ∧ y i = true := by
  have hy : y i = true := by specialize h i; cases hx : x i <;> cases hy : y i <;> simp_all
  have hx : x i = false := by cases hh : x i <;> simp_all
  refine ⟨?_,flip_down hy,hy⟩
  intro j hj; by_cases he : j=i
  · subst j; simp_all
  · simpa [flip,he] using h j hj

theorem inter_two_down {n} (x : Bits n) {i j : Fin n} (hij : i ≠ j) (hi : x i = true) (hj : x j = true) : inter (flip x i) (flip x j) = flip (flip x i) j := by
  funext k; by_cases hki : k=i
  · subst k; simp [inter,flip,hi,hij]
  · by_cases hkj : k=j
    · subst k; simp [inter,flip,hj,hki]
    · simp [inter,flip,hki,hkj]

def wtL {n} (L : List (Fin n)) (x : Bits n) : Nat := match L with
  | [] => 0
  | i::t => (if x i then 1 else 0) + wtL t x

def wt {n} (x : Bits n) : Nat := wtL (List.finRange n) x

theorem wtL_le {n} (L : List (Fin n)) {x y : Bits n} (h : incl x y) : wtL L x ≤ wtL L y := by
  induction L with
  | nil => simp [wtL]
  | cons i t ih =>
    have hh := h i
    cases hx : x i <;> cases hy : y i <;> simp_all [wtL] <;> omega

theorem wtL_lt {n} (L : List (Fin n)) {x y : Bits n} (h : incl x y) {i : Fin n} (hi : i ∈ L) (hx : x i = false) (hy : y i = true) : wtL L x < wtL L y := by
  induction L with
  | nil => simp at hi
  | cons j t ih =>
    by_cases hj : j=i
    · subst j; have hl := wtL_le t h; simp [wtL,hx,hy]; omega
    · have hmem : i ∈ t := by simpa [List.mem_cons,Ne.symm hj] using hi
      have hl := ih hmem
      have hh := h j
      cases h1 : x j <;> cases h2 : y j <;> simp_all [wtL] <;> omega

theorem wt_lt {n} {x y : Bits n} (h : incl x y) (hne : x ≠ y) : wt x < wt y := by
  classical
  have h' : ∃ i, x i ≠ y i := by
    by_cases h0 : ∃ i, x i ≠ y i
    · exact h0
    · exfalso; apply hne; funext i; by_cases h1 : x i = y i
      · exact h1
      · exact False.elim (h0 ⟨i,h1⟩)
  obtain ⟨i,hi⟩ := h'
  have hh := h i
  have hx : x i = false := by cases hx : x i <;> cases hy : y i <;> simp_all
  have hy : y i = true := by cases he : y i <;> simp_all
  exact wtL_lt _ h (List.mem_finRange i) hx hy

theorem min_exists {n} (P : Family n) (hne : ∃ x, P x) : ∃ x, P x ∧ ∀ y, P y → wt x ≤ wt y := by
  classical
  have h : ∀ t : Nat, ∀ x : Bits n, wt x = t → P x → ∃ z, P z ∧ ∀ y, P y → wt z ≤ wt y := by
    intro t; induction t using Nat.strongRecOn with
    | ind t ih =>
      intro x hx hpx
      by_cases hh : ∃ y, P y ∧ wt y < t
      · obtain ⟨y,hy,hlt⟩ := hh; exact ih _ hlt y rfl hy
      · refine ⟨x,hpx,?_⟩; intro y hy
        by_cases hn : wt x ≤ wt y
        · exact hn
        · exact False.elim (hh ⟨y,hy,by omega⟩)
  obtain ⟨x,hx⟩ := hne; exact h _ x rfl hx

theorem least_exists {n} (F : Family n) (h : MeetClosed F) (hne : ∃ x, F x) : ∃ x, F x ∧ ∀ y, F y → incl x y := by
  classical
  obtain ⟨x,hx,hmin⟩ := min_exists F hne
  refine ⟨x,hx,?_⟩; intro y hy
  have hm := h x y hx hy
  have he : inter x y = x := by
    by_cases hn : inter x y = x
    · exact hn
    · have hl := wt_lt (inter_left x y) hn; have hg := hmin _ hm; omega
  rw [← he]; exact inter_right x y

def closurePred {n} (F : Family n) (s : Bits n) : Family n := fun x => F x ∧ incl s x

theorem closure_exists {n} (F : Family n) (h : MeetClosed F) (s : Bits n) (hne : ∃ x, F x ∧ incl s x) : ∃ x, F x ∧ incl s x ∧ ∀ y, F y → incl s y → incl x y := by
  have hm : MeetClosed (closurePred F s) := by intro x y hx hy; exact ⟨h x y hx.1 hy.1,incl_inter hx.2 hy.2⟩
  obtain ⟨x,hx,hl⟩ := least_exists _ hm hne
  exact ⟨x,hx.1,hx.2,fun y hy hs => hl y ⟨hy,hs⟩⟩

theorem singleton_incl_iff {n} (i : Fin n) (x : Bits n) : incl (singleton i) x ↔ x i = true := by
  constructor
  · intro h; exact h i (by simp [singleton])
  · intro h j hj; have he : j=i := by simpa [singleton] using hj
    simpa [he] using h

theorem pair_incl_iff {n} (i j : Fin n) (x : Bits n) : incl (pair i j) x ↔ x i = true ∧ x j = true := by
  constructor
  · intro h; exact ⟨(singleton_incl_iff i x).mp (incl_trans (incl_union_left _ _) h),(singleton_incl_iff j x).mp (incl_trans (incl_union_right _ _) h)⟩
  · rintro ⟨hi,hj⟩; exact incl_union ((singleton_incl_iff i x).mpr hi) ((singleton_incl_iff j x).mpr hj)


theorem incl_flip_of_false {n} {x y : Bits n} {i : Fin n} (h : incl x y) (hi : x i = false) : incl x (flip y i) := by
  intro j hj; by_cases he : j=i
  · subst j; simp_all
  · simpa [flip,he] using h j hj

theorem flip_of_same {n} {x y : Bits n} {i : Fin n} (h : incl x y) (hi : x i = y i) : incl (flip x i) (flip y i) := by
  intro j hj; by_cases he : j=i
  · subst j; simpa [flip,hi] using hj
  · simp [flip,he] at hj ⊢; exact h j hj

theorem flip_is_down {n} {x y : Bits n} {i : Fin n} (h : incl x y) (hi : y i ≠ x i) : incl x (flip y i) ∧ incl (flip y i) y ∧ y i = true :=
  flip_incl h (Ne.symm hi)

def SquareFill {n} (P Q : Family n) : Prop := ∀ z i j, i ≠ j → P z → Q (flip z i) → Q (flip z j) → Q (flip (flip z i) j) → Q z

def MiddleFill {n} (P Q : Family n) : Prop := ∀ z i j, i ≠ j → z i ≠ z j → P z → Q (flip z i) → Q (flip z j) → Q (flip (flip z i) j) → Q z

theorem square_middle {n} {P Q : Family n} (h : SquareFill P Q) : MiddleFill P Q := by intro z i j hij _; exact h z i j hij

theorem comparable_convex {n} (P Q : Family n) (hp : MeetClosed P) (sp : FirstStep P)
    (sq : FirstStep Q) (sub : ∀ x, Q x → P x) (fill : MiddleFill P Q) :
    ∀ x y z, Q x → Q y → P z → incl x z → incl z y → Q z := by
  classical
  have H : ∀ t : Nat, ∀ x y z : Bits n, wt y = t → Q x → Q y → P z → incl x z → incl z y → Q z := by
    intro t; induction t using Nat.strongRecOn with
    | ind t ih =>
      intro x y z hwt hx hy hz hxz hzy
      by_cases he : z=y
      · exact he ▸ hy
      have hxy : x ≠ y := by
        intro e; subst x; exact he (incl_antisymm hzy hxz)
      obtain ⟨i,hi,hyi⟩ := sq y x hy hx (Ne.symm hxy)
      obtain ⟨hxi,hiy,hyit⟩ := flip_is_down (incl_trans hxz hzy) hi
      have hlt : wt (flip y i) < t := by rw [← hwt]; exact wt_lt hiy (flip_ne y i)
      by_cases hzi : z i = false
      · exact ih _ hlt x (flip y i) z rfl hx hyi hz hxz (incl_flip_of_false hzy hzi)
      have hzitrue : z i = true := by cases hh : z i <;> simp_all
      obtain ⟨j,hj,hyj⟩ := sp y z (sub _ hy) hz (Ne.symm he)
      obtain ⟨hzj,hjy,hyjt⟩ := flip_is_down hzy hj
      have hij : i ≠ j := by intro e; subst j; exact hj (hyit.trans hzitrue.symm)
      let w := inter (flip y i) (flip y j)
      have hw : P w := hp _ _ (sub _ hyi) hyj
      have hxw : incl x w := incl_inter hxi (incl_trans hxz hzj)
      have hwi : incl w (flip y i) := inter_left _ _
      have hwq : Q w := ih _ hlt x (flip y i) w rfl hx hyi hw hxw hwi
      have hw_eq : w = flip (flip y j) i := by
        dsimp [w]; rw [inter_two_down y hij hyit hyjt, flip_comm y hij]
      have hyjq : Q (flip y j) := by
        have hmid : flip y j j ≠ flip y j i := by simp [flip,hyjt,hyit,hij]
        apply fill (flip y j) j i (Ne.symm hij) hmid hyj
        · simpa [flip_twice] using hy
        · rw [← hw_eq]; exact hwq
        · simpa [flip_twice] using hyi
      have hltj : wt (flip y j) < t := by rw [← hwt]; exact wt_lt hjy (flip_ne y j)
      exact ih _ hltj x (flip y j) z rfl hx hyjq hz hxz hzj
  intro x y z hx hy hz hxz hzy
  exact H _ x y z rfl hx hy hz hxz hzy

theorem convex_between {n} (P Q : Family n) (hp : MeetClosed P) (sp : FirstStep P)
    (hq : MeetClosed Q) (sq : FirstStep Q) (sub : ∀ x, Q x → P x) (fill : SquareFill P Q) :
    ∀ x y z, Q x → Q y → P z → incl (inter x y) z → incl z (union x y) → Q z := by
  classical
  let comp := comparable_convex P Q hp sp sq sub (square_middle fill)
  intro x y z hx hy hz hm hzU
  let m := inter x y
  have hmq : Q m := hq _ _ hx hy
  have H : ∀ t : Nat, ∀ z : Bits n, wt z = t → P z → incl m z → incl z (union x y) → Q z := by
    intro t; induction t using Nat.strongRecOn with
    | ind t ih =>
      intro z hw hz hmz hzU
      by_cases hzx : incl z x
      · exact comp m x z hmq hx hz hmz hzx
      by_cases hzy : incl z y
      · exact comp m y z hmq hy hz hmz hzy
      let a := inter z x
      let b := inter z y
      have ha : P a := hp _ _ hz (sub _ hx)
      have hb : P b := hp _ _ hz (sub _ hy)
      have haz : incl a z := inter_left _ _
      have hbz : incl b z := inter_left _ _
      have hza : z ≠ a := by intro e; exact hzx (e ▸ inter_right z x)
      have hzb : z ≠ b := by intro e; exact hzy (e ▸ inter_right z y)
      obtain ⟨i,hi,hzi⟩ := sp z a hz ha hza
      obtain ⟨j,hj,hzj⟩ := sp z b hz hb hzb
      obtain ⟨hai,hiz,hzit⟩ := flip_is_down haz hi
      obtain ⟨hbj,hjz,hzjt⟩ := flip_is_down hbz hj
      have hxi : x i = false := by
        have hh : z i ≠ (z i && x i) := hi
        cases h1 : x i <;> simp_all
      have hyj : y j = false := by
        have hh : z j ≠ (z j && y j) := hj
        cases h1 : y j <;> simp_all
      have hij : i ≠ j := by
        intro e; subst j
        have hh := hzU i hzit
        simp [union,hxi,hyj] at hh
      have hmi : m i = false := by simp [m,inter,hxi]
      have hmj : m j = false := by simp [m,inter,hyj]
      have hmzi := incl_flip_of_false hmz hmi
      have hmzj := incl_flip_of_false hmz hmj
      have hti : wt (flip z i) < t := by rw [← hw]; exact wt_lt hiz (flip_ne z i)
      have htj : wt (flip z j) < t := by rw [← hw]; exact wt_lt hjz (flip_ne z j)
      have hqi := ih _ hti _ rfl hzi hmzi (incl_trans hiz hzU)
      have hqj := ih _ htj _ rfl hzj hmzj (incl_trans hjz hzU)
      have hqij := hq _ _ hqi hqj
      rw [inter_two_down z hij hzit hzjt] at hqij
      exact fill z i j hij hz hqi hqj hqij
  exact H _ z rfl hz hm hzU


def selectFlip {n} (x : Bits n) (i : Fin n) (b : Bool) : Bits n := if b then flip x i else x

theorem selectFlip_other {n} (x : Bits n) (i j : Fin n) (b : Bool) (h : j ≠ i) : selectFlip x i b j = x j := by cases b <;> simp [selectFlip,flip,h]

theorem selectFlip_at {n} (x : Bits n) (i : Fin n) (b : Bool) : selectFlip x i (decide (b ≠ x i)) i = b := by
  cases b <;> cases he : x i <;> simp [selectFlip,flip,he]

theorem face_reconstruct {n} (z w : Bits n) {i j k : Fin n}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (hf : Face z [i,j,k] w) :
    w = selectFlip (selectFlip (selectFlip z i (decide (w i ≠ z i))) j (decide (w j ≠ z j))) k (decide (w k ≠ z k)) := by
  funext l
  by_cases hi : l=i
  · subst l
    rw [selectFlip_other _ k i _ hik,selectFlip_other _ j i _ hij,selectFlip_at]
  by_cases hj : l=j
  · subst l
    rw [selectFlip_other _ k j _ hjk]
    have he := selectFlip_other z i j (decide (w i ≠ z i)) (Ne.symm hij)
    have h := selectFlip_at (selectFlip z i (decide (w i ≠ z i))) j (w j)
    rw [he] at h; exact h.symm
  by_cases hk : l=k
  · subst l
    have he := selectFlip_other (selectFlip z i (decide (w i ≠ z i))) j k (decide (w j ≠ z j)) (Ne.symm hjk)
    rw [selectFlip_other _ _ _ _ (Ne.symm hik)] at he
    have h := selectFlip_at (selectFlip (selectFlip z i (decide (w i ≠ z i))) j (decide (w j ≠ z j))) k (w k)
    rw [he] at h; exact h.symm
  rw [selectFlip_other _ _ _ _ hk,selectFlip_other _ _ _ _ hj,selectFlip_other _ _ _ _ hi]
  exact hf l (by simp [hi,hj,hk])

theorem seven {n} (F : Family n) (z : Bits n) {i j k : Fin n}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hi : F (flip z i)) (hj : F (flip z j)) (hk : F (flip z k))
    (hij' : F (flip (flip z i) j)) (hik' : F (flip (flip z i) k))
    (hjk' : F (flip (flip z j) k)) (hijk : F (flip (flip (flip z i) j) k)) :
    ∀ w, Face z [i,j,k] w → w ≠ z → F w := by
  intro w hf hn
  have he := face_reconstruct z w hij hik hjk hf
  by_cases a : w i = z i <;> by_cases b : w j = z j <;> by_cases c : w k = z k <;>
    simp [selectFlip,a,b,c] at he <;>
    first | exact False.elim (hn he) | rw [he]; assumption

theorem face_flip {n} (z : Bits n) (D : List (Fin n)) (i : Fin n) (hi : i ∈ D) : Face z D (flip z i) := by
  intro j hj; have h : j ≠ i := by intro e; subst j; exact hj hi
  simp [flip,h]

theorem face_perm {n} {z w : Bits n} {D E : List (Fin n)} (hf : Face z D w) (h : ∀ i, i ∈ D → i ∈ E) : Face z E w := by
  intro i hi; exact hf i (fun hd => hi (h i hd))

theorem boundary_meet {n} (F : Family n) (hm : MeetClosed F) (i : Fin n) (b : Bool) : MeetClosed (Boundary F i b) := by
  intro x y hx hy
  have h : inter (flip x i) (flip y i) = flip (inter x y) i := by
    funext j; by_cases he : j=i
    · subst j; cases b <;> simp [inter,flip,hx.2.1,hy.2.1]
    · simp [inter,flip,he]
  refine ⟨hm _ _ hx.1 hy.1,?_,?_⟩
  · cases b <;> simp [inter,hx.2.1,hy.2.1]
  · rw [← h]; exact hm _ _ hx.2.2 hy.2.2

def Layer {n} (F : Family n) (i : Fin n) (b : Bool) : Family n := fun x => F x ∧ x i = b

theorem layer_meet {n} (F : Family n) (hm : MeetClosed F) (i : Fin n) (b : Bool) : MeetClosed (Layer F i b) := by
  intro x y hx hy; refine ⟨hm _ _ hx.1 hy.1,?_⟩; cases b <;> simp [inter,hx.2,hy.2]

theorem layer_step {n} (F : Family n) (hs : FirstStep F) (i : Fin n) (b : Bool) : FirstStep (Layer F i b) := by
  intro x y hx hy hne
  obtain ⟨j,hj,hfj⟩ := hs x y hx.1 hy.1 hne
  have hji : i ≠ j := by intro e; subst j; exact hj (hx.2.trans hy.2.symm)
  exact ⟨j,hj,hfj,by simpa [flip,hji] using hx.2⟩

theorem no_puncture_boundary_fill {n} (F : Family n) (np : NoPuncture F) (a : Fin n) (b : Bool) : SquareFill (Layer F a b) (Boundary F a b) := by
  intro z i j hij hz hzi hzj hzij
  have hai : a ≠ i := by
    intro e; subst i; have hh := hzi.2.1; simp [flip,hz.2] at hh
  have haj : a ≠ j := by
    intro e; subst j; have hh := hzj.2.1; simp [flip,hz.2] at hh
  refine ⟨hz.1,hz.2,?_⟩
  apply np (flip z a) a i j hai haj hij
  apply seven F (flip z a) hai haj hij
  · simpa [flip_twice] using hz.1
  · rw [flip_comm z hai]; exact hzi.2.2
  · rw [flip_comm z haj]; exact hzj.2.2
  · simpa [flip_twice] using hzi.1
  · simpa [flip_twice] using hzj.1
  · rw [flip_comm z hai,flip_comm (flip z i) haj]; exact hzij.2.2
  · simpa [flip_twice] using hzij.1


def hamL {n} (L : List (Fin n)) (x y : Bits n) : Nat := match L with
  | [] => 0
  | i::t => (if x i = y i then 0 else 1) + hamL t x y

def ham {n} (x y : Bits n) : Nat := hamL (List.finRange n) x y

theorem hamL_symm {n} (L : List (Fin n)) (x y : Bits n) : hamL L x y = hamL L y x := by
  induction L with
  | nil => rfl
  | cons i t ih => simp [hamL, ih, eq_comm]

theorem ham_symm {n} (x y : Bits n) : ham x y = ham y x := hamL_symm _ _ _

theorem hamL_flip_le {n} (L : List (Fin n)) (x y : Bits n) (i : Fin n) (hi : x i ≠ y i) : hamL L (flip x i) y ≤ hamL L x y := by
  induction L with
  | nil => simp [hamL]
  | cons j t ih =>
    by_cases hj : j=i
    · subst j; cases hx : x i <;> cases hy : y i <;> simp_all [hamL,flip] <;> omega
    · simp [hamL,flip,hj]; omega

theorem hamL_flip_lt {n} (L : List (Fin n)) (x y : Bits n) (i : Fin n) (hi : x i ≠ y i) (hm : i ∈ L) : hamL L (flip x i) y < hamL L x y := by
  induction L with
  | nil => simp at hm
  | cons j t ih =>
    by_cases hj : j=i
    · subst j; have hl := hamL_flip_le t x y i hi
      cases hx : x i <;> cases hy : y i <;> simp_all [hamL,flip] <;> omega
    · have hmem : i ∈ t := by simpa [List.mem_cons,Ne.symm hj] using hm
      have hl := ih hmem
      simp [hamL,flip,hj]; omega

theorem ham_flip_lt {n} (x y : Bits n) (i : Fin n) (hi : x i ≠ y i) : ham (flip x i) y < ham x y := hamL_flip_lt _ _ _ _ hi (List.mem_finRange i)

theorem flip_agree {n} (x y : Bits n) (i : Fin n) (hi : x i ≠ y i) : flip x i i = y i := by
  cases hx : x i <;> cases hy : y i <;> simp_all [flip]

theorem crossing {n} (F : Family n) (step : FirstStep F) (i j : Fin n) (b c : Bool) (x y : Bits n)
    (hx : F x) (hy : F y) (hxi : x i = b) (hyi : y i ≠ b) (hxj : x j = c) (hyj : y j = c) :
    ∃ w, Boundary F i b w ∧ w j = c := by
  classical
  have H : ∀ t : Nat, ∀ x : Bits n, ham x y = t → F x → x i = b → x j = c → ∃ w, Boundary F i b w ∧ w j = c := by
    intro t; induction t using Nat.strongRecOn with
    | ind t ih =>
      intro x he hx hxi hxj
      have hn : x ≠ y := by intro e; subst x; exact hyi hxi
      obtain ⟨k,hk,hfk⟩ := step x y hx hy hn
      by_cases hki : k=i
      · subst k; exact ⟨x,⟨hx,hxi,hfk⟩,hxj⟩
      have hkj : k ≠ j := by intro e; subst k; exact hk (hxj.trans hyj.symm)
      have hlt : ham (flip x k) y < t := by rw [← he]; exact ham_flip_lt _ _ _ hk
      exact ih _ hlt _ rfl hfk (by simpa [flip,Ne.symm hki] using hxi) (by simpa [flip,Ne.symm hkj] using hxj)
  exact H _ x rfl hx hxi hxj

theorem flip_between {n} (x y : Bits n) (j : Fin n) (hj : x j ≠ y j) : incl (inter x y) (flip x j) ∧ incl (flip x j) (union x y) := by
  constructor
  · intro k hk; by_cases he : k=j
    · subst k; cases hx : x j <;> cases hy : y j <;> simp_all [inter]
    · simpa [flip,he] using inter_left x y k hk
  · intro k hk; by_cases he : k=j
    · subst k; cases hx : x j <;> cases hy : y j <;> simp_all [union,flip]
    · apply incl_union_left x y k; simpa [flip,he] using hk

def Local {n} (F : Family n) (r : Bits n) : Prop := ∀ v i j, i ≠ j → F v → F (flip v i) → F (flip v j) → r i ≠ v i → r j ≠ v j → F (flip (flip v i) j)

theorem no_puncture_local {n} (F : Family n) (hm : MeetClosed F) (am : AM F) (np : NoPuncture F) (r : Bits n) (pv : PairViable F r) : Local F r := by
  intro v i j hij hv hvi hvj hri hrj
  obtain ⟨y,hy,hyi,hyj⟩ := pv i j
  have hxj : flip v j j = r j := flip_agree v r j (Ne.symm hrj)
  obtain ⟨w,hw,hwj⟩ := crossing F am.1 i j (v i) (r j) (flip v j) y hvj hy (by simp [flip,hij]) (by simpa [hyi] using hri) hxj hyj
  have hvb : Boundary F i (v i) v := ⟨hv,rfl,hvi⟩
  have hvjl : Layer F i (v i) (flip v j) := ⟨hvj,by simp [flip,hij]⟩
  have hdiff : v j ≠ w j := by rw [hwj]; exact Ne.symm hrj
  obtain ⟨hl,hu⟩ := flip_between v w j hdiff
  have hq := convex_between (Layer F i (v i)) (Boundary F i (v i)) (layer_meet F hm i _) (layer_step F am.1 i _) (boundary_meet F hm i _) (am.2 i _) (fun x hx => ⟨hx.1,hx.2.1⟩) (no_puncture_boundary_fill F np i _) v w (flip v j) hvb hw hvjl hl hu
  rw [flip_comm v hij]
  exact hq.2.2

def med {n} (r x y : Bits n) : Bits n := fun i => if x i = y i then x i else r i

theorem med_symm {n} (r x y : Bits n) : med r x y = med r y x := by
  funext k; cases hx : x k <;> cases hy : y k <;> simp [med,hx,hy]

theorem med_left_preferred {n} (r x y : Bits n) (i : Fin n) (hxy : x i ≠ y i) (hr : y i = r i) : med r (flip x i) y = med r x y := by
  funext k; by_cases hk : k=i
  · subst k; cases hx : x i <;> cases hy : y i <;> cases hh : r i <;> simp_all [med,flip]
  · simp [med,flip,hk]

theorem med_left_unpreferred {n} (r x y : Bits n) (i : Fin n) (hxy : x i ≠ y i) (hr : x i = r i) : med r (flip x i) y = flip (med r x y) i := by
  funext k; by_cases hk : k=i
  · subst k; cases hx : x i <;> cases hy : y i <;> cases hh : r i <;> simp_all [med,flip]
  · simp [med,flip,hk]

theorem med_at_preferred {n} (r x y : Bits n) (i : Fin n) (h : x i = r i ∨ y i = r i) : med r x y i = r i := by simp only [med]; split <;> simp_all

theorem med_at_ne {n} (r x y : Bits n) (i : Fin n) (h : x i ≠ y i) : med r x y i = r i := by simp [med,h]

theorem med_same {n} (r x : Bits n) : med r x x = x := by funext k; simp [med]

theorem finish_two {n} (F : Family n) (r z : Bits n) (step : FirstStep F) (loc : Local F r) (i j : Fin n) (hij : i ≠ j) (hi : z i = r i) (hj : z j = r j) (hfi : F (flip z i)) (hfj : F (flip z j)) : F z := by
  classical
  by_cases hz : F z
  · exact hz
  exfalso
  have hneq : flip z i ≠ flip z j := by intro he; have hh := congrFun he i; simp [flip,hij] at hh
  obtain ⟨k,hk,hfk⟩ := step _ _ hfi hfj hneq
  have hor : k=i ∨ k=j := by
    by_cases hki : k=i
    · exact Or.inl hki
    by_cases hkj : k=j
    · exact Or.inr hkj
    exact False.elim (hk (by simp [flip,hki,hkj]))
  rcases hor with hki | hkj
  · subst k; rw [flip_twice] at hfk; exact hz hfk
  · subst k
    let v := flip (flip z i) j
    have hv : F v := hfk
    have hvi : flip v i = flip z j := by dsimp [v]; rw [flip_comm z hij,flip_twice]
    have hvj : flip v j = flip z i := by dsimp [v]; rw [flip_twice]
    have hri : r i ≠ v i := by simp [v,flip,hij,hi]
    have hrj : r j ≠ v j := by simp [v,flip,Ne.symm hij,hj]
    have hout := loc v i j hij hv (hvi ▸ hfj) (hvj ▸ hfi) hri hrj
    rw [hvi,flip_twice] at hout; exact hz hout

theorem closed_of_local {n} (F : Family n) (r : Bits n) (step : FirstStep F) (loc : Local F r) : ∀ x y, F x → F y → F (med r x y) := by
  classical
  have H : ∀ t : Nat, ∀ x y : Bits n, ham x y = t → F x → F y → F (med r x y) := by
    intro t; induction t using Nat.strongRecOn with
    | ind t ih =>
      intro x y he hx hy
      by_cases hxy : x=y
      · subst y; simpa [med_same] using hx
      obtain ⟨i,hi,hxi⟩ := step x y hx hy hxy
      have hlt : ham (flip x i) y < t := by rw [← he]; exact ham_flip_lt _ _ _ hi
      have hm1 := ih _ hlt (flip x i) y rfl hxi hy
      by_cases hry : y i = r i
      · rw [med_left_preferred r x y i hi hry] at hm1; exact hm1
      have hrx : x i = r i := by cases hh : x i <;> cases hh' : y i <;> cases hh'' : r i <;> simp_all
      rw [med_left_unpreferred r x y i hi hrx] at hm1
      obtain ⟨j,hj,hyj⟩ := step y x hy hx (Ne.symm hxy)
      have hlt' : ham (flip y j) x < t := by rw [← he,ham_symm x y]; exact ham_flip_lt _ _ _ hj
      have hm2 := ih _ hlt' (flip y j) x rfl hyj hx
      by_cases hrxj : x j = r j
      · rw [med_left_preferred r y x j hj hrxj,med_symm r y x] at hm2; exact hm2
      have hryj : y j = r j := by cases hh : x j <;> cases hh' : y j <;> cases hh'' : r j <;> simp_all
      rw [med_left_unpreferred r y x j hj hryj,med_symm r y x] at hm2
      have hij : i ≠ j := by intro e; subst j; exact hry hryj
      exact finish_two F r (med r x y) step loc i j hij (med_at_ne r x y i hi) (med_at_ne r x y j (Ne.symm hj)) hm1 hm2
  intro x y hx hy; exact H _ x y rfl hx hy

theorem present_of_closed {n} (F : Family n) (r : Bits n) (hne : ∃ x, F x) (av : ∀ i, ∃ x, F x ∧ x i = r i) (closed : ∀ x y, F x → F y → F (med r x y)) : F r := by
  classical
  have H : ∀ L : List (Fin n), ∃ x, F x ∧ ∀ i ∈ L, x i = r i := by
    intro L; induction L with
    | nil => obtain ⟨x,hx⟩ := hne; exact ⟨x,hx,by simp⟩
    | cons i t ih =>
      obtain ⟨x,hx,hxt⟩ := ih
      obtain ⟨y,hy,hyi⟩ := av i
      refine ⟨med r x y,closed _ _ hx hy,?_⟩
      intro j hj; rcases List.mem_cons.mp hj with hji|hjt
      · subst j; exact med_at_preferred r x y i (Or.inr hyi)
      · exact med_at_preferred r x y j (Or.inl (hxt j hjt))
  obtain ⟨x,hx,he⟩ := H (List.finRange n)
  have heq : x=r := by funext j; exact he j (List.mem_finRange j)
  exact heq ▸ hx

theorem no_puncture_pair_complete {n} (F : Family n) (hm : MeetClosed F) (am : AM F) (np : NoPuncture F) (hne : ∃ x, F x) (r : Bits n) (pv : PairViable F r) : F r := by
  have hc := closed_of_local F r am.1 (no_puncture_local F hm am np r pv)
  apply present_of_closed F r hne _ hc
  intro i; obtain ⟨x,hx,hi,_⟩ := pv i i; exact ⟨x,hx,hi⟩


def Box {n} (F : Family n) (lo hi : Bits n) : Family n := fun x => F x ∧ incl lo x ∧ incl x hi

theorem box_meet {n} (F : Family n) (hm : MeetClosed F) (lo hi : Bits n) : MeetClosed (Box F lo hi) := by
  intro x y hx hy; exact ⟨hm _ _ hx.1 hy.1,incl_inter hx.2.1 hy.2.1,incl_trans (inter_left _ _) hx.2.2⟩

theorem box_step {n} (F : Family n) (hs : FirstStep F) (lo hi : Bits n) : FirstStep (Box F lo hi) := by
  intro x y hx hy hn
  obtain ⟨i,hi',hfi⟩ := hs x y hx.1 hy.1 hn
  obtain ⟨hl,hu⟩ := flip_between x y i hi'
  exact ⟨i,hi',hfi,incl_trans (incl_inter hx.2.1 hy.2.1) hl,incl_trans hu (incl_union hx.2.2 hy.2.2)⟩

theorem boundary_box_step {n} (F : Family n) (am : AM F) (lo hi : Bits n) (a : Fin n) (b : Bool) : FirstStep (Boundary (Box F lo hi) a b) := by
  intro x y hx hy hn
  have hxb : Boundary F a b x := ⟨hx.1.1,hx.2.1,hx.2.2.1⟩
  have hyb : Boundary F a b y := ⟨hy.1.1,hy.2.1,hy.2.2.1⟩
  obtain ⟨i,hi',hfi⟩ := am.2 a b x y hxb hyb hn
  have hia : i ≠ a := by intro e; subst i; exact hi' (hx.2.1.trans hy.2.1.symm)
  obtain ⟨hl,hu⟩ := flip_between x y i hi'
  have hi'' : flip x a i ≠ flip y a i := by simpa [flip,hia] using hi'
  obtain ⟨hl',hu'⟩ := flip_between (flip x a) (flip y a) i hi''
  refine ⟨i,hi',⟨hfi.1,incl_trans (incl_inter hx.1.2.1 hy.1.2.1) hl,incl_trans hu (incl_union hx.1.2.2 hy.1.2.2)⟩,hfi.2.1,?_⟩
  refine ⟨hfi.2.2,?_,?_⟩
  · rw [flip_comm x hia]; exact incl_trans (incl_inter hx.2.2.2.1 hy.2.2.2.1) hl'
  · rw [flip_comm x hia]; exact incl_trans hu' (incl_union hx.2.2.2.2 hy.2.2.2.2)

theorem box_am {n} (F : Family n) (am : AM F) (lo hi : Bits n) : AM (Box F lo hi) := ⟨box_step F am.1 lo hi,fun a b => boundary_box_step F am lo hi a b⟩

theorem face_no_puncture {n} (F : Family n) (hm : MeetClosed F) (r : Bits n) (nb : NoBad F r) : NoPuncture (Box F zero r) := by
  intro z i j k hij hik hjk h
  have hfi := h (flip z i) (face_flip z _ i (by simp)) (flip_ne z i)
  have hfj := h (flip z j) (face_flip z _ j (by simp)) (flip_ne z j)
  have hfk := h (flip z k) (face_flip z _ k (by simp)) (flip_ne z k)
  have hzr : incl z r := by
    intro l hl
    by_cases hli : l=i
    · subst l; exact hfj.2.2 i (by simpa [flip,hij] using hl)
    · exact hfi.2.2 l (by simpa [flip,hli] using hl)
  have hri : r i = true := by
    cases he : z i
    · exact hfi.2.2 i (by simp [flip,he])
    · exact hzr i he
  have hrj : r j = true := by
    cases he : z j
    · exact hfj.2.2 j (by simp [flip,he])
    · exact hzr j he
  have hrk : r k = true := by
    cases he : z k
    · exact hfk.2.2 k (by simp [flip,he])
    · exact hzr k he
  refine ⟨?_,zero_incl z,hzr⟩
  have hfmeet : ∀ a b, a ≠ b → z a = false → z b = false → F (flip z a) → F (flip z b) → F z := by
    intro a b hab ha hb hfa hfb
    have he : inter (flip z a) (flip z b) = z := by
      funext l; by_cases hla : l=a
      · subst l; simp [inter,flip,ha,hab]
      · by_cases hlb : l=b
        · subst l; simp [inter,flip,hb,hla]
        · simp [inter,flip,hla,hlb]
    rw [← he]; exact hm _ _ hfa hfb
  have hperm : ∀ a b c, a ∈ [i,j,k] → b ∈ [i,j,k] → c ∈ [i,j,k] → a ≠ b → a ≠ c → b ≠ c → z a = r a → z b = r b → F z := by
    intro a b c ha hb hc hab hac hbc hza hzb
    apply nb z a b c hab hac hbc hza hzb
    intro w hw hne
    have hs : ∀ l, l ∈ [a,b,c] → l ∈ [i,j,k] := by
      intro l hl; simp only [List.mem_cons,List.mem_nil_iff,or_false] at hl
      rcases hl with e|e|e <;> subst l <;> assumption
    exact (h w (face_perm hw hs) hne).1
  cases hi : z i <;> cases hj : z j <;> cases hk : z k
  · exact hfmeet i j hij hi hj hfi.1 hfj.1
  · exact hfmeet i j hij hi hj hfi.1 hfj.1
  · exact hfmeet i k hik hi hk hfi.1 hfk.1
  · exact hperm j k i (by simp) (by simp) (by simp) hjk (Ne.symm hij) (Ne.symm hik) (hj.trans hrj.symm) (hk.trans hrk.symm)
  · exact hfmeet j k hjk hj hk hfj.1 hfk.1
  · exact hperm i k j (by simp) (by simp) (by simp) hik hij (Ne.symm hjk) (hi.trans hri.symm) (hk.trans hrk.symm)
  · exact hperm i j k (by simp) (by simp) (by simp) hij hik hjk (hi.trans hri.symm) (hj.trans hrj.symm)
  · exact hperm i j k (by simp) (by simp) (by simp) hij hik hjk (hi.trans hri.symm) (hj.trans hrj.symm)

theorem singleton_inside {n} (F : Family n) (hm : MeetClosed F) (r : Bits n) (pv : PairViable F r) (i : Fin n) (hi : r i = true) : ∃ x, F x ∧ x i = true ∧ incl x r ∧ ∀ y, F y → y i = true → incl x y := by
  obtain ⟨y,hy,hyi,_⟩ := pv i i
  obtain ⟨x,hx,hix,hl⟩ := closure_exists F hm (singleton i) ⟨y,hy,(singleton_incl_iff i y).mpr (hyi.trans hi)⟩
  refine ⟨x,hx,(singleton_incl_iff i x).mp hix,?_,fun z hz hzi => hl z hz ((singleton_incl_iff i z).mpr hzi)⟩
  intro j hj
  obtain ⟨z,hz,hzi,hzj⟩ := pv i j
  have hle := hl z hz ((singleton_incl_iff i z).mpr (hzi.trans hi))
  exact hzj.symm.trans (hle j hj)

def BadClosure {n} (F : Family n) (r w : Bits n) : Prop := ∃ a b, a ≠ b ∧ r a = true ∧ r b = true ∧ F w ∧ w a = true ∧ w b = true ∧ (∀ y, F y → y a = true → y b = true → incl w y) ∧ ¬ incl w r

theorem minimal_bad_exists {n} (F : Family n) (hm : MeetClosed F) (am : AM F) (h0 : F zero) (r : Bits n) (pv : PairViable F r) (nb : NoBad F r) (hn : ¬ F r) : ∃ w, BadClosure F r w ∧ ∀ y, BadClosure F r y → wt w ≤ wt y := by
  classical
  apply min_exists
  by_cases he : ∃ w, BadClosure F r w
  · exact he
  exfalso; apply hn
  let K := Box F zero r
  have hpv : PairViable K r := by
    intro i j
    cases hi : r i <;> cases hj : r j
    · exact ⟨zero,⟨h0,zero_incl _,zero_incl _⟩,rfl,rfl⟩
    · obtain ⟨x,hx,hxj,hxr,_⟩ := singleton_inside F hm r pv j hj
      have hxi : x i = false := by cases hh : x i <;> simp_all [hxr i]
      exact ⟨x,⟨hx,zero_incl _,hxr⟩,hxi,hxj⟩
    · obtain ⟨x,hx,hxi,hxr,_⟩ := singleton_inside F hm r pv i hi
      have hxj : x j = false := by cases hh : x j <;> simp_all [hxr j]
      exact ⟨x,⟨hx,zero_incl _,hxr⟩,hxi,hxj⟩
    · by_cases hij : i=j
      · subst j; obtain ⟨x,hx,hxi,hxr,_⟩ := singleton_inside F hm r pv i hi
        exact ⟨x,⟨hx,zero_incl _,hxr⟩,hxi,hxi⟩
      obtain ⟨y,hy,hyi,hyj⟩ := pv i j
      obtain ⟨x,hx,hix,hl⟩ := closure_exists F hm (pair i j) ⟨y,hy,(pair_incl_iff i j y).mpr ⟨hyi.trans hi,hyj.trans hj⟩⟩
      obtain ⟨hxi,hxj⟩ := (pair_incl_iff i j x).mp hix
      have hl' : ∀ z, F z → z i = true → z j = true → incl x z := fun z hz hzi hzj => hl z hz ((pair_incl_iff i j z).mpr ⟨hzi,hzj⟩)
      by_cases hxr : incl x r
      · exact ⟨x,⟨hx,zero_incl _,hxr⟩,hxi,hxj⟩
      · exact False.elim (he ⟨x,i,j,hij,hi,hj,hx,hxi,hxj,hl',hxr⟩)
  exact (no_puncture_pair_complete K (box_meet F hm _ _) (box_am F am _ _) (face_no_puncture F hm r nb) ⟨zero,h0,zero_incl _,zero_incl _⟩ r hpv).1


theorem incl_false {n} {x y : Bits n} (h : incl x y) (i : Fin n) (hi : y i = false) : x i = false := by
  have hh := h i
  cases he : x i <;> simp_all

theorem proper_project {n} (F : Family n) (hm : MeetClosed F) (am : AM F) (h0 : F zero)
    (r w : Bits n) (pv : PairViable F r) (nb : NoBad F r)
    (hmin : ∀ y, BadClosure F r y → wt w ≤ wt y)
    (p : Bits n) (hp : F p) (hpw : incl p w) (hne : p ≠ w) : F (inter p r) := by
  classical
  let K := Box F zero r
  let t := inter p r
  have hxlt := wt_lt hpw hne
  have single : ∀ i, t i = true → ∃ x, K x ∧ incl x t ∧ x i = true := by
    intro i hi
    obtain ⟨x,hx,hxi,hxr,hl⟩ := singleton_inside F hm r pv i (inter_right p r i hi)
    have hxp := hl p hp (inter_left p r i hi)
    exact ⟨x,⟨hx,zero_incl _,hxr⟩,incl_inter hxp hxr,hxi⟩
  have both : ∀ i j, i ≠ j → t i = true → t j = true → ∃ x, K x ∧ incl x t ∧ x i = true ∧ x j = true := by
    intro i j hij hi hj
    obtain ⟨x,hx,hix,hl⟩ := closure_exists F hm (pair i j) ⟨p,hp,(pair_incl_iff i j p).mpr ⟨inter_left p r i hi,inter_left p r j hj⟩⟩
    obtain ⟨hxi,hxj⟩ := (pair_incl_iff i j x).mp hix
    have hl' : ∀ y, F y → y i = true → y j = true → incl x y := fun y hy hyi hyj => hl y hy ((pair_incl_iff i j y).mpr ⟨hyi,hyj⟩)
    have hxp := hl' p hp (inter_left p r i hi) (inter_left p r j hj)
    have hxr : incl x r := by
      by_cases hn : incl x r
      · exact hn
      exfalso
      have hh := hmin x ⟨i,j,hij,inter_right p r i hi,inter_right p r j hj,hx,hxi,hxj,hl',hn⟩
      have hle : wt x ≤ wt p := wtL_le _ hxp
      omega
    exact ⟨x,⟨hx,zero_incl _,hxr⟩,incl_inter hxp hxr,hxi,hxj⟩
  have hpv : PairViable K t := by
    intro i j
    cases hi : t i <;> cases hj : t j
    · exact ⟨zero,⟨h0,zero_incl _,zero_incl _⟩,rfl,rfl⟩
    · obtain ⟨x,hx,hxt,hxj⟩ := single j hj
      exact ⟨x,hx,incl_false hxt i hi,hxj⟩
    · obtain ⟨x,hx,hxt,hxi⟩ := single i hi
      exact ⟨x,hx,hxi,incl_false hxt j hj⟩
    · by_cases hij : i=j
      · subst j; obtain ⟨x,hx,_,hxi⟩ := single i hi; exact ⟨x,hx,hxi,hxi⟩
      · obtain ⟨x,hx,_,hxi,hxj⟩ := both i j hij hi hj; exact ⟨x,hx,hxi,hxj⟩
  exact (no_puncture_pair_complete K (box_meet F hm _ _) (box_am F am _ _) (face_no_puncture F hm r nb) ⟨zero,h0,zero_incl _,zero_incl _⟩ t hpv).1

theorem least_pair_delete {n} (F : Family n) (hs : FirstStep F) (w u : Bits n) (a b : Fin n) (_hab : a ≠ b)
    (hw : F w) (hu : F u) (hwa : w a = true) (hwb : w b = true) (hua : u a = true) (hub : u b = false)
    (huw : incl u w) (hle : ∀ y, F y → y a = true → y b = true → incl w y) : F (flip w b) := by
  have hne : w ≠ u := by intro e; rw [e,hub] at hwb; contradiction
  obtain ⟨i,hi,hfi⟩ := hs w u hw hu hne
  by_cases hib : i=b
  · subst i; exact hfi
  have hia : i ≠ a := by intro e; subst i; exact hi (hwa.trans hua.symm)
  have ⟨_,hfw,hwit⟩ := flip_is_down huw hi
  have hwf := hle _ hfi (by simpa [flip,Ne.symm hia] using hwa) (by simpa [flip,Ne.symm hib] using hwb)
  exact False.elim (flip_ne w i (incl_antisymm hfw hwf))

def BoxBoundary {n} (F : Family n) (lo hi : Bits n) (a : Fin n) : Family n := fun x => Box F lo hi x ∧ F (flip x a)

theorem box_boundary_step {n} (F : Family n) (am : AM F) (lo hi : Bits n) (a : Fin n) (ha : hi a = false) : FirstStep (BoxBoundary F lo hi a) := by
  intro x y hx hy hne
  have hxb : Boundary F a false x := ⟨hx.1.1,incl_false hx.1.2.2 a ha,hx.2⟩
  have hyb : Boundary F a false y := ⟨hy.1.1,incl_false hy.1.2.2 a ha,hy.2⟩
  obtain ⟨i,hi',hfi⟩ := am.2 a false x y hxb hyb hne
  obtain ⟨hl,hu⟩ := flip_between x y i hi'
  exact ⟨i,hi',⟨hfi.1,incl_trans (incl_inter hx.1.2.1 hy.1.2.1) hl,incl_trans hu (incl_union hx.1.2.2 hy.1.2.2)⟩,hfi.2.2⟩

theorem fixed_projected_bit {n} (F : Family n) (hi r : Bits n) (i : Fin n) (hr : r i = true) (x : Bits n) (hx : Box F (inter hi r) hi x) : x i = hi i := by
  cases he : hi i
  · exact incl_false hx.2.2 i he
  · exact hx.2.1 i (by simp [inter,he,hr])

theorem oriented_middle_fill {n} (F : Family n) (r hi : Bits n) (a : Fin n) (hra : r a = true) (hia : hi a = false) (nb : NoBad F r) :
    MiddleFill (Box F (inter hi r) hi) (BoxBoundary F (inter hi r) hi a) := by
  intro z i j hij hmid hz hzi hzj hzij
  have hai : a ≠ i := by
    intro e; subst i
    have h1 := incl_false hz.2.2 a hia
    have h2 := incl_false hzi.1.2.2 a hia
    simp [flip,h1] at h2
  have haj : a ≠ j := by
    intro e; subst j
    have h1 := incl_false hz.2.2 a hia
    have h2 := incl_false hzj.1.2.2 a hia
    simp [flip,h1] at h2
  have hri : r i = false := by
    by_cases h : r i = false
    · exact h
    exfalso
    have ht : r i = true := by cases he : r i <;> simp_all
    have h1 := fixed_projected_bit F hi r i ht z hz
    have h2 := fixed_projected_bit F hi r i ht (flip z i) hzi.1
    cases he : z i <;> simp_all [flip]
  have hrj : r j = false := by
    by_cases h : r j = false
    · exact h
    exfalso
    have ht : r j = true := by cases he : r j <;> simp_all
    have h1 := fixed_projected_bit F hi r j ht z hz
    have h2 := fixed_projected_bit F hi r j ht (flip z j) hzj.1
    cases he : z j <;> simp_all [flip]
  have hfa : flip z a a = r a := by simp [flip,incl_false hz.2.2 a hia,hra]
  have hall : ∀ w, Face (flip z a) [a,i,j] w → w ≠ flip z a → F w := by
    apply seven F (flip z a) hai haj hij
    · simpa [flip_twice] using hz.1
    · rw [flip_comm z hai]; exact hzi.2
    · rw [flip_comm z haj]; exact hzj.2
    · simpa [flip_twice] using hzi.1.1
    · simpa [flip_twice] using hzj.1.1
    · rw [flip_comm z hai,flip_comm (flip z i) haj]; exact hzij.2
    · simpa [flip_twice] using hzij.1.1
  refine ⟨hz,?_⟩
  by_cases hzi' : z i = false
  · exact nb _ a i j hai haj hij hfa (by simp [flip,Ne.symm hai,hzi',hri]) hall
  have hzj' : z j = false := by cases h1 : z i <;> cases h2 : z j <;> simp_all
  apply nb _ a j i haj hai (Ne.symm hij) hfa (by simp [flip,Ne.symm haj,hzj',hrj])
  intro w hw hn
  apply hall w _ hn
  apply face_perm hw
  intro l hl; simp only [List.mem_cons,List.mem_nil_iff,or_false] at hl ⊢
  rcases hl with h|h|h <;> simp [h]


theorem pair_bridge {n} (F : Family n) (hm : MeetClosed F) (am : AM F)
    (r w : Bits n) (a b : Fin n) (hab : a ≠ b) (hra : r a = true) (hrb : r b = true)
    (hw : F w) (hwa : w a = true) (hwb : w b = true) (hwar : ¬ incl w r)
    (hfa : F (flip w a)) (hfb : F (flip w b))
    (hle : ∀ y, F y → y a = true → y b = true → incl w y)
    (proj : ∀ p, F p → incl p w → p ≠ w → F (inter p r)) (nb : NoBad F r) : False := by
  classical
  let I := flip (flip w a) b
  let L := inter I r
  have hI : F I := by dsimp [I]; rw [← inter_two_down w hab hwa hwb]; exact hm _ _ hfa hfb
  have hIa : I a = false := by simp [I,flip,hab,hwa]
  have hIb : I b = false := by simp [I,flip,Ne.symm hab,hwb]
  have hIw : incl I w := by dsimp [I]; rw [← inter_two_down w hab hwa hwb]; exact incl_trans (inter_left _ _) (flip_down hwa)
  have hIne : I ≠ w := by intro e; rw [e,hwa] at hIa; contradiction
  have hL : F L := proj _ hI hIw hIne
  have hLI : incl L I := inter_left _ _
  have hIL : I ≠ L := by
    intro e; apply hwar; intro j hj
    by_cases hja : j=a
    · simpa [hja] using hra
    by_cases hjb : j=b
    · simpa [hjb] using hrb
    have hIj : I j = true := by simpa [I,flip,hja,hjb] using hj
    have hLj : L j = true := by rw [← e]; exact hIj
    exact inter_right I r j hLj
  have hIa' : flip I a = flip w b := by dsimp [I]; rw [flip_comm w hab,flip_twice]
  have hIb' : flip I b = flip w a := by dsimp [I]; rw [flip_twice]
  have hLIa : flip L a = inter (flip w b) r := by
    funext j; by_cases hja : j=a
    · subst j; simp [L,inter,flip,hIa,hab,hwa,hra]
    · simp [L,I,inter,flip,hja]
  have hLIb : flip L b = inter (flip w a) r := by
    funext j; by_cases hjb : j=b
    · subst j; simp [L,inter,flip,hIb,Ne.symm hab,hwb,hrb]
    · simp [L,I,inter,flip,hjb]
  have hLa : F (flip L a) := by rw [hLIa]; exact proj _ hfb (flip_down hwb) (flip_ne w b)
  have hLb : F (flip L b) := by rw [hLIb]; exact proj _ hfa (flip_down hwa) (flip_ne w a)
  let P := Box F L I
  have hlo : P L := ⟨hL,incl_refl _,hLI⟩
  have hhi : P I := ⟨hI,hLI,incl_refl _⟩
  obtain ⟨c,hc,hfc⟩ := am.1 I L hI hL hIL
  obtain ⟨hLZ,hZI,hIc⟩ := flip_is_down hLI hc
  let Z := flip I c
  have hZ : P Z := ⟨hfc,hLZ,hZI⟩
  have hac : a ≠ c := by intro e; subst c; rw [hIa] at hIc; contradiction
  have hbc : b ≠ c := by intro e; subst c; rw [hIb] at hIc; contradiction
  have getMate : ∀ d, r d = true → I d = false → F (flip L d) → F (flip I d) → F (flip Z d) := by
    intro d hrd hId hLd hIdf
    let Q := BoxBoundary F L I d
    have hq := comparable_convex P Q (box_meet F hm _ _) (box_step F am.1 _ _) (box_boundary_step F am _ _ d hId) (fun x hx => hx.1) (oriented_middle_fill F r I d hrd hId nb) L I Z ⟨hlo,hLd⟩ ⟨hhi,hIdf⟩ hZ hLZ hZI
    exact hq.2
  have hZa := getMate a hra hIa hLa (hIa' ▸ hfb)
  have hZb := getMate b hrb hIb hLb (hIb' ▸ hfa)
  let M := flip w c
  have hMa : M a = true := by simp [M,flip,hac,hwa]
  have hMb : M b = true := by simp [M,flip,hbc,hwb]
  have hwc : w c = true := hIw c hIc
  have hM : F M := by
    apply nb M a b c hab hac hbc (hMa.trans hra.symm) (hMb.trans hrb.symm)
    apply seven F M hab hac hbc
    · have he : flip M a = flip Z b := by
        dsimp [M,Z,I]; rw [flip_comm w (Ne.symm hac),flip_comm (flip w a) hbc,flip_twice]
      rw [he]; exact hZb
    · have he : flip M b = flip Z a := by
        dsimp [M,Z,I]; rw [flip_comm w (Ne.symm hbc),flip_comm w hab,flip_comm (flip w b) hac,flip_twice]
      rw [he]; exact hZa
    · simpa [M,flip_twice] using hw
    · have he : flip (flip M a) b = Z := by
        dsimp [M,Z,I]; rw [flip_comm w (Ne.symm hac),flip_comm (flip w a) (Ne.symm hbc)]
      rw [he]; exact hZ.1
    · dsimp [M]; rw [flip_comm w (Ne.symm hac),flip_twice]; exact hfa
    · dsimp [M]; rw [flip_comm w (Ne.symm hbc),flip_twice]; exact hfb
    · dsimp [M]; rw [flip_comm w (Ne.symm hac),flip_comm (flip w a) (Ne.symm hbc),flip_twice]; exact hI
  have hWM := hle M hM hMa hMb
  exact flip_ne w c (incl_antisymm (flip_down hwc) hWM)

theorem rooted_pair_puncture_present {n} (F : Family n) (hm : MeetClosed F) (am : AM F) (h0 : F zero)
    (r : Bits n) (pv : PairViable F r) (nb : NoBad F r) : F r := by
  classical
  by_cases hn : F r
  · exact hn
  exfalso
  obtain ⟨w,hw,hmin⟩ := minimal_bad_exists F hm am h0 r pv nb hn
  obtain ⟨a,b,hab,hra,hrb,hw,hwa,hwb,hle,hwar⟩ := hw
  obtain ⟨u,hu,hua,hur,hlu⟩ := singleton_inside F hm r pv a hra
  obtain ⟨v,hv,hvb,hvr,hlv⟩ := singleton_inside F hm r pv b hrb
  have hub : u b = false := by
    cases he : u b
    · rfl
    · exact False.elim (hwar (incl_trans (hle u hu hua he) hur))
  have hva : v a = false := by
    cases he : v a
    · rfl
    · exact False.elim (hwar (incl_trans (hle v hv he hvb) hvr))
  have hfa := least_pair_delete F am.1 w v b a (Ne.symm hab) hw hv hwb hwa hvb hva (hlv _ hw hwb) (fun y hy hyb hya => hle y hy hya hyb)
  have hfb := least_pair_delete F am.1 w u a b hab hw hu hwa hwb hua hub (hlu _ hw hwa) hle
  exact pair_bridge F hm am r w a b hab hra hrb hw hwa hwb hwar hfa hfb hle (proper_project F hm am h0 r w pv nb hmin) nb

#print axioms comparable_convex
#print axioms no_puncture_pair_complete
#print axioms proper_project
#print axioms rooted_pair_puncture_present

-- Present-root recognition, independent of the existence of another root.
def DownLocal {n} (F : Family n) (v : Bits n) : Prop :=
  ∀ i j, i ≠ j → v i = true → v j = true → F (flip v i) → F (flip v j) → F (flip (flip v i) j)

def BadTop {n} (F : Family n) (v : Bits n) : Prop := F v ∧ ¬ DownLocal F v

def Available {n} (F : Family n) (v : Bits n) (i : Fin n) : Prop := v i = true ∧ F (flip v i)

def Linked {n} (F : Family n) (v : Bits n) (i j : Fin n) : Prop := i=j ∨ F (flip (flip v i) j)

theorem linked_symm {n} {F : Family n} {v : Bits n} {i j : Fin n} (h : Linked F v i j) : Linked F v j i := by
  rcases h with he|hf
  · exact Or.inl he.symm
  · by_cases he : i=j
    · exact Or.inl he.symm
    · exact Or.inr (flip_comm v he ▸ hf)

theorem med_zero {n} (x y : Bits n) : med zero x y = inter x y := by
  funext i; cases hx : x i <;> cases hy : y i <;> simp [med,zero,inter,hx,hy]

theorem down_to_local_zero {n} {F : Family n} (h : ∀ v, F v → DownLocal F v) : Local F zero := by
  intro v i j hij hv hvi hvj hi hj
  apply h v hv i j hij _ _ hvi hvj
  · cases he : v i <;> simp_all [zero]
  · cases he : v j <;> simp_all [zero]

theorem all_down_meet {n} {F : Family n} (hs : FirstStep F) (h : ∀ v, F v → DownLocal F v) : MeetClosed F := by
  intro x y hx hy
  have hh := closed_of_local F zero hs (down_to_local_zero h) x y hx hy
  simpa [med_zero] using hh

theorem smaller_box_meet {n} (F : Family n) (hs : FirstStep F) (v t : Bits n)
    (htv : incl t v) (htne : t ≠ v) (hmin : ∀ w, BadTop F w → wt v ≤ wt w) : MeetClosed (Box F zero t) := by
  classical
  apply all_down_meet (box_step F hs zero t)
  intro w hw i j hij hi hj hwi hwj
  have hwtv : wt w < wt v := by
    have hl := wt_lt htv htne
    have hle : wt w ≤ wt t := wtL_le _ hw.2.2
    omega
  have hdl : DownLocal F w := by
    by_cases h : DownLocal F w
    · exact h
    · exact False.elim (Nat.not_le_of_lt hwtv (hmin w ⟨hw.1,h⟩))
  have hf := hdl i j hij hi hj hwi.1 hwj.1
  refine ⟨hf,zero_incl _,?_⟩
  exact incl_trans (flip_down (x:=flip w i) (i:=j) (by simp [flip,Ne.symm hij,hj])) hwi.2.2

theorem linked_trans_at_minimal_top {n} (F : Family n) (hs : FirstStep F) (v : Bits n) (hv : F v) (nb : NoBad F zero)
    (hmin : ∀ w, BadTop F w → wt v ≤ wt w) (i j k : Fin n)
    (hvi : Available F v i) (hvj : Available F v j) (hvk : Available F v k)
    (hij' : Linked F v i j) (hjk' : Linked F v j k) : Linked F v i k := by
  classical
  by_cases hij : i=j
  · subst j; exact hjk'
  by_cases hjk : j=k
  · subst k; exact hij'
  by_cases hik : i=k
  · exact Or.inl hik
  have hfi : F (flip (flip v i) j) := hij'.resolve_left hij
  have hfk : F (flip (flip v j) k) := hjk'.resolve_left hjk
  let t := flip v j
  let x := flip t i
  let y := flip t k
  have ht : incl t v := flip_down hvj.1
  have hx : Box F zero t x := ⟨by dsimp [x,t]; rw [← flip_comm v hij]; exact hfi,zero_incl _,flip_down (by simp [t,flip,hij,hvi.1])⟩
  have hy : Box F zero t y := ⟨hfk,zero_incl _,flip_down (by simp [t,flip,Ne.symm hjk,hvk.1])⟩
  have htmeet := smaller_box_meet F hs v t ht (flip_ne v j) hmin
  have hxyz := (htmeet x y hx hy).1
  have htriple : F (flip (flip (flip v i) k) j) := by
    rw [inter_two_down t hik (by simp [t,flip,hij,hvi.1]) (by simp [t,flip,Ne.symm hjk,hvk.1])] at hxyz
    rw [show flip (flip t i) k = flip (flip (flip v i) k) j by dsimp [t]; rw [flip_comm v (Ne.symm hij),flip_comm (flip v i) hjk]] at hxyz
    exact hxyz
  let z := flip (flip v i) k
  have hzi : z i = zero i := by simp [z,flip,hik,hvi.1,zero]
  have hzk : z k = zero k := by simp [z,flip,Ne.symm hik,hvk.1,zero]
  apply Or.inr
  apply nb z i k j hik hij (Ne.symm hjk) hzi hzk
  apply seven F z hik hij (Ne.symm hjk)
  · dsimp [z]; rw [flip_comm v hik,flip_twice]; exact hvk.2
  · dsimp [z]; rw [flip_twice]; exact hvi.2
  · exact htriple
  · dsimp [z]; rw [flip_comm v hik,flip_twice,flip_twice]; exact hv
  · dsimp [z]; rw [flip_comm v hik,flip_twice,flip_comm v (Ne.symm hjk)]; exact hfk
  · dsimp [z]; rw [flip_twice]; exact hfi
  · dsimp [z]; rw [flip_comm v hik,flip_twice,flip_twice]; exact hvj.2


theorem wtL_bound {n} (L : List (Fin n)) (x : Bits n) : wtL L x ≤ L.length := by
  induction L with
  | nil => simp [wtL]
  | cons i t ih => cases he : x i <;> simp [wtL,he] <;> omega

theorem wt_bound {n} (x : Bits n) : wt x ≤ n := by
  have h := wtL_bound (List.finRange n) x
  simpa [wt] using h

theorem max_exists {n} (P : Family n) (hne : ∃ x, P x) : ∃ x, P x ∧ ∀ y, P y → wt y ≤ wt x := by
  classical
  have h : ∀ t : Nat, ∀ x : Bits n, n - wt x = t → P x → ∃ z, P z ∧ ∀ y, P y → wt y ≤ wt z := by
    intro t; induction t using Nat.strongRecOn with
    | ind t ih =>
      intro x hx hpx
      by_cases hh : ∃ y, P y ∧ wt x < wt y
      · obtain ⟨y,hy,hlt⟩ := hh
        have hb := wt_bound y
        exact ih (n-wt y) (by omega) y rfl hy
      · refine ⟨x,hpx,?_⟩; intro y hy
        by_cases hn : wt y ≤ wt x
        · exact hn
        · exact False.elim (hh ⟨y,hy,by omega⟩)
  obtain ⟨x,hx⟩ := hne; exact h _ x rfl hx

def OmitPair {n} (F : Family n) (v x : Bits n) : Prop := F x ∧ incl x v ∧ ∃ a b, Available F v a ∧ Available F v b ∧ x a = false ∧ x b = false ∧ ¬ Linked F v a b

theorem add_for_pair {n} (F : Family n) (hs : FirstStep F) (v x : Bits n) (hx : F x) (hxv : incl x v)
    (hmax : ∀ y, OmitPair F v y → wt y ≤ wt x) (a b : Fin n) (ha : Available F v a) (hb : Available F v b)
    (hxa : x a = false) (hxb : x b = false) (hn : ¬ Linked F v a b) : F (flip x a) := by
  have hab : a ≠ b := fun he => hn (Or.inl he)
  have hxt : incl x (flip v b) := incl_flip_of_false hxv hxb
  have hne : x ≠ flip v b := by intro e; have hh := congrFun e a; simp [hxa,flip,hab,ha.1] at hh
  obtain ⟨c,hc,hfc⟩ := hs x (flip v b) hx hb.2 hne
  have hcb : c ≠ b := by intro he; subst c; exact hc (by simp [flip,hxb,hb.1])
  have hxc : x c = false := by
    have hh := hxt c
    cases he : x c <;> cases ht : flip v b c <;> simp_all
  have hvc : v c = true := by
    have hh := hxt c
    cases he : x c <;> cases ht : v c <;> simp_all [flip]
  have hxx : incl x (flip x c) := by
    intro i hi; by_cases h : i=c
    · subst i; simp [flip,hxc]
    · simpa [flip,h] using hi
  have hfv : incl (flip x c) v := by
    intro i hi; by_cases h : i=c
    · subst i; exact hvc
    · exact hxv i (by simpa [flip,h] using hi)
  by_cases hca : c=a
  · subst c; exact hfc
  have hbad : OmitPair F v (flip x c) := ⟨hfc,hfv,a,b,ha,hb,by simp [flip,Ne.symm hca,hxa],by simp [flip,Ne.symm hcb,hxb],hn⟩
  have hl := wt_lt hxx (Ne.symm (flip_ne x c))
  have hg := hmax _ hbad
  omega

theorem transitive_link_complete {n} (F : Family n) (am : AM F) (v : Bits n) (hv : F v) (h0 : F zero)
    (htrans : ∀ i j k, Available F v i → Available F v j → Available F v k → Linked F v i j → Linked F v j k → Linked F v i k) :
    ∀ a b, Available F v a → Available F v b → Linked F v a b := by
  classical
  intro a b ha hb
  by_cases h : Linked F v a b
  · exact h
  exfalso
  obtain ⟨x,hx,hmax⟩ := max_exists (OmitPair F v) ⟨zero,h0,zero_incl _,a,b,ha,hb,rfl,rfl,h⟩
  obtain ⟨hfx,hxv,p,q,hp,hq,hxp,hxq,hn⟩ := hx
  have hpq : p ≠ q := fun he => hn (Or.inl he)
  have hqp : ¬ Linked F v q p := fun hh => hn (linked_symm hh)
  have hfp := add_for_pair F am.1 v x hfx hxv hmax p q hp hq hxp hxq hn
  have hfq := add_for_pair F am.1 v x hfx hxv hmax q p hq hp hxq hxp hqp
  have hsup : ∀ i, x i = false → v i = true → incl x (flip x i) ∧ incl (flip x i) v := by
    intro i hxi hvi
    constructor
    · intro j hj; by_cases h : j=i
      · subst j; simp [flip,hxi]
      · simpa [flip,h] using hj
    · intro j hj; by_cases h : j=i
      · subst j; exact hvi
      · exact hxv j (by simpa [flip,h] using hj)
  have hunique : ∀ i, Available F v i → x i = false → i=p ∨ i=q := by
    intro i hi hxi
    by_cases hip : i=p
    · exact Or.inl hip
    by_cases hiq : i=q
    · exact Or.inr hiq
    have hpi : Linked F v p i := by
      by_cases he : Linked F v p i
      · exact he
      have hh := hsup q hxq hq.1
      have hbad : OmitPair F v (flip x q) := ⟨hfq,hh.2,p,i,hp,hi,by simp [flip,hpq,hxp],by simp [flip,hiq,hxi],he⟩
      have hl := wt_lt hh.1 (Ne.symm (flip_ne x q))
      have hg := hmax _ hbad
      omega
    have hiq' : Linked F v i q := by
      by_cases he : Linked F v i q
      · exact he
      have hh := hsup p hxp hp.1
      have hbad : OmitPair F v (flip x p) := ⟨hfp,hh.2,i,q,hi,hq,by simp [flip,hip,hxi],by simp [flip,Ne.symm hpq,hxq],he⟩
      have hl := wt_lt hh.1 (Ne.symm (flip_ne x p))
      have hg := hmax _ hbad
      omega
    exact False.elim (hn (htrans p i q hp hi hq hpi hiq'))
  let y := flip x p
  have hyv : incl y v := (hsup p hxp hp.1).2
  have hvb : Boundary F p true v := ⟨hv,hp.1,hp.2⟩
  have hyb : Boundary F p true y := ⟨hfp,by simp [y,flip,hxp],by simp [y,flip_twice,hfx]⟩
  have hvy : v ≠ y := by intro e; have hh := congrFun e q; simp [y,flip,Ne.symm hpq,hxq,hq.1] at hh
  obtain ⟨d,hd,hfd⟩ := am.2 p true v y hvb hyb hvy
  have hdp : d ≠ p := by intro e; subst d; exact hd (hvb.2.1.trans hyb.2.1.symm)
  have ⟨_,_,hvd⟩ := flip_is_down hyv hd
  have hyd : y d = false := by cases he : y d <;> simp_all
  have hxd : x d = false := by simpa [y,flip,hdp] using hyd
  have hdq := (hunique d ⟨hvd,hfd.1⟩ hxd).resolve_left hdp
  subst d
  exact hqp (Or.inr hfd.2.2)

theorem present_zero_meet {n} (F : Family n) (am : AM F) (h0 : F zero) (nb : NoBad F zero) : MeetClosed F := by
  classical
  apply all_down_meet am.1
  intro v hv
  by_cases he : DownLocal F v
  · exact he
  exfalso
  obtain ⟨w,hw,hmin⟩ := min_exists (BadTop F) ⟨v,hv,he⟩
  apply hw.2
  intro i j hij hi hj hfi hfj
  have ht := linked_trans_at_minimal_top F am.1 w hw.1 nb hmin
  have hh := transitive_link_complete F am w hw.1 h0 ht i j ⟨hi,hfi⟩ ⟨hj,hfj⟩
  exact hh.resolve_left hij

#print axioms present_zero_meet

-- Translation by a Boolean vector preserves every geometric hypothesis.
def shift {n} (s x : Bits n) : Bits n := fun i => Bool.xor (s i) (x i)
def ShiftFamily {n} (F : Family n) (s : Bits n) : Family n := fun x => F (shift s x)
def Medico {n} (F : Family n) (r : Bits n) : Prop := F r ∧ ∀ x y, F x → F y → F (med r x y)

theorem shift_invol {n} (s x : Bits n) : shift s (shift s x) = x := by
  funext i; cases hs : s i <;> cases hx : x i <;> simp [shift,hs,hx,Bool.xor]

theorem shift_zero {n} (s : Bits n) : shift s zero = s := by
  funext i; cases hs : s i <;> simp [shift,zero,hs,Bool.xor]

theorem shift_self {n} (s : Bits n) : shift s s = zero := by
  funext i; cases hs : s i <;> simp [shift,zero,hs,Bool.xor]

theorem shift_flip {n} (s x : Bits n) (i : Fin n) : shift s (flip x i) = flip (shift s x) i := by
  funext j; by_cases h : j=i
  · subst j; cases hs : s i <;> cases hx : x i <;> simp [shift,flip,hs,hx,Bool.xor]
  · simp [shift,flip,h]

theorem shift_eq_at {n} (s x y : Bits n) (i : Fin n) : shift s x i = shift s y i ↔ x i = y i := by
  cases hs : s i <;> cases hx : x i <;> cases hy : y i <;> simp [shift,hs,hx,hy,Bool.xor]

theorem shift_inj {n} (s x y : Bits n) (h : shift s x = shift s y) : x=y := by
  have hh := congrArg (shift s) h
  simpa only [shift_invol] using hh

theorem shift_med {n} (s r x y : Bits n) : shift s (med r x y) = med (shift s r) (shift s x) (shift s y) := by
  funext i
  cases hs : s i <;> cases hr : r i <;> cases hx : x i <;> cases hy : y i <;> simp [shift,med,hs,hr,hx,hy,Bool.xor]

theorem shift_step {n} (F : Family n) (s : Bits n) (hs : FirstStep F) : FirstStep (ShiftFamily F s) := by
  intro x y hx hy hne
  have hn : shift s x ≠ shift s y := fun he => hne (shift_inj s x y he)
  obtain ⟨i,hi,hfi⟩ := hs (shift s x) (shift s y) hx hy hn
  refine ⟨i,fun he => hi ((shift_eq_at s x y i).mpr he),?_⟩
  change F (shift s (flip x i)); rw [shift_flip]; exact hfi

theorem shift_am {n} (F : Family n) (s : Bits n) (am : AM F) : AM (ShiftFamily F s) := by
  refine ⟨shift_step F s am.1,?_⟩
  intro i b
  have he : Boundary (ShiftFamily F s) i b = ShiftFamily (Boundary F i (Bool.xor (s i) b)) s := by
    funext x; apply propext
    have hb : shift s x i = Bool.xor (s i) b ↔ x i = b := by
      cases hs : s i <;> cases hx : x i <;> cases b <;> simp [shift,hs,hx,Bool.xor]
    simp only [Boundary,ShiftFamily,shift_flip,hb]
  rw [he]; exact shift_step _ _ (am.2 _ _)

theorem shift_pair_viable {n} (F : Family n) (s r : Bits n) (pv : PairViable F r) : PairViable (ShiftFamily F s) (shift s r) := by
  intro i j
  obtain ⟨x,hx,hi,hj⟩ := pv i j
  refine ⟨shift s x,?_,(shift_eq_at s x r i).mpr hi,(shift_eq_at s x r j).mpr hj⟩
  change F (shift s (shift s x)); rw [shift_invol]; exact hx

theorem shift_nobad {n} (F : Family n) (s r : Bits n) (nb : NoBad F r) : NoBad (ShiftFamily F s) (shift s r) := by
  intro z i j k hij hik hjk hi hj hall
  change F (shift s z)
  have hri : shift s z i = r i := by
    have hh := (shift_eq_at s z (shift s r) i).mpr hi
    simpa [shift_invol] using hh
  have hrj : shift s z j = r j := by
    have hh := (shift_eq_at s z (shift s r) j).mpr hj
    simpa [shift_invol] using hh
  apply nb (shift s z) i j k hij hik hjk hri hrj
  intro w hw hn
  have hface : Face z [i,j,k] (shift s w) := by
    intro l hl
    have hh := (shift_eq_at s w (shift s z) l).mpr (hw l hl)
    simpa [shift_invol] using hh
  have hne : shift s w ≠ z := by
    intro e; apply hn
    have hh := congrArg (shift s) e
    simpa [shift_invol] using hh
  have hf := hall (shift s w) hface hne
  change F (shift s (shift s w)) at hf
  simpa [shift_invol] using hf

theorem medico_necessary {n} (F : Family n) (r : Bits n) (hr : Medico F r) : PairViable F r ∧ NoBad F r := by
  refine ⟨fun _ _ => ⟨r,hr.1,rfl,rfl⟩,?_⟩
  intro z i j k hij hik hjk hi hj hall
  have hfi := hall (flip z i) (face_flip z _ i (by simp)) (flip_ne z i)
  have hfj := hall (flip z j) (face_flip z _ j (by simp)) (flip_ne z j)
  have he : med r (flip z i) (flip z j) = z := by
    funext l; by_cases hli : l=i
    · subst l; cases hz : z i <;> simp [med,flip,hij,hz,← hi]
    · by_cases hlj : l=j
      · subst l; cases hz : z j <;> simp [med,flip,hli,hz,← hj]
      · simp [med,flip,hli,hlj]
  rw [← he]; exact hr.2 _ _ hfi hfj

theorem present_puncture_medico {n} (F : Family n) (am : AM F) (r : Bits n) (hr : F r) (nb : NoBad F r) : Medico F r := by
  refine ⟨hr,?_⟩
  let G := ShiftFamily F r
  have ham := shift_am F r am
  have h0 : G zero := by change F (shift r zero); rw [shift_zero]; exact hr
  have hnb := shift_nobad F r r nb
  rw [shift_self] at hnb
  have hm := present_zero_meet G ham h0 hnb
  intro x y hx hy
  have hx' : G (shift r x) := by change F (shift r (shift r x)); rwa [shift_invol]
  have hy' : G (shift r y) := by change F (shift r (shift r y)); rwa [shift_invol]
  have hf := hm _ _ hx' hy'
  have he : inter (shift r x) (shift r y) = shift r (med r x y) := by rw [← med_zero,shift_med,shift_self]
  rw [he] at hf
  change F (shift r (shift r (med r x y))) at hf
  simpa [shift_invol] using hf

theorem shift_medico_meet {n} (F : Family n) (s : Bits n) (hs : Medico F s) : MeetClosed (ShiftFamily F s) := by
  intro x y hx hy
  change F (shift s (inter x y))
  rw [← med_zero,shift_med,shift_zero]
  exact hs.2 _ _ hx hy

theorem rooted_pair_puncture_iff {n} (F : Family n) (am : AM F) (s : Bits n) (hs : Medico F s) (r : Bits n) :
    Medico F r ↔ PairViable F r ∧ NoBad F r := by
  constructor
  · exact medico_necessary F r
  · rintro ⟨pv,nb⟩
    let G := ShiftFamily F s
    have h0 : G zero := by change F (shift s zero); rw [shift_zero]; exact hs.1
    have hmem := rooted_pair_puncture_present G (shift_medico_meet F s hs) (shift_am F s am) h0 (shift s r) (shift_pair_viable F s r pv) (shift_nobad F s r nb)
    have hr : F r := by change F (shift s (shift s r)) at hmem; simpa [shift_invol] using hmem
    exact present_puncture_medico F am r hr nb

#print axioms present_puncture_medico
#print axioms rooted_pair_puncture_iff
end RootedPuncture7
