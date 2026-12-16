import Std

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 2000000

namespace KingStrip110

abbrev Point := Int × Int

def box (B L : Int) (p : Point) : Prop := 0 ≤ p.1 ∧ p.1 ≤ B ∧ 0 ≤ p.2 ∧ p.2 ≤ L

def absI (x : Int) : Int := max x (-x)

def distance (p q : Point) : Int := max (absI (p.1-q.1)) (absI (p.2-q.2))

def profile (s : List Point) (p : Point) : List Int := s.map (distance p)

def resolves (B L : Int) (s : List Point) : Prop :=
  ∀ p q, box B L p → box B L q → p ≠ q → ¬ (profile s p).Perm (profile s q)

def locallyResolves (B L : Int) (s : List Point) : Prop :=
  ∀ x y z : Int, 0≤x → x≤B → 0≤y → y≤L → 0≤z → z≤L → y≠z →
    ¬ (profile s (x,y)).Perm (profile s (x,z))

theorem resolves_local {B L : Int} {s : List Point} (h : resolves B L s) : locallyResolves B L s := by
  intro x y z hx hX hy hY hz hZ hn
  exact h (x,y) (x,z) ⟨hx,hX,hy,hY⟩ ⟨hx,hX,hz,hZ⟩ (by simp [hn])

theorem absI_nonneg (x : Int) : 0≤absI x := by unfold absI; omega

theorem absI_neg (x : Int) : absI (-x)=absI x := by unfold absI; omega

theorem dist_symm (p q : Point) : distance p q = distance q p := by
  rcases p with ⟨a,b⟩; rcases q with ⟨x,y⟩
  unfold distance absI; simp; omega

theorem distance_same_row_bound {L x y a b : Int} (hy : 0≤y ∧ y≤L) (hb : 0≤b ∧ b≤L)
    (h : L≤absI (x-a)) : distance (x,y) (a,b) = absI (x-a) := by
  simp [distance,absI] at *; omega

theorem blind_between {L H x y z a b : Int} (hb : 0≤b ∧ b≤L)
    (hy : L-H≤y ∧ y≤H) (hz : L-H≤z ∧ z≤H)
    (hh : H≤absI (x-a)) : distance (x,y) (a,b) = distance (x,z) (a,b) := by
  simp [distance,absI] at *; omega

theorem central_two_blind {r x a b : Int} (hb : 0≤b ∧ b≤2*r-1)
    (hh : r≤absI (x-a)) : distance (x,r-1) (a,b) = distance (x,r) (a,b) := by
  simp [distance,absI] at *; omega

theorem central_three_far {r x a b : Int} (hb : 0≤b ∧ b≤2*r)
    (hh : r+1≤absI (x-a)) :
    distance (x,r-1) (a,b) = distance (x,r) (a,b) ∧
    distance (x,r+1) (a,b) = distance (x,r) (a,b) := by
  simp [distance,absI] at *; constructor <;> omega

theorem central_three_nonextreme {r x a b : Int} (hb : 1≤b ∧ b≤2*r-1)
    (hh : r≤absI (x-a)) :
    distance (x,r-1) (a,b) = distance (x,r) (a,b) ∧
    distance (x,r+1) (a,b) = distance (x,r) (a,b) := by
  simp [distance,absI] at *; constructor <;> omega

theorem central_three_bottom {r x a : Int} (hr : 1≤r) (hh : absI (x-a)=r) :
    distance (x,r-1) (a,0) = r ∧ distance (x,r) (a,0) = r ∧
    distance (x,r+1) (a,0) = r+1 := by
  simp [distance,absI] at *; omega

theorem central_three_top {r x a : Int} (hr : 1≤r) (hh : absI (x-a)=r) :
    distance (x,r-1) (a,2*r) = r+1 ∧ distance (x,r) (a,2*r) = r ∧
    distance (x,r+1) (a,2*r) = r := by
  simp [distance,absI] at *; omega

