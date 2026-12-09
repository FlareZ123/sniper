import Std
namespace AllDimBicone105

-- An exact algebraic comparison lemma: finite likelihood-ratio mixtures.
structure MixAtom where
  p : Rat
  q : Rat
  x : Rat
  y : Rat

def px (l : List MixAtom) : Rat := (l.map (fun a => a.p*a.x)).sum
def py (l : List MixAtom) : Rat := (l.map (fun a => a.p*a.y)).sum
def qx (l : List MixAtom) : Rat := (l.map (fun a => a.q*a.x)).sum
def qy (l : List MixAtom) : Rat := (l.map (fun a => a.q*a.y)).sum

def compatible (a b : MixAtom) : Prop :=
  b.p*a.q ≤ a.p*b.q ∧ a.y*b.x ≤ a.x*b.y

theorem pairGap (a b : MixAtom) (h : compatible a b) :
    0 ≤ (a.p*a.x)*(b.q*b.y) + (b.p*b.x)*(a.q*a.y)
          - (a.p*a.y)*(b.q*b.x) - (b.p*b.y)*(a.q*a.x) := by
  have hp := (Rat.le_iff_sub_nonneg _ _).mp h.1
  have hx := (Rat.le_iff_sub_nonneg _ _).mp h.2
  have hprod := Rat.mul_nonneg hp hx
  have heq : (a.p*a.x)*(b.q*b.y) + (b.p*b.x)*(a.q*a.y)
          - (a.p*a.y)*(b.q*b.x) - (b.p*b.y)*(a.q*a.x)
          = (a.p*b.q-b.p*a.q)*(a.x*b.y-a.y*b.x) := by grind
  rw [heq]
  exact hprod

theorem headGap (a : MixAtom) (l : List MixAtom)
    (h : ∀ b ∈ l, compatible a b) :
    0 ≤ (a.p*a.x)*qy l + px l*(a.q*a.y)
          - (a.p*a.y)*qx l - py l*(a.q*a.x) := by
  induction l with
  | nil => simp [px,py,qx,qy]; grind
  | cons b l ih =>
    have hb : compatible a b := h b (by simp)
    have hl := ih (fun c hc => h c (by simp [hc]))
    have hg := pairGap a b hb
    have hs := Rat.add_nonneg hg hl
    have heq : (a.p*a.x)*qy (b::l) + px (b::l)*(a.q*a.y)
          - (a.p*a.y)*qx (b::l) - py (b::l)*(a.q*a.x) =
          ((a.p*a.x)*(b.q*b.y) + (b.p*b.x)*(a.q*a.y)
          - (a.p*a.y)*(b.q*b.x) - (b.p*b.y)*(a.q*a.x)) +
          ((a.p*a.x)*qy l + px l*(a.q*a.y)
          - (a.p*a.y)*qx l - py l*(a.q*a.x)) := by
      simp only [px,py,qx,qy,List.map_cons,List.sum_cons]
      grind
    rw [heq]
    exact hs

theorem mixtureCrossRatio (l : List MixAtom)
    (h : l.Pairwise compatible) : py l*qx l ≤ px l*qy l := by
  apply (Rat.le_iff_sub_nonneg _ _).mpr
  induction l with
  | nil => simp [px,py,qx,qy]; grind
  | cons a l ih =>
    have hp := List.pairwise_cons.mp h
    have hg := headGap a l hp.1
    have hl := ih hp.2
    have hs := Rat.add_nonneg hg hl
    have heq : px (a::l)*qy (a::l)-py (a::l)*qx (a::l) =
          ((a.p*a.x)*qy l + px l*(a.q*a.y)
          - (a.p*a.y)*qx l - py l*(a.q*a.x)) +
          (px l*qy l-py l*qx l) := by
      simp only [px,py,qx,qy,List.map_cons,List.sum_cons]
      grind
    rw [heq]
    exact hs

#print axioms pairGap
#print axioms headGap
#print axioms mixtureCrossRatio

-- The kernel h_j(z)=1-z^j has the exact reverse-ratio property
-- used in the likelihood-ratio comparison.  These are arbitrary powers,
-- not a fixed-dimensional finite check.

