import Std

/-! Agent 95: kernel-checked scalar core of the opposite-shared-arm theorem.
The monomial-capacity and endpoint classification imports are stated in the
companion manuscript; this file verifies the new threshold argument. -/
namespace OppositeShared95

def jump (x r : Int) : Int := if r < x then 1 else 0

def jumps (x r₁ r₂ : Int) : Int := jump x r₁ + jump x r₂

theorem hit_jump (x r₁ r₂ : Int) (h : r₁ = x-1) :
    1 ≤ jumps x r₁ r₂ ∧ jumps x r₁ r₂ ≤ 2 := by
  unfold jumps jump
  split <;> split <;> omega

theorem single_hit_order (x r₁ r₂ : Int) (h : r₁ = x-1)
    (j : jumps x r₁ r₂ = 1) : r₁ < r₂ := by
  unfold jumps jump at j
  split at j <;> split at j <;> omega

theorem jumps_before_hit (x xp r₁ r₂ : Int) (h : r₁=x-1)
    (hp : xp ≤ x-1) : jumps xp r₁ r₂ ≤ jumps x r₁ r₂ - 1 := by
  unfold jumps jump
  split <;> split <;> split <;> split <;> omega

theorem low_interior (x r₁ r₂ a b : Int) (h : r₁=x-1)
    (ha : a≤1) (hb : b≤1) : a+b-jumps x r₁ r₂ ≤ 1 := by
  have j := hit_jump x r₁ r₂ h
  omega

theorem low_last (x xp r₁ r₂ b : Int) (h : r₁=x-1)
    (hp : xp≤x-1) (g : 2+b-jumps x r₁ r₂=2)
    (source : 1+b-jumps xp r₁ r₂≤1) : False := by
  have j := jumps_before_hit x xp r₁ r₂ h hp
  omega

theorem high_interior (x xp r₁ r₂ a b : Int) (h : r₁=x-1)
    (hp : xp≤x-1) (ha : a≤1) (_hb : b≤1)
    (g : a+1+b-jumps x r₁ r₂=2)
    (source : 1+b-jumps xp r₁ r₂≤1) : False := by
  have j := hit_jump x r₁ r₂ h
  have j' := jumps_before_hit x xp r₁ r₂ h hp
  omega

theorem high_last (x xp r₁ r₂ b : Int) (h : r₁=x-1)
    (hp : xp≤x-1) (g : 3+b-jumps x r₁ r₂=2)
    (source : 2+b-jumps xp r₁ r₂≤1) : False := by
  have j := jumps_before_hit x xp r₁ r₂ h hp
  omega

theorem high_end (m u x r : Int) (hu : 1≤u) (hx : m≤x)
    (hr : r+2*u<m) : r≠x-1 := by omega

theorem low_last_end (m u r : Int) (hu : 1≤u)
    (hr : r+2*u<m) : r≠m-u-1 := by omega

theorem low_end_order (x r₁ r₂ a : Int) (h : r₁=x-1) (ha : a≤1)
    (g : a+2-jumps x r₁ r₂=2) : r₁<r₂ := by
  have j := hit_jump x r₁ r₂ h
  have jj : jumps x r₁ r₂=1 := by omega
  exact single_hit_order x r₁ r₂ h jj

theorem two_end_hits_impossible (r₁ r₂ : Int)
    (h₁ : ∃ x a : Int, r₁=x-1 ∧ a≤1 ∧ a+2-jumps x r₁ r₂=2)
    (h₂ : ∃ x a : Int, r₂=x-1 ∧ a≤1 ∧ a+2-jumps x r₂ r₁=2) : False := by
  obtain ⟨x,a,h,ha,g⟩ := h₁
  obtain ⟨y,b,k,hb,f⟩ := h₂
  have l := low_end_order x r₁ r₂ a h ha g
  have r := low_end_order y r₂ r₁ b k hb f
  omega

