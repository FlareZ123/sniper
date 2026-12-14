import CliqueHammingCubic128

/-! Agent 79: unrestricted linear Hamming lower bound for nonfactorizable
cliques. The new argument is a local rank bound at each dirty row, followed
by a weighted clean-pair count. Uses the earlier exact finite model,
clean-degree/support theorems, and unweighted rank inequality. -/
namespace CliqueLinear79
open MPFClique14 (bit)
open CliqueReciprocityDirector CliqueCover128 CliqueSupport128
open CliqueBlock128 CliqueWeightedInt128 CliqueFinal128 CliquePartition128
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

variable {V : Type} [DecidableEq V]

private theorem isum_filter_split (xs : List V) (p : V → Bool) (f : V → Int) :
    isum xs f = isum (xs.filter p) f + isum (xs.filter (fun x => !p x)) f := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases hp : p a <;> simp [hp, isum] <;> omega

private theorem isum_filter_le (xs : List V) (p : V → Bool) (f : V → Int)
    (hn : ∀ u ∈ xs, 0 ≤ f u) : isum (xs.filter p) f ≤ isum xs f := by
  have h := isum_filter_split xs p f
  have h' := isum_nonneg (xs.filter (fun x => !p x)) f (by
    intro u hu
    exact hn u (List.mem_filter.mp hu).1)
  omega

private theorem length_filter_binary (xs : List V) (f : V → Int)
    (hb : ∀ x, f x = 0 ∨ f x = 1) :
    ((xs.filter (fun x => decide (f x = 1))).length : Int) = isum xs f := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rcases hb a with h | h <;> simp [h, isum] <;> omega

private theorem isum_filter_binary (xs : List V) (f g : V → Int)
    (hb : ∀ x, f x = 0 ∨ f x = 1) :
    isum (xs.filter (fun x => decide (f x = 1))) g = isum xs (fun x => f x * g x) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rcases hb a with h | h <;> simp [h, isum, ih]

private theorem int_bit_decide (q : Prop) [Decidable q] :
    (bit (decide q) : Int) = if q then 1 else 0 := by
  by_cases h : q <;> simp [bit, h]

private theorem deg_nonneg (xs : List V) (B : V → V → Int)
    (hb : ∀ i j, B i j = 0 ∨ B i j = 1) (u : V) : 0 ≤ deg xs B u :=
  isum_nonneg xs _ (by intro x _; exact boolean_nonneg B hb u x)