-- A pair of marks with the same horizontal distance, isolated in a row band.
-- Distinct rows can be exchanged; equal rows need positive horizontal radius.
theorem equal_horizontal_pair {L x a b c d : Int}
    (hL : 1≤L) (hb : 0≤b ∧ b≤L) (hd : 0≤d ∧ d≤L)
    (hh : absI (x-a)=absI (x-c)) (hne : a≠c ∨ b≠d) :
    ∃ y z : Int, 0≤y ∧ y≤L ∧ 0≤z ∧ z≤L ∧ y≠z ∧
      (profile [(a,b),(c,d)] (x,y)).Perm (profile [(a,b),(c,d)] (x,z)) := by
  by_cases he : b=d
  · subst d
    have hp : 1≤absI (x-a) := by
      simp [absI] at *; omega
    let z := if b=0 then 1 else b-1
    have hz : 0≤z ∧ z≤L ∧ z≠b ∧ absI (z-b)≤1 := by
      dsimp [z,absI]; split <;> omega
    refine ⟨b,z,hb.1,hb.2,hz.1,hz.2.1,Ne.symm hz.2.2.1,?_⟩
    have h1 : distance (x,b) (a,b)=distance (x,z) (a,b) := by
      simp [distance,absI] at *; omega
    have h2 : distance (x,b) (c,b)=distance (x,z) (c,b) := by
      simp [distance,absI] at *; omega
    simp [profile,h1,h2]
  · refine ⟨b,d,hb.1,hb.2,hd.1,hd.2,he,?_⟩
    have h1 : distance (x,b) (a,b)=distance (x,d) (c,d) := by
      simp [distance,absI] at *; omega
    have h2 : distance (x,b) (c,d)=distance (x,d) (a,b) := by
      simp [distance,absI] at *; omega
    simp only [profile,List.map_cons,List.map_nil,h1,h2]
    exact List.Perm.swap _ _ []

-- If no other landmarks are vertically informative, a collision of the first
-- two profiles extends to a collision for the complete landmark set.
theorem append_collision {s t : List Point} {p q : Point}
    (h : (profile s p).Perm (profile s q))
    (ht : ∀ a ∈ t, distance p a=distance q a) :
    (profile (s++t) p).Perm (profile (s++t) q) := by
  have he : profile t p=profile t q := List.map_congr_left ht
  simp only [profile,List.map_append] at *
  exact h.append (he ▸ List.Perm.refl _)

-- Quantifier-free proof of the even-gap collision, with all row clipping explicit.
theorem even_gap_pair {L a s b d : Int} (hs : 1≤s) (hL : 2*s≤L)
    (hb : 0≤b ∧ b≤L) (hd : 0≤d ∧ d≤L) :
    ∃ y z : Int, 0≤y ∧ y≤L ∧ 0≤z ∧ z≤L ∧ y<z ∧
      s-1≤y ∧ z≤L-s+1 ∧
      (profile [(a,b),(a+2*s,d)] (a+s,y)).Perm
      (profile [(a,b),(a+2*s,d)] (a+s,z)) := by
  by_cases hlow : b+d≤2*s-1
  · refine ⟨s-1,s,by omega,by omega,by omega,by omega,by omega,by omega,by omega,?_⟩
    have h1 : distance (a+s,s-1) (a,b)=s := by simp [distance,absI]; omega
    have h2 : distance (a+s,s) (a,b)=s := by simp [distance,absI]; omega
    have h3 : distance (a+s,s-1) (a+2*s,d)=s := by simp [distance,absI]; omega
    have h4 : distance (a+s,s) (a+2*s,d)=s := by simp [distance,absI]; omega
    simp [profile,h1,h2,h3,h4]
  by_cases hhigh : 2*L-2*s+1≤b+d
  · refine ⟨L-s,L-s+1,by omega,by omega,by omega,by omega,by omega,by omega,by omega,?_⟩
    have h1 : distance (a+s,L-s) (a,b)=s := by simp [distance,absI]; omega
    have h2 : distance (a+s,L-s+1) (a,b)=s := by simp [distance,absI]; omega
    have h3 : distance (a+s,L-s) (a+2*s,d)=s := by simp [distance,absI]; omega
    have h4 : distance (a+s,L-s+1) (a+2*s,d)=s := by simp [distance,absI]; omega
    simp [profile,h1,h2,h3,h4]
  · let y := (b+d-1)/2
    let z := b+d-y
    have hy : 0≤y ∧ y≤L ∧ s-1≤y := by dsimp [y]; omega
    have hz : 0≤z ∧ z≤L ∧ z≤L-s+1 ∧ y<z := by dsimp [y,z]; omega
    refine ⟨y,z,hy.1,hy.2.1,hz.1,hz.2.1,hz.2.2.2,hy.2.2,hz.2.2.1,?_⟩
    have h1 : distance (a+s,y) (a,b)=distance (a+s,z) (a+2*s,d) := by
      simp [distance,absI,z]; omega
    have h2 : distance (a+s,y) (a+2*s,d)=distance (a+s,z) (a,b) := by
      simp [distance,absI,z]; omega
    simp only [profile,List.map_cons,List.map_nil,h1,h2]
    exact List.Perm.swap _ _ []