def geom (x : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => geom x n + x^n

def block (x : Rat) (s : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => block x s n + x^(s+n)

theorem powerMono (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (n : Nat) :
    x^n ≤ y^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ,Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right ih hx
    have h2 := Rat.mul_le_mul_of_nonneg_left hxy (Rat.pow_nonneg (Rat.le_trans hx hxy) (n:=n))
    exact Rat.le_trans h1 h2

theorem powerAdd (x : Rat) (a b : Nat) :
    x^(a+b) = x^a*x^b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.add_succ,Rat.pow_succ,Rat.pow_succ,ih]
    grind

theorem crossPowers (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y)
    (r s : Nat) (hrs : r ≤ s) : y^r*x^s ≤ x^r*y^s := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hrs
  rw [hd,powerAdd,powerAdd]
  have hp := Rat.mul_nonneg (Rat.pow_nonneg hx (n:=r))
    (Rat.pow_nonneg (Rat.le_trans hx hxy) (n:=r))
  have hm := Rat.mul_le_mul_of_nonneg_left (powerMono x y hx hxy d) hp
  have heq : y^r*(x^r*x^d) = (x^r*y^r)*x^d := by grind
  have heq' : x^r*(y^r*y^d) = (x^r*y^r)*y^d := by grind
  rwa [heq,heq']

theorem crossPowerBlock (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y)
    (r s l : Nat) (hrs : r ≤ s) : y^r*block x s l ≤ x^r*block y s l := by
  induction l with
  | zero => simp [block]
  | succ l ih =>
    simp only [block]
    have h1 := crossPowers x y hx hxy r (s+l) (by omega)
    have h2 := (Rat.le_iff_sub_nonneg _ _).mp ih
    have h3 := (Rat.le_iff_sub_nonneg _ _).mp h1
    have hsum := Rat.add_nonneg h2 h3
    apply (Rat.le_iff_sub_nonneg _ _).mpr
    have heq : x^r*(block y s l+y^(s+l)) - y^r*(block x s l+x^(s+l)) =
        (x^r*block y s l-y^r*block x s l) + (x^r*y^(s+l)-y^r*x^(s+l)) := by grind
    rwa [heq]

theorem crossBlocks (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y)
    (i s l : Nat) (his : i ≤ s) : geom y i*block x s l ≤ geom x i*block y s l := by
  induction i with
  | zero => simp [geom]
  | succ i ih =>
    simp only [geom]
    have h1 := crossPowerBlock x y hx hxy i s l (by omega)
    have h2 := (Rat.le_iff_sub_nonneg _ _).mp (ih (by omega))
    have h3 := (Rat.le_iff_sub_nonneg _ _).mp h1
    have hsum := Rat.add_nonneg h2 h3
    apply (Rat.le_iff_sub_nonneg _ _).mpr
    have heq : (geom x i+x^i)*block y s l - (geom y i+y^i)*block x s l =
        (geom x i*block y s l-geom y i*block x s l) + (x^i*block y s l-y^i*block x s l) := by grind
    rwa [heq]

theorem geomSplit (x : Rat) (i l : Nat) : geom x (i+l) = geom x i+block x i l := by
  induction l with
  | zero => simp [block]; grind
  | succ l ih =>
    rw [Nat.add_succ,geom,block,ih]
    grind

theorem geomIdentity (x : Rat) (i : Nat) : (1-x)*geom x i = 1-x^i := by
  induction i with
  | zero => simp [geom]; grind
  | succ i ih =>
    rw [geom,Rat.pow_succ]
    grind

theorem geomCross (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (i j : Nat) (hij : i ≤ j) :
    geom y i*geom x j ≤ geom x i*geom y j := by
  obtain ⟨l,hl⟩ := Nat.exists_eq_add_of_le hij
  rw [hl,geomSplit,geomSplit]
  have hh := crossBlocks x y hx hxy i i l (by omega)
  apply (Rat.le_iff_sub_nonneg _ _).mpr
  have hh' := (Rat.le_iff_sub_nonneg _ _).mp hh
  have heq : geom x i*(geom y i+block y i l) - geom y i*(geom x i+block x i l) =
      geom x i*block y i l - geom y i*block x i l := by grind
  rwa [heq]

theorem kernelCross (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ 1)
    (i j : Nat) (hij : i ≤ j) :
    (1-y^i)*(1-x^j) ≤ (1-x^i)*(1-y^j) := by
  have hp : 0 ≤ (1-x)*(1-y) := Rat.mul_nonneg
      ((Rat.le_iff_sub_nonneg _ _).mp (Rat.le_trans hxy hy))
      ((Rat.le_iff_sub_nonneg _ _).mp hy)
  have hc := Rat.mul_le_mul_of_nonneg_left (geomCross x y hx hxy i j hij) hp
  rw [← geomIdentity x j,← geomIdentity x i,← geomIdentity y j,← geomIdentity y i]
  have e1 : (1-y)*geom y i*((1-x)*geom x j) = ((1-x)*(1-y))*(geom y i*geom x j) := by grind
  have e2 : (1-x)*geom x i*((1-y)*geom y j) = ((1-x)*(1-y))*(geom x i*geom y j) := by grind
  rwa [e1,e2]

#print axioms powerMono
#print axioms powerAdd
#print axioms crossPowers
#print axioms crossPowerBlock
#print axioms crossBlocks
#print axioms geomSplit
#print axioms geomIdentity
#print axioms geomCross
#print axioms kernelCross

-- Positive-part scaling lemma behind the conditional tilt comparison.
-- If g decreases and h increases, then (g-h)_+/g decreases.
def positivePart (x : Rat) : Rat := if x ≤ 0 then 0 else x

theorem positivePartRatio (a b h k : Rat)
    (hb : 0 < b) (hab : b ≤ a) (hh : 0 ≤ h) (hhk : h ≤ k) :
    positivePart (b-k)*a ≤ positivePart (a-h)*b := by
  have ha : 0 < a := by grind
  by_cases hk : b-k ≤ 0
  · simp only [positivePart,ite_eq_left hk]
    by_cases h0 : a-h ≤ 0
    · simp [ite_eq_left h0]
    · simp only [ite_eq_right h0]
      have hp : 0 ≤ a-h := by grind
      have hprod := Rat.mul_nonneg hp (Rat.le_of_lt hb)
      grind
  · have hpos' : ¬ a-h ≤ 0 := by grind
    simp only [positivePart,ite_eq_right hk,ite_eq_right hpos']
    have h1 := Rat.mul_le_mul_of_nonneg_right hab hh
    have h2 := Rat.mul_le_mul_of_nonneg_left hhk (Rat.le_of_lt ha)
    have h3 := Rat.le_trans h1 h2
    have hd := (Rat.le_iff_sub_nonneg _ _).mp h3
    apply (Rat.le_iff_sub_nonneg _ _).mpr
    have heq : (a-h)*b-(b-k)*a = a*k-b*h := by grind
    rw [heq]
    exact hd

#print axioms positivePartRatio
end AllDimBicone105