/-- The new local compression. F is the actual row-error support of a;
X is its B-neighborhood among clean vertices. Each row of the complementary
compression has support at most r, including the diagonal. -/
theorem local_rank (us ts : List V) (B C : V → V → Int) (a : V) (r : Int)
    (nd : (us ++ ts).Nodup) (ha : a ∈ us ++ ts) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (reg : ∀ u ∈ us, deg (us ++ ts) B u = r) :
    deg us B a ≤ r * (isum (us ++ ts) (errorIndicator (us ++ ts) B C a) + 1) := by
  let xs := us ++ ts
  let p : V → Bool := fun w => decide (err xs B C a w ≠ 0)
  let F := xs.filter p
  let W := xs.filter (fun w => !p w)
  let X := us.filter (fun u => decide (B a u = 1))
  let N : V → V → Bool := fun v u => decide (prod F B C v u = 0)
  have nx : X.Nodup := (List.nodup_append.mp nd).1.filter _
  have subX : ∀ u ∈ X, u ∈ us ∧ B a u = 1 := by
    intro u hu
    have h := List.mem_filter.mp hu
    exact ⟨h.1, of_decide_eq_true h.2⟩
  have memX : ∀ u ∈ X, u ∈ xs := fun u hu => List.mem_append_left ts (subX u hu).1
  have split : ∀ u v, prod xs B C u v = prod F B C u v + prod W B C u v := by
    intro u v
    exact isum_filter_split xs p _
  have cleanX : ∀ u ∈ X, ∀ v ∈ X, prod xs B C u v = target u v := by
    intro u hu v hv
    exact (clean u (subX u hu).1).1 v (memX v hv)
  have form : ∀ v ∈ X, ∀ u ∈ X,
      (bit (N v u) : Int) = (if u = v then 1 else 0) + prod W B C v u := by
    intro v hv u hu
    have h := split v u
    rw [cleanX v hv u hu] at h
    have f0 := product_nonneg F B C binB binC v u
    have w0 := product_nonneg W B C binB binC v u
    change (bit (decide (prod F B C v u = 0)) : Int) = _
    rw [int_bit_decide]
    by_cases hEq : u = v
    · subst u; simp [target] at h; simp; omega
    · have hNe : v ≠ u := Ne.symm hEq
      simp [target, hNe] at h
      simp [hEq]
      split <;> omega
  have decomp : ∀ u ∈ X, ∀ v ∈ X, (bit (N v u) : Int) + prod F C B u v = 1 := by
    intro u hu v hv
    rw [← transpose_prod F B C v u symB symC, form v hv u hu]
    have h := split v u
    rw [cleanX v hv u hu] at h
    by_cases he : u = v
    · subst u; simp [target] at h; simp; omega
    · have hNe : v ≠ u := Ne.symm he
      simp [target, hNe] at h
      simp [he]; omega
  have diag : ∀ v ∈ X, N v v = true := by
    intro v hv
    have h := split v v
    rw [cleanX v hv v hv] at h
    have h1 := product_nonneg F B C binB binC v v
    have h2 := product_nonneg W B C binB binC v v
    have hz : prod F B C v v = 0 := by simp [target] at h; omega
    simp [N, hz]
  have colW : ∀ w ∈ W, isum X (C w) ≤ 1 := by
    intro w hw
    have hc : err xs B C a w = 0 := by
      have hp := (List.mem_filter.mp hw).2
      simpa [p] using hp
    have h0 : prod xs B C a w = target a w := by
      unfold err at hc; omega
    have h1 : isum X (C w) ≤ prod xs B C a w := by
      calc
        isum X (C w) = isum us (fun u => B a u * C w u) :=
          isum_filter_binary us (B a) (C w) (binB a)
        _ = isum us (fun u => B a u * C u w) := by
          apply isum_congr; intro u _; rw [symC w u]
        _ ≤ prod xs B C a w := by
          have h := isum_nonneg ts (fun u => B a u * C u w) (by
            intro u _; exact Int.mul_nonneg (boolean_nonneg B binB a u) (boolean_nonneg C binC u w))
          unfold xs prod; rw [isum_append]; omega
    rw [h0] at h1
    by_cases he : a = w <;> simp [target, he] at h1 <;> omega
  have colA : isum X (C a) = 0 := by
    apply isum_eq_zero; intro u hu
    have h := term_le_isum xs (fun w => B u w * C w u) a ha (by
      intro w _; exact Int.mul_nonneg (boolean_nonneg B binB u w) (boolean_nonneg C binC w u))
    have hb : B u a = 1 := by rw [symB u a]; exact (subX u hu).2
    change B u a * C a u ≤ prod xs B C u u at h
    rw [cleanX u hu u hu, hb] at h
    have h2 := boolean_nonneg C binC a u
    simp [target] at h
    omega
  have support : ∀ v ∈ X, isum X (fun u => (bit (N v u) : Int)) ≤ r := by
    intro v hv
    have hdeg := reg v (subX v hv).1
    change deg xs B v = r at hdeg
    have hb : B v a = 1 := by rw [symB v a]; exact (subX v hv).2
    have hprod : isum X (fun u => prod W B C v u) = isum W (fun w => B v w * isum X (C w)) := by
      unfold prod
      rw [isum_swap]
      apply isum_congr; intro w _
      exact isum_mul_left X (B v w) (C w)
    have hbound : isum W (fun w => B v w * isum X (C w)) ≤ deg xs B v - 1 := by
      calc
        _ ≤ isum W (fun w => if w = a then 0 else B v w) := by
          apply isum_mono; intro w hw
          by_cases hEq : w = a
          · subst w; simp [colA]
          · simp only [hEq, ite_false]
            have h := Int.mul_le_mul_of_nonneg_left (colW w hw) (boolean_nonneg B binB v w)
            simpa using h
        _ ≤ isum xs (fun w => if w = a then 0 else B v w) := by
          apply isum_filter_le; intro w _
          by_cases hEq : w = a <;> simp [hEq, boolean_nonneg B binB v w]
        _ = deg xs B v - 1 := by
          have h : isum xs (fun w => if w = a then 0 else B v w) =
              isum xs (fun w => B v w - (if w = a then B v w else 0)) := by
            apply isum_congr; intro w _; by_cases hEq : w = a <;> simp [hEq]
          rw [h, isum_sub, isum_delta xs a (B v) nd, ite_eq_left ha, hb]
          rfl
    calc
      _ = isum X (fun u => (if u = v then 1 else 0) + prod W B C v u) :=
        isum_congr X _ _ (by intro u hu; exact form v hv u hu)
      _ = 1 + isum W (fun w => B v w * isum X (C w)) := by
        rw [isum_add, isum_delta X v (fun _ => 1) nx, ite_eq_left hv, hprod]
      _ ≤ r := by omega
  have hRank := literal_int_complement_unweighted_bound F X C B N r binC binB decomp diag hr support
  have lenX : (X.length : Int) = deg us B a := length_filter_binary us (B a) (binB a)
  have lenF : (F.length : Int) = isum xs (errorIndicator xs B C a) := by
    have hh := length_filter_binary xs (errorIndicator xs B C a) (by
      intro x; by_cases h : err xs B C a x ≠ 0 <;> simp [errorIndicator, h])
    have ff : F = xs.filter (fun w => decide (errorIndicator xs B C a w = 1)) := by
      unfold F p
      congr 1; funext w
      by_cases h : err xs B C a w ≠ 0 <;> simp [errorIndicator, h]
    rw [ff]; exact hh
  rw [lenX, lenF, Int.mul_comm] at hRank
  exact hRank

