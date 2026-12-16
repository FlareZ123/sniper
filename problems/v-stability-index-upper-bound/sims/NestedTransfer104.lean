import Std

namespace NestedTransfer104

-- The arithmetic and cap-repair core. The finite-group and monomial bridges
-- are established in the accompanying manuscript, not assumed as axioms here.
def capSum {n : Nat} (c : Fin n -> Int) : Int := (List.ofFn c).sum

def Fits {n : Nat} (q c : Fin n -> Int) : Prop :=
  forall i, c i <= q i

def FitsExcept {n : Nat} (q c : Fin n -> Int) (j : Fin n) : Prop :=
  forall i, c i <= q i + (if i = j then 1 else 0)

def gain {n : Nat} (s t : Int) (c : Fin n -> Int) : Int := s+t-capSum c

def Blocker {n : Nat} (q c : Fin n -> Int) (gamma s t : Int) (j : Fin n) : Prop :=
  FitsExcept q c j /\ c j = q j+1 /\ gamma+1 <= gain s t c

theorem capSum_congr {n : Nat} {a b : Fin n -> Int}
    (h : forall i, a i = b i) : capSum a = capSum b := by
  have he : a = b := funext h
  rw [he]

theorem capSum_cons {n : Nat} (c : Fin (n+1) -> Int) :
    capSum c = c 0 + capSum (fun i : Fin n => c i.succ) := by
  simp [capSum, List.ofFn_succ, List.sum_cons]

theorem capSum_mono {n : Nat} (a b : Fin n -> Int)
    (h : forall i, a i <= b i) : capSum a <= capSum b := by
  induction n with
  | zero => simp [capSum]
  | succ n ih =>
    rw [capSum_cons, capSum_cons]
    have ht := ih (fun i => a i.succ) (fun i => b i.succ) (fun i => h i.succ)
    have hh := h 0
    omega

theorem capSum_add {n : Nat} (a b : Fin n -> Int) :
    capSum (fun i => a i+b i) = capSum a + capSum b := by
  induction n with
  | zero => simp [capSum]
  | succ n ih =>
    rw [capSum_cons, capSum_cons, capSum_cons]
    rw [ih (fun i => a i.succ) (fun i => b i.succ)]
    omega

theorem capSum_zero (n : Nat) : capSum (fun _ : Fin n => (0:Int)) = 0 := by
  induction n with
  | zero => simp [capSum]
  | succ n ih => rw [capSum_cons]; simpa using ih

theorem capSum_single {n : Nat} (j : Fin n) :
    capSum (fun i : Fin n => if i=j then (1:Int) else 0) = 1 := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    rw [capSum_cons]
    cases j using Fin.cases with
    | zero =>
      have ht : (fun i : Fin n => if i.succ = (0 : Fin (n+1)) then (1:Int) else 0) = (fun _ : Fin n => (0:Int)) := by
        funext i; simp [Fin.succ_ne_zero i]
      rw [ht, capSum_zero n]; simp
    | succ j =>
      have ht : (fun i : Fin n => if i.succ = j.succ then (1:Int) else 0) =
          (fun i : Fin n => if i=j then (1:Int) else 0) := by
        funext i; simp
      have h0 : Not ((0 : Fin (n+1)) = j.succ) := Ne.symm (Fin.succ_ne_zero j)
      simp only [h0, ite_false, Int.zero_add]
      rw [ht, ih j]

theorem one_cap_drop {n : Nat} (a b : Fin n -> Int) (j : Fin n)
    (h : forall i, b i <= a i) (hj : b j+1 <= a j) :
    capSum b+1 <= capSum a := by
  have hm : forall i, b i + (if i=j then (1:Int) else 0) <= a i := by
    intro i; by_cases hi : i=j
    · subst i; simpa using hj
    · simpa [hi] using h i
  have hs := capSum_mono _ _ hm
  rw [capSum_add, capSum_single j] at hs
  exact hs

