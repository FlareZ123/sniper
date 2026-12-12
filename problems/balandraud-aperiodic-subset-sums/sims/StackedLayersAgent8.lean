import Std

/- Nested multiplicity layers and threshold-fiber accounting. The group
   statements invoke Kneser, Balandraud and restricted-sum bounds in prose;
   these declarations formalize the generic arithmetic/finite-list core. -/
namespace StackedLayers

abbrev decreasing (xs : List Nat) := xs.Pairwise (fun a b => b ≤ a)

def sumMap (f : Nat → Nat) (xs : List Nat) : Nat := (xs.map f).sum

def excess (t : Nat) (xs : List Nat) : Nat := sumMap (fun n => n - t) xs

theorem sum_le_mul_of_all (xs : List Nat) (t : Nat)
    (h : ∀ a ∈ xs, a ≤ t) : xs.sum ≤ xs.length * t := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (List.mem_cons_self ..)
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem mul_le_sum_of_all (xs : List Nat) (t : Nat)
    (h : ∀ a ∈ xs, t ≤ a) : xs.length * t ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (List.mem_cons_self ..)
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/- Every decreasing residual-height sequence majorizes the balanced one. -/
theorem balanced_prefix (xs : List Nat) (t r : Nat)
    (hs : decreasing xs) (hsum : xs.sum = xs.length * t + r)
    (k : Nat) (hk : k ≤ xs.length) :
    k*t + min k r ≤ (xs.take k).sum := by
  let p := xs.take k
  let q := xs.drop k
  have hpq : p ++ q = xs := List.take_append_drop k xs
  have hp : p.length = k := by simp [p, List.length_take, Nat.min_eq_left hk]
  have hq : q.length = xs.length - k := List.length_drop
  have hdecomp : p.sum + q.sum = xs.length*t+r := by
    rw [← List.sum_append, hpq, hsum]
  have horder : ∀ a ∈ p, ∀ b ∈ q, b ≤ a := by
    have hh : decreasing (p ++ q) := by rwa [hpq]
    exact (List.pairwise_append.mp hh).2.2
  by_cases hh : k*t+min k r ≤ p.sum
  · exact hh
  · have hsml : p.sum < k*(t+1) := by
      rw [Nat.mul_add, Nat.mul_one]
      have := Nat.min_le_left k r
      omega
    have hex : ∃ a ∈ p, a ≤ t := by
      by_cases he : ∃ a ∈ p, a ≤ t
      · exact he
      · have hall : ∀ a ∈ p, t+1 ≤ a := by
          intro a ha
          have hn : ¬ a ≤ t := fun h => he ⟨a,ha,h⟩
          omega
        have hl := mul_le_sum_of_all p (t+1) hall
        rw [hp] at hl
        omega
    obtain ⟨a,ha,hat⟩ := hex
    have htail := sum_le_mul_of_all q t (fun b hb => Nat.le_trans (horder a ha b hb) hat)
    rw [hq, Nat.mul_sub_right_distrib] at htail
    have hkt : k*t ≤ xs.length*t := Nat.mul_le_mul_right t hk
    have := Nat.min_le_right k r
    omega

def bal (b t r : Nat) : List Nat :=
  List.replicate r (t+1) ++ List.replicate (b-r) t

theorem sum_replicate (b t : Nat) : (List.replicate b t).sum = b*t := by
  induction b with
  | zero => simp
  | succ b ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem bal_length (b t r : Nat) (hr : r ≤ b) : (bal b t r).length = b := by
  simp [bal]; omega

theorem bal_prefix (b t r k : Nat) (hr : r ≤ b) (hk : k ≤ b) :
    ((bal b t r).take k).sum = k*t + min k r := by
  simp only [bal, List.take_append, List.length_replicate, List.take_replicate,
    List.sum_append, sum_replicate, Nat.mul_add, Nat.mul_one]
  by_cases h : k ≤ r
  · rw [Nat.min_eq_left h]
    have h0 : k-r=0 := by omega
    simp [h0]
  · have h1 : r ≤ k := by omega
    have h2 : k-r ≤ b-r := by omega
    rw [Nat.min_eq_right h1, Nat.min_eq_left h2, Nat.mul_sub_right_distrib]
    have hrt : r*t ≤ k*t := Nat.mul_le_mul_right t h1
    omega