/-- Summing local_rank charges all actual bad entries once. -/
theorem incidence_bound (us ts : List V) (B C : V → V → Int) (r : Int)
    (nd : (us ++ ts).Nodup) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (reg : ∀ u ∈ us, deg (us ++ ts) B u = r) :
    isum ts (deg us B) ≤ r * (hammingError (us ++ ts) B C + (ts.length : Int)) := by
  let xs := us ++ ts
  have h := isum_mono ts (deg us B)
    (fun a => r * (isum xs (errorIndicator xs B C a) + 1)) (by
      intro a ha
      exact local_rank us ts B C a r nd (List.mem_append_right us ha) hr symB symC binB binC clean reg)
  have he : isum ts (fun a => isum xs (errorIndicator xs B C a)) ≤ hammingError xs B C := by
    have h0 := isum_nonneg us (fun a => isum xs (errorIndicator xs B C a)) (by
      intro a _
      apply isum_nonneg; intro v _
      by_cases hh : err xs B C a v ≠ 0 <;> simp [errorIndicator, hh])
    unfold hammingError dsum
    change isum ts (fun a => isum xs (errorIndicator xs B C a)) ≤
      isum (us ++ ts) (fun a => isum xs (errorIndicator xs B C a))
    rw [isum_append]; omega
  rw [isum_mul_left, isum_add, isum_one] at h
  change isum ts (fun a => isum xs (errorIndicator xs B C a)) ≤ hammingError (us ++ ts) B C at he
  exact Int.le_trans h (Int.mul_le_mul_of_nonneg_left (by omega) hr)

/-- Rearrangement of the weighted path count, with both end vertices in us. -/
private theorem weighted_walk (us xs : List V) (B C : V → V → Int) (b : V → Int) :
    isum xs (fun a => isum us (fun u => b u * B u a) * isum us (fun v => C a v * b v)) =
      dsum us (fun u v => b u * prod xs B C u v * b v) := by
  calc
    _ = isum xs (fun a => isum us (fun u => isum us (fun v => b u * B u a * C a v * b v))) := by
      apply isum_congr; intro a _
      rw [← isum_mul_right]
      apply isum_congr; intro u _
      rw [← isum_mul_left]
      apply isum_congr; intro v _; grind
    _ = isum us (fun u => isum xs (fun a => isum us (fun v => b u * B u a * C a v * b v))) := isum_swap _ _ _
    _ = isum us (fun u => isum us (fun v => isum xs (fun a => b u * B u a * C a v * b v))) := by
      apply isum_congr; intro u _; exact isum_swap _ _ _
    _ = _ := by
      unfold dsum
      apply isum_congr; intro u _
      apply isum_congr; intro v _
      change isum xs (fun a => b u * B u a * C a v * b v) = b u * prod xs B C u v * b v
      unfold prod
      rw [← isum_mul_left, ← isum_mul_right]
      apply isum_congr; intro a _; grind

private theorem degree_total (us ts : List V) (B : V → V → Int) (r : Int)
    (symB : ∀ i j, B i j = B j i)
    (reg : ∀ u ∈ us, deg (us ++ ts) B u = r) :
    isum us (deg us B) = r * (us.length : Int) - isum ts (deg us B) := by
  have h : isum us (fun u => deg us B u + deg ts B u) = r * (us.length : Int) := by
    calc
      _ = isum us (fun u => deg (us ++ ts) B u) := isum_congr us _ _ (by
        intro u _; exact (deg_append us ts B u).symm)
      _ = isum us (fun _ => r) := isum_congr us _ _ reg
      _ = isum us (fun _ => r * 1) := by simp
      _ = _ := by rw [isum_mul_left, isum_one]
  have hs : isum us (deg ts B) = isum ts (deg us B) := by
    unfold deg
    rw [isum_swap]
    apply isum_congr; intro a _
    apply isum_congr; intro u _
    exact symB u a
  rw [isum_add, hs] at h
  omega