-- Positive margin followed by two marks: either their plateaus intersect in
-- two consecutive rows at the boundary, or the central exchange works inside.
theorem boundary_pair {L B a t b d : Int} (ha : 1≤a) (ht : 0≤t)
    (hB : a+t≤B) (hL : 1≤L) (hb : 0≤b ∧ b≤L) (hd : 0≤d ∧ d≤L)
    (hne : t≠0 ∨ b≠d) :
    ∃ x y z : Int, 0≤x ∧ x≤B ∧ 0≤y ∧ y≤L ∧ 0≤z ∧ z≤L ∧ y≠z ∧
      x-1≤y ∧ y≤L+1-x ∧ x-1≤z ∧ z≤L+1-x ∧
      (profile [(a,b),(a+t,d)] (x,y)).Perm (profile [(a,b),(a+t,d)] (x,z)) := by
  by_cases he : t=0
  · subst t
    have hnd : b≠d := by omega
    have hh := equal_horizontal_pair (x:=0) (a:=a) (c:=a+0) hL hb hd (by simp) (Or.inr hnd)
    obtain ⟨y,z,hy,hY,hz,hZ,hn,hp⟩ := hh
    exact ⟨0,y,z,by omega,by omega,hy,hY,hz,hZ,hn,by omega,by omega,by omega,by omega,hp⟩
  by_cases hover : absI (b-d) < 2*a+t
  · let y := max 0 (max (b-a) (d-(a+t)))
    have hy : 0≤y ∧ y+1≤L ∧ b-a≤y ∧ y+1≤b+a ∧ d-(a+t)≤y ∧ y+1≤d+a+t := by
      dsimp [y,absI] at *
      omega
    refine ⟨0,y,y+1,by omega,by omega,hy.1,by omega,by omega,hy.2.1,by omega,by omega,by omega,by omega,by omega,?_⟩
    have h1 : distance (0,y) (a,b)=a := by simp [distance,absI]; omega
    have h2 : distance (0,y+1) (a,b)=a := by simp [distance,absI]; omega
    have h3 : distance (0,y) (a+t,d)=a+t := by simp [distance,absI]; omega
    have h4 : distance (0,y+1) (a+t,d)=a+t := by simp [distance,absI]; omega
    simp [profile,h1,h2,h3,h4]
  · let x := a+t/2
    let y := (b+d-1)/2
    let z := b+d-y
    have hbd : 2*a+t≤absI (b-d) := by omega
    have hy : 0≤x ∧ x≤B ∧ 0≤y ∧ y≤L ∧ 0≤z ∧ z≤L ∧ y<z ∧
        x-1≤y ∧ y≤L+1-x ∧ x-1≤z ∧ z≤L+1-x := by
      dsimp [x,y,z,absI] at *; omega
    refine ⟨x,y,z,hy.1,hy.2.1,hy.2.2.1,hy.2.2.2.1,hy.2.2.2.2.1,hy.2.2.2.2.2.1,
      by omega,hy.2.2.2.2.2.2.2.1,hy.2.2.2.2.2.2.2.2.1,hy.2.2.2.2.2.2.2.2.2.1,
      hy.2.2.2.2.2.2.2.2.2.2,?_⟩
    have h1 : distance (x,y) (a,b)=distance (x,z) (a+t,d) := by
      dsimp [distance,x,y,z,absI] at *; omega
    have h2 : distance (x,y) (a+t,d)=distance (x,z) (a,b) := by
      dsimp [distance,x,y,z,absI] at *; omega
    simp only [profile,List.map_cons,List.map_nil,h1,h2]
    exact List.Perm.swap _ _ []


