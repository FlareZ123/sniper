import Std

namespace CornerPattern44
abbrev Cell := Int × Int
abbrev Occupancy := Cell → Prop

def Adj (p q : Cell) : Prop :=
  q = (p.1 + 1, p.2) ∨ q = (p.1 - 1, p.2) ∨
  q = (p.1, p.2 + 1) ∨ q = (p.1, p.2 - 1)

def InBlock (p q : Cell) : Prop :=
  q = p ∨ q = (p.1 + 1,p.2) ∨ q = (p.1,p.2 + 1) ∨ q = (p.1 + 1,p.2 + 1)

def Fill (S : Occupancy) (p : Cell) : Prop :=
  S p ∧ S (p.1+1,p.2) ∧ S (p.1,p.2+1) ∧ S (p.1+1,p.2+1)

def Add (S : Occupancy) (x y : Cell) : Occupancy := fun p => S p ∨ p = x ∨ p = y

def New (S : Occupancy) (x y : Cell) (p : Cell) : Prop :=
  Fill (Add S x y) p ∧ ¬Fill S p

def HasNew (S : Occupancy) (x y : Cell) : Prop := ∃ p, New S x y p

def Align (P C : Occupancy) : Prop :=
  ∀ p, C p → (¬ ∃ q, P q) ∨ ∃ q, P q ∧ p.1 ≠ q.1 ∧ p.2 ≠ q.2

def Basic (S : Occupancy) (h : Cell) (oldHor : Prop) (P : Occupancy) (x y : Cell) : Prop :=
  Adj h x ∧ Adj x y ∧ ¬ S x ∧ ¬ S y ∧ Align P (New S x y) ∧
  (¬ HasNew S x y → ((x.1 = y.1) ↔ ¬oldHor))

def Legal (S : Occupancy) (h : Cell) (oldHor : Prop) (P : Occupancy) (x y : Cell) : Prop :=
  Basic S h oldHor P x y ∧
  ((∃ a b, Basic S h oldHor P a b ∧ HasNew S a b) → HasNew S x y)

def Quadrant (S : Occupancy) : Prop := ∀ p, S p → 0 ≤ p.1 ∧ 0 ≤ p.2

theorem new_incident {S : Occupancy} {x y p : Cell} (hn : New S x y p) :
    InBlock p x ∨ InBlock p y := by
  apply Classical.byContradiction
  intro h
  simp only [not_or, InBlock, not_or] at h
  rcases h with ⟨⟨hx0,hx1,hx2,hx3⟩,⟨hy0,hy1,hy2,hy3⟩⟩
  apply hn.2
  rcases hn.1 with ⟨h0,h1,h2,h3⟩
  exact ⟨h0.resolve_right (fun k => k.elim (fun e => hx0 e.symm) (fun e => hy0 e.symm)),
    h1.resolve_right (fun k => k.elim (fun e => hx1 e.symm) (fun e => hy1 e.symm)),
    h2.resolve_right (fun k => k.elim (fun e => hx2 e.symm) (fun e => hy2 e.symm)),
    h3.resolve_right (fun k => k.elim (fun e => hx3 e.symm) (fun e => hy3 e.symm))⟩

theorem add_quad {S : Occupancy} {x y : Cell} (hs : Quadrant S)
    (hx : 0 ≤ x.1 ∧ 0 ≤ x.2) (hy : 0 ≤ y.1 ∧ 0 ≤ y.2) : Quadrant (Add S x y) := by
  intro p hp
  rcases hp with h|h|h
  · exact hs p h
  · simpa [h] using hx
  · simpa [h] using hy

theorem new_quad {S : Occupancy} {x y p : Cell} (hs : Quadrant S)
    (hx : 0 ≤ x.1 ∧ 0 ≤ x.2) (hy : 0 ≤ y.1 ∧ 0 ≤ y.2) (hn : New S x y p) :
    0 ≤ p.1 ∧ 0 ≤ p.2 := add_quad hs hx hy p hn.1.1