private theorem weighted_arithmetic (r m X e t p S : Int)
    (hr : 0 < r) (hm : 0 < m) (hX : X ≤ r * (e + t))
    (hS : S ≤ m * r * r)
    (hCount : (r*m-X)*(r*m-X)-S ≤ m*r*r*p + r*m*X)
    (hp : p ≤ e) (ht : t ≤ 2*e) : m + t ≤ 12*e+1 := by
  have hX2 : 0 ≤ X * X := by have h := Int.sq_nonneg X; grind
  have h1 : (r*m)*(r*m) ≤ m*r*r*p + 3*r*m*X + m*r*r := by grind
  have h2 := Int.mul_le_mul_of_nonneg_left hX (show 0 ≤ 3*r*m from Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.le_of_lt hr)) (Int.le_of_lt hm))
  have h3 : r*r*m*m ≤ r*r*m*(p+3*(e+t)+1) := by grind
  have hrm : 0 < r*r*m := Int.mul_pos (Int.mul_pos hr hr) hm
  have h4 : m ≤ p+3*(e+t)+1 := by
    exact Int.le_of_mul_le_mul_left h3 hrm
  omega

/-- The weighted clean-pair argument. Clean intermediates cost at most r^2 p;
dirty intermediates cost at most rm times their internal B degree because
all dirty-to-clean product positions of CB are exact. -/
theorem weighted_bound (us ts : List V) (B C : V → V → Int) (r p : Int)
    (nd : (us ++ ts).Nodup) (hne : us ≠ []) (hr : 0 < r)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (reg : ∀ u ∈ us, deg (us ++ ts) B u = r)
    (hP : ∀ u ∈ us, deg us B u * deg us C u ≤ p)
    (hp : p ≤ hammingError (us ++ ts) B C)
    (ht : (ts.length : Int) ≤ 2*hammingError (us ++ ts) B C) :
    ((us ++ ts).length : Int) ≤ 12*hammingError (us ++ ts) B C+1 := by
  let xs := us ++ ts
  let b := deg us B
  let c := deg us C
  let X := isum ts b
  let m := (us.length : Int)
  let L : V → Int := fun a => isum us (fun u => b u * B u a)
  let R : V → Int := fun a => isum us (fun v => C a v * b v)
  have hb0 : ∀ u, 0 ≤ b u := deg_nonneg us B binB
  have hc0 : ∀ u, 0 ≤ c u := deg_nonneg us C binC
  have cap : ∀ u ∈ us, b u ≤ r := by
    intro u hu
    have h := deg_append us ts B u
    have h0 := deg_nonneg ts B binB u
    have hh := reg u hu
    change deg us B u ≤ r
    omega
  have L0 : ∀ a, 0 ≤ L a := by
    intro a; apply isum_nonneg; intro u _
    exact Int.mul_nonneg (hb0 u) (boolean_nonneg B binB u a)
  have R0 : ∀ a, 0 ≤ R a := by
    intro a; apply isum_nonneg; intro v _
    exact Int.mul_nonneg (boolean_nonneg C binC a v) (hb0 v)
  have Lcap : ∀ a, L a ≤ r * b a := by
    intro a
    calc
      _ ≤ isum us (fun u => r * B u a) := by
        apply isum_mono; intro u hu
        exact Int.mul_le_mul_of_nonneg_right (cap u hu) (boolean_nonneg B binB u a)
      _ = _ := by
        rw [isum_mul_left]; unfold b deg
        congr 1; apply isum_congr; intro u _; exact symB u a
  have Rcap : ∀ a, R a ≤ r * c a := by
    intro a
    calc
      _ ≤ isum us (fun v => C a v * r) := by
        apply isum_mono; intro v hv
        exact Int.mul_le_mul_of_nonneg_left (cap v hv) (boolean_nonneg C binC a v)
      _ = _ := by rw [isum_mul_right, Int.mul_comm]; rfl
  have dirtycap : ∀ a ∈ ts, R a ≤ m := by
    intro a ha
    have notin : ∀ z ∈ us, z ≠ a := by
      intro z hz hza
      subst z
      have hd := (List.nodup_append.mp nd).2.2
      exact hd a hz a ha rfl
    calc
      _ = isum us (fun z => prod us C B a z) := by
        unfold R b deg prod
        calc
          _ = isum us (fun v => isum us (fun z => C a v * B v z)) := by
            apply isum_congr; intro v _
            exact (isum_mul_left us (C a v) (B v)).symm
          _ = _ := isum_swap _ _ _
      _ ≤ isum us (fun z => prod xs C B a z) := by
        apply isum_mono; intro z _
        have h := prod_append us ts C B a z
        have h0 := product_nonneg ts C B binC binB a z
        change prod us C B a z ≤ prod (us ++ ts) C B a z
        omega
      _ = m := by
        calc
          _ = isum us (fun _ => 1) := by
            apply isum_congr; intro z hz
            rw [transpose_prod xs C B a z symC symB, (clean z hz).1 a (List.mem_append_right us ha)]
            simp [target, notin z hz]
          _ = _ := isum_one us
  have hm : 0 < m := by
    unfold m; cases us with
    | nil => contradiction
    | cons u us => simp
  have cleanSum : isum us (fun a => L a * R a) ≤ m*r*r*p := by
    have hpnt : ∀ a ∈ us, L a * R a ≤ r*r*p := by
      intro a ha
      have h1 := Int.mul_le_mul_of_nonneg_right (Lcap a) (R0 a)
      have h2 := Int.mul_le_mul_of_nonneg_left (Rcap a) (Int.mul_nonneg (Int.le_of_lt hr) (hb0 a))
      have h3 := Int.mul_le_mul_of_nonneg_left (hP a ha) (Int.mul_nonneg (Int.le_of_lt hr) (Int.le_of_lt hr))
      have h3' : r*r*(b a*c a) ≤ r*r*p := h3
      grind
    have h := isum_mono us (fun a => L a * R a) (fun _ => r*r*p) hpnt
    have hconst : isum us (fun _ => r*r*p) = (r*r*p)*m := by
      calc
        _ = isum us (fun _ => (r*r*p)*1) := by simp
        _ = _ := by rw [isum_mul_left, isum_one]
    rw [hconst] at h
    grind
  have dirtySum : isum ts (fun a => L a * R a) ≤ r*m*X := by
    have h := isum_mono ts (fun a => L a * R a) (fun a => (r*m)*b a) (by
      intro a ha
      have h1 := Int.mul_le_mul_of_nonneg_right (Lcap a) (R0 a)
      have h2 := Int.mul_le_mul_of_nonneg_left (dirtycap a ha) (Int.mul_nonneg (Int.le_of_lt hr) (hb0 a))
      grind)
    rw [isum_mul_left] at h
    exact h
  have hWalk : isum xs (fun a => L a * R a) =
      (isum us b)*(isum us b)-isum us (fun a => b a*b a) := by
    calc
      _ = dsum us (fun u v => b u * prod xs B C u v * b v) := weighted_walk us xs B C b
      _ = dsum us (fun u v => b u * target u v * b v) := by
        unfold dsum
        apply isum_congr; intro u hu
        apply isum_congr; intro v hv
        change b u * prod (us ++ ts) B C u v * b v = b u * target u v * b v
        rw [(clean u hu).1 v (List.mem_append_left ts hv)]
      _ = _ := weighted_target us b b (List.nodup_append.mp nd).1
  have hTotal : isum us b = r*m-X := degree_total us ts B r symB reg
  have hCount : (r*m-X)*(r*m-X)-isum us (fun a => b a*b a) ≤ m*r*r*p+r*m*X := by
    rw [hTotal] at hWalk
    change isum (us ++ ts) (fun a => L a * R a) = _ at hWalk
    rw [isum_append] at hWalk
    omega
  have hSquare : isum us (fun a => b a*b a) ≤ m*r*r := by
    have h := isum_mono us (fun a => b a*b a) (fun _ => r*r) (by
      intro a ha
      exact Int.mul_self_le_mul_self (hb0 a) (cap a ha))
    have hconst : isum us (fun _ => r*r) = (r*r)*m := by
      calc
        _ = isum us (fun _ => (r*r)*1) := by simp
        _ = _ := by rw [isum_mul_left, isum_one]
    rw [hconst] at h
    grind
  have hInc := incidence_bound us ts B C r nd (Int.le_of_lt hr) symB symC binB binC clean reg
  have result := weighted_arithmetic r m X (hammingError xs B C) (ts.length : Int) p
    (isum us (fun a => b a*b a)) hr hm hInc hSquare hCount hp ht
  simpa [xs, m] using result