/- A single aggregate theorem, independent of the particular private profile.
   `x` is the exponent of the common minimal shared arm at the hit.
   `loPrev`, `hiPrev` are the low and high source exponents at base P-2.
   `a` is the private gain, `b` the gain on the other axis.
   `lastS`, `lastT` denote the last base coordinates, `high` the parity. -/
theorem aligned_hit_forces_order
    (m u loPrev hiPrev x r₁ r₂ a b : Int)
    (lastS lastT high : Bool)
    (hu : 1≤u) (hm : 4*u≤m)
    (ha : if lastS then a=2 else a≤1)
    (hb : if lastT then b=2 else b≤1)
    (prevLo : loPrev=m-2*u)
    (prevHi : hiPrev=2*m-2*u)
    (hx : if high then
        (if lastS then x=2*m-u else m≤x)
      else (if lastS then x=m-u else True))
    (endR : if lastT then r₁+2*u<m else True)
    (hit : r₁=x-1)
    (gain : a+(if high then 1 else 0)+b-jumps x r₁ r₂=2)
    (srcLo : 1+b-jumps loPrev r₁ r₂≤1)
    (srcHi : if lastT then True else 2+b-jumps hiPrev r₁ r₂≤1) :
    lastT=true ∧ high=false ∧ r₁<r₂ := by
  cases lastS <;> cases lastT <;> cases high
  all_goals simp at ha hb hx endR gain srcHi ⊢
  · have j := low_interior x r₁ r₂ a b hit ha hb
    omega
  · exact high_interior x loPrev r₁ r₂ a b hit (by omega) ha hb gain srcLo
  · exact low_end_order x r₁ r₂ a hit ha (by omega)
  · exact high_end m u x r₁ hu hx endR hit
  · exact low_last x loPrev r₁ r₂ b hit (by omega) (by omega) srcLo
  · exact high_last x hiPrev r₁ r₂ b hit (by omega) (by omega) srcHi
  · omega
  · omega

/- Exact modular hit conversion for a positive increment strictly below d. -/
theorem modular_hit (d x r : Int) (hx : 0<x ∧ x<d)
    (hr : 0≤r ∧ r<d) (hit : (r-x)%d=d-1) : r=x-1 := by
  by_cases hn : 0≤r-x
  · have hlt : r-x<d := by omega
    rw [Int.emod_eq_of_lt hn hlt] at hit
    omega
  · have ha : 0≤r-x+d := by omega
    have hb : r-x+d<d := by omega
    have he : (r-x+d)%d=(r-x)%d := by
      rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
    rw [Int.emod_eq_of_lt ha hb, hit] at he
    omega

/- The complete abstract aligned endpoint problem.  The imported ideal-theoretic
   classification gives exactly these gain, source, and residual hypotheses.
   No assumption about private dimension or enumeration of weight profiles. -/
structure Grid where
  P : Int
  Q : Int
  m : Int
  u : Int
  alpha : Int → Int
  beta : Int → Int
  R₁ : Int → Int
  R₂ : Int → Int
  p4 : 4≤P
  q4 : 4≤Q
  up : 1≤u
  half : P*u=m
  aEnd : alpha (P-1)=2
  aPrev : alpha (P-2)=1
  aBound : ∀ s : Int, 0≤s → s<P-1 → alpha s≤1
  bEnd : beta (Q-1)=2
  bBound : ∀ t : Int, 0≤t → t<Q-1 → beta t≤1
  rBound₁ : ∀ t : Int, 0≤t → t<Q → 0≤R₁ t ∧ R₁ t<2*m
  rBound₂ : ∀ t : Int, 0≤t → t<Q → 0≤R₂ t ∧ R₂ t<2*m
  end₁ : R₁ (Q-1)+2*u<m
  end₂ : R₂ (Q-1)+2*u<m
  lowSource : ∀ t : Int, 0≤t → t<Q →
    1+beta t-jumps ((P-2)*u) (R₁ t) (R₂ t)≤1
  highSource : ∀ t : Int, 0≤t → t<Q-1 →
    2+beta t-jumps ((2*P-2)*u) (R₁ t) (R₂ t)≤1