-- All newly completed squares are checked, including squares containing only one fresh cell.
theorem incoming_candidates {S : Occupancy} (hs : Quadrant S)
    (hd : ¬ S (1,1)) {p : Cell} (hn : New S (1,2) (0,2) p) :
    p = (0,2) ∨ p = (1,2) := by
  have hi := new_incident hn
  have hq := new_quad hs (by decide : 0 ≤ (1 : Int) ∧ 0 ≤ (2 : Int))
    (by decide : 0 ≤ (0 : Int) ∧ 0 ≤ (2 : Int)) hn
  rcases p with ⟨r,c⟩
  simp [InBlock] at hi
  have hcases : (r=0 ∧ c=1) ∨ (r=0 ∧ c=2) ∨ (r=1 ∧ c=1) ∨ (r=1 ∧ c=2) := by omega
  rcases hcases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · have hh := hn.1.2.1
    simp [Add, hd] at hh
  · exact Or.inl rfl
  · have hh := hn.1.1
    simp [Add, hd] at hh
  · exact Or.inr rfl

theorem corner_quiet {S : Occupancy} (hs : Quadrant S)
    (hd : ¬ S (1,1)) : ¬ HasNew S (0,1) (0,0) := by
  rintro ⟨p,hn⟩
  have hi := new_incident hn
  have hq := new_quad hs (by decide : 0 ≤ (0 : Int) ∧ 0 ≤ (1 : Int))
    (by decide : 0 ≤ (0 : Int) ∧ 0 ≤ (0 : Int)) hn
  rcases p with ⟨r,c⟩
  simp [InBlock] at hi
  have hcases : (r=0 ∧ c=0) ∨ (r=0 ∧ c=1) := by omega
  rcases hcases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · have hh := hn.1.2.2.2
    simp [Add, hd] at hh
  · have hh := hn.1.2.1
    simp [Add, hd] at hh

theorem alternative_exact {S : Occupancy} (hs : Quadrant S)
    (he : S (0,2)) (hx : S (1,2)) (ha : ¬ S (0,1))
    (hc : ¬ S (0,0)) (hb : ¬ S (1,0)) (hf : ¬ S (2,1)) (p : Cell) :
    New S (0,1) (1,1) p ↔ p = (0,1) := by
  constructor
  · intro hn
    have hi := new_incident hn
    have hq := new_quad hs (by decide : 0 ≤ (0 : Int) ∧ 0 ≤ (1 : Int))
      (by decide : 0 ≤ (1 : Int) ∧ 0 ≤ (1 : Int)) hn
    rcases p with ⟨r,c⟩
    simp [InBlock] at hi
    have hcases : (r=0 ∧ c=0) ∨ (r=0 ∧ c=1) ∨ (r=1 ∧ c=0) ∨ (r=1 ∧ c=1) := by omega
    rcases hcases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · have hh := hn.1.1
      simp [Add, hc] at hh
    · rfl
    · have hh := hn.1.1
      simp [Add, hb] at hh
    · have hh := hn.1.2.1
      simp [Add, hf] at hh
  · intro hp; subst p
    refine ⟨?_, fun hh => ha hh.1⟩
    simp [Fill, Add, he, hx]

-- Local necessary memory for an early corner that has an onward continuation.
theorem incoming_memory_exact {S : Occupancy} (hs : Quadrant S)
    (ha : ¬ S (0,1)) (hc : ¬ S (0,0)) (hb : ¬ S (1,0))
    (hd : ¬ S (1,1)) (hf : ¬ S (2,1))
    (hl : Legal (Add S (1,2) (0,2)) (0,2) False (New S (1,2) (0,2)) (0,1) (0,0)) :
    ∀ p, New S (1,2) (0,2) p ↔ p = (0,2) := by
  let T := Add S (1,2) (0,2)
  let P := New S (1,2) (0,2)
  change Legal T (0,2) False P (0,1) (0,0) at hl
  have ht : Quadrant T := add_quad hs (by decide) (by decide)
  have te : T (0,2) := by simp [T, Add]
  have tx : T (1,2) := by simp [T, Add]
  have ta : ¬ T (0,1) := by simp [T, Add, ha]
  have tc : ¬ T (0,0) := by simp [T, Add, hc]
  have tb : ¬ T (1,0) := by simp [T, Add, hb]
  have td : ¬ T (1,1) := by simp [T, Add, hd]
  have tf : ¬ T (2,1) := by simp [T, Add, hf]
  have hquiet := corner_quiet ht td
  have hnew : New T (0,1) (1,1) (0,1) := (alternative_exact ht te tx ta tc tb tf _).2 rfl
  have hblock : HasNew T (0,1) (1,1) := ⟨_,hnew⟩
  have halign : ¬ Align P (New T (0,1) (1,1)) := by
    intro H
    have hbasic : Basic T (0,2) False P (0,1) (1,1) :=
      ⟨by simp [Adj], by simp [Adj], ta, td, H, fun h => False.elim (h hblock)⟩
    exact hquiet (hl.2 ⟨_,_,hbasic,hblock⟩)
  have hnempty : ∃ q, P q := by
    apply Classical.byContradiction
    intro H
    exact halign (fun _ _ => Or.inl H)
  have hninner : ¬ P (1,2) := by
    intro H
    apply halign
    intro p hp
    have he := (alternative_exact ht te tx ta tc tb tf p).1 hp
    subst p
    exact Or.inr ⟨(1,2),H,by decide,by decide⟩
  have hsingle : ∀ q, P q → q = (0,2) := by
    intro q hq
    rcases incoming_candidates hs hd hq with he|he
    · exact he
    · exact False.elim (hninner (he ▸ hq))
  obtain ⟨q,hq⟩ := hnempty
  have hside : P (0,2) := hsingle q hq ▸ hq
  intro p
  exact ⟨hsingle p,fun h => h.symm ▸ hside⟩