/-- Complete linear-order theorem for a genuine clean/dirty partition. -/
theorem partition_linear (us ts : List V) (B C : V → V → Int)
    (nd : (us ++ ts).Nodup) (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ v ∈ us ++ ts,
      err (us ++ ts) B C u v ≠ 0 ∨ err (us ++ ts) B C v u ≠ 0) :
    ((us ++ ts).length : Int) ≤ 12*hammingError (us ++ ts) B C+1 := by
  have ht := dirty_vertex_bound us ts B C dirty
  by_cases hempty : us = []
  · subst us
    simp at ht ⊢
    have he := hamming_nonneg ts B C
    omega
  · obtain ⟨v,hv,w,hw,hbv,hcw⟩ := exists_internal_maxima us B C hempty
    let r := deg (us ++ ts) B v
    let p := deg us B v * deg us C w
    have hpos := clean_positive_data (us ++ ts) B C v nd (List.mem_append_left ts hv)
      hn symB symC diagB diagC binB binC (clean v hv)
    have hr : 0 < r := by unfold r; omega
    have reg : ∀ u ∈ us, deg (us ++ ts) B u = r := by
      intro u hu
      exact clean_B_degrees_equal (us ++ ts) B C u v nd (List.mem_append_left ts hu)
        (List.mem_append_left ts hv) symB symC (clean u hu).1 (clean v hv).1
    have hP : ∀ u ∈ us, deg us B u * deg us C u ≤ p := by
      intro u hu
      have h := Int.mul_le_mul_of_nonneg_right (hbv u hu) (deg_nonneg us C binC u)
      have h' := Int.mul_le_mul_of_nonneg_left (hcw u hu) (deg_nonneg us B binB v)
      exact Int.le_trans h h'
    have hp : p ≤ hammingError (us ++ ts) B C :=
      partition_internal_product_bound us ts B C v w nd hv hw hn symB symC diagB diagC binB binC clean
    exact weighted_bound us ts B C r p nd hempty hr symB symC binB binC clean reg hP hp ht

