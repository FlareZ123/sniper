import Std

namespace Sniper.Agent14.FiveSpanComp

abbrev Gaps := Nat × Nat × Nat × Nat

def span (g : Gaps) : Nat := g.1 + g.2.1 + g.2.2.1 + g.2.2.2

def map1 (t : Nat) (g : Gaps) : Gaps :=
  let (a,b,c,d) := g
  let H := b+c+d
  let x := t-(b+c)
  let y := t-(c+d)
  (H,x+1,y+1,a-(x+y+2))

def inv1 (t : Nat) (G : Gaps) : Gaps :=
  let (H,u,v,w) := G
  let a := u+v+w
  let x := u-1
  let y := v-1
  let c := 2*t-(H+x+y)
  (a,t-(c+x),c,t-(c+y))

def map2 (t : Nat) (g : Gaps) : Gaps :=
  let (a,b,c,d) := g
  let H := b+c+d
  let x := t-b
  (x+1,d,a-(x+d+1),H)

def inv2 (t : Nat) (G : Gaps) : Gaps :=
  let (u,v,w,H) := G
  let a := u+v+w
  let x := u-1
  let b := t-x
  (a,b,H-(b+v),v)

def Positive (g : Gaps) : Prop := 0<g.1 ∧ 0<g.2.1 ∧ 0<g.2.2.1 ∧ 0<g.2.2.2

def Type1 (t s : Nat) (g : Gaps) : Prop :=
  let (a,b,c,d) := g
  Positive g ∧ t<a ∧ a≤s ∧ b+c≤t ∧ c+d≤t ∧ s<b+c+d

def Type2 (t s : Nat) (g : Gaps) : Prop :=
  let (a,b,c,d) := g
  Positive g ∧ t<a ∧ a≤s ∧ b≤t ∧ s<b+c ∧ c+d≤t

/-- First negative pattern: isolated first arrival, then four arrivals of
    total span in (t,s]. The map preserves total span and is invertible. -/
theorem compensate1 {t s : Nat} {g : Gaps} (h : Type1 t s g) :
    let G := map1 t g
    Positive G ∧ span G = span g ∧ s<G.1 ∧
    t<G.2.1+G.2.2.1+G.2.2.2 ∧ G.2.1+G.2.2.1+G.2.2.2≤s ∧ inv1 t G=g := by
  rcases g with ⟨a,b,c,d⟩
  simp [Type1, Positive, map1, span, inv1] at h ⊢
  omega

/-- Second negative pattern: four arrivals of span in (t,s], then an
    isolated final arrival. Its image is disjoint from the first type. -/
theorem compensate2 {t s : Nat} {g : Gaps} (h : Type2 t s g) :
    let G := map2 t g
    Positive G ∧ span G = span g ∧ s<G.2.2.2 ∧
    t<G.1+G.2.1+G.2.2.1 ∧ G.1+G.2.1+G.2.2.1≤s ∧ inv2 t G=g := by
  rcases g with ⟨a,b,c,d⟩
  simp [Type2, Positive, map2, span, inv2] at h ⊢
  omega

theorem disjoint_images {t s : Nat} {g h : Gaps}
    (hg : Type1 t s g) (hh : Type2 t s h) : map1 t g ≠ map2 t h := by
  have p := compensate1 hg
  have q := compensate2 hh
  intro e
  rw [e] at p
  omega

theorem injective1 {t s : Nat} {g h : Gaps} (hg : Type1 t s g)
    (hh : Type1 t s h) (e : map1 t g = map1 t h) : g=h := by
  have p := (compensate1 hg).2.2.2.2.2
  have q := (compensate1 hh).2.2.2.2.2
  exact p.symm.trans ((congrArg (inv1 t) e).trans q)

theorem injective2 {t s : Nat} {g h : Gaps} (hg : Type2 t s g)
    (hh : Type2 t s h) (e : map2 t g = map2 t h) : g=h := by
  have p := (compensate2 hg).2.2.2.2.2
  have q := (compensate2 hh).2.2.2.2.2
  exact p.symm.trans ((congrArg (inv2 t) e).trans q)

#print axioms compensate1
#print axioms compensate2
#print axioms disjoint_images
#print axioms injective1
#print axioms injective2

end Sniper.Agent14.FiveSpanComp