theorem hook_memory_exact {S : Occupancy} (hs : Quadrant S)
    (hc : S (0,0)) (ha : S (0,1)) (he : S (0,2)) (hx : S (1,2))
    (hb : ¬ S (1,0)) (hd : ¬ S (1,1)) (hw : ¬ S (2,0)) (hf : ¬ S (2,1)) (p : Cell) :
    New S (1,0) (1,1) p ↔ p = (0,0) ∨ p = (0,1) := by
  constructor
  · intro hn
    have hi := new_incident hn
    have hq := new_quad hs (by decide : 0 ≤ (1 : Int) ∧ 0 ≤ (0 : Int))
      (by decide : 0 ≤ (1 : Int) ∧ 0 ≤ (1 : Int)) hn
    rcases p with ⟨r,c⟩
    simp [InBlock] at hi
    have hcases : (r=0 ∧ c=0) ∨ (r=0 ∧ c=1) ∨ (r=1 ∧ c=0) ∨ (r=1 ∧ c=1) := by omega
    rcases hcases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact Or.inl rfl
    · exact Or.inr rfl
    · have hh := hn.1.2.1
      simp [Add, hw] at hh
    · have hh := hn.1.2.1
      simp [Add, hf] at hh
  · rintro (rfl|rfl)
    · refine ⟨?_, fun hh => hb hh.2.1⟩
      simp [Fill, Add, hc, ha]
    · refine ⟨?_, ?_⟩
      · simp [Fill, Add, ha, he, hx]
      · intro hh
        exact hd hh.2.1

theorem post_hook_basic {S : Occupancy} (hs : Quadrant S)
    (hb : S (1,0)) (hd : S (1,1)) (hw : ¬ S (2,0)) (hf : ¬ S (2,1)) :
    Basic S (1,1) True (fun p => p = (0,0) ∨ p = (0,1)) (2,1) (2,0) ∧
      HasNew S (2,1) (2,0) := by
  have hn : New S (2,1) (2,0) (1,0) := by
    refine ⟨?_, fun h => hw h.2.1⟩
    simp [Fill, Add, hb, hd]
  have he : HasNew S (2,1) (2,0) := ⟨_,hn⟩
  refine ⟨⟨by simp [Adj],by simp [Adj],hf,hw,?_,fun h => False.elim (h he)⟩,he⟩
  intro p hp
  have hi := new_incident hp
  have hq := new_quad hs (by decide : 0 ≤ (2 : Int) ∧ 0 ≤ (1 : Int))
    (by decide : 0 ≤ (2 : Int) ∧ 0 ≤ (0 : Int)) hp
  rcases p with ⟨r,c⟩
  simp [InBlock] at hi
  have hr : r ≠ 0 := by omega
  by_cases hc : c = 0
  · exact Or.inr ⟨(0,1), Or.inr rfl, hr, by omega⟩
  · exact Or.inr ⟨(0,0), Or.inl rfl, hr, hc⟩

#print axioms incoming_memory_exact
#print axioms hook_memory_exact
#print axioms post_hook_basic
end CornerPattern44