theorem perm_collision {s t : List Point} {p q : Point} (hs : s.Perm t)
    (h : (profile t p).Perm (profile t q)) : (profile s p).Perm (profile s q) :=
  (hs.map (distance p)).trans (h.trans (hs.map (distance q)).symm)

theorem local_of_perm {B L : Int} {s t : List Point} (hs : s.Perm t)
    (hl : locallyResolves B L s) : locallyResolves B L t := by
  intro x y z hx hX hy hY hz hZ hn hp
  exact hl x y z hx hX hy hY hz hZ hn (perm_collision hs hp)

theorem resolves_of_perm {B L : Int} {s t : List Point} (hs : s.Perm t)
    (hl : resolves B L s) : resolves B L t := by
  intro p q hp hq hn he
  exact hl p q hp hq hn (perm_collision hs he)

theorem central_odd_covered {B r x : Int} {s : List Point}
    (hr : 1≤r) (hx : 0≤x ∧ x≤B) (hb : ∀ a ∈ s, box B (2*r-1) a)
    (hl : locallyResolves B (2*r-1) s) : ∃ a ∈ s, absI (x-a.1)≤r-1 := by
  by_cases he : ∃ a ∈ s, absI (x-a.1)≤r-1
  · exact he
  exfalso
  apply hl x (r-1) r hx.1 hx.2 (by omega) (by omega) (by omega) (by omega) (by omega)
  have heq : profile s (x,r-1)=profile s (x,r) := by
    apply List.map_congr_left
    intro a ha
    obtain ⟨A,C⟩ := a
    have hb' := hb (A,C) ha
    have hf : ¬ absI (x-A)≤r-1 := fun h => he ⟨(A,C),ha,h⟩
    exact central_two_blind ⟨hb'.2.2.1,hb'.2.2.2⟩ (by omega)
  rw [heq]

-- The three central rows need at least three exceptional extreme landmarks
-- whenever no landmark is within horizontal radius r-1.
def isExtreme (r x : Int) (a : Point) : Bool :=
  decide (absI (x-a.1)=r ∧ (a.2=0 ∨ a.2=2*r))

theorem central_three_extreme_blind {B r x : Int} {a : Point}
    (hb : box B (2*r) a) (hh : r≤absI (x-a.1)) (he : isExtreme r x a=false) :
    distance (x,r-1) a=distance (x,r) a ∧ distance (x,r+1) a=distance (x,r) a := by
  rcases a with ⟨A,C⟩
  by_cases hf : r+1≤absI (x-A)
  · exact central_three_far ⟨hb.2.2.1,hb.2.2.2⟩ hf
  · have hs : absI (x-A)=r := by simp at hh; omega
    simp [isExtreme,hs] at he
    exact central_three_nonextreme (by simp [box] at hb; omega) (by omega)

