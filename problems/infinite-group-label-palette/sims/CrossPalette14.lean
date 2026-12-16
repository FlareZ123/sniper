import Std
namespace CrossPalette14

inductive Shade where
  | bg | red | blue
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq, Repr

open Shade

def rc (cs : List Shade) := cs.count red
def bc (cs : List Shade) := cs.count blue

def EProfile (cs : List Shade) : Prop :=
  (rc cs = 0 ∧ (bc cs = 0 ∨ bc cs = 2)) ∨
  (rc cs = 2 ∧ bc cs % 2 = 0)

def OProfile (cs : List Shade) : Prop :=
  rc cs = 1 ∨ (rc cs = 0 ∧ bc cs = 1)

def Profile (side : Bool) (cs : List Shade) : Prop :=
  if side then EProfile cs else OProfile cs

inductive RTree where
  | node : List RTree → RTree

def arity : RTree → Nat
  | .node ts => ts.length

def EAllowed (t : RTree) (c : Shade) : Prop :=
  if arity t % 2 = 0 then c = bg else c = red ∨ c = blue

mutual
  inductive Valid : Bool → RTree → Shade → Prop where
    | node (side : Bool) (ts : List RTree) (p : Shade) (cs : List Shade) :
        Profile side (p :: cs) → Children (!side) ts cs →
        Valid side (.node ts) p
  inductive Children : Bool → List RTree → List Shade → Prop where
    | nil (side : Bool) : Children side [] []
    | cons (side : Bool) (t : RTree) (ts : List RTree) (c : Shade) (cs : List Shade) :
        Valid side t c → Children side ts cs → Children side (t :: ts) (c :: cs)
end

def Both (t : RTree) : Prop :=
  (∀ c, EAllowed t c → Valid true t c) ∧ Valid false t red ∧ Valid false t blue

theorem Eword (n : Nat) (p : Shade)
    (hp : if n % 2 = 0 then p = bg else p = red ∨ p = blue) :
    ∃ cs : List Shade, cs.length = n ∧
      (∀ c ∈ cs, c = red ∨ c = blue) ∧ EProfile (p :: cs) := by
  by_cases hn : n % 2 = 0
  · simp [hn] at hp
    subst p
    by_cases hz : n = 0
    · subst n
      exact ⟨[], by simp, by simp, by simp [EProfile, rc, bc]⟩
    · have h2 : 2 ≤ n := by omega
      refine ⟨red :: red :: List.replicate (n - 2) blue, ?_, ?_, ?_⟩
      · simp; omega
      · intro c hc
        simp only [List.mem_cons, List.mem_replicate] at hc
        rcases hc with h|h|⟨_,h⟩ <;> simp_all
      · right
        simp [rc, bc, List.count_cons, List.count_replicate]
        omega
  · simp [hn] at hp
    rcases hp with rfl|rfl
    · have h1 : 1 ≤ n := by omega
      refine ⟨red :: List.replicate (n - 1) blue, ?_, ?_, ?_⟩
      · simp; omega
      · intro c hc
        simp only [List.mem_cons, List.mem_replicate] at hc
        rcases hc with h|⟨_,h⟩ <;> simp_all
      · right
        simp [rc, bc, List.count_cons, List.count_replicate]
        omega
    · by_cases h1 : n = 1
      · subst n
        exact ⟨[blue], by simp, by simp, by simp [EProfile, rc, bc]⟩
      · have h2 : 2 ≤ n := by omega
        refine ⟨red :: red :: List.replicate (n - 2) blue, ?_, ?_, ?_⟩
        · simp; omega
        · intro c hc
          simp only [List.mem_cons, List.mem_replicate] at hc
          rcases hc with h|h|⟨_,h⟩ <;> simp_all
        · right
          simp [rc, bc, List.count_cons, List.count_replicate]
          omega

theorem childrenO (ts : List RTree) (cs : List Shade)
    (ht : ∀ t ∈ ts, Both t) (hlen : ts.length = cs.length)
    (hc : ∀ c ∈ cs, c = red ∨ c = blue) : Children false ts cs := by
  induction ts generalizing cs with
  | nil =>
    cases cs with
    | nil => exact Children.nil false
    | cons c cs => simp at hlen
  | cons t ts ih =>
    cases cs with
    | nil => simp at hlen
    | cons c cs =>
      apply Children.cons
      · have h := ht t (by simp)
        rcases hc c (by simp) with rfl|rfl
        · exact h.2.1
        · exact h.2.2
      · apply ih cs
        · intro u hu; exact ht u (by simp [hu])
        · simpa using hlen
        · intro d hd; exact hc d (by simp [hd])