def Grid.exponent (D : Grid) (s : Int) (high : Bool) : Int :=
  (s+(if high then D.P else 0))*D.u

def Grid.gain (D : Grid) (s t : Int) (high : Bool) : Int :=
  D.alpha s+(if high then 1 else 0)+D.beta t-
    jumps (D.exponent s high) (D.R₁ t) (D.R₂ t)

def Grid.hit (D : Grid) (row₂ : Bool) (s t : Int) (high : Bool) : Prop :=
  0≤s ∧ s<D.P ∧ 0≤t ∧ t<D.Q ∧
  (0<s ∨ high=true) ∧ D.gain s t high=2 ∧
  ((if row₂ then D.R₂ t else D.R₁ t)-D.exponent s high)%(2*D.m)=2*D.m-1

theorem jumps_comm (x r₁ r₂ : Int) : jumps x r₁ r₂=jumps x r₂ r₁ := by
  unfold jumps
  omega

theorem Grid.one_hit (D : Grid) (row₂ : Bool) (s t : Int) (high : Bool)
    (hh : D.hit row₂ s t high) :
    t=D.Q-1 ∧ high=false ∧
      (if row₂ then D.R₂ t<D.R₁ t else D.R₁ t<D.R₂ t) := by
  obtain ⟨hs0,hs,ht0,ht,hpos,gain,hit⟩ := hh
  let r := if row₂ then D.R₂ t else D.R₁ t
  let r' := if row₂ then D.R₁ t else D.R₂ t
  let x := D.exponent s high
  have hu := D.up
  have hm : 4*D.u≤D.m := by
    rw [← D.half]
    exact Int.mul_le_mul_of_nonneg_right D.p4 (by omega)
  have he : (D.P-2)*D.u=D.m-2*D.u := by rw [Int.sub_mul,D.half]
  have he' : (2*D.P-2)*D.u=2*D.m-2*D.u := by
    rw [Int.sub_mul, Int.mul_assoc, D.half]
  have hx0 : 0<x := by
    unfold x Grid.exponent
    apply Int.mul_pos _ (by omega)
    cases high <;> simp_all only [Bool.false_eq_true, or_false, ite_false, ite_true]
    · omega
    · have hp := D.p4
      omega
  have hxlt : x<2*D.m := by
    unfold x Grid.exponent
    rw [← D.half, ← Int.mul_assoc]
    apply Int.mul_lt_mul_of_pos_right _ (by omega)
    cases high <;> simp
    · have hp := D.p4
      omega
    · omega
  have hr : 0≤r ∧ r<2*D.m := by
    cases row₂
    · exact D.rBound₁ t ht0 ht
    · exact D.rBound₂ t ht0 ht
  have hhit : r=x-1 := modular_hit (2*D.m) x r ⟨hx0,hxlt⟩ hr hit
  have hcomm : jumps x (D.R₁ t) (D.R₂ t)=jumps x r r' := by
    cases row₂ <;> simp [r,r',jumps_comm]
  have hgain : D.alpha s+(if high then 1 else 0)+D.beta t-jumps x r r'=2 := by
    unfold Grid.gain at gain
    rw [← hcomm]
    exact gain
  have ha : if s=D.P-1 then D.alpha s=2 else D.alpha s≤1 := by
    split
    · rename_i h; rw [h]; exact D.aEnd
    · apply D.aBound s hs0; omega
  have hb : if t=D.Q-1 then D.beta t=2 else D.beta t≤1 := by
    split
    · rename_i h; rw [h]; exact D.bEnd
    · apply D.bBound t ht0; omega
  have hx : if high then
        (if s=D.P-1 then x=2*D.m-D.u else D.m≤x)
      else (if s=D.P-1 then x=D.m-D.u else True) := by
    cases high
    · simp only [Bool.false_eq_true, ite_false]
      split
      · rename_i h
        simp [x,Grid.exponent,h,Int.sub_mul,D.half]
      · trivial
    · simp only [ite_true]
      split
      · rename_i h
        have hs2 : s+D.P=2*D.P-1 := by omega
        simp [x,Grid.exponent,hs2,Int.sub_mul,Int.mul_assoc,D.half]
      · unfold x Grid.exponent
        simp only [ite_true]
        rw [← D.half]
        apply Int.mul_le_mul_of_nonneg_right _ (by omega)
        omega
  have hend : if t=D.Q-1 then r+2*D.u<D.m else True := by
    split
    · rename_i h
      cases row₂
      · change D.R₁ t+2*D.u<D.m
        rw [h]; exact D.end₁
      · change D.R₂ t+2*D.u<D.m
        rw [h]; exact D.end₂
    · trivial
  have hsource : 1+D.beta t-jumps ((D.P-2)*D.u) r r'≤1 := by
    cases row₂
    · exact D.lowSource t ht0 ht
    · rw [show r=D.R₂ t from rfl,show r'=D.R₁ t from rfl,jumps_comm]
      exact D.lowSource t ht0 ht
  have hsource' : if t=D.Q-1 then True else
      2+D.beta t-jumps ((2*D.P-2)*D.u) r r'≤1 := by
    split
    · trivial
    · have ht' : t<D.Q-1 := by omega
      cases row₂
      · exact D.highSource t ht0 ht'
      · rw [show r=D.R₂ t from rfl,show r'=D.R₁ t from rfl,jumps_comm]
        exact D.highSource t ht0 ht'
  have out := aligned_hit_forces_order D.m D.u ((D.P-2)*D.u)
    ((2*D.P-2)*D.u) x r r' (D.alpha s) (D.beta t)
    (decide (s=D.P-1)) (decide (t=D.Q-1)) high hu hm
    (by simpa using ha) (by simpa using hb) he he' (by simpa using hx)
    (by simpa using hend) hhit hgain hsource (by simpa using hsource')
  obtain ⟨ht',hh',hr'⟩ := out
  have ht'' : t=D.Q-1 := by simpa using ht'
  cases row₂ <;> exact ⟨ht'',hh',hr'⟩

theorem Grid.no_two_hits (D : Grid)
    (h₁ : ∃ s t e, D.hit false s t e)
    (h₂ : ∃ s t e, D.hit true s t e) : False := by
  obtain ⟨s,t,e,h⟩ := h₁
  obtain ⟨s',t',e',h'⟩ := h₂
  have l := D.one_hit false s t e h
  have r := D.one_hit true s' t' e' h'
  have hl : D.R₁ (D.Q-1)<D.R₂ (D.Q-1) := by
    simpa [l.1] using l.2.2
  have hr : D.R₂ (D.Q-1)<D.R₁ (D.Q-1) := by
    simpa [r.1] using r.2.2
  omega

/- Opposite nonminimal shared arms, from two coordinatewise minima equal to 1. -/
theorem opposite (a₁ a₂ b₁ b₂ : Int)
    (ha₁ : 1≤a₁) (ha₂ : 1≤a₂) (hb₁ : 1≤b₁) (hb₂ : 1≤b₂)
    (hm₁ : a₁=1 ∨ b₁=1) (hm₂ : a₂=1 ∨ b₂=1)
    (hna : ¬ (a₁=1 ∧ a₂=1)) (hnb : ¬ (b₁=1 ∧ b₂=1)) :
    (a₁=1 ∧ 1<b₁ ∧ 1<a₂ ∧ b₂=1) ∨
    (1<a₁ ∧ b₁=1 ∧ a₂=1 ∧ 1<b₂) := by omega

#print axioms hit_jump
#print axioms single_hit_order
#print axioms jumps_before_hit
#print axioms low_interior
#print axioms low_last
#print axioms high_interior
#print axioms high_last
#print axioms high_end
#print axioms low_last_end
#print axioms low_end_order
#print axioms two_end_hits_impossible
#print axioms aligned_hit_forces_order
#print axioms modular_hit
#print axioms Grid.one_hit
#print axioms Grid.no_two_hits
#print axioms opposite
end OppositeShared95
