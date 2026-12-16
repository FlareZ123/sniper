import Std

/-! Supporting kernel lemmas for the all-order P3 extremal formulas.
Graph counting and the triangle-chain rank argument are supplied in the manuscript. -/
namespace Exclusive42Stability8

set_option maxHeartbeats 1000000

-- Aggregate form of the wedge/triangle endpoint count.
theorem defect_arithmetic (n m D D2 W O T : Int)
    (hD : D = 2*m) (hW : 2*W = D2-D)
    (hT : W = O+3*T) (hgood : O+2*T <= 2*m)
    (_hO : 0 <= O) :
    D2+O <= 4*D ∧ 4*n-D = 2*(2*n-m) ∧
    16*n-8*D+D2+O <= 8*(2*n-m) := by omega

-- Pointwise charge table when there is neither K5 nor K5-minus-edge.
def degree (d : Fin 6) : Int := Int.ofNat d.val
def x (d : Fin 6) : Int := 4-degree d
def minOpen (d : Fin 6) : Int := if d.val = 4 then 2 else if d.val = 5 then 4 else 0

theorem charge_table (d : Fin 6) :
    0 <= x d*x d + x d + minOpen d - 2 := by
  revert d
  decide

theorem charge_pointwise (d : Fin 6) (o : Int) (h : minOpen d <= o) :
    0 <= x d*x d + x d + o - 2 := by
  have := charge_table d
  omega

def defect (xs : List (Fin 6 × Int)) : Int :=
  (xs.map (fun v => x v.1)).sum

def energy (xs : List (Fin 6 × Int)) : Int :=
  (xs.map (fun v => x v.1*x v.1+v.2)).sum

theorem charge_sum (xs : List (Fin 6 × Int))
    (h : ∀ v ∈ xs, minOpen v.1 <= v.2) :
    2*(Int.ofNat xs.length) <= energy xs+defect xs := by
  induction xs with
  | nil => simp [energy, defect]
  | cons a xs ih =>
    have ha := charge_pointwise a.1 a.2 (h a (by simp))
    have hs := ih (fun v hv => h v (by simp [hv]))
    simp [energy, defect] at hs ⊢
    omega

theorem near_clique_free_bound (xs : List (Fin 6 × Int)) (delta : Int)
    (h : ∀ v ∈ xs, minOpen v.1 <= v.2)
    (hdef : defect xs = 2*delta) (henergy : energy xs <= 8*delta) :
    Int.ofNat xs.length <= 5*delta := by
  have := charge_sum xs h
  omega

-- This is the entire residual degree/triangle arithmetic at order 13.
theorem degree_case_13 (n0 n1 n2 n3 n4 n5 o t : Nat)
    (hn : n0+n1+n2+n3+n4+n5 = 13)
    (hd : n1+2*n2+3*n3+4*n4+5*n5 = 46)
    (ho : 2*n4+4*n5 <= o)
    (hw : o+3*t = n2+3*n3+6*n4+10*n5)
    (hg : o+2*t <= 46) (ht : t <= 14) :
    n0=0 ∧ n1=0 ∧ n2=0 ∧ n3=6 ∧ n4=7 ∧ n5=0 ∧ t=14 := by
  omega

-- Arbitrary vertex type, symmetric ordered representatives of unordered sources.
def Hits {V : Type} (p : V × V) (z : V) : Prop := p.1=z ∨ p.2=z

def WedgeAvoids {V : Type} (A : V → V → Prop) (f : V → V → V × V) : Prop :=
  ∀ u v w, A u v → A u w → v ≠ w → Hits (f u v) w ∨ Hits (f u w) v

def ClosedPairMap {V : Type} (A : V → V → Prop) (f : V → V → V × V) : Prop :=
  ∀ u v, A u v → A (f u v).1 (f u v).2

theorem hits_adj {V : Type} (A : V → V → Prop)
    (sym : ∀ a b, A a b → A b a) (p : V × V) (a b : V)
    (hp : A p.1 p.2) (hab : a ≠ b) (ha : Hits p a) (hb : Hits p b) : A a b := by
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact False.elim (hab (ha.symm.trans hb))
  · rwa [ha, hb] at hp
  · have := sym _ _ hp
    rwa [ha, hb] at this
  · exact False.elim (hab (ha.symm.trans hb))

theorem side_obstruction {V : Type} (A : V → V → Prop) (f : V → V → V × V)
    (sym : ∀ a b, A a b → A b a) (fsym : ∀ a b, f a b = f b a)
    (closed : ClosedPairMap A f) (avoid : WedgeAvoids A f)
    (x u v a b : V) (hxu : A x u) (hua : A u a) (hub : A u b)
    (hva : ¬ A v a) (hvb : ¬ A v b) (hxa : ¬ A x a) (hxb : ¬ A x b)
    (hva' : v ≠ a) (hvb' : v ≠ b) (hxa' : x ≠ a) (hxb' : x ≠ b)
    (hab : a ≠ b) (hv : Hits (f x u) v) : False := by
  have hna : ¬ Hits (f x u) a := fun h => hva (hits_adj A sym _ v a (closed x u hxu) hva' hv h)
  have hnb : ¬ Hits (f x u) b := fun h => hvb (hits_adj A sym _ v b (closed x u hxu) hvb' hv h)
  have h1 := avoid u x a (sym _ _ hxu) hua hxa'
  have h2 := avoid u x b (sym _ _ hxu) hub hxb'
  rw [fsym u x] at h1 h2
  have hx1 := h1.resolve_left hna
  have hx2 := h2.resolve_left hnb
  have hnb1 : ¬ Hits (f u a) b := fun h => hxb (hits_adj A sym _ x b (closed u a hua) hxb' hx1 h)
  have hna2 : ¬ Hits (f u b) a := fun h => hxa (hits_adj A sym _ x a (closed u b hub) hxa' hx2 h)
  exact (avoid u a b hua hub hab).elim hnb1 hna2

-- The two attached K4 blocks are impossible for a closed avoiding map.
theorem double_attachment {V : Type} (A : V → V → Prop) (f : V → V → V × V)
    (sym : ∀ a b, A a b → A b a) (fsym : ∀ a b, f a b = f b a)
    (closed : ClosedPairMap A f) (avoid : WedgeAvoids A f)
    (x u v a b c d : V) (hxu : A x u) (hxv : A x v)
    (hua : A u a) (hub : A u b) (hvc : A v c) (hvd : A v d)
    (hva : ¬ A v a) (hvb : ¬ A v b) (huc : ¬ A u c) (hud : ¬ A u d)
    (hxa : ¬ A x a) (hxb : ¬ A x b) (hxc : ¬ A x c) (hxd : ¬ A x d)
    (huv : u ≠ v) (hva' : v ≠ a) (hvb' : v ≠ b) (huc' : u ≠ c) (hud' : u ≠ d)
    (hxa' : x ≠ a) (hxb' : x ≠ b) (hxc' : x ≠ c) (hxd' : x ≠ d)
    (hab : a ≠ b) (hcd : c ≠ d) : False := by
  rcases avoid x u v hxu hxv huv with h | h
  · exact side_obstruction A f sym fsym closed avoid x u v a b hxu hua hub hva hvb hxa hxb hva' hvb' hxa' hxb' hab h
  · exact side_obstruction A f sym fsym closed avoid x v u c d hxv hvc hvd huc hud hxc hxd huc' hud' hxc' hxd' hcd h

#print axioms defect_arithmetic
#print axioms near_clique_free_bound
#print axioms degree_case_13
#print axioms double_attachment
end Exclusive42Stability8