theorem bal_decreasing (b t r : Nat) : decreasing (bal b t r) := by
  unfold bal decreasing
  rw [List.pairwise_append]
  constructor
  · exact List.pairwise_replicate.mpr (Or.inr (Nat.le_refl _))
  constructor
  · exact List.pairwise_replicate.mpr (Or.inr (Nat.le_refl _))
  · intro a ha z hz
    have ha' := List.eq_of_mem_replicate ha
    have hz' := List.eq_of_mem_replicate hz
    omega

/- Prefix majorization controls every nonnegative hinge (n-t)_+. -/
theorem prefix_le_excess (xs : List Nat) (t k : Nat) :
    (xs.take k).sum ≤ excess t xs + k*t := by
  induction xs generalizing k with
  | nil => simp [excess, sumMap]
  | cons a xs ih =>
    cases k with
    | zero => simp
    | succ k =>
      have h := ih k
      simp only [List.take_succ_cons, List.sum_cons, excess, sumMap, List.map_cons,
        Nat.succ_mul] at *
      omega

theorem excess_zero (xs : List Nat) (t : Nat) (h : ∀ a ∈ xs, a ≤ t) :
    excess t xs = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (List.mem_cons_self ..)
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    change a-t+excess t xs=0
    omega

theorem hinge_attained (ys : List Nat) (t : Nat) (hs : decreasing ys) :
    ∃ k ≤ ys.length, (ys.take k).sum = excess t ys + k*t := by
  induction ys with
  | nil => exact ⟨0, by simp, by simp [excess, sumMap]⟩
  | cons a ys ih =>
    have hp := List.pairwise_cons.mp hs
    by_cases h : a ≤ t
    · have hzero : excess t (a::ys) = 0 := by
        apply excess_zero
        intro x hx
        rcases List.mem_cons.mp hx with he | he
        · omega
        · exact Nat.le_trans (hp.1 _ he) h
      exact ⟨0, by simp, by simp [hzero]⟩
    · obtain ⟨k,hk,hk'⟩ := ih hp.2
      refine ⟨k+1, by simp only [List.length_cons]; omega, ?_⟩
      simp only [List.take_succ_cons, List.sum_cons, excess, sumMap, List.map_cons,
        Nat.add_mul, Nat.one_mul] at *
      omega

theorem majorization_hinge (xs ys : List Nat) (t : Nat)
    (hs : decreasing ys) (hp : ∀ k ≤ ys.length, (ys.take k).sum ≤ (xs.take k).sum) :
    excess t ys ≤ excess t xs := by
  obtain ⟨k,hk,he⟩ := hinge_attained ys t hs
  have h := hp k hk
  have h2 := prefix_le_excess xs t k
  omega

/- Adding a fixed decreasing height sequence preserves prefix dominance and
   decreasingness of the balanced comparison vector. -/
def addHeight (xs hs : List Nat) : List Nat := List.zipWith Nat.add xs hs

