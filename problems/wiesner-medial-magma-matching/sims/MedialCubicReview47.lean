import MedialFiniteAgent47

namespace MedialCubicReview47
open MedialFinite47
universe u
set_option maxHeartbeats 3000000

/-- Integer form of weighted Cauchy, with all denominators cleared. -/
theorem crossProduct (N a b c d e f : Nat)
    (ha : N*a*a≤c*d) (hb : N*b*b≤e*f) : 2*N*a*b≤c*f+e*d := by
  have h := Nat.mul_le_mul ha hb
  have h1 : (N*a*a)*(N*b*b)=(N*a*b)*(N*a*b) := by grind
  have h2 : (c*d)*(e*f)=(c*f)*(e*d) := by grind
  rw [h1,h2] at h
  have h3 := two_mul_le_sq (c*f) (e*d)
  have h4 : (c*f+e*d)*(c*f+e*d) = (c*f)*(c*f)+(e*d)*(e*d)+2*(c*f)*(e*d) := by grind
  have hs : (2*N*a*b)*(2*N*a*b)≤(c*f+e*d)*(c*f+e*d) := by
    rw [h4]
    have he : (2*N*a*b)*(2*N*a*b)=4*((N*a*b)*(N*a*b)) := by grind
    rw [he]
    have h3' : 2*((c*f)*(e*d)) ≤ (c*f)*(c*f)+(e*d)*(e*d) := by simpa [Nat.mul_assoc] using h3
    have h4' : 2*(c*f)*(e*d)=2*((c*f)*(e*d)) := by grind
    rw [h4']
    omega
  exact Nat.mul_self_le_mul_self_iff.mp hs

theorem weightedCS {α : Type u} (A : List α) (N : Nat) (t w y : α → Nat)
    (h : ∀ a∈A, N*t a*t a≤w a*y a) :
    N*sumBy A t*sumBy A t≤sumBy A w*sumBy A y := by
  have hb := sumBy_mono A (f := fun a => sumBy A (fun b => 2*N*t a*t b))
    (g := fun a => sumBy A (fun b => w a*y b+w b*y a))
    (fun a ha => sumBy_mono A (fun b hb => crossProduct N (t a) (t b) (w a) (y a) (w b) (y b) (h a ha) (h b hb)))
  simp only [sumBy_add,sumBy_mul_left,sumBy_mul_right] at hb
  have hl : 2*N*sumBy A t*sumBy A t = 2*(N*sumBy A t*sumBy A t) := by grind
  rw [hl] at hb
  have hr : sumBy A w*sumBy A y+sumBy A w*sumBy A y=2*(sumBy A w*sumBy A y) := by omega
  rw [hr] at hb
  omega

section Magma
variable {α : Type u} [DecidableEq α]
variable (S : List α) (m : α → α → α)

def heavy (R : Nat) (a z : α) : Nat := if R<rowCount S m a z then 1 else 0

def heavyOwners (R : Nat) (z : α) : Nat := sumBy S (fun a => heavy S m R a z)

def heavyAt (R : Nat) (x z : α) : Nat := sumBy S (fun a => if m a x=z then heavy S m R a z else 0)

theorem uniqueHeavy (hs : ∀ x : α, x∈S) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (a b z : α)
    (ha : R<rowCount S m a z) (hb : R<rowCount S m b z) : a=b := by
  by_cases hab : a=b
  · exact hab
  · have h := hbound a b hab
    have hterm := sumBy_le_of_mem S (fun z => min (rowCount S m a z) (rowCount S m b z)) (hs z)
    unfold overlap at h
    omega

theorem heavyOwners_le_one (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (z : α) : heavyOwners S m R z≤1 := by
  let A := S.filter (fun a => decide (R<rowCount S m a z))
  have hlen : A.length=heavyOwners S m R z := by
    unfold heavyOwners heavy A
    rw [←sumBy_indicator]
    simp
  rw [←hlen]
  apply length_le_one_of_all_eq
  · exact List.Nodup.sublist List.filter_sublist hn
  · intro a ha b hb
    exact uniqueHeavy S m hs R hbound a b z (of_decide_eq_true (List.mem_filter.mp ha).2)
      (of_decide_eq_true (List.mem_filter.mp hb).2)

theorem heavyAt_le_owner (R : Nat) (x z : α) : heavyAt S m R x z≤heavyOwners S m R z := by
  unfold heavyAt heavyOwners
  apply sumBy_mono S
  intro a ha
  split <;> omega

theorem heavyAt_zero (hc : Commutative m) (R : Nat) (x z : α) (hz : rowCount S m x z=0) :
    heavyAt S m R x z=0 := by
  unfold heavyAt
  apply (sumBy_eq_zero_iff S _).mpr
  intro a ha
  by_cases h : m a x=z
  · have hpos : 0<rowCount S m x z := (countBy_pos_iff S (m x) z).mpr ⟨a,ha,(hc x a).trans h⟩
    omega
  · simp [h]

theorem heavyAt_noninj (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m) (hm : Medial m)
    (R : Nat) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (x : α) (hx : ¬RowInjective m x) : sumBy S (heavyAt S m R x)≤R := by
  have hb := sumBy_mono S (f := heavyAt S m R x)
    (g := fun z => if 0<rowCount S m x z then 1 else 0) (fun z hz => by
      by_cases h : 0<rowCount S m x z
      · simp only [h,if_true]
        exact Nat.le_trans (heavyAt_le_owner S m R x z) (heavyOwners_le_one S m hn hs R hbound z)
      · simp only [h,if_false]
        rw [heavyAt_zero S m hc R x z (by omega)]
        omega)
  have hlen : (S.filter (fun z => decide (0<rowCount S m x z))).length =
      sumBy S (fun z => if 0<rowCount S m x z then 1 else 0) := by
    rw [←sumBy_indicator]
    simp
  rw [←hlen] at hb
  exact Nat.le_trans hb (rowSupport_le S m hn hs hc hm R hrn hbound x hx)

theorem heavyColumnIdentity (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) (x : α) :
    sumBy S (fun a => heavy S m R a (m a x)) = sumBy S (heavyAt S m R x) := by
  unfold heavyAt
  rw [sumBy_swap]
  apply sumBy_congr S
  intro a ha
  have h := sumBy_eq_indicator S hn (m a x) (heavy S m R a)
  rw [if_pos (hs _)] at h
  rw [←h]
  apply sumBy_congr S
  intro z hz
  by_cases he : z=m a x
  · simp [he]
  · simp [he,Ne.symm he]

theorem heavyMassBound (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m) (hm : Medial m)
    (R : Nat) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    sumBy S (fun a => sumBy S (fun x => heavy S m R a (m a x))) ≤
      (noninjRows S m).length*R+sumBy S (heavyOwners S m R) := by
  let Q := noninjRows S m
  let J := injRows S m
  let H := sumBy S (heavyOwners S m R)
  let T := fun x => sumBy S (heavyAt S m R x)
  rw [sumBy_swap]
  have he : sumBy S (fun x => sumBy S (fun a => heavy S m R a (m a x)))=sumBy S T :=
    sumBy_congr S (fun x _ => heavyColumnIdentity S m hn hs R x)
  rw [he]
  have hpart : sumBy Q T+sumBy J T=sumBy S T := sumBy_filter_partition S (hasCollision S m) T
  rw [←hpart]
  have hQ : sumBy Q T≤Q.length*R := by
    have h := sumBy_mono Q (f := T) (g := fun _ => R) (fun x hx =>
      heavyAt_noninj S m hn hs hc hm R hrn hbound x ((mem_noninjRows S m hs x).mp hx))
    simpa only [sumBy_const] using h
  have hJ : sumBy J T≤J.length*H := by
    have h := sumBy_mono J (f := T) (g := fun _ => H) (fun x hx =>
      sumBy_mono S (fun z hz => heavyAt_le_owner S m R x z))
    simpa only [sumBy_const] using h
  have hj := injRows_length_le_one S m hn hs R hrn hbound
  change J.length≤1 at hj
  have hJ' : sumBy J T≤H := Nat.le_trans hJ (by simpa using Nat.mul_le_mul_right H hj)
  change sumBy Q T+sumBy J T≤Q.length*R+H
  omega

theorem heavyLossIdentity (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) :
    sumBy S (capMass S m R)+sumBy S (fun a => sumBy S (fun x => heavy S m R a (m a x))) =
      S.length*S.length+R*sumBy S (heavyOwners S m R) := by
  have hrow : ∀ a : α, capMass S m R a+sumBy S (fun x => heavy S m R a (m a x)) =
      S.length+R*sumBy S (heavy S m R a) := by
    intro a
    rw [←sumBy_fiber S S hn (m a) (fun _ _ => hs _) (heavy S m R a)]
    unfold capMass
    rw [←sumBy_add,←sumBy_mul_left,←rowCount_total S m hn hs a,←sumBy_add]
    apply sumBy_congr S
    intro z hz
    change min (rowCount S m a z) R+rowCount S m a z*heavy S m R a z =
      rowCount S m a z+R*heavy S m R a z
    unfold heavy
    by_cases h : R<rowCount S m a z
    · simp [h,Nat.min_eq_right (Nat.le_of_lt h),Nat.add_comm]
    · simp [h,Nat.min_eq_left (by omega : rowCount S m a z≤R)]
  rw [←sumBy_add]
  calc
    _ = sumBy S (fun a => S.length+R*sumBy S (heavy S m R a)) := sumBy_congr S (fun a _ => hrow a)
    _ = _ := by
      rw [sumBy_add,sumBy_const,sumBy_mul_left,sumBy_swap]
      rfl

theorem strongCappedMass (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m) (hm : Medial m)
    (R : Nat) (hR : 0<R) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    (noninjRows S m).length*(S.length-R)≤sumBy (noninjRows S m) (capMass S m R) := by
  let Q := noninjRows S m
  let J := injRows S m
  let H := sumBy S (heavyOwners S m R)
  let T := sumBy S (fun a => sumBy S (fun x => heavy S m R a (m a x)))
  let M := sumBy S (capMass S m R)
  let n := S.length
  have hT := heavyMassBound S m hn hs hc hm R hrn hbound
  change T≤Q.length*R+H at hT
  have hI := heavyLossIdentity S m hn hs R
  change M+T=n*n+R*H at hI
  have hRH : H≤R*H := by simpa using Nat.mul_le_mul_right H (show 1≤R by omega)
  have hM : n*n≤M+Q.length*R := by omega
  have hpart : Q.length+J.length=n := length_filter_partition S (hasCollision S m)
  have hpartM : sumBy Q (capMass S m R)+sumBy J (capMass S m R)=M := sumBy_filter_partition S (hasCollision S m) (capMass S m R)
  have hJ : sumBy J (capMass S m R)=J.length*n := by
    calc
      _ = sumBy J (fun _ => n) := sumBy_congr J (fun a ha => capMass_of_injective S m hn hs R hR a ((mem_injRows S m hs a).mp ha))
      _ = _ := sumBy_const J n
  rw [hJ] at hpartM
  have hnprod : n*n=Q.length*n+J.length*n := by
    rw [←Nat.add_mul,hpart]
  rw [hnprod] at hM
  change Q.length*(n-R)≤sumBy Q (capMass S m R)
  rw [Nat.mul_sub_left_distrib]
  omega

end Magma
end MedialCubicReview47

namespace MedialCubicReview47
open MedialFinite47
section Inverse
variable {α : Type u} [DecidableEq α]
variable (S : List α) (m : α → α → α)

def capGram (R : Nat) (a b : α) : Nat := sumBy S (fun z => capCount S m R a z*capCount S m R b z)

theorem capGram_raw (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) (a : α) :
    capGram S m R a a≤S.length+collisionCount S m a := by
  rw [collisionCount_eq_squares S m hn hs a]
  unfold capGram
  apply sumBy_mono S
  intro z hz
  exact Nat.mul_le_mul (Nat.min_le_left ..) (Nat.min_le_left ..)

theorem scaledDiagonal (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m) (hm : Medial m)
    (R : Nat) (hR : 0<R) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (a : α) (ha : ¬RowInjective m a) :
    S.length*capGram S m R a a≤S.length*R*R+(S.length+R)*collisionCount S m a := by
  let n := S.length
  let C := collisionCount S m a
  have h1 := Nat.mul_le_mul_left n (capGram_raw S m hn hs R a)
  change n*capGram S m R a a≤n*(n+C) at h1
  rw [Nat.mul_add] at h1
  have h2 := noninjCollisionBound S m hn hs hc hm R hrn hbound a ha
  change n*(n-R)≤R*C at h2
  have h3 : n*n=n*R+n*(n-R) := by
    rw [←Nat.mul_add]; congr 1; omega
  have h4 : n*R≤n*R*R := by simpa using Nat.mul_le_mul_left (n*R) (show 1≤R by omega)
  change n*capGram S m R a a≤n*R*R+(n+R)*C
  rw [Nat.add_mul]
  omega

theorem capInner_offdiag_k (R k : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (a b : α) (hab : a≠b) :
    capGram S m k a b≤k*R := by
  have hpt : ∀ z ∈ S, capCount S m k a z*capCount S m k b z ≤
      k*min (rowCount S m a z) (rowCount S m b z) := by
    intro z hz
    unfold capCount
    by_cases h : rowCount S m a z≤rowCount S m b z
    · rw [Nat.min_eq_left h]
      have h := Nat.mul_le_mul (Nat.min_le_left (rowCount S m a z) k) (Nat.min_le_right (rowCount S m b z) k)
      simpa [Nat.mul_comm] using h
    · rw [Nat.min_eq_right (by omega : rowCount S m b z≤rowCount S m a z)]
      exact Nat.mul_le_mul (Nat.min_le_right ..) (Nat.min_le_left ..)
  have h := sumBy_mono S hpt
  rw [sumBy_mul_left] at h
  exact Nat.le_trans h (Nat.mul_le_mul_left k (hbound a b hab))

/-- Weighted Gram expansion, keeping the diagonal estimate separate. -/
theorem localInversePacking (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m) (hm : Medial m)
    (R k : Nat) (hk : k≤R) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (N K D : Nat) (w : α → Nat) (x y : α) (hxy : x≠y)
    (hw : ∀ a∈equalizer S m x y, w a*collisionCount S m a=D)
    (hdiag : ∀ a∈equalizer S m x y, N*capGram S m k a a≤N*k*R+K*collisionCount S m a) :
    N*sumBy (equalizer S m x y) (fun a => w a*capMass S m k a)*
      sumBy (equalizer S m x y) (fun a => w a*capMass S m k a) ≤
      sumBy (equalizer S m x y) w*(N*k*R*R*sumBy (equalizer S m x y) w+R*K*D) := by
  let A := equalizer S m x y
  let c := capCount S m k
  let t := capMass S m k
  let W := sumBy A w
  let T := sumBy A (fun a => w a*t a)
  let F : α → Nat := fun z => sumBy A (fun a => w a*c a z)
  have hnA : A.Nodup := List.Nodup.sublist List.filter_sublist hn
  have hsum : sumBy S F=T := by
    unfold F T t capMass
    rw [sumBy_swap S A (fun z a => w a*c a z)]
    simp only [sumBy_mul_left]
    rfl
  have hcs := cauchy_support S F
  have hsupp := commonSupport_le S m hn hs hc hm R hrn hbound x y hxy A (fun _ h => h) w
  have hsub : (S.filter (fun z => decide (0<F z))) ⊆
      (S.filter (fun z => decide (0<sumBy A (fun a => w a*capCount S m R a z)))) := by
    intro z hz
    have H := List.mem_filter.mp hz
    apply List.mem_filter.mpr
    refine ⟨H.1,decide_eq_true ?_⟩
    have hp : 0<F z := of_decide_eq_true H.2
    have hle : F z≤sumBy A (fun a => w a*capCount S m R a z) := by
      apply sumBy_mono A
      intro a ha
      apply Nat.mul_le_mul_left
      exact Nat.le_min.mpr ⟨Nat.min_le_left ..,Nat.le_trans (Nat.min_le_right ..) hk⟩
    omega
  have hsupp' := Nat.le_trans (List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist hn) hsub) hsupp
  rw [hsum] at hcs
  have hcs' := Nat.le_trans hcs (Nat.mul_le_mul_right (sumBy S (fun z => F z*F z)) hsupp')
  have hsq : sumBy S (fun z => F z*F z) =
      sumBy A (fun a => sumBy A (fun b => w a*w b*capGram S m k a b)) := by
    calc
      _ = sumBy S (fun z => sumBy A (fun a => sumBy A (fun b => (w a*c a z)*(w b*c b z)))) := by
        apply sumBy_congr S
        intro z hz
        simp only [sumBy_mul_left,sumBy_mul_right,F]
      _ = sumBy A (fun a => sumBy S (fun z => sumBy A (fun b => (w a*c a z)*(w b*c b z)))) := sumBy_swap S A _
      _ = _ := by
        apply sumBy_congr A
        intro a ha
        rw [sumBy_swap S A (fun z b => (w a*c a z)*(w b*c b z))]
        apply sumBy_congr A
        intro b hb
        unfold capGram
        rw [←sumBy_mul_left]
        apply sumBy_congr S
        intro z hz
        dsimp [c]
        grind
  have hG : ∀ a∈A, ∀ b∈A, N*capGram S m k a b≤N*k*R+(if b=a then K*collisionCount S m a else 0) := by
    intro a ha b hb
    by_cases h : b=a
    · subst b; simpa using hdiag a ha
    · have h' := Nat.mul_le_mul_left N (capInner_offdiag_k S m R k hbound a b (Ne.symm h))
      simpa [capGram,h,Nat.mul_assoc] using h'
  have hGsum := sumBy_mono A
    (f := fun a => sumBy A (fun b => w a*w b*(N*capGram S m k a b)))
    (g := fun a => sumBy A (fun b => w a*w b*(N*k*R+(if b=a then K*collisionCount S m a else 0))))
    (fun a ha => sumBy_mono A (fun b hb => Nat.mul_le_mul_left _ (hG a ha b hb)))
  have hleft : sumBy A (fun a => sumBy A (fun b => w a*w b*(N*capGram S m k a b))) =
      N*sumBy S (fun z => F z*F z) := by
    rw [hsq,←sumBy_mul_left]
    apply sumBy_congr A
    intro a ha
    rw [←sumBy_mul_left]
    apply sumBy_congr A
    intro b hb
    grind
  have hright : sumBy A (fun a => sumBy A (fun b => w a*w b*(N*k*R+(if b=a then K*collisionCount S m a else 0)))) =
      N*k*R*W*W+K*D*W := by
    calc
      _ = sumBy A (fun a => N*k*R*(w a*W)+K*D*w a) := by
        apply sumBy_congr A
        intro a ha
        calc
          _ = sumBy A (fun b => N*k*R*(w a*w b)+(if b=a then K*D*w a else 0)) := by
            apply sumBy_congr A
            intro b hb
            by_cases h : b=a
            · subst b
              simp only [ite_true]
              have H := hw a ha
              calc
                _ = N*k*R*(w a*w a)+K*(w a*collisionCount S m a)*w a := by grind
                _ = _ := by rw [H]
            · simp [h]; grind
          _ = _ := by
            rw [sumBy_add,sumBy_mul_left,sumBy_mul_left,sumBy_eq_indicator A hnA a _]
            simp [ha,W]
      _ = _ := by
        rw [sumBy_add,sumBy_mul_left,sumBy_mul_right,sumBy_mul_left]
        change N*k*R*(W*W)+K*D*W=N*k*R*W*W+K*D*W
        grind
  rw [hleft,hright] at hGsum
  have H := Nat.mul_le_mul_left N hcs'
  have H' := Nat.mul_le_mul_left R hGsum
  have hL : N*(T*T)=N*T*T := by grind
  have hM : N*(R*sumBy S (fun z => F z*F z))=R*(N*sumBy S (fun z => F z*F z)) := by grind
  rw [hL,hM] at H
  change N*T*T≤W*(N*k*R*R*W+R*K*D)
  have hR : R*(N*k*R*W*W+K*D*W)=W*(N*k*R*R*W+R*K*D) := by grind
  rw [hR] at H'
  exact Nat.le_trans H H'

/-- Exact incidence totals for inverse collision weights. -/
theorem inverseTotals (hs : ∀ x : α, x∈S) (D : Nat) (w t : α → Nat)
    (hw : ∀ a∈noninjRows S m, w a*collisionCount S m a=D)
    (hzero : ∀ a∈injRows S m, w a=0) :
    sumBy S (fun x => sumBy S (fun y => if y≠x then sumBy (equalizer S m x y) (fun a => w a*t a) else 0))=
      D*sumBy (noninjRows S m) t := by
  rw [←weightedCollisionIdentity S m (fun a => w a*t a)]
  let Q := noninjRows S m
  let J := injRows S m
  let f := fun a => w a*t a*collisionCount S m a
  have hp : sumBy Q f+sumBy J f=sumBy S f := sumBy_filter_partition S (hasCollision S m) f
  change sumBy S f=D*sumBy Q t
  rw [←hp]
  have hQ : sumBy Q f=D*sumBy Q t := by
    rw [←sumBy_mul_left]
    apply sumBy_congr Q
    intro a ha
    change w a*t a*collisionCount S m a=D*t a
    rw [show w a*t a*collisionCount S m a=(w a*collisionCount S m a)*t a by grind,hw a ha]
  have hJ : sumBy J f=0 := by
    apply (sumBy_eq_zero_iff J f).mpr
    intro a ha
    simp [f,hzero a ha]
  rw [hQ,hJ,Nat.add_zero]

end Inverse
end MedialCubicReview47

namespace MedialCubicReview47
open MedialFinite47
section Global
variable {α : Type u} [DecidableEq α]
variable (S : List α) (m : α → α → α)

/-- The normalized bound from arbitrary collision-diagonal constants. -/
theorem capEnvelope (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R k : Nat) (hk : k≤R) (hR : 0<R) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (N K : Nat)
    (hdiag : ∀ a, ¬RowInjective m a → N*capGram S m k a a≤N*k*R+K*collisionCount S m a) :
    N*sumBy (noninjRows S m) (capMass S m k)*sumBy (noninjRows S m) (capMass S m k)≤
      (noninjRows S m).length*(noninjRows S m).length*(N*k*R*R+R*K*S.length) := by
  let n := S.length
  let Q := noninjRows S m
  let q := Q.length
  let C := collisionCount S m
  let t := capMass S m k
  let M := sumBy Q t
  have hq : n-1≤q := noninjRows_length_ge S m hn hs R hrn hbound
  have hqpos : 0<q := by omega
  have hC : ∀ a∈Q, 0<C a := by
    intro a ha
    have hb := noninjCollisionBound S m hn hs hc hm R hrn hbound a ((mem_noninjRows S m hs a).mp ha)
    change n*(n-R)≤R*C a at hb
    have hpos : 0<n*(n-R) := Nat.mul_pos (by omega) (by omega)
    by_cases h : C a=0
    · simp [h] at hb; omega
    · omega
  obtain ⟨D,hD,hdiv⟩ := commonMultiple Q C hC
  let w := fun a => if a∈Q then D/C a else 0
  have hw : ∀ a∈Q, w a*C a=D := by
    intro a ha
    simp only [w,if_pos ha]
    exact Nat.div_mul_cancel (hdiv a ha)
  have hwzero : ∀ a∈injRows S m, w a=0 := by
    intro a ha
    have hni := (mem_injRows S m hs a).mp ha
    have hnot : a∉Q := fun h => ((mem_noninjRows S m hs a).mp h) hni
    simp [w,hnot]
  let W : α → α → Nat := fun x y => if y≠x then sumBy (equalizer S m x y) w else 0
  let T : α → α → Nat := fun x y => if y≠x then sumBy (equalizer S m x y) (fun a => w a*t a) else 0
  let Y : α → α → Nat := fun x y => if y≠x then N*k*R*R*W x y+R*K*D else 0
  have hloc : ∀ x y, N*T x y*T x y≤W x y*Y x y := by
    intro x y
    by_cases hxy : y=x
    · simp [T,W,Y,hxy]
    · simp only [T,W,Y,if_pos hxy]
      have hA : ∀ a∈equalizer S m x y, ¬RowInjective m a := by
        intro a ha hInj
        have he := ((mem_equalizer S m a x y).mp ha).2
        exact (Ne.symm hxy) (hInj x y he)
      exact localInversePacking S m hn hs hc hm R k hk hrn hbound N K D w x y (Ne.symm hxy)
        (fun a ha => hw a ((mem_noninjRows S m hs a).mpr (hA a ha))) (fun a ha => hdiag a (hA a ha))
  have hrow : ∀ x∈S, N*sumBy S (T x)*sumBy S (T x)≤sumBy S (W x)*sumBy S (Y x) :=
    fun x hx => weightedCS S N (T x) (W x) (Y x) (fun y hy => hloc x y)
  have hglobal := weightedCS S N (fun x => sumBy S (T x)) (fun x => sumBy S (W x)) (fun x => sumBy S (Y x)) hrow
  have hT : sumBy S (fun x => sumBy S (T x))=D*M := inverseTotals S m hs D w t hw hwzero
  have hW : sumBy S (fun x => sumBy S (W x))=D*q := by
    have h := inverseTotals S m hs D w (fun _ => 1) hw hwzero
    simp only [Nat.mul_one,sumBy_const] at h
    exact h
  have hY : sumBy S (fun x => sumBy S (Y x))=N*k*R*R*(D*q)+n*(n-1)*(R*K*D) := by
    have hp : ∀ x y, Y x y=N*k*R*R*W x y+(if y≠x then R*K*D else 0) := by
      intro x y
      by_cases h : y=x <;> simp [Y,W,h]
    calc
      _ = sumBy S (fun x => sumBy S (fun y => N*k*R*R*W x y+(if y≠x then R*K*D else 0))) := by
        apply sumBy_congr S; intro x hx
        apply sumBy_congr S; intro y hy
        exact hp x y
      _ = _ := by
        simp only [sumBy_add,sumBy_mul_left]
        rw [hW,sumBy_offdiag_const S hn]
  rw [hT,hW,hY] at hglobal
  have hL : N*(D*M)*(D*M)=(D*D)*(N*M*M) := by grind
  have hR' : D*q*(N*k*R*R*(D*q)+n*(n-1)*(R*K*D))=
      (D*D)*(q*(N*k*R*R*q+R*K*n*(n-1))) := by grind
  rw [hL,hR'] at hglobal
  have hcancel := Nat.le_of_mul_le_mul_left hglobal (Nat.mul_pos hD hD)
  have hqq := Nat.mul_le_mul_left (R*K*n) hq
  have hup := Nat.mul_le_mul_left q (Nat.add_le_add_left hqq (N*k*R*R*q))
  have hupR : q*(N*k*R*R*q+R*K*n*q)=(q*q)*(N*k*R*R+R*K*n) := by grind
  rw [hupR] at hup
  exact Nat.le_trans hcancel hup

theorem inverseBound (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R : Nat) (hR : 0<R) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (N K : Nat)
    (hdiag : ∀ a, ¬RowInjective m a → N*capGram S m R a a≤N*R*R+K*collisionCount S m a) :
    N*(S.length-R)*(S.length-R)≤N*R*R*R+R*K*S.length := by
  let n := S.length
  let Q := noninjRows S m
  let q := Q.length
  let M := sumBy Q (capMass S m R)
  have hq : n-1≤q := noninjRows_length_ge S m hn hs R hrn hbound
  have hqpos : 0<q := by omega
  have hcap := capEnvelope S m hn hs hn2 hc hm R R (by omega) hR hrn hbound N K hdiag
  change N*M*M≤q*q*(N*R*R*R+R*K*n) at hcap
  have hmass := strongCappedMass S m hn hs hc hm R hR hrn hbound
  change q*(n-R)≤M at hmass
  have hmass2 := Nat.mul_le_mul_left N (Nat.mul_le_mul hmass hmass)
  have hmassL : N*(q*(n-R)*(q*(n-R)))=(q*q)*(N*(n-R)*(n-R)) := by grind
  have hmassR : N*(M*M)=N*M*M := by grind
  rw [hmassL,hmassR] at hmass2
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans hmass2 hcap) (Nat.mul_pos hqpos hqpos)

theorem cubicRearrange (n R : Nat) (hrn : R≤n)
    (h : (n-R)*(n-R)≤R*R*R+n*R+R*R) : n*n≤R*R*R+3*n*R := by
  have he : n=R+(n-R) := by omega
  have h1 : n*n=R*R+2*R*(n-R)+(n-R)*(n-R) := by
    calc
      n*n = (R+(n-R))*(R+(n-R)) := congrArg (fun x => x*x) he
      _ = _ := by grind
  have h2 : n*R=R*R+R*(n-R) := by
    calc
      n*R = (R+(n-R))*R := congrArg (·*R) he
      _ = _ := by grind
  have h3 : 3*n*R=3*(n*R) := by grind
  have h4 : 2*R*(n-R)=2*(R*(n-R)) := by grind
  rw [h3]
  rw [h4] at h1
  omega

theorem generalMedialCubic (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R : Nat) (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    S.length*S.length≤R*R*R+3*S.length*R := by
  have hR := overlapBound_pos S m hn hs hc R hn2 hbound
  let n := S.length
  by_cases hrn : R<n
  · have H := inverseBound S m hn hs hn2 hc hm R hR hrn hbound n (n+R)
      (fun a ha => scaledDiagonal S m hn hs hc hm R hR hrn hbound a ha)
    change n*(n-R)*(n-R)≤n*R*R*R+R*(n+R)*n at H
    have hl : n*(n-R)*(n-R)=n*((n-R)*(n-R)) := by grind
    have hr : n*R*R*R+R*(n+R)*n=n*(R*R*R+n*R+R*R) := by grind
    rw [hl,hr] at H
    exact cubicRearrange n R (by omega) (Nat.le_of_mul_le_mul_left H (by omega))
  · have h : n≤R := by omega
    have hsq := Nat.mul_le_mul h h
    have hcube : R*R≤R*R*R := by simpa using Nat.mul_le_mul_left (R*R) (show 1≤R by omega)
    change n*n≤R*R*R+3*n*R
    omega

theorem generalMedialCubicFromMatchings (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (r : Nat)
    (hbound : ∀ a b, a≠b → ∀ P : List (α×α),
      (P.map Prod.fst).Nodup → (P.map Prod.snd).Nodup →
      (∀ p∈P, p.1≠b ∧ p.2≠a ∧ m a p.1=m b p.2) → P.length≤r) :
    S.length*S.length≤(r+1)*(r+1)*(r+1)+3*S.length*(r+1) :=
  generalMedialCubic S m hn hs hn2 hc hm (r+1) (overlapBoundFromMatchings S m hn hs hc r hbound)

#print axioms weightedCS
#print axioms heavyMassBound
#print axioms heavyLossIdentity
#print axioms strongCappedMass
#print axioms localInversePacking
#print axioms inverseTotals
#print axioms inverseBound
#print axioms generalMedialCubic
#print axioms generalMedialCubicFromMatchings
end Global
end MedialCubicReview47

namespace MedialCubicReview47
open MedialFinite47
section ArbitraryCap
variable {α : Type u} [DecidableEq α]
variable (S : List α) (m : α → α → α)

theorem scaledDiagonal_k (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m) (hm : Medial m)
    (R k : Nat) (hk : 0<k) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (a : α) (ha : ¬RowInjective m a) :
    S.length*capGram S m k a a≤S.length*k*R+(S.length+R)*collisionCount S m a := by
  let n := S.length
  let C := collisionCount S m a
  have h1 := Nat.mul_le_mul_left n (capGram_raw S m hn hs k a)
  change n*capGram S m k a a≤n*(n+C) at h1
  rw [Nat.mul_add] at h1
  have h2 := noninjCollisionBound S m hn hs hc hm R hrn hbound a ha
  change n*(n-R)≤R*C at h2
  have h3 : n*n=n*R+n*(n-R) := by
    rw [←Nat.mul_add]; congr 1; omega
  have h4 : n*R≤n*k*R := by
    have H := Nat.mul_le_mul_right R (Nat.mul_le_mul_left n (show 1≤k by omega))
    simpa using H
  change n*capGram S m k a a≤n*k*R+(n+R)*C
  rw [Nat.add_mul]
  omega

theorem arbitraryCapEnvelope (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R k : Nat) (hk : 0<k) (hkR : k≤R) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    sumBy (noninjRows S m) (capMass S m k)*sumBy (noninjRows S m) (capMass S m k)≤
      (noninjRows S m).length*(noninjRows S m).length*(k*R*R+R*S.length+R*R) := by
  let n := S.length
  let q := (noninjRows S m).length
  let M := sumBy (noninjRows S m) (capMass S m k)
  have H := capEnvelope S m hn hs hn2 hc hm R k hkR (by omega) hrn hbound n (n+R)
    (fun a ha => scaledDiagonal_k S m hn hs hc hm R k hk hrn hbound a ha)
  change n*M*M≤q*q*(n*k*R*R+R*(n+R)*n) at H
  have hl : n*M*M=n*(M*M) := by grind
  have hr : q*q*(n*k*R*R+R*(n+R)*n)=n*(q*q*(k*R*R+R*n+R*R)) := by grind
  rw [hl,hr] at H
  exact Nat.le_of_mul_le_mul_left H (by omega)

theorem arbitraryCapEnvelopeStrong (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R k : Nat) (hkR : k≤R) (hkrn : S.length≤k*R) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    sumBy (noninjRows S m) (capMass S m k)*sumBy (noninjRows S m) (capMass S m k)≤
      (noninjRows S m).length*(noninjRows S m).length*(k*R*R+R*S.length) := by
  have hR := overlapBound_pos S m hn hs hc R hn2 hbound
  have H := capEnvelope S m hn hs hn2 hc hm R k hkR hR hrn hbound 1 1 (fun a ha => by
    have H := capGram_raw S m hn hs k a
    simp only [Nat.one_mul]
    have he : k*R+collisionCount S m a≥S.length+collisionCount S m a := by omega
    exact Nat.le_trans H he)
  simpa only [Nat.one_mul,Nat.mul_one] using H

theorem generalMedialCubicStrong (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R : Nat) (hR2 : S.length≤R*R)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    S.length*S.length+R*R≤R*R*R+3*S.length*R := by
  let n := S.length
  have hR := overlapBound_pos S m hn hs hc R hn2 hbound
  by_cases hrn : R<n
  · have H := inverseBound S m hn hs hn2 hc hm R hR hrn hbound 1 1 (fun a ha => by
      have H := capGram_raw S m hn hs R a
      simp only [Nat.one_mul]
      omega)
    simp only [Nat.one_mul,Nat.mul_one] at H
    change (n-R)*(n-R)≤R*R*R+R*n at H
    have he : n=R+(n-R) := by omega
    have h1 : n*n=R*R+2*(R*(n-R))+(n-R)*(n-R) := by
      calc
        n*n = (R+(n-R))*(R+(n-R)) := congrArg (fun x => x*x) he
        _ = _ := by grind
    have h2 : n*R=R*R+R*(n-R) := by
      calc
        n*R = (R+(n-R))*R := congrArg (·*R) he
        _ = _ := by grind
    have h3 : 3*n*R=3*(n*R) := by grind
    rw [h3]
    have h4 : R*n=n*R := Nat.mul_comm ..
    rw [h4] at H
    change n*n+R*R≤R*R*R+3*(n*R)
    omega
  · have hnR : n≤R := by omega
    have h2R : 2≤R := by omega
    have hsq := Nat.mul_le_mul hnR hnR
    have hcube := Nat.mul_le_mul_left (R*R) h2R
    have he : R*R*2=2*(R*R) := by grind
    rw [he] at hcube
    change n*n+R*R≤R*R*R+3*n*R
    omega

#print axioms arbitraryCapEnvelope
#print axioms arbitraryCapEnvelopeStrong
#print axioms generalMedialCubicStrong
end ArbitraryCap
end MedialCubicReview47

namespace MedialCubicReview47
open MedialFinite47

theorem sumBy_two_le {α : Type u} [DecidableEq α] (A : List α) (hn : A.Nodup)
    (x y : α) (hx : x∈A) (hy : y∈A) (hxy : x≠y) (f : α → Nat) : f x+f y≤sumBy A f := by
  have h1 := sumBy_eq_indicator A hn x f
  have h2 := sumBy_eq_indicator A hn y f
  rw [if_pos hx] at h1
  rw [if_pos hy] at h2
  rw [←h1,←h2,←sumBy_add]
  apply sumBy_mono A
  intro z hz
  by_cases h : z=x
  · subst z; simp [hxy]
  · by_cases h' : z=y <;> simp [h,h',Ne.symm hxy]

section CrossThreshold
variable {α : Type u} [DecidableEq α]
variable (S : List α) (m : α → α → α)

def high (R : Nat) (a z : α) : Nat := if R<2*rowCount S m a z then 1 else 0

def highDegree (R : Nat) (z : α) : Nat := sumBy S (fun a => high S m R a z)

def mediumDegree (k : Nat) (z : α) : Nat := sumBy S (fun a => heavy S m k a z)

def highOccurrence (R : Nat) (z : α) : Nat := sumBy S (fun a => rowCount S m a z*high S m R a z)

def truncLoss (R : Nat) (z : α) : Nat := sumBy S (fun a => rowCount S m a z-capCount S m R a z)

def crossByColor (R k : Nat) (z : α) : Nat :=
  sumBy S (fun a => sumBy S (fun x => if m a x=z then high S m R a z*heavy S m k x z else 0))

def crossCells (R k : Nat) : Nat := sumBy S (crossByColor S m R k)

def highMass (R : Nat) : Nat := sumBy S (highOccurrence S m R)

theorem highPairUnique (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (a b z v : α) (hzv : z≠v)
    (ha : R<2*rowCount S m a z) (ha' : R<2*rowCount S m a v)
    (hb : R<2*rowCount S m b z) (hb' : R<2*rowCount S m b v) : a=b := by
  by_cases hab : a=b
  · exact hab
  · have H := hbound a b hab
    have H2 := sumBy_two_le S hn z v (hs z) (hs v) hzv (fun w => min (rowCount S m a w) (rowCount S m b w))
    unfold overlap at H
    omega

theorem highPairCount (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (z v : α) (hzv : z≠v) :
    sumBy S (fun a => high S m R a z*high S m R a v)≤1 := by
  let A := S.filter (fun a => decide (R<2*rowCount S m a z ∧ R<2*rowCount S m a v))
  have he : A.length=sumBy S (fun a => high S m R a z*high S m R a v) := by
    unfold A
    rw [←sumBy_indicator]
    apply sumBy_congr S
    intro a ha
    unfold high
    by_cases h1 : R<2*rowCount S m a z <;> by_cases h2 : R<2*rowCount S m a v <;> simp [h1,h2]
  rw [←he]
  apply length_le_one_of_all_eq
  · exact List.Nodup.sublist List.filter_sublist hn
  · intro a ha b hb
    have Ha := of_decide_eq_true (List.mem_filter.mp ha).2
    have Hb := of_decide_eq_true (List.mem_filter.mp hb).2
    exact highPairUnique S m hn hs R hbound a b z v hzv Ha.1 Ha.2 Hb.1 Hb.2

theorem highIncidenceSquare (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (U : List α) (hnU : U.Nodup) :
    sumBy U (highDegree S m R)*sumBy U (highDegree S m R)≤
      S.length*(sumBy U (highDegree S m R)+U.length*(U.length-1)) := by
  let f := fun a => sumBy U (high S m R a)
  let I := sumBy U (highDegree S m R)
  have hsI : sumBy S f=I := by unfold f I highDegree; rw [sumBy_swap]
  have hcs := cauchy S f
  rw [hsI] at hcs
  have hsq : sumBy S (fun a => f a*f a) = sumBy U (fun z => sumBy U (fun v => sumBy S (fun a => high S m R a z*high S m R a v))) := by
    calc
      _ = sumBy S (fun a => sumBy U (fun z => sumBy U (fun v => high S m R a z*high S m R a v))) := by
        simp only [f,sumBy_mul_left,sumBy_mul_right]
      _ = sumBy U (fun z => sumBy S (fun a => sumBy U (fun v => high S m R a z*high S m R a v))) := sumBy_swap S U _
      _ = _ := by
        apply sumBy_congr U
        intro z hz
        rw [sumBy_swap]
  rw [hsq] at hcs
  let G := fun z v => sumBy S (fun a => high S m R a z*high S m R a v)
  have hd := sumBy_offdiag U hnU G
  have hdiag : sumBy U (fun z => G z z)=I := by
    unfold I highDegree
    apply sumBy_congr U
    intro z hz
    unfold G
    apply sumBy_congr S
    intro a ha
    unfold high
    split <;> simp
  have hoff := sumBy_mono U (f := fun z => sumBy U (fun v => if v≠z then G z v else 0))
    (g := fun z => sumBy U (fun v => if v≠z then 1 else 0)) (fun z hz => sumBy_mono U (fun v hv => by
      by_cases h : v=z
      · simp [h]
      · simpa [h,G] using highPairCount S m hn hs R hbound z v (Ne.symm h)))
  rw [sumBy_offdiag_const U hnU 1,Nat.mul_one] at hoff
  rw [hdiag] at hd
  change sumBy U (fun z => sumBy U (G z))=I+sumBy U (fun z => sumBy U (fun v => if v≠z then G z v else 0)) at hd
  have hB : sumBy U (fun z => sumBy U (G z))≤I+U.length*(U.length-1) := by omega
  exact Nat.le_trans hcs (Nat.mul_le_mul_left S.length hB)

theorem incidenceLinear (n I u p : Nat) (hp : n≤p*p)
    (h : I*I≤n*(I+u*(u-1))) : I≤n+p*u := by
  by_cases H : I≤n+p*u
  · exact H
  · have hI : n≤I := by omega
    have hpos : p*u<I-n := by omega
    have h1 : I*I=n*I+I*(I-n) := by
      have he : I=n+(I-n) := by omega
      calc
        I*I = I*(n+(I-n)) := congrArg (I*·) he
        _ = _ := by grind
    rw [Nat.mul_add,h1] at h
    have h2 : I*(I-n)≤n*(u*(u-1)) := by omega
    have h3 : n*(u*(u-1))≤(p*u)*(p*u) := by
      have H1 := Nat.mul_le_mul_left u (show u-1≤u by omega)
      have H2 := Nat.mul_le_mul hp H1
      have H3 : p*p*(u*u)=(p*u)*(p*u) := by grind
      rw [H3] at H2
      exact H2
    have h4 : p*u<I := by omega
    have h5 : (p*u)*(p*u)<I*(I-n) := by
      have H1 := Nat.mul_le_mul_right (p*u) (Nat.le_of_lt h4)
      have H2 := Nat.mul_lt_mul_of_pos_left hpos (show 0<I by omega)
      exact Nat.lt_of_le_of_lt H1 H2
    omega

theorem highIncidenceLinear (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (U : List α) (hnU : U.Nodup) (p : Nat) (hp : S.length≤p*p) :
    sumBy U (highDegree S m R)≤S.length+p*U.length :=
  incidenceLinear S.length _ U.length p hp (highIncidenceSquare S m hn hs R hbound U hnU)

theorem totalHighIncidence (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) :
    R*sumBy S (highDegree S m R)≤2*(S.length*S.length) := by
  unfold highDegree
  rw [sumBy_swap,←sumBy_mul_left]
  have H := sumBy_mono S (f := fun a => R*sumBy S (high S m R a))
    (g := fun _ => 2*S.length) (fun a ha => by
      rw [←sumBy_mul_left,←rowCount_total S m hn hs a,←sumBy_mul_left]
      apply sumBy_mono S
      intro z hz
      unfold high
      split <;> omega)
  rw [sumBy_const] at H
  have he : S.length*(2*S.length)=2*(S.length*S.length) := by grind
  rwa [he] at H

theorem totalMediumIncidence (hn : S.Nodup) (hs : ∀ x : α, x∈S) (k : Nat) :
    k*sumBy S (mediumDegree S m k)≤S.length*S.length := by
  unfold mediumDegree
  rw [sumBy_swap,←sumBy_mul_left]
  have H := sumBy_mono S (f := fun a => k*sumBy S (heavy S m k a))
    (g := fun _ => S.length) (fun a ha => by
      rw [←sumBy_mul_left,←rowCount_total S m hn hs a]
      apply sumBy_mono S
      intro z hz
      unfold heavy
      split <;> omega)
  simpa only [sumBy_const] using H

theorem totalLossBound (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m) (hm : Medial m)
    (R : Nat) (hR : 0<R) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    sumBy S (truncLoss S m R)≤S.length*R := by
  have he : sumBy S (truncLoss S m R)+sumBy S (capMass S m R)=S.length*S.length := by
    unfold truncLoss capMass
    rw [sumBy_swap,←sumBy_add]
    calc
      _ = sumBy S (fun a => sumBy S (rowCount S m a)) := by
        apply sumBy_congr S; intro a ha
        rw [←sumBy_add]
        apply sumBy_congr S; intro z hz
        have H := Nat.min_le_left (rowCount S m a z) R
        change rowCount S m a z-min (rowCount S m a z) R+min (rowCount S m a z) R=rowCount S m a z
        omega
      _ = S.length*S.length := by
        simp only [rowCount_total S m hn hs,sumBy_const]
  have hT := heavyMassBound S m hn hs hc hm R hrn hbound
  have hI := heavyLossIdentity S m hn hs R
  have hH : sumBy S (heavyOwners S m R)≤R*sumBy S (heavyOwners S m R) := by
    simpa using Nat.mul_le_mul_right (sumBy S (heavyOwners S m R)) (show 1≤R by omega)
  have hq : (noninjRows S m).length≤S.length := List.length_filter_le ..
  have hqr := Nat.mul_le_mul_right R hq
  omega

theorem crossColor_degrees (R k : Nat) (z : α) :
    crossByColor S m R k z≤highDegree S m R z*mediumDegree S m k z := by
  unfold crossByColor highDegree mediumDegree
  have H := sumBy_mono S (f := fun a => sumBy S (fun x => if m a x=z then high S m R a z*heavy S m k x z else 0))
    (g := fun a => sumBy S (fun x => high S m R a z*heavy S m k x z))
    (fun a ha => sumBy_mono S (fun x hx => by split <;> omega))
  simp only [sumBy_mul_left,sumBy_mul_right] at H
  exact H

theorem crossColor_highMass (R k : Nat) (z : α) :
    crossByColor S m R k z≤highOccurrence S m R z := by
  unfold crossByColor highOccurrence
  apply sumBy_mono S
  intro a ha
  have H := sumBy_mono S (f := fun x => if m a x=z then high S m R a z*heavy S m k x z else 0)
    (g := fun x => (if m a x=z then 1 else 0)*high S m R a z) (fun x hx => by
      by_cases h : m a x=z
      · simp only [h,ite_true,Nat.one_mul]
        have h1 : heavy S m k x z≤1 := by unfold heavy; split <;> omega
        simpa using Nat.mul_le_mul_left (high S m R a z) h1
      · simp [h])
  rw [sumBy_mul_right] at H
  exact H

theorem highMassColorBound (R : Nat) (z : α) :
    highOccurrence S m R z≤R*highDegree S m R z+truncLoss S m R z := by
  unfold highOccurrence highDegree truncLoss
  rw [←sumBy_mul_left,←sumBy_add]
  apply sumBy_mono S
  intro a ha
  unfold high capCount
  by_cases h : R<2*rowCount S m a z
  · simp only [h,ite_true,Nat.mul_one]
    have he := Nat.min_le_right (rowCount S m a z) R
    omega
  · simp [h]

theorem filteredSum_le {β : Type v} (A : List β) (p : β → Bool) (f : β → Nat) :
    sumBy (A.filter p) f≤sumBy A f := by
  rw [sumBy_filter]
  apply sumBy_mono A
  intro a ha
  split <;> omega

theorem crossThresholdBound (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m) (hm : Medial m)
    (R : Nat) (hR : 0<R) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (k s p : Nat) (hp : S.length≤p*p) :
    k*s*crossCells S m R k≤s*s*(S.length*S.length)+2*k*p*(S.length*S.length)+2*k*s*S.length*R := by
  let n := S.length
  let d := highDegree S m R
  let e := mediumDegree S m k
  let f := crossByColor S m R k
  let P := fun z => decide (s≤d z)
  let U := S.filter P
  let V := S.filter (fun z => !P z)
  have hnU : U.Nodup := List.Nodup.sublist List.filter_sublist hn
  have hpart : sumBy U f+sumBy V f=crossCells S m R k := sumBy_filter_partition S P f
  have hU1 : sumBy U f≤R*sumBy U d+sumBy U (truncLoss S m R) := by
    rw [←sumBy_mul_left,←sumBy_add]
    exact sumBy_mono U (fun z hz => Nat.le_trans (crossColor_highMass S m R k z) (highMassColorBound S m R z))
  have hU2 := highIncidenceLinear S m hn hs R hbound U hnU p hp
  have hU3 := Nat.le_trans (filteredSum_le S P (truncLoss S m R)) (totalLossBound S m hn hs hc hm R hR hrn hbound)
  have hU4 : sumBy U f≤2*n*R+R*p*U.length := by
    have H := Nat.mul_le_mul_left R hU2
    change R*sumBy U d≤R*(n+p*U.length) at H
    change sumBy U (truncLoss S m R)≤n*R at hU3
    have he : R*(n+p*U.length)=n*R+R*p*U.length := by grind
    rw [he] at H
    change sumBy U (truncLoss S m R)≤n*R at hU3
    have he2 : 2*n*R=n*R+n*R := by grind
    rw [he2]
    omega
  have hV1 : sumBy V f≤s*sumBy V e := by
    rw [←sumBy_mul_left]
    apply sumBy_mono V
    intro z hz
    have H : ¬s≤d z := by
      have H' := (List.mem_filter.mp hz).2
      simpa [P] using H'
    have Hle : d z≤s := by omega
    exact Nat.le_trans (crossColor_degrees S m R k z) (Nat.mul_le_mul_right (e z) Hle)
  have hV2 := Nat.mul_le_mul_left s (filteredSum_le S (fun z => !P z) e)
  change s*sumBy V e≤s*sumBy S e at hV2
  have hB : crossCells S m R k≤s*sumBy S e+2*n*R+R*p*U.length := by omega
  have hU5 : U.length*s≤sumBy U d := by
    rw [←sumBy_const]
    apply sumBy_mono U
    intro z hz
    exact of_decide_eq_true (List.mem_filter.mp hz).2
  have hU6 : s*R*U.length≤2*(n*n) := by
    have H := Nat.mul_le_mul_left R (Nat.le_trans hU5 (filteredSum_le S P d))
    have he : R*(U.length*s)=s*R*U.length := by grind
    rw [he] at H
    exact Nat.le_trans H (totalHighIncidence S m hn hs R)
  have hE := totalMediumIncidence S m hn hs k
  change k*sumBy S e≤n*n at hE
  have H := Nat.mul_le_mul_left (k*s) hB
  have H1 := Nat.mul_le_mul_left (s*s) hE
  have H2 := Nat.mul_le_mul_left (k*p) hU6
  have he : k*s*(s*sumBy S e+2*n*R+R*p*U.length) =
      s*s*(k*sumBy S e)+2*k*s*n*R+k*p*(s*R*U.length) := by grind
  rw [he] at H
  have he2 : k*p*(2*(n*n))=2*k*p*(n*n) := by grind
  rw [he2] at H2
  change k*s*crossCells S m R k≤s*s*(n*n)+2*k*p*(n*n)+2*k*s*n*R
  omega

theorem crossCells_table (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R k : Nat) :
    crossCells S m R k=sumBy S (fun a => sumBy S (fun x => high S m R a (m a x)*heavy S m k x (m a x))) := by
  unfold crossCells crossByColor
  rw [sumBy_swap]
  apply sumBy_congr S
  intro a ha
  rw [sumBy_swap]
  apply sumBy_congr S
  intro x hx
  calc
    _ = sumBy S (fun z => if z=m a x then high S m R a z*heavy S m k x z else 0) := by
      apply sumBy_congr S; intro z hz
      by_cases h : z=m a x <;> simp [h,eq_comm]
    _ = _ := by rw [sumBy_eq_indicator S hn (m a x) _,if_pos (hs _)]

theorem highMass_table (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) :
    highMass S m R=sumBy S (fun a => sumBy S (fun x => high S m R a (m a x))) := by
  unfold highMass highOccurrence
  rw [sumBy_swap]
  apply sumBy_congr S
  intro a ha
  exact sumBy_fiber S S hn (m a) (fun x hx => hs _) (high S m R a)

theorem highMass_le_cross_cap (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (R k : Nat) : highMass S m R≤crossCells S m R k+sumBy S (capMass S m k) := by
  rw [highMass_table S m hn hs,crossCells_table S m hn hs]
  let low := fun a z => if rowCount S m a z≤k then 1 else 0
  let B := fun a x => high S m R a (m a x)*heavy S m k x (m a x)
  have H : sumBy S (fun a => sumBy S (fun x => high S m R a (m a x)))≤
      sumBy S (fun a => sumBy S (B a))+sumBy S (fun a => sumBy S (fun x => low x (m a x))) := by
    rw [←sumBy_add]
    apply sumBy_mono S; intro a ha
    rw [←sumBy_add]
    apply sumBy_mono S; intro x hx
    unfold B low heavy high
    by_cases h : k<rowCount S m x (m a x)
    · simp [h,show ¬rowCount S m x (m a x)≤k by omega]
    · simp [h,show rowCount S m x (m a x)≤k by omega]
      split <;> omega
  have H2 : sumBy S (fun a => sumBy S (fun x => low x (m a x)))≤sumBy S (capMass S m k) := by
    rw [sumBy_swap]
    apply sumBy_mono S; intro x hx
    have he : sumBy S (fun a => low x (m a x))=sumBy S (fun a => low x (m x a)) := by
      apply sumBy_congr S; intro a ha; rw [hc a x]
    rw [he,←sumBy_fiber S S hn (m x) (fun a ha => hs _) (low x)]
    unfold capMass
    apply sumBy_mono S; intro z hz
    unfold low capCount rowCount
    by_cases h : countBy S (m x) z≤k <;> simp [h,Nat.min_eq_left]
  exact Nat.le_trans H (Nat.add_le_add_left H2 _)

theorem highMass_le_cross_noninj (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (R k : Nat) (hk : 0<k) (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    highMass S m R≤crossCells S m R k+sumBy (noninjRows S m) (capMass S m k)+S.length := by
  have H := highMass_le_cross_cap S m hn hs hc R k
  have H2 : sumBy (noninjRows S m) (capMass S m k)+sumBy (injRows S m) (capMass S m k)=sumBy S (capMass S m k) :=
    sumBy_filter_partition S (hasCollision S m) _
  have H3 : sumBy (injRows S m) (capMass S m k)≤S.length := by
    calc
      _ = sumBy (injRows S m) (fun _ => S.length) := sumBy_congr _ (fun a ha => capMass_of_injective S m hn hs k hk a ((mem_injRows S m hs a).mp ha))
      _ = (injRows S m).length*S.length := sumBy_const _ _
      _ ≤ S.length := by simpa using Nat.mul_le_mul_right S.length (injRows_length_le_one S m hn hs R hrn hbound)
  omega

theorem halfCapMass (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) :
    S.length*(noninjRows S m).length≤sumBy (noninjRows S m) (capMass S m (R/2))+highMass S m R := by
  let Q := noninjRows S m
  have H : sumBy Q (fun _ => S.length)≤sumBy Q (capMass S m (R/2))+
      sumBy Q (fun a => sumBy S (fun z => rowCount S m a z*high S m R a z)) := by
    rw [←sumBy_add]
    apply sumBy_mono Q; intro a ha
    rw [←rowCount_total S m hn hs a]
    unfold capMass
    rw [←sumBy_add]
    apply sumBy_mono S; intro z hz
    unfold high capCount
    by_cases h : R<2*rowCount S m a z
    · simp [h]
    · have h' : rowCount S m a z≤R/2 := by omega
      simp [h,Nat.min_eq_left h']
  rw [sumBy_const] at H
  have H2 := filteredSum_le S (hasCollision S m) (fun a => sumBy S (fun z => rowCount S m a z*high S m R a z))
  have he : sumBy S (fun a => sumBy S (fun z => rowCount S m a z*high S m R a z))=highMass S m R := by
    rw [sumBy_swap]; rfl
  rw [he] at H2
  have hprod : S.length*Q.length=Q.length*S.length := Nat.mul_comm ..
  rw [hprod]
  exact Nat.le_trans H (Nat.add_le_add_left H2 _)

theorem halfCapConsequence (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R : Nat) (hR : 2≤R) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    (S.length*(noninjRows S m).length-highMass S m R)*(S.length*(noninjRows S m).length-highMass S m R)≤
      (noninjRows S m).length*(noninjRows S m).length*((R/2)*R*R+R*S.length+R*R) := by
  have H := halfCapMass S m hn hs R
  have hle : S.length*(noninjRows S m).length-highMass S m R≤sumBy (noninjRows S m) (capMass S m (R/2)) := by omega
  exact Nat.le_trans (Nat.mul_le_mul hle hle) (arbitraryCapEnvelope S m hn hs hn2 hc hm R (R/2) (by omega) (by omega) hrn hbound)

#print axioms highIncidenceSquare
#print axioms highIncidenceLinear
#print axioms totalLossBound
#print axioms crossThresholdBound
#print axioms highMass_le_cross_noninj
#print axioms halfCapConsequence
end CrossThreshold
end MedialCubicReview47