theorem two_cap_drops {n : Nat} (a b : Fin n -> Int) (i j : Fin n)
    (hij : Not (i = j)) (h : forall z, b z <= a z)
    (hi : b i+1 <= a i) (hj : b j+1 <= a j) :
    capSum b+2 <= capSum a := by
  have hm : forall z, b z+(if z=i then (1:Int) else 0)+(if z=j then 1 else 0) <= a z := by
    intro z
    by_cases hz : z=i
    · subst z; simpa [hij] using hi
    · by_cases hw : z=j
      · subst z; simpa [Ne.symm hij] using hj
      · simpa [hz,hw] using h z
  have hs := capSum_mono _ _ hm
  rw [capSum_add, capSum_add, capSum_single i, capSum_single j] at hs
  omega

theorem one_factor_repair {n : Nat} (a b : Fin n -> Int) (j : Fin n)
    (s t : Int) (h : forall i, b i <= a i) (hj : b j+1 <= a j) :
    gain s t a <= gain (s-1) t b := by
  have hs := one_cap_drop a b j h hj
  unfold gain
  omega

theorem two_hit_repair_impossible {n : Nat} (a b : Fin n -> Int) (i j : Fin n)
    (s t gamma : Int) (hij : Not (i = j)) (h : forall z, b z <= a z)
    (hi : b i+1 <= a i) (hj : b j+1 <= a j)
    (hG : gain s t a = gamma) (hordinary : gain (s-1) t b <= gamma) : False := by
  have hs := two_cap_drops a b i j hij h hi hj
  unfold gain at *
  omega

theorem blocker_of_fit_except {n : Nat} (q c : Fin n -> Int) (j : Fin n)
    (s t gamma : Int) (hfit : FitsExcept q c j)
    (hG : gamma+1 <= gain s t c) (hordinary : Fits q c -> gain s t c <= gamma) :
    Blocker q c gamma s t j := by
  refine ⟨hfit, ?_, hG⟩
  have hupper := hfit j
  simp at hupper
  by_cases hn : c j = q j+1
  · exact hn
  · have hj : c j <= q j := by omega
    have hf : Fits q c := by
      intro i; by_cases hi : i=j
      · subst i; exact hj
      · have h := hfit i; simpa [hi] using h
    have hle := hordinary hf
    omega

-- Opposite exceptional-row recycling: if the private source's cap has
-- been repaired, a transferred high-gain count is a blocker for the other
-- row, even if it is not an ordinary feasible count.
theorem recycle_blocker {n : Nat} (q L W C : Fin n -> Int) (j w : Fin n)
    (s t gamma : Int) (hjw : Not (j = w))
    (hL : FitsExcept q L j) (hW : FitsExcept q W w)
    (hC : forall i, C i <= max (L i) (W i)) (hprivate : C j <= q j)
    (hG : gamma+1 <= gain s t C) (hordinary : Fits q C -> gain s t C <= gamma) :
    Blocker q C gamma s t w := by
  apply blocker_of_fit_except q C w s t gamma _ hG hordinary
  intro i
  by_cases hi : i=j
  · subst i; simpa [hjw] using hprivate
  · have hl := hL i; simp [hi] at hl
    have hw := hW i
    have hc := hC i
    by_cases hiw : i=w
    · subst i; simp at hw ⊢; omega
    · simp [hiw] at hw ⊢; omega

-- The top double-overrun becomes (S+1,t-1); deleting one u gives
-- (S,t-1), which is already ordinary feasible since v is full support.
theorem overrun_counts (S T s t X Y : Int)
    (hX : X=S-s+1) (hY : Y=T-t+1) :
    s+X=S+1 /\ T-Y=t-1 /\ s+X-1=S := by omega

theorem overrun_other (S T s t x X Y : Int)
    (hx : x<s) (hX : X=S-s+1) (hY : Y=T-t+1) :
    x+X<=S /\ T-Y=t-1 := by omega