theorem addHeight_sum (xs hs : List Nat) (hl : xs.length = hs.length) :
    (addHeight xs hs).sum = xs.sum + hs.sum := by
  induction xs generalizing hs with
  | nil => have : hs=[] := List.eq_nil_of_length_eq_zero (by simpa using hl.symm); subst hs; rfl
  | cons a xs ih =>
    cases hs with
    | nil => simp at hl
    | cons h hs =>
      have hl' : xs.length=hs.length := by simpa using hl
      change a+h+(addHeight xs hs).sum = (a+xs.sum)+(h+hs.sum)
      rw [ih hs hl']
      omega

theorem addHeight_take (xs hs : List Nat) (hl : xs.length = hs.length) (k : Nat) :
    ((addHeight xs hs).take k).sum = (xs.take k).sum + (hs.take k).sum := by
  unfold addHeight
  rw [List.take_zipWith]
  apply addHeight_sum
  simp [List.length_take, hl]

theorem addHeight_decreasing (xs hs : List Nat) (hx : decreasing xs)
    (hh : decreasing hs) : decreasing (addHeight xs hs) := by
  induction xs generalizing hs with
  | nil => simp [addHeight, decreasing]
  | cons x xs ih =>
    cases hs with
    | nil => simp [addHeight, decreasing]
    | cons h hs =>
      have hx' := List.pairwise_cons.mp hx
      have hh' := List.pairwise_cons.mp hh
      simp only [addHeight, List.zipWith_cons_cons, decreasing, List.pairwise_cons]
      constructor
      · intro z hz
        have hmem : ∃ a ∈ xs, ∃ b ∈ hs, a+b=z := by
          clear hx hx' hh hh' ih
          induction xs generalizing hs with
          | nil => simp at hz
          | cons a xs ih =>
            cases hs with
            | nil => simp at hz
            | cons b hs =>
              simp only [List.zipWith_cons_cons, List.mem_cons] at hz
              rcases hz with he|he
              · exact ⟨a,List.mem_cons_self ..,b,List.mem_cons_self ..,he.symm⟩
              · obtain ⟨u,hu,v,hv,hev⟩ := ih _ he
                exact ⟨u,List.mem_cons_of_mem _ hu,v,List.mem_cons_of_mem _ hv,hev⟩
        obtain ⟨a,ha,b,hb,he⟩ := hmem
        have ha' := hx'.1 a ha
        have hb' := hh'.1 b hb
        change z ≤ x+h
        omega
      · exact ih hs hx'.2 hh'.2

/- Generic convex hinge cost with arbitrary nonnegative integer weights. -/
def hingeCost (weights : List (Nat × Nat)) (n : Nat) : Nat :=
  (weights.map (fun p => p.2 * (n-p.1))).sum

theorem sum_hinge_cost (weights : List (Nat × Nat)) (xs ys : List Nat)
    (h : ∀ t, excess t ys ≤ excess t xs) :
    sumMap (hingeCost weights) ys ≤ sumMap (hingeCost weights) xs := by
  induction weights with
  | nil =>
    have hz (zs : List Nat) : sumMap (hingeCost []) zs = 0 := by
      induction zs with
      | nil => rfl
      | cons z zs ih =>
        change 0+sumMap (hingeCost []) zs=0
        omega
    rw [hz ys,hz xs]
    exact Nat.le_refl _
  | cons w ws ih =>
    have expand (zs : List Nat) : sumMap (hingeCost (w::ws)) zs =
        w.2 * excess w.1 zs + sumMap (hingeCost ws) zs := by
      induction zs with
      | nil => simp [sumMap, excess]
      | cons z zs ihz =>
        change w.2*(z-w.1)+hingeCost ws z+sumMap (hingeCost (w::ws)) zs =
          w.2*((z-w.1)+excess w.1 zs)+(hingeCost ws z+sumMap (hingeCost ws) zs)
        rw [ihz,Nat.mul_add]
        omega
    rw [expand ys,expand xs]
    have hw := Nat.mul_le_mul_left w.2 (h w.1)
    omega

/- Main theorem: for a decreasing residual height profile of total b*t+r,
   and any fixed decreasing known-bin profile of equal length, replacing
   residual heights by the balanced sequence weakens every convex cost. -/
theorem stacked_convex (xs hs : List Nat) (t r : Nat)
    (hx : decreasing xs) (hh : decreasing hs) (hlen : xs.length=hs.length)
    (hr : r ≤ xs.length) (hsum : xs.sum=xs.length*t+r)
    (weights : List (Nat×Nat)) :
    sumMap (hingeCost weights) (addHeight (bal xs.length t r) hs) ≤
      sumMap (hingeCost weights) (addHeight xs hs) := by
  have hb : (bal xs.length t r).length = hs.length := by rw [bal_length _ _ _ hr,hlen]
  apply sum_hinge_cost
  intro z
  apply majorization_hinge
  · exact addHeight_decreasing _ _ (bal_decreasing ..) hh
  · intro k hk
    have hkl : k ≤ xs.length := by
      simpa [addHeight,List.length_zipWith,bal_length _ _ _ hr,← hlen] using hk
    rw [addHeight_take _ _ hb,addHeight_take _ _ hlen,bal_prefix _ _ _ _ hr hkl]
    have h := balanced_prefix xs t r hx hsum k hkl
    omega

/- Concrete layer costs: sum of hinges at all integers gives T(n),
   and at even integers gives floor((n+1)^2/4). -/
def weightsEvery (step : Nat) : Nat → List (Nat×Nat)
  | 0 => []
  | N+1 => (0,1) :: (weightsEvery step N).map (fun p => (p.1+step,p.2))

theorem shift_hinge (ws : List (Nat×Nat)) (step n : Nat) :
    hingeCost (ws.map (fun p => (p.1+step,p.2))) n = hingeCost ws (n-step) := by
  induction ws with
  | nil => rfl
  | cons p ws ih =>
    change p.2*(n-(p.1+step)) + hingeCost (ws.map (fun p => (p.1+step,p.2))) n =
      p.2*(n-step-p.1)+hingeCost ws (n-step)
    rw [ih, Nat.sub_sub, Nat.add_comm step p.1]

theorem weights_step (step N n : Nat) :
    hingeCost (weightsEvery step (N+1)) n = n + hingeCost (weightsEvery step N) (n-step) := by
  change 1*(n-0)+hingeCost ((weightsEvery step N).map (fun p => (p.1+step,p.2))) n = _
  rw [shift_hinge]
  simp

theorem weights_zero (step N : Nat) : hingeCost (weightsEvery step N) 0 = 0 := by
  induction N with
  | zero => rfl
  | succ N ih => rw [weights_step]; simpa using ih

theorem tri_weights (N n : Nat) (h : n ≤ N) :
    hingeCost (weightsEvery 1 N) n = n*(n+1)/2 := by
  induction N generalizing n with
  | zero =>
    have he : n=0 := by omega
    subst n
    rfl
  | succ N ih =>
    cases n with
    | zero => rw [weights_zero]
    | succ n =>
      have hn : n ≤ N := by omega
      rw [weights_step]
      have hsub : n+1-1=n := by omega
      change n+1+hingeCost (weightsEvery 1 N) (n+1-1) = (n+1)*(n+2)/2
      rw [hsub, ih n hn]
      have he : (n+1)*(n+2)=n*(n+1)+2*(n+1) := by
        simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
        omega
      rw [he,Nat.add_mul_div_left _ _ (by decide : 0<2)]
      omega

theorem halfsquare_weights (N n : Nat) (h : n ≤ N) :
    hingeCost (weightsEvery 2 N) n = (n+1)*(n+1)/4 := by
  induction N generalizing n with
  | zero =>
    have he : n=0 := by omega
    subst n
    rfl
  | succ N ih =>
    rw [weights_step]
    cases n with
    | zero => rw [weights_zero]
    | succ n =>
      cases n with
      | zero => rw [weights_zero]
      | succ n =>
        have hn : n ≤ N := by omega
        have hs : n+2-2=n := by omega
        change n+2+hingeCost (weightsEvery 2 N) (n+2-2) = (n+3)*(n+3)/4
        rw [hs,ih n hn]
        have he : (n+3)*(n+3)=(n+1)*(n+1)+4*(n+2) := by
          simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
          omega
        rw [he,Nat.add_mul_div_left _ _ (by decide : 0<4)]
        omega

/- Count each fiber once for its baseline and once at every attained gain.
   No disjointness between witness sets for different gains is assumed. -/
def countAtLeast (xs : List Nat) (n : Nat) : Nat := xs.countP (fun a => decide (n≤a))

def area (xs : List Nat) (B D : Nat) : Nat :=
  sumMap (fun j => countAtLeast xs (B+j+1)) (List.range D)

theorem sumMap_add (xs : List Nat) (f g : Nat→Nat) :
    sumMap (fun n => f n+g n) xs = sumMap f xs+sumMap g xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    change f a+g a+sumMap (fun n => f n+g n) xs = (f a+sumMap f xs)+(g a+sumMap g xs)
    rw [ih]
    omega

theorem sumMap_append (xs ys : List Nat) (f : Nat→Nat) :
    sumMap f (xs++ys)=sumMap f xs+sumMap f ys := by
  simp [sumMap,List.map_append,List.sum_append]

theorem single_area (n B D : Nat) :
    sumMap (fun j => if B+j+1≤n then 1 else 0) (List.range D) = min D (n-B) := by
  induction D with
  | zero => simp [sumMap]
  | succ D ih =>
    rw [List.range_succ,sumMap_append,ih]
    change min D (n-B)+(if B+D+1≤n then 1 else 0)=min (D+1) (n-B)
    by_cases h : B+D+1≤n
    · have h1 : D≤n-B := by omega
      have h2 : D+1≤n-B := by omega
      simp [h,Nat.min_eq_left h1,Nat.min_eq_left h2]
    · have h1 : n-B≤D := by omega
      have h2 : n-B≤D+1 := by omega
      simp [h,Nat.min_eq_right h1,Nat.min_eq_right h2]

theorem area_eq (xs : List Nat) (B D : Nat) :
    area xs B D = sumMap (fun n => min D (n-B)) xs := by
  induction xs with
  | nil =>
    unfold area
    change sumMap (fun _ => 0) (List.range D)=0
    generalize List.range D = zs
    induction zs with
    | nil => rfl
    | cons a zs ih =>
      change 0+sumMap (fun _ => 0) zs=0
      omega
  | cons n xs ih =>
    have he (j : Nat) : countAtLeast (n::xs) (B+j+1) =
        countAtLeast xs (B+j+1)+(if B+j+1≤n then 1 else 0) := by
      simp [countAtLeast,List.countP_cons]
    unfold area at *
    simp only [he]
    rw [sumMap_add,single_area,ih]
    change sumMap (fun n => min D (n-B)) xs + min D (n-B) = min D (n-B)+sumMap (fun n => min D (n-B)) xs
    omega

theorem layer_cake (xs : List Nat) (B D : Nat) (h : ∀ n ∈ xs, B ≤ n) :
    B*xs.length+area xs B D ≤ xs.sum := by
  rw [area_eq]
  induction xs with
  | nil => simp [sumMap]
  | cons n xs ih =>
    have hn := h n (List.mem_cons_self ..)
    have hh := ih (fun a ha => h a (List.mem_cons_of_mem _ ha))
    change B*(xs.length+1)+(min D (n-B)+sumMap (fun n => min D (n-B)) xs)≤n+xs.sum
    rw [Nat.mul_add,Nat.mul_one]
    have := Nat.min_le_right D (n-B)
    omega

theorem sumMap_mono (xs : List Nat) (f g : Nat→Nat) (h : ∀ n ∈ xs, f n≤g n) :
    sumMap f xs≤sumMap g xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons a xs ih =>
    have ha := h a (List.mem_cons_self ..)
    have hh := ih (fun n hn => h n (List.mem_cons_of_mem _ hn))
    change f a+sumMap f xs≤g a+sumMap g xs
    omega

/- lb may be the maximum of any number of witness-set size bounds at
   each threshold: their witness sets need not be nested or disjoint. -/
theorem threshold_bound (xs : List Nat) (B D : Nat) (lb : Nat→Nat)
    (h : ∀ n ∈ xs, B≤n)
    (hlb : ∀ j<D, lb j≤countAtLeast xs (B+j+1)) :
    B*xs.length+sumMap lb (List.range D)≤xs.sum := by
  have h1 : sumMap lb (List.range D)≤area xs B D := by
    apply sumMap_mono
    intro j hj
    exact hlb j (List.mem_range.mp hj)
  have h2 := layer_cake xs B D h
  omega

#print axioms tri_weights
#print axioms halfsquare_weights
#print axioms threshold_bound
#print axioms balanced_prefix
#print axioms majorization_hinge
#print axioms stacked_convex
end StackedLayers
