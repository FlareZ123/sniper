import Std
open Lean.Grind Std
namespace RectangleGapCritic
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
abbrev Vec (R : Type) (n : Nat) := Fin n → R

def vsum : {n : Nat} → Vec R n → R
  | 0, _ => 0
  | n+1, f => f 0 + vsum (fun i : Fin n => f i.succ)

def dot {n : Nat} (x y : Vec R n) : R := vsum (fun i => x i * y i)

theorem sq_nonneg (a : R) : 0 ≤ a*a := by
  rcases (Std.le_total (a := (0 : R)) (b := a)) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

theorem vsum_add {n : Nat} (f g : Vec R n) :
    vsum (fun i => f i + g i) = vsum f + vsum g := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih => simp only [vsum]; rw [ih]; grind

theorem vsum_scale {n : Nat} (a : R) (f : Vec R n) :
    vsum (fun i => a * f i) = a * vsum f := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih => simp only [vsum]; rw [ih]; grind

theorem vsum_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 ≤ f i) : 0 ≤ vsum f := by
  induction n with
  | zero => simp only [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    have ht := ih (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    grind

theorem vsum_zero {n : Nat} : vsum (fun _ : Fin n => (0:R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [vsum, ih]; grind

theorem vsum_comm {m n : Nat} (f : Fin m → Fin n → R) :
    vsum (fun i => vsum (f i)) = vsum (fun j => vsum (fun i => f i j)) := by
  induction m with
  | zero => simp only [vsum]; rw [vsum_zero]
  | succ m ih =>
    change vsum (f 0) + vsum (fun i : Fin m => vsum (f i.succ)) =
      vsum (fun j => f 0 j + vsum (fun i : Fin m => f i.succ j))
    rw [vsum_add, ih]

-- Cauchy-Schwarz for arbitrary finite vectors; the recurrence of its deficit.
theorem cauchy {n : Nat} (x y : Vec R n) :
    dot x y * dot x y ≤ dot x x * dot y y := by
  induction n with
  | zero => simp [dot,vsum]
  | succ n ih =>
    let X : Vec R n := fun i => x i.succ
    let Y : Vec R n := fun i => y i.succ
    have ht := ih X Y
    have hh : 0 ≤ vsum (fun i => (x 0 * Y i - y 0 * X i)*(x 0 * Y i - y 0 * X i)) :=
      vsum_nonneg _ (fun i => sq_nonneg _)
    have he : vsum (fun i => (x 0 * Y i - y 0 * X i)*(x 0 * Y i - y 0 * X i)) =
        x 0*x 0*dot Y Y + y 0*y 0*dot X X + (-2*x 0*y 0)*dot X Y := by
      have hp : (fun i : Fin n => (x 0 * Y i - y 0 * X i)*(x 0 * Y i - y 0 * X i)) =
          fun i => x 0*x 0*(Y i*Y i) + y 0*y 0*(X i*X i) + (-2*x 0*y 0)*(X i*Y i) := by
        funext i; grind
      rw [hp,vsum_add,vsum_add,vsum_scale,vsum_scale,vsum_scale]; rfl
    rw [he] at hh
    change (x 0 * y 0 + dot X Y)*(x 0 * y 0 + dot X Y) ≤
      (x 0*x 0+dot X X)*(y 0*y 0+dot Y Y)
    grind

-- The elementary product bound on the rectangle list. The hypotheses are
-- the exact consequences of row-pair and column-pair injectivity.
theorem rectangle_product_bound {r : Nat} (a b : Vec R r) (u v : R)
    (ha : 2*dot a a ≤ u*u) (hb : 2*dot b b ≤ v*v)
    (huv : 0 ≤ u*v) : 4*dot a b ≤ 2*u*v := by
  have hca := cauchy a b
  have hna := vsum_nonneg (fun i => a i*a i) (fun i => sq_nonneg _)
  have hnb := vsum_nonneg (fun i => b i*b i) (fun i => sq_nonneg _)
  change 0 ≤ dot a a at hna
  change 0 ≤ dot b b at hnb
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ u*u-2*dot a a by grind) hnb
  have h2 := OrderedRing.mul_nonneg (sq_nonneg u) (show 0 ≤ v*v-2*dot b b by grind)
  have hsq : (2*dot a b)*(2*dot a b) ≤ (u*v)*(u*v) := by grind
  by_cases hn : 4*dot a b ≤ 2*u*v
  · exact hn
  · have hp : 0 < 2*dot a b-u*v := by grind
    have hq : 0 < 2*dot a b+u*v := by grind
    have hm := OrderedRing.mul_pos hp hq
    grind

-- Literal matrix moment pairing, with independent row and column swaps.
abbrev Tensor (R : Type) (m n : Nat) := Fin m → Fin n → Fin m → Fin n → R
abbrev Coeff (R : Type) (m n : Nat) := Fin m → Fin n → R

def pair {m n : Nat} (Y T : Tensor R m n) : R :=
  vsum (fun i => vsum (fun j => vsum (fun k => vsum (fun l => Y i j k l * T i j k l))))

def gram {m n : Nat} (c : Coeff R m n) : Tensor R m n :=
  fun i j k l => c i j * c k l

def swapY {m n : Nat} (T : Tensor R m n) : Tensor R m n :=
  fun i j k l => T i l k j

def PSD {m n : Nat} (Y : Tensor R m n) : Prop :=
  ∀ c : Coeff R m n, 0 ≤ pair Y (gram c)

theorem pair_swap {m n : Nat} (Y T : Tensor R m n)
    (hs : ∀ i j k l, Y i j k l = Y i l k j) :
    pair Y (swapY T) = pair Y T := by
  unfold pair swapY
  congr 1; funext i
  calc
    vsum (fun j => vsum (fun k => vsum (fun l => Y i j k l*T i l k j))) =
        vsum (fun k => vsum (fun j => vsum (fun l => Y i j k l*T i l k j))) := vsum_comm _
    _ = vsum (fun k => vsum (fun l => vsum (fun j => Y i j k l*T i l k j))) := by
      congr 1; funext k; exact vsum_comm _
    _ = vsum (fun k => vsum (fun l => vsum (fun j => Y i l k j*T i l k j))) := by
      congr 1; funext k; congr 1; funext l; congr 1; funext j; rw [hs i j k l]
    _ = vsum (fun l => vsum (fun k => vsum (fun j => Y i l k j*T i l k j))) := vsum_comm _

theorem pair_add {m n : Nat} (Y T U : Tensor R m n) :
    pair Y (fun i j k l => T i j k l+U i j k l) = pair Y T+pair Y U := by
  unfold pair
  have he : (fun i : Fin m => vsum (fun j => vsum (fun k => vsum (fun l => Y i j k l*(T i j k l+U i j k l))))) =
      fun i => vsum (fun j => vsum (fun k => vsum (fun l => Y i j k l*T i j k l))) +
          vsum (fun j => vsum (fun k => vsum (fun l => Y i j k l*U i j k l))) := by
    funext i
    rw [← vsum_add]; congr 1; funext j
    rw [← vsum_add]; congr 1; funext k
    rw [← vsum_add]; congr 1; funext l; grind
  rw [he,vsum_add]

theorem pair_scale {m n : Nat} (Y T : Tensor R m n) (a : R) :
    pair Y (fun i j k l => a*T i j k l) = a*pair Y T := by
  unfold pair
  rw [← vsum_scale]; congr 1; funext i
  rw [← vsum_scale]; congr 1; funext j
  rw [← vsum_scale]; congr 1; funext k
  rw [← vsum_scale]; congr 1; funext l; grind

theorem pair_sum {r m n : Nat} (Y : Tensor R m n) (T : Fin r → Tensor R m n) :
    pair Y (fun i j k l => vsum (fun h => T h i j k l)) = vsum (fun h => pair Y (T h)) := by
  induction r with
  | zero =>
    simp only [vsum,pair]
    have he : (fun i : Fin m => vsum (fun j => vsum (fun k => vsum (fun l => Y i j k l*0)))) = fun _ => 0 := by
      funext i
      have h : (fun j : Fin n => vsum (fun k => vsum (fun l => Y i j k l*0))) = fun _ => 0 := by
        funext j
        have h' : (fun k : Fin m => vsum (fun l => Y i j k l*0)) = fun _ => 0 := by
          funext k
          have h'' : (fun l : Fin n => Y i j k l*0) = fun _ => 0 := by funext l; grind
          rw [h'',vsum_zero]
        rw [h',vsum_zero]
      rw [h,vsum_zero]
    rw [he,vsum_zero]
  | succ r ih =>
    change pair Y (fun i j k l => T 0 i j k l + vsum (fun h : Fin r => T h.succ i j k l)) =
      pair Y (T 0) + vsum (fun h : Fin r => pair Y (T h.succ))
    rw [pair_add,ih]

-- The doubled canonical SOS coefficient identity is the exact coefficient
-- comparison in the manuscript. This theorem handles arbitrary number of
-- bilinear squares, not a bounded SOS ansatz.
theorem moment_sos_nonneg {r m n : Nat} (Y T : Tensor R m n) (c : Fin r → Coeff R m n)
    (hs : ∀ i j k l, Y i j k l = Y i l k j)
    (hy : PSD Y)
    (hc : ∀ i j k l, 2*T i j k l =
       vsum (fun h => gram (c h) i j k l + swapY (gram (c h)) i j k l)) :
    0 ≤ pair Y T := by
  have he : (fun i j k l => 2*T i j k l) =
      fun i j k l => vsum (fun h => gram (c h) i j k l + swapY (gram (c h)) i j k l) := by
    funext i j k l; exact hc i j k l
  have he' := congrArg (pair Y) he
  rw [pair_scale,pair_sum] at he'
  have hn : 0 ≤ vsum (fun h => pair Y (fun i j k l => gram (c h) i j k l+swapY (gram (c h)) i j k l)) := by
    apply vsum_nonneg; intro h
    rw [pair_add,pair_swap _ _ hs]
    have hp := hy (c h)
    grind
  grind

-- The unnormalized dual certificate pairs to s*|S| on I and d*|S| on B.
theorem dual_gap {m n : Nat} (Y I B : Tensor R m n) (s d count alpha : R)
    (hcount : 0 < count) (hgap : alpha*s < d)
    (hI : pair Y I = s*count) (hB : pair Y B = d*count) :
    pair Y (fun i j k l => alpha*I i j k l-B i j k l) < 0 := by
  have he : (fun i j k l => alpha*I i j k l-B i j k l) =
      fun i j k l => alpha*I i j k l + (-1)*B i j k l := by
    funext i j k l; grind
  rw [he,pair_add,pair_scale,pair_scale,hI,hB]
  have h := OrderedRing.mul_pos (show 0 < d-alpha*s by grind) hcount
  grind

theorem no_sos_from_moment {r m n : Nat} (Y I B : Tensor R m n) (s d count alpha : R)
    (c : Fin r → Coeff R m n) (hs : ∀ i j k l, Y i j k l = Y i l k j) (hy : PSD Y)
    (hcount : 0 < count) (hgap : alpha*s < d)
    (hI : pair Y I = s*count) (hB : pair Y B = d*count) :
    ¬ (∀ i j k l, 2*(alpha*I i j k l-B i j k l) =
      vsum (fun h => gram (c h) i j k l + swapY (gram (c h)) i j k l)) := by
  intro hc
  have hn := moment_sos_nonneg Y (fun i j k l => alpha*I i j k l-B i j k l) c hs hy hc
  have hh := dual_gap Y I B s d count alpha hcount hgap hI hB
  grind

-- q=128, d=127, s=17, alpha=4: exact integer margin.
theorem fixed_gap : (4:Nat)*17 < 127 := by decide

theorem fixed_margin : (127:Nat)-4*17 = 59 := by decide

-- Finite-field algebra behind the cubic Sidon graph, in every field of
-- characteristic two. The trace and character orthogonality are analytic.
theorem sidon_cubic {F : Type} [Field F] (x y u v : F) (h2 : (2:F)=0)
    (hs : x+y=u+v) (hn : x+y≠0)
    (hc : x*x*x+y*y*y=u*u*u+v*v*v) :
    (x=u ∧ y=v) ∨ (x=v ∧ y=u) := by
  have h3 : (3:F)=1 := by grind
  have hh : (x+y)*(x+y)*(x+y)=x*x*x+y*y*y+3*x*y*(x+y) := by grind
  have hh' : (u+v)*(u+v)*(u+v)=u*u*u+v*v*v+3*u*v*(u+v) := by grind
  have hp : (x*y-u*v)*(x+y)=0 := by grind
  have he : x*y=u*v := by grind
  have hprod : (x-u)*(x-v)=0 := by grind
  have hx : x=u ∨ x=v := by grind
  grind

theorem cubic_shift {F : Type} [Field F] (x h : F) (h2 : (2:F)=0) :
    x*x*x+(x+h)*(x+h)*(x+h)=h*h*h+h*x*x+h*h*x := by
  grind

theorem walsh_root {F : Type} [Field F] (b h : F) (h2 : (2:F)=0)
    (hb : b≠0) (hh : h≠0) (he : b*h+b*b*h*h*h*h=0) : b*h*h*h=1 := by
  have hz : (b*h)*(1+b*h*h*h)=0 := by grind
  grind

#print axioms cauchy
#print axioms rectangle_product_bound
#print axioms pair_swap
#print axioms pair_sum
#print axioms moment_sos_nonneg
#print axioms dual_gap
#print axioms no_sos_from_moment
#print axioms fixed_gap
#print axioms fixed_margin
#print axioms sidon_cubic
#print axioms cubic_shift
#print axioms walsh_root
end RectangleGapCritic