/-- Integer adjacency form, with no supplied partition or degree assumptions. -/
theorem clique_hamming_linear (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (binB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (binC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int) ≤ 12*hammingError xs B C+1 := by
  let us := cleanVertices xs B C
  let ts := dirtyVertices xs B C
  have hnd := canonical_nodup xs B C nd
  have hlen := canonical_length xs B C
  have hn' : (us ++ ts).length % 4 ≠ 1 := by
    change (canonicalReorder xs B C).length % 4 ≠ 1
    rw [hlen]; exact hn
  have h := partition_linear us ts B C hnd hn'
    symB symC diagB diagC binB binC (canonical_clean xs B C) (canonical_dirty xs B C)
  change ((canonicalReorder xs B C).length : Int) ≤ 12*hammingError (canonicalReorder xs B C) B C+1 at h
  rw [canonical_length, canonical_hammingError] at h
  exact h

open CliqueGraph128

/-- Literal graph theorem. The error count is the pre-existing ordered
entrywise Hamming count for the ordinary integer adjacency product. -/
theorem simple_undirected_clique_error_linear (n : Nat) (B C : Adjacency n)
    (hn : n % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = false) (diagC : ∀ i, C i i = false) :
    n ≤ 12*orderedErrorCount B C+1 := by
  have symBI : ∀ i j, intAdj B i j = intAdj B j i := by
    intro i j; simp only [intAdj, symB i j]
  have symCI : ∀ i j, intAdj C i j = intAdj C j i := by
    intro i j; simp only [intAdj, symC i j]
  have diagBI : ∀ i, intAdj B i i = 0 := by
    intro i; simp [intAdj, bit, diagB i]
  have diagCI : ∀ i, intAdj C i i = 0 := by
    intro i; simp [intAdj, bit, diagC i]
  have h := clique_hamming_linear (List.finRange n) (intAdj B) (intAdj C)
    (List.nodup_finRange n) (by simpa using hn) symBI symCI diagBI diagCI
    (intAdj_binary B) (intAdj_binary C)
  rw [← orderedErrorCount_cast B C] at h
  have cast : (n : Int) ≤ ((12*orderedErrorCount B C+1 : Nat) : Int) := by simpa using h
  exact Int.ofNat_le.mp cast

end CliqueLinear79