theorem overrun_zero_support_repair {n : Nat} (q a b : Fin n -> Int) (j : Fin n)
    (s t gamma : Int) (hmono : forall i, b i<=a i)
    (hfit : Fits q b) (heq : a j=b j) (hG : gain s t a=gamma)
    (hbound : gain (s-1) t b<=gamma) :
    FitsExcept q a j \/ (Fits q b /\ b j=a j /\ gain (s-1) t b=gamma) := by
  by_cases hf : FitsExcept q a j
  · exact Or.inl hf
  · right
    classical
    unfold FitsExcept at hf
    obtain ⟨i, hi⟩ := Classical.not_forall.mp hf
    have hi := Int.not_le.mp hi
    have hd : b i+1<=a i := by
      have hb := hfit i
      by_cases hij : i=j
      · subst i; simp at hi; omega
      · simp [hij] at hi; omega
    have hg := one_factor_repair a b i s t hmono hd
    exact ⟨hfit, heq.symm, by omega⟩

theorem trim_one (P e e0 : Int)
    (hP : 1<=P) (he : 0<=e) (he0 : e0<P) :
    1<=P+e-e0 := by omega

theorem trim_two (Q f f0 E : Int)
    (hQ : 1<=Q) (hf : 0<=f) (hf0 : f0<Q) (hE : E<Q) :
    E<=2*Q+f-f0 := by omega

theorem trim_two_cost (Q f f0 E : Int)
    (hf0 : f0<Q) (hE : E<Q) (h : Q+f-f0<E) :
    2<=Q-1-f := by omega

theorem separate_slopes (A B Xmax Ymax xr yr xl yl : Int)
    (hA : 0<A) (hB : 0<B) (hr : yr<=Ymax) (hl : xl<=Xmax)
    (h1 : xr*B<yr*A) (h2 : yl*A<xl*B)
    (h3 : Xmax<xr) (h4 : Ymax<yl) : False := by
  have hx : xl<xr := by omega
  have hy : yr<yl := by omega
  have hx' := Int.mul_lt_mul_of_pos_right hx hB
  have hy' := Int.mul_lt_mul_of_pos_right hy hA
  omega

theorem surplus_identity (P Q a b g e f : Int) :
    P*a+e+Q*b+f-(g*P+Q-2) =
      Q*(a+b-g+1)-(P-Q)*(g-1-a)-(P-1-e)-(Q-1-f) := by
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_one]
  rw [Int.mul_comm P g, Int.mul_comm Q g]
  omega

theorem surplus_bound (P Q a b g e f : Int)
    (hPQ : Q<=P) (ha : a<=g-1) (he : e<P) (hf : f<Q) :
    P*a+e+Q*b+f-(g*P+Q-2)<=Q*(a+b-g+1)-(P-1-e)-(Q-1-f) := by
  rw [surplus_identity]
  have h := Int.mul_nonneg (show 0<=P-Q by omega) (show 0<=g-1-a by omega)
  omega

theorem top_overrun_deficits (Q P a g e f D : Int)
    (hPQ : Q<=P) (ha : a<=g-1) (he : e<=P-2) (hf : f<=Q-2)
    (hD : Q-2<=D)
    (hB : D<=Q-(P-Q)*(g-1-a)-(P-1-e)-(Q-1-f)) :
    e=P-2 /\ f=Q-2 /\ D=Q-2 := by
  have h := Int.mul_nonneg (show 0<=P-Q by omega) (show 0<=g-1-a by omega)
  omega

theorem lift_threshold (k R Q n S T : Int)
    (h : k+2*n<=S+T+1) (hD : S+T<=R+2*Q-2) :
    k<R+2*Q-2*n := by omega

theorem no_late_no_descent (k R Q S T : Int)
    (h : k<=S+T-1) (hD : S+T<=R+Q-2) :
    k<=R+Q-3 := by omega

#print axioms capSum_mono
#print axioms capSum_add
#print axioms capSum_single
#print axioms one_cap_drop
#print axioms two_cap_drops
#print axioms one_factor_repair
#print axioms two_hit_repair_impossible
#print axioms blocker_of_fit_except
#print axioms recycle_blocker
#print axioms overrun_counts
#print axioms overrun_other
#print axioms overrun_zero_support_repair
#print axioms trim_one
#print axioms trim_two
#print axioms trim_two_cost
#print axioms separate_slopes
#print axioms surplus_identity
#print axioms surplus_bound
#print axioms top_overrun_deficits
#print axioms lift_threshold
#print axioms no_late_no_descent

end NestedTransfer104
