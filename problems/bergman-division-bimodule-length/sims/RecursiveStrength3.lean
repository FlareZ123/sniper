import Std

namespace RecursiveStrength3

-- Abstract ranked subspace lattice. The ordinary subspaces of any finite
-- dimensional (left or right) vector space over a division ring instantiate
-- this interface. The proof uses only subspace correspondence in a quotient.
structure Geometry where
  Obj : Nat → Type
  inc : {m n : Nat} → Obj m → Obj n → Prop
  zeroBelow : ∀ X : Obj 2, ∃ Z : Obj 0, inc Z X

variable {G : Geometry}

def Strong (P : G.Obj 1 → Prop) : (r : Nat) → G.Obj (r+1) → Prop
  | 0, X => P X
  | r+1, X => ∀ K : G.Obj r, G.inc K X →
      ∃ U V W : G.Obj (r+1), U ≠ V ∧ U ≠ W ∧ V ≠ W ∧
        G.inc K U ∧ G.inc K V ∧ G.inc K W ∧
        G.inc U X ∧ G.inc V X ∧ G.inc W X ∧
        Strong P r U ∧ Strong P r V ∧ Strong P r W

-- Two distinct forbidden lines can never exhaust three distinct lines.
theorem three_avoid_two {α : Type} (P : α → Prop) (a b c L Z : α)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : P a) (hb : P b) (hc : P c) :
    ∃ x, P x ∧ x ≠ L ∧ x ≠ Z := by
  classical
  by_cases aL : a = L
  · by_cases bZ : b = Z
    · exact ⟨c,hc,fun h => hac (aL.trans h.symm),fun h => hbc (bZ.trans h.symm)⟩
    · exact ⟨b,hb,fun h => hab (aL.trans h.symm),bZ⟩
  · by_cases aZ : a = Z
    · by_cases bL : b = L
      · exact ⟨c,hc,fun h => hbc (bL.trans h.symm),fun h => hac (aZ.trans h.symm)⟩
      · exact ⟨b,hb,bL,fun h => hab (aZ.trans h.symm)⟩
    · exact ⟨a,ha,aL,aZ⟩

-- Quotient by a line L. lift is inverse image, shifting dimension by one.
-- inc_iff and between are exactly the quotient-subspace correspondence.
structure QuotientBy (G Q : Geometry) where
  line : G.Obj 1
  lift : {r : Nat} → Q.Obj r → G.Obj (r+1)
  inc_iff : ∀ {r s : Nat} (X : Q.Obj r) (Y : Q.Obj s),
    Q.inc X Y ↔ G.inc (lift X) (lift Y)
  between : ∀ {r : Nat} (K : Q.Obj r) (X : Q.Obj (r+2))
    (H : G.Obj (r+2)), G.inc (lift K) H → G.inc H (lift X) →
    ∃ V : Q.Obj (r+1), lift V = H

def Projected {Q : Geometry} (q : QuotientBy G Q) (P : G.Obj 1 → Prop)
    (Z : G.Obj 1) (X : Q.Obj 1) : Prop :=
  ∃ h : G.Obj 1, P h ∧ h ≠ q.line ∧ h ≠ Z ∧ G.inc h (q.lift X)