theorem childrenE (ts : List RTree) (ht : ∀ t ∈ ts, Both t) :
    ∃ cs, Children true ts cs ∧ rc cs = 0 ∧
      (bc cs = 0 ∨ ∃ ds, Children true ts ds ∧ rc ds = 1) := by
  induction ts with
  | nil => exact ⟨[], Children.nil true, by decide, Or.inl (by decide)⟩
  | cons t ts ih =>
    have h := ht t (by simp)
    obtain ⟨cs, hv, hr, hrest⟩ := ih (fun u hu => ht u (by simp [hu]))
    by_cases he : arity t % 2 = 0
    · have hbg := h.1 bg (by simp [EAllowed, he])
      refine ⟨bg :: cs, Children.cons true t ts bg cs hbg hv, ?_, ?_⟩
      · simpa [rc, List.count_cons] using hr
      · rcases hrest with h0|⟨ds, hd, h1⟩
        · left
          simpa [bc, List.count_cons] using h0
        · right
          refine ⟨bg :: ds, Children.cons true t ts bg ds hbg hd, ?_⟩
          simpa [rc, List.count_cons] using h1
    · have hb := h.1 blue (by simp [EAllowed, he])
      have hred := h.1 red (by simp [EAllowed, he])
      refine ⟨blue :: cs, Children.cons true t ts blue cs hb hv, ?_, ?_⟩
      · simpa [rc, List.count_cons] using hr
      · right
        refine ⟨red :: cs, Children.cons true t ts red cs hred hv, ?_⟩
        simp [rc, List.count_cons] at hr ⊢
        omega

theorem bothNode (ts : List RTree) (ht : ∀ t ∈ ts, Both t) :
    Both (.node ts) := by
  constructor
  · intro p hp
    obtain ⟨cs, hl, hc, hprof⟩ := Eword ts.length p (by change (if ts.length % 2 = 0 then p = bg else p = red ∨ p = blue) at hp; exact hp)
    apply Valid.node true ts p cs
    · simpa [Profile] using hprof
    · exact childrenO ts cs ht hl.symm hc
  · obtain ⟨cs, hv, hr, hrest⟩ := childrenE ts ht
    constructor
    · apply Valid.node false ts red cs
      · unfold Profile OProfile
        simp [rc, List.count_cons] at hr ⊢
        omega
      · exact hv
    · rcases hrest with h0|⟨ds,hd,h1⟩
      · apply Valid.node false ts blue cs
        · unfold Profile OProfile
          simp [rc, bc, List.count_cons] at hr h0 ⊢
          omega
        · exact hv
      · apply Valid.node false ts blue ds
        · unfold Profile OProfile
          simp [rc, List.count_cons] at h1 ⊢
          omega
        · exact hd

theorem allTrees (t : RTree) : Both t :=
  RTree.rec (motive_1 := Both) (motive_2 := fun ts => ∀ u ∈ ts, Both u)
    bothNode (by simp)
    (fun h ts hh ht u hu => by
      simp only [List.mem_cons] at hu
      rcases hu with rfl|hu
      · exact hh
      · exact ht u hu) t

theorem evenRoot (t : RTree) (he : arity t % 2 = 0) : Valid true t bg :=
  (allTrees t).1 bg (by simp [EAllowed, he])

def Primitive (x y : Int) : Prop :=
  ∀ p : Int, 1 < p → ¬ (p ∣ x ∧ p ∣ y)

theorem unit_left (x y : Int) (h : x = 1 ∨ x = -1) : Primitive x y := by
  intro p hp hxy
  rcases hxy with ⟨hx,hy⟩
  have hunit : x.natAbs = 1 := by
    rcases h with rfl|rfl <;> decide
  have hn := Int.natAbs_dvd_natAbs.mpr hx
  rw [hunit] at hn
  have hle := Nat.le_of_dvd (by decide : 0 < (1:Nat)) hn
  omega

theorem primitive_swap (x y : Int) (h : Primitive x y) : Primitive y x := by
  intro p hp hh
  exact h p hp ⟨hh.2,hh.1⟩

theorem two_odd (k : Int) : Primitive 2 (2*k-1) := by
  intro p hp h
  have hn : p.natAbs ∣ (2 : Nat) := by
    have hh := Int.natAbs_dvd_natAbs.mpr h.1
    simpa using hh
  have hle : p.natAbs ≤ 2 := Nat.le_of_dvd (by decide) hn
  have hp2 : p = 2 := by omega
  rw [hp2, Int.dvd_iff_emod_eq_zero] at h
  omega

theorem crossProfiles (a b : List Shade) (ha : EProfile a) (hb : OProfile b) :
    Primitive ((rc a : Int) - rc b) ((bc a : Int) - bc b) := by
  rcases hb with hr|⟨hr,hb⟩
  · rcases ha with ⟨h0,_⟩|⟨h2,_⟩
    · apply unit_left; omega
    · apply unit_left; omega
  · rcases ha with ⟨h0,hb0|hb2⟩|⟨h2,he⟩
    · apply primitive_swap; apply unit_left; omega
    · apply primitive_swap; apply unit_left; omega
    · have heq : (bc a : Int) = 2 * (bc a / 2 : Nat) := by omega
      have hR : (rc a : Int) - rc b = 2 := by omega
      have hB : (bc a : Int) - bc b = 2 * (bc a / 2 : Nat) - 1 := by omega
      rw [hR,hB]
      exact two_odd (bc a / 2)

#print axioms Eword
#print axioms childrenO
#print axioms childrenE
#print axioms bothNode
#print axioms allTrees
#print axioms evenRoot
#print axioms crossProfiles
end CrossPalette14