theorem central_even_three {B r x : Int} {s : List Point}
    (hr : 2≤r) (hx : 0≤x ∧ x≤B) (hb : ∀ a ∈ s, box B (2*r) a)
    (hl : locallyResolves B (2*r) s)
    (hh : ∀ a ∈ s, r≤absI (x-a.1)) : 3≤(s.filter (isExtreme r x)).length := by
  by_cases hn : 3≤(s.filter (isExtreme r x)).length
  · exact hn
  exfalso
  let t := s.filter (isExtreme r x)
  let u := s.filter (fun a => !(isExtreme r x a))
  have htlen : t.length≤2 := by dsimp [t]; omega
  have hp : (t++u).Perm s := List.filter_append_perm _ _
  have htl : ∀ a ∈ t, absI (x-a.1)=r ∧ (a.2=0 ∨ a.2=2*r) := by
    intro a ha
    have h := (List.mem_filter.mp ha).2
    simpa [isExtreme] using h
  have hul : ∀ a ∈ u, distance (x,r-1) a=distance (x,r) a ∧
      distance (x,r+1) a=distance (x,r) a := by
    intro a ha
    have h := List.mem_filter.mp ha
    exact central_three_extreme_blind (hb a h.1) (hh a h.1) (by simpa using h.2)
  by_cases htop : ∃ a ∈ t, a.2=2*r
  · by_cases hbot : ∃ b ∈ t, b.2=0
    · obtain ⟨a,ha,ha2⟩ := htop
      obtain ⟨b,hb',hb2⟩ := hbot
      have hab : b≠a := by intro he; rw [he] at hb2; omega
      have hbe : b∈t.erase a := (List.mem_erase_of_ne hab).mpr hb'
      have hlen := List.length_erase_of_mem ha
      have hlen' : 0<(t.erase a).length := List.length_pos_iff.mpr (by intro he; rw [he] at hbe; simp at hbe)
      have hsingle : (t.erase a).length=1 := by omega
      obtain ⟨b',he⟩ := List.length_eq_one_iff.mp hsingle
      rw [he] at hbe
      simp at hbe
      have hperm : t.Perm [a,b] := by
        have h := List.perm_cons_erase ha
        rw [he,←hbe] at h
        exact h
      have ha' := htl a ha
      have hb'' := htl b hb'
      rcases a with ⟨A,C⟩; rcases b with ⟨D,E⟩
      simp at ha2 hb2
      subst C; subst E
      have hda := central_three_top (r:=r) (x:=x) (a:=A) (by omega) ha'.1
      have hdb := central_three_bottom (r:=r) (x:=x) (a:=D) (by omega) hb''.1
      have heq : (profile [(A,2*r),(D,0)] (x,r-1)).Perm (profile [(A,2*r),(D,0)] (x,r+1)) := by
        simp only [profile,List.map_cons,List.map_nil,hda.1,hda.2.2,hdb.1,hdb.2.2]
        exact List.Perm.swap _ _ []
      have heq' : (profile t (x,r-1)).Perm (profile t (x,r+1)) := perm_collision hperm heq
      apply hl x (r-1) (r+1) hx.1 hx.2 (by omega) (by omega) (by omega) (by omega) (by omega)
      exact perm_collision hp.symm (append_collision heq' (fun a ha => (hul a ha).1.trans (hul a ha).2.symm))
    · have heq : profile t (x,r+1)=profile t (x,r) := by
        apply List.map_congr_left
        intro a ha
        have h := htl a ha
        have hb0 : a.2≠0 := by intro he; exact hbot ⟨a,ha,he⟩
        have hat : a.2=2*r := h.2.resolve_left hb0
        rcases a with ⟨A,C⟩
        simp at hat
        subst C
        have hd := central_three_top (r:=r) (x:=x) (a:=A) (by omega) h.1
        rw [hd.2.1,hd.2.2]
      apply hl x (r+1) r hx.1 hx.2 (by omega) (by omega) (by omega) (by omega) (by omega)
      exact perm_collision hp.symm (append_collision (heq ▸ List.Perm.refl _) (fun a ha => (hul a ha).2))
  · have heq : profile t (x,r-1)=profile t (x,r) := by
      apply List.map_congr_left
      intro a ha
      have h := htl a ha
      have ha0 : a.2≠2*r := by intro he; exact htop ⟨a,ha,he⟩
      have hab : a.2=0 := h.2.resolve_right ha0
      rcases a with ⟨A,C⟩
      simp at hab
      subst C
      have hd := central_three_bottom (r:=r) (x:=x) (a:=A) (by omega) h.1
      rw [hd.1,hd.2.1]
    apply hl x (r-1) r hx.1 hx.2 (by omega) (by omega) (by omega) (by omega) (by omega)
    exact perm_collision hp.symm (append_collision (heq ▸ List.Perm.refl _) (fun a ha => (hul a ha).1))

-- A duplicate-free list contained in two points has length at most two.
theorem two_points_length {α : Type} [DecidableEq α] {s : List α} {a b : α}
    (hn : s.Nodup) (hs : ∀ x∈s, x=a ∨ x=b) : s.length≤2 := by
  cases s with
  | nil => simp
  | cons x s =>
    cases s with
    | nil => simp
    | cons y s =>
      cases s with
      | nil => simp
      | cons z s =>
        have hx := hs x (by simp)
        have hy := hs y (by simp)
        have hz := hs z (by simp)
        simp [List.nodup_cons] at hn
        rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;> rcases hz with rfl|rfl <;> simp at hn

theorem even_central_one_column_impossible {B r x A : Int} {s : List Point}
    (hr : 2≤r) (hx : 0≤x ∧ x≤B) (hb : ∀ a ∈ s, box B (2*r) a)
    (hn : s.Nodup) (hl : locallyResolves B (2*r) s)
    (hh : ∀ a ∈ s, r≤absI (x-a.1))
    (hc : ∀ a ∈ s, absI (x-a.1)=r → a.1=A) : False := by
  have h := central_even_three hr hx hb hl hh
  have hnd := hn.sublist (List.filter_sublist (p:=isExtreme r x))
  have hle : (s.filter (isExtreme r x)).length≤2 := by
    apply two_points_length (a:=(A,0)) (b:=(A,2*r)) hnd
    intro a ha
    have ht := List.mem_filter.mp ha
    have h' : absI (x-a.1)=r ∧ (a.2=0 ∨ a.2=2*r) := by simpa [isExtreme] using ht.2
    have he := hc a ht.1 h'.1
    rcases a with ⟨a,b⟩
    simp at he h'
    rcases h'.2 with h0|h1
    · exact Or.inl (by simp [he,h0])
    · exact Or.inr (by simp [he,h1])
  omega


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

theorem indexed_mem {m : Nat} {p : Nat → Point} {a : Point} :
    a ∈ indexedMarks m p ↔ ∃ i<m, p i=a := by
  simp [indexedMarks,List.mem_map]

structure StripData (B L : Int) (m : Nat) (p : Nat → Point) : Prop where
  boxes : ∀ i<m, box B L (p i)
  distinct : ∀ i j, i<m → j<m → i≠j → p i ≠ p j
  sorted : ∀ i j, i≤j → j<m → (p i).1 ≤ (p j).1
  locally : locallyResolves B L (indexedMarks m p)

abbrev col (p : Nat → Point) (i : Nat) : Int := (p i).1
abbrev row (p : Nat → Point) (i : Nat) : Int := (p i).2

def gap (p : Nat → Point) (i : Nat) : Int := col p (i+1)-col p i

theorem StripData.bounds {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) : ∀ i<m, 0≤col p i ∧ col p i≤B ∧ 0≤row p i ∧ row p i≤L := h.boxes

theorem StripData.list_box {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) : ∀ a ∈ indexedMarks m p, box B L a := by
  intro a ha
  obtain ⟨i,hi,rfl⟩ := indexed_mem.mp ha
  exact h.boxes i hi

theorem StripData.list_nodup {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) : (indexedMarks m p).Nodup := by
  apply List.pairwise_iff_getElem.mpr
  intro i j hi hj hij
  have hi' : i<m := by simpa [indexedMarks] using hi
  have hj' : j<m := by simpa [indexedMarks] using hj
  simpa [indexedMarks] using h.distinct i j hi' hj' (by omega)

theorem StripData.positive {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hB : 0≤B) (hL : 1≤L) : 0<m := by
  by_cases hm : m=0
  · subst m
    have hh := h.locally 0 0 1 (by omega) hB (by omega) (by omega) (by omega) (by omega) (by omega)
    simp [profile,indexedMarks] at hh
  · omega

theorem StripData.gap_nonnegative {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) {i : Nat} (hi : i+1<m) : 0≤gap p i := by
  have hh := h.sorted i (i+1) (by omega) hi
  dsimp [gap,col]; omega

theorem StripData.collision {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) {t : List Nat} (hn : t.Nodup) (ht : ∀ i ∈ t, i<m)
    {x y z : Int} (hx : 0≤x ∧ x≤B) (hy : 0≤y ∧ y≤L) (hz : 0≤z ∧ z≤L) (hne : y≠z)
    (hblind : ∀ i<m, i∉t → distance (x,y) (p i)=distance (x,z) (p i))
    (hcol : (profile (t.map p) (x,y)).Perm (profile (t.map p) (x,z))) : False := by
  apply h.locally x y z hx.1 hx.2 hy.1 hy.2 hz.1 hz.2 hne
  apply perm_collision (indexed_partition hn ht)
  apply append_collision hcol
  intro a ha
  obtain ⟨i,hi,hit,rfl⟩ := remaining_mem ha
  exact hblind i hi hit

theorem StripData.single_plateau {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) {i : Nat} (hi : i<m) {x : Int} (hx : 0≤x ∧ x≤B)
    (hL : 1≤L) (hdis : 1≤absI (x-col p i))
    (hblind : ∀ j<m, j≠i → L≤absI (x-col p j)) : False := by
  let y := row p i
  let z := if y=0 then 1 else y-1
  have hy : 0≤y ∧ y≤L := (h.bounds i hi).2.2
  have hz : 0≤z ∧ z≤L ∧ y≠z ∧ absI (z-y)≤1 := by
    dsimp [z,absI]; split <;> omega
  apply h.collision (t:=[i]) (by simp) (by simpa using hi) hx hy ⟨hz.1,hz.2.1⟩ hz.2.2.1
  · intro j hj hji
    have hb := (h.bounds j hj).2.2
    have hd := hblind j hj (by simpa using hji)
    rcases hp : p j with ⟨a,b⟩
    simp [col,row,hp] at hb hd
    rw [distance_same_row_bound hy hb hd,distance_same_row_bound ⟨hz.1,hz.2.1⟩ hb hd]
  · have he : distance (x,y) (p i)=distance (x,z) (p i) := by
      simp [distance,absI,y,col,row] at *; omega
    simp [profile,he]

theorem StripData.isolated_pair {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) {i j : Nat} (hi : i<m) (hj : j<m) (hne : i≠j)
    {x : Int} (hx : 0≤x ∧ x≤B) (hL : 1≤L)
    (hdis : absI (x-col p i)=absI (x-col p j))
    (hblind : ∀ k<m, k≠i → k≠j → L≤absI (x-col p k)) : False := by
  have hb := (h.bounds i hi).2.2
  have hd := (h.bounds j hj).2.2
  have hn := h.distinct i j hi hj hne
  rcases hpi : p i with ⟨a,b⟩; rcases hpj : p j with ⟨c,d⟩
  simp [col,row,hpi,hpj] at hb hd hn hdis
  have hn' : a≠c ∨ b≠d := by
    by_cases ha : a=c
    · exact Or.inr (by intro he; exact hn ha he)
    · exact Or.inl ha
  obtain ⟨y,z,hy,hY,hz,hZ,hyz,hcol⟩ := equal_horizontal_pair hL hb hd hdis hn'
  apply h.collision (t:=[i,j]) (by simp [hne]) (by simp [hi,hj]) hx ⟨hy,hY⟩ ⟨hz,hZ⟩ hyz
  · intro k hk hkt
    have hki : k≠i := by intro he; exact hkt (by simp [he])
    have hkj : k≠j := by intro he; exact hkt (by simp [he])
    have hb' := (h.bounds k hk).2.2
    have hfar := hblind k hk hki hkj
    rcases hpk : p k with ⟨A,C⟩
    simp [col,row,hpk] at hb' hfar
    rw [distance_same_row_bound ⟨hy,hY⟩ hb' hfar,distance_same_row_bound ⟨hz,hZ⟩ hb' hfar]
  · simpa [hpi,hpj] using hcol

-- A positive first margin cannot be followed by only two marks before L+1.
theorem StripData.boundary_two {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) (hm : 2≤m) (hL : 1≤L)
    (ha : 1≤col p 0) (hfar : ∀ i<m, 2≤i → L+1≤col p i) : False := by
  have h0 := h.bounds 0 (by omega)
  have h1 := h.bounds 1 (by omega)
  have hs := h.sorted 0 1 (by omega) (by omega)
  have hn := h.distinct 0 1 (by omega) (by omega) (by omega)
  rcases hp0 : p 0 with ⟨a,b⟩; rcases hp1 : p 1 with ⟨c,d⟩
  simp [col,row,hp0,hp1] at h0 h1 hs hn ha
  have hne : c-a≠0 ∨ b≠d := by
    by_cases he : c-a=0
    · right; intro he'; exact hn (by omega) he'
    · exact Or.inl he
  obtain ⟨x,y,z,hx,hX,hy,hY,hz,hZ,hyz,hby,hbY,hbz,hbZ,hcol⟩ :=
    boundary_pair (B:=B) (t:=c-a) ha (by omega) (by omega) hL h0.2.2 h1.2.2 hne
  have hce : a+(c-a)=c := by omega
  rw [hce] at hcol
  apply h.collision (t:=[0,1]) (by decide) (by simp; omega) ⟨hx,hX⟩ ⟨hy,hY⟩ ⟨hz,hZ⟩ hyz
  · intro i hi hnot
    have hh : 2≤i := by simp at hnot; omega
    have hb := (h.bounds i hi).2.2
    have hf := hfar i hi hh
    rcases hpi : p i with ⟨A,C⟩
    simp [col,row,hpi] at hb hf
    exact blind_between (H:=L+1-x) hb ⟨by omega,hbY⟩ ⟨by omega,hbZ⟩ (by simp [absI]; omega)
  · simpa [hp0,hp1] using hcol

-- Midpoint collision with two consecutive marks and blind remaining entries.
theorem StripData.even_gap_collision {B L : Int} {m : Nat} {p : Nat → Point}
    (h : StripData B L m p) {i : Nat} (hi : i+1<m) {s : Int} (hs : 1≤s)
    (hL : 2*s≤L) (hd : gap p i=2*s)
    (hfar : ∀ j<m, j≠i → j≠i+1 → L+1-s≤absI (col p i+s-col p j)) : False := by
  have hb := h.bounds i (by omega)
  have hb' := h.bounds (i+1) hi
  rcases hpi : p i with ⟨a,b⟩; rcases hpj : p (i+1) with ⟨c,d⟩
  simp [gap,col,row,hpi,hpj] at hb hb' hd
  have hc : a+2*s=c := by omega
  obtain ⟨y,z,hy,hY,hz,hZ,hyz,hby,hbZ,hcol⟩ := even_gap_pair (a:=a) hs hL hb.2.2 hb'.2.2
  rw [hc] at hcol
  apply h.collision (t:=[i,i+1]) (by simp) (by simp; omega) (x:=a+s) ⟨by omega,by omega⟩ ⟨hy,hY⟩ ⟨hz,hZ⟩ (by omega)
  · intro j hj hnot
    have hj1 : j≠i := by intro he; exact hnot (by simp [he])
    have hj2 : j≠i+1 := by intro he; exact hnot (by simp [he])
    have hfar' := hfar j hj hj1 hj2
    have hb'' := (h.bounds j hj).2.2
    rcases hpk : p j with ⟨A,C⟩
    simp [col,row,hpi,hpk] at hfar' hb''
    exact blind_between (H:=L+1-s) hb'' ⟨by omega,by omega⟩ ⟨by omega,by omega⟩ hfar'
  · simpa [hpi,hpj] using hcol


end KingStrip110