-- The central lemma: quotienting by any line, and discarding one extra
-- original line, preserves recursive 2-strength. We explicitly allow Z to
-- equal L, which gives ordinary quotient stability as a special case.
theorem quotient_delete_one {Q : Geometry} (q : QuotientBy G Q)
    (P : G.Obj 1 → Prop) (Z : G.Obj 1) (r : Nat) (X : Q.Obj (r+1))
    (h : Strong P (r+1) (q.lift X)) : Strong (Projected q P Z) r X := by
  induction r with
  | zero =>
    obtain ⟨K,hK⟩ := G.zeroBelow (q.lift X)
    obtain ⟨U,V,W,uv,uw,vw,_,_,_,uX,vX,wX,hu,hv,hw⟩ := h K hK
    exact three_avoid_two (fun x => P x ∧ G.inc x (q.lift X)) U V W q.line Z uv uw vw ⟨hu,uX⟩ ⟨hv,vX⟩ ⟨hw,wX⟩ |>.elim (fun x hx => ⟨x,hx.1.1,hx.2.1,hx.2.2,hx.1.2⟩)
  | succ r ih =>
    intro K hK
    obtain ⟨U,V,W,uv,uw,vw,kU,kV,kW,uX,vX,wX,hu,hv,hw⟩ := h (q.lift K) ((q.inc_iff K X).1 hK)
    obtain ⟨u,eu⟩ := q.between K X U kU uX
    obtain ⟨v,ev⟩ := q.between K X V kV vX
    obtain ⟨w,ew⟩ := q.between K X W kW wX
    refine ⟨u,v,w,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
    · intro e; exact uv (eu.symm.trans ((congrArg q.lift e).trans ev))
    · intro e; exact uw (eu.symm.trans ((congrArg q.lift e).trans ew))
    · intro e; exact vw (ev.symm.trans ((congrArg q.lift e).trans ew))
    · exact (q.inc_iff K u).2 (eu ▸ kU)
    · exact (q.inc_iff K v).2 (ev ▸ kV)
    · exact (q.inc_iff K w).2 (ew ▸ kW)
    · exact (q.inc_iff u X).2 (eu ▸ uX)
    · exact (q.inc_iff v X).2 (ev ▸ vX)
    · exact (q.inc_iff w X).2 (ew ▸ wX)
    · apply ih u; rw [eu]; exact hu
    · apply ih v; rw [ev]; exact hv
    · apply ih w; rw [ew]; exact hw

-- Strength is monotone in the projective point family, even when additional
-- nonzero witnesses appear after restricting or quotienting the map family.
theorem strong_mono (P P' : G.Obj 1 → Prop) (hp : ∀ x, P x → P' x)
    (r : Nat) (X : G.Obj (r+1)) (h : Strong P r X) : Strong P' r X := by
  induction r with
  | zero => exact hp X h
  | succ r ih =>
    intro K hK
    obtain ⟨U,V,W,uv,uw,vw,kU,kV,kW,uX,vX,wX,hu,hv,hw⟩ := h K hK
    exact ⟨U,V,W,uv,uw,vw,kU,kV,kW,uX,vX,wX,ih U hu,ih V hv,ih W hw⟩

-- Exact PG(2,5) certificate. Points and covectors are normalized so that
-- their last nonzero coordinate is 1, except that infinity is indexed by
-- (1,m,0), m=0,...,4, and (0,1,0). There are exactly 31 points/lines.
def coords (i : Fin 31) : Nat × Nat × Nat :=
  if i.val < 25 then (i.val % 5, i.val / 5, 1)
  else if i.val < 30 then (1,i.val - 25,0) else (0,1,0)

def incident (p l : Fin 31) : Bool :=
  let (x,y,z) := coords p
  let (a,b,c) := coords l
  (x*a+y*b+z*c)%5 == 0

def red (p : Fin 31) : Bool :=
  if p.val < 25 then
    let (x,y,_) := coords p
    if y == 4 then true else if x == 4 then false else (x+y)%2 == 0
  else p.val == 26 || p.val == 27 || p.val == 30

def blue (p : Fin 31) : Bool := !(red p)
def count (P : Fin 31 → Bool) (l : Fin 31) : Nat :=
  ((List.finRange 31).filter (fun p => P p && incident p l)).length

def richThrough (P : Fin 31 → Bool) (k : Nat) (p : Fin 31) : Nat :=
  ((List.finRange 31).filter (fun l => incident p l && decide (k < count P l))).length

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem full_PG25 : ∀ p : Fin 31, richThrough (fun _ => true) 5 p = 6 := by
  decide

theorem red_weak_at_H : richThrough red 2 (25 : Fin 31) = 2 := by decide

theorem blue_weak_at_V : richThrough blue 2 (30 : Fin 31) = 2 := by decide

theorem red_blue_cover : ∀ p : Fin 31, red p || blue p = true := by decide

#print axioms full_PG25
#print axioms red_weak_at_H
#print axioms blue_weak_at_V
#print axioms red_blue_cover
#print axioms three_avoid_two
#print axioms quotient_delete_one
#print axioms strong_mono

end RecursiveStrength3
