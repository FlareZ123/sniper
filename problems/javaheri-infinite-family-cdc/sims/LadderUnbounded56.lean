import BoundedRepair56

/-! A planar doubled-rail ladder refutes uniform finite repair without a bound.
    Edge 5*j is rung j, 5*j+1 and +2 top rails, +3 and +4 bottom rails. -/
namespace FiniteRepair56.Ladder
open FiniteRepair56 Bounded

def ix (j t : Nat) : Nat := 5*j+t

def ends : Ends := fun e =>
  let j := e/5
  match e%5 with
  | 0 => (2*j,2*j+1)
  | 1 | 2 => (2*j,2*(j+1))
  | _ => (2*j+1,2*(j+1)+1)

theorem ix_div (j t : Nat) (ht : t < 5) : ix j t / 5 = j := by
  unfold ix; omega

theorem ix_mod (j t : Nat) (ht : t < 5) : ix j t % 5 = t := by
  unfold ix; omega

theorem ix_unique (j t k s : Nat) (ht : t < 5) (hs : s < 5)
    (h : ix j t = ix k s) : j = k ∧ t = s := by
  unfold ix at h; omega

theorem edge_repr (e : Nat) : e = ix (e/5) (e%5) := by
  unfold ix; omega

theorem ends_rung (j : Nat) : ends (ix j 0) = (2*j,2*j+1) := by
  simp [ends,ix_div,ix_mod]

theorem ends_top (j b : Nat) (hb : b < 2) :
    ends (ix j (1+b)) = (2*j,2*(j+1)) := by
  have h : b = 0 ∨ b = 1 := by omega
  rcases h with rfl | rfl <;> simp [ends,ix_div,ix_mod]

theorem ends_bottom (j b : Nat) (hb : b < 2) :
    ends (ix j (3+b)) = (2*j+1,2*(j+1)+1) := by
  have h : b = 0 ∨ b = 1 := by omega
  rcases h with rfl | rfl <;> simp [ends,ix_div,ix_mod]

theorem cap_weight_mono (E : Ends) (X : Cut) {a b : Weight}
    (h : forall e, a e <= b e) (n : Nat) : cap E X a n <= cap E X b n := by
  induction n with
  | zero => simp [cap]
  | succ n ih =>
    have h1 := h n
    simp only [cap,cutTerm]
    split <;> omega

theorem cap_term_le (E : Ends) (X : Cut) (a : Weight) (e n : Nat) (he : e < n) :
    cutTerm E X a e <= cap E X a n := by
  have hm := cap_mono E X a (show e+1 <= n by omega)
  rw [cap] at hm
  omega

theorem cap_two_terms (E : Ends) (X : Cut) (a : Weight) (e f : Nat) (h : e ≠ f) :
    cutTerm E X a e + cutTerm E X a f <= cap E X a (max e f+1) := by
  by_cases hlt : e < f
  . have he := cap_term_le E X a e f hlt
    rw [Nat.max_eq_right (by omega : e <= f),cap]
    omega
  . have hf := cap_term_le E X a f e (by omega)
    rw [Nat.max_eq_left (by omega : f <= e),cap]
    omega

theorem balanced_of_uniform_support (E : Ends) (a : Weight) (q : Nat)
    (hw : forall e, a e = 0 ∨ a e = q)
    (hother : forall X e, 0 < a e -> crosses E X e ->
      exists f, f ≠ e ∧ a f = q ∧ crosses E X f) : Balanced E a := by
  intro X e hX
  by_cases he : a e = 0
  . exact ⟨0,by simp [he]⟩
  . have hq : a e = q := by rcases hw e with h | h <;> simp_all
    obtain ⟨f,hfe,hfq,hf⟩ := hother X e (by omega) hX
    have ht := cap_two_terms E X a e f (Ne.symm hfe)
    rw [(cutTerm_cases E X a e).1 hX,(cutTerm_cases E X a f).1 hf,hq,hfq] at ht
    exact ⟨max e f+1,by omega⟩

theorem balanced_zero (E : Ends) : Balanced E (fun _ => 0) := by
  intro X e h; exact ⟨0,by simp [cap]⟩

theorem balanced_from_local (E : Ends) (w : Weight)
    (h : forall e, exists a : Weight, Balanced E a ∧ (forall f, a f <= w f) ∧ a e = w e) :
    Balanced E w := by
  intro X e he
  obtain ⟨a,ha,hle,heq⟩ := h e
  obtain ⟨n,hn⟩ := ha X e he
  exact ⟨n,by rw [← heq]; exact Nat.le_trans hn (cap_weight_mono E X hle n)⟩

-- If no edge of a chain crosses, the two end vertices have the same color.
theorem chain_eq (v : Nat -> Bool) (i m : Nat) (him : i <= m)
    (h : forall j, i <= j -> j < m -> v j = v (j+1)) : v i = v m := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le him
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := ih (by omega) (fun j hj hj' => h j hj (by omega))
    have h2 := h (i+k) (by omega) (by omega)
    exact h1.trans h2

def rect (i m b q : Nat) : Weight := fun e =>
  let j := e/5
  let t := e%5
  if (t = 0 ∧ (j=i ∨ j=m)) ∨ (i <= j ∧ j < m ∧ (t=1+b ∨ t=3+b)) then q else 0

theorem rect_at (i m b q j t : Nat) (ht : t < 5) :
    rect i m b q (ix j t) =
      if (t=0 ∧ (j=i ∨ j=m)) ∨ (i <= j ∧ j<m ∧ (t=1+b ∨ t=3+b)) then q else 0 := by
  simp [rect,ix_div,ix_mod,ht]

theorem rect_rung (i m b q j : Nat) :
    rect i m b q (ix j 0) = if j=i ∨ j=m then q else 0 := by
  rw [rect_at i m b q j 0 (by decide)]; simp; split <;> split <;> omega

theorem rect_top (i m b q j : Nat) (hb : b<2) :
    rect i m b q (ix j (1+b)) = if i<=j ∧ j<m then q else 0 := by
  rw [rect_at i m b q j (1+b) (by omega)]
  simp

theorem rect_bottom (i m b q j : Nat) (hb : b<2) :
    rect i m b q (ix j (3+b)) = if i<=j ∧ j<m then q else 0 := by
  rw [rect_at i m b q j (3+b) (by omega)]
  simp

-- Every positive rectangle crossing has a distinct equal-weight crossing.
theorem rect_balanced (i m b q : Nat) (him : i<m) (hb : b<2) : Balanced ends (rect i m b q) := by
  apply balanced_of_uniform_support ends (rect i m b q) q
  . intro e; unfold rect; dsimp; split <;> simp
  intro X e he hcross
  classical
  apply Classical.byContradiction
  intro hn
  have qpos : 0<q := by
    unfold rect at he; dsimp at he; split at he <;> omega
  have hnon : forall f, f ≠ e -> rect i m b q f = q -> ¬ crosses ends X f := by
    intro f hfe hf hc; exact hn ⟨f,hfe,hf,hc⟩
  let T := fun j : Nat => X (2*j)
  let B := fun j : Nat => X (2*j+1)
  have HR : forall j, (j=i ∨ j=m) -> ix j 0 ≠ e -> T j = B j := by
    intro j hj hne
    have h := hnon (ix j 0) hne (by rw [rect_rung]; simp [hj])
    simpa [crosses,ends_rung,T,B] using h
  have HT : forall j, i<=j -> j<m -> ix j (1+b) ≠ e -> T j = T (j+1) := by
    intro j hj hj' hne
    have h := hnon (ix j (1+b)) hne (by rw [rect_top i m b q j hb]; simp [hj,hj'])
    simpa [crosses,ends_top j b hb,T] using h
  have HB : forall j, i<=j -> j<m -> ix j (3+b) ≠ e -> B j = B (j+1) := by
    intro j hj hj' hne
    have h := hnon (ix j (3+b)) hne (by rw [rect_bottom i m b q j hb]; simp [hj,hj'])
    simpa [crosses,ends_bottom j b hb,B] using h
  have es : (e%5=0 ∧ (e/5=i ∨ e/5=m)) ∨ (i<=e/5 ∧ e/5<m ∧ (e%5=1+b ∨ e%5=3+b)) := by
    by_cases h : (e%5=0 ∧ (e/5=i ∨ e/5=m)) ∨ (i<=e/5 ∧ e/5<m ∧ (e%5=1+b ∨ e%5=3+b))
    . exact h
    . simp [rect,h] at he
  let j := e/5
  have rep := edge_repr e
  rcases es with ⟨ht,hj⟩ | ⟨hj,hj',ht⟩
  . have ee : e = ix j 0 := by simpa [j,ht] using rep
    have htall := chain_eq T i m (by omega) (fun k hk hk' => HT k hk hk' (by rw [ee]; unfold ix; omega))
    have hball := chain_eq B i m (by omega) (fun k hk hk' => HB k hk hk' (by rw [ee]; unfold ix; omega))
    rcases hj with hj | hj
    . have eji : j=i := hj
      have hm := HR m (Or.inr rfl) (by rw [ee,eji]; unfold ix; omega)
      have eq : T i = B i := htall.trans (hm.trans hball.symm)
      rw [ee,eji] at hcross
      exact hcross (by simpa [ends_rung,T,B] using eq)
    . have ejm : j=m := hj
      have hi := HR i (Or.inl rfl) (by rw [ee,ejm]; unfold ix; omega)
      have eq : T m = B m := htall.symm.trans (hi.trans hball)
      rw [ee,ejm] at hcross
      exact hcross (by simpa [ends_rung,T,B] using eq)
  . have hji : i<=j := hj
    have hjm : j<m := hj'
    rcases ht with ht | ht
    . have ee : e = ix j (1+b) := by simpa [j,ht] using rep
      have hi := HR i (Or.inl rfl) (by rw [ee]; unfold ix; omega)
      have hm := HR m (Or.inr rfl) (by rw [ee]; unfold ix; omega)
      have hball := chain_eq B i m (by omega) (fun k hk hk' => HB k hk hk' (by rw [ee]; unfold ix; omega))
      have hleft := chain_eq T i j hji (fun k hk hk' => HT k hk (Nat.lt_trans hk' hjm) (by intro h; rw [ee] at h; exact (Nat.ne_of_lt hk') (ix_unique k _ j _ (by omega) (by omega) h).1))
      have hright := chain_eq T (j+1) m (Nat.succ_le_of_lt hjm) (fun k hk hk' => HT k (Nat.le_trans hji (Nat.le_trans (Nat.le_succ j) hk)) hk' (by intro h; rw [ee] at h; have hjk : j < k := hk; exact (Nat.ne_of_gt hjk) (ix_unique k _ j _ (by omega) (by omega) h).1))
      have eq : T j = T (j+1) := hleft.symm.trans (hi.trans (hball.trans (hm.symm.trans hright.symm)))
      rw [ee] at hcross
      exact hcross (by simpa [ends_top j b hb,T] using eq)
    . have ee : e = ix j (3+b) := by simpa [j,ht] using rep
      have hi := HR i (Or.inl rfl) (by rw [ee]; unfold ix; omega)
      have hm := HR m (Or.inr rfl) (by rw [ee]; unfold ix; omega)
      have htall := chain_eq T i m (by omega) (fun k hk hk' => HT k hk hk' (by rw [ee]; unfold ix; omega))
      have hleft := chain_eq B i j hji (fun k hk hk' => HB k hk (Nat.lt_trans hk' hjm) (by intro h; rw [ee] at h; exact (Nat.ne_of_lt hk') (ix_unique k _ j _ (by omega) (by omega) h).1))
      have hright := chain_eq B (j+1) m (Nat.succ_le_of_lt hjm) (fun k hk hk' => HB k (Nat.le_trans hji (Nat.le_trans (Nat.le_succ j) hk)) hk' (by intro h; rw [ee] at h; have hjk : j < k := hk; exact (Nat.ne_of_gt hjk) (ix_unique k _ j _ (by omega) (by omega) h).1))
      have eq : B j = B (j+1) := hleft.symm.trans (hi.symm.trans (htall.trans (hm.trans hright.symm)))
      rw [ee] at hcross
      exact hcross (by simpa [ends_bottom j b hb,B] using eq)

def digon (j t q : Nat) : Weight := fun e => if e=ix j t ∨ e=ix j (t+1) then q else 0

theorem digon_balanced (j t q : Nat) (ht : t=1 ∨ t=3) : Balanced ends (digon j t q) := by
  apply balanced_of_uniform_support ends (digon j t q) q
  . intro e; unfold digon; split <;> simp
  intro X e he hc
  have he' : e=ix j t ∨ e=ix j (t+1) := by
    unfold digon at he; split at he <;> omega
  have hend : ends (ix j t) = ends (ix j (t+1)) := by
    rcases ht with rfl | rfl
    . rw [show 1=1+0 by decide,show 1+0+1=1+1 by decide,ends_top j 0 (by decide),ends_top j 1 (by decide)]
    . rw [show 3=3+0 by decide,show 3+0+1=3+1 by decide,ends_bottom j 0 (by decide),ends_bottom j 1 (by decide)]
  rcases he' with rfl | rfl
  . refine ⟨ix j (t+1),by intro h; exact (by omega : t+1 ≠ t) (ix_unique j _ j _ (by omega) (by omega) h).2,by simp [digon],?_⟩
    simpa [crosses,← hend] using hc
  . refine ⟨ix j t,by intro h; exact (by omega : t ≠ t+1) (ix_unique j _ j _ (by omega) (by omega) h).2,by simp [digon],?_⟩
    simpa [crosses,hend] using hc

def half (j : Nat) : Nat := if j=0 then 1 else 2^(j-1)
def hsum : Nat -> Nat
  | 0 => 0
  | k+1 => hsum k + half k

theorem half_pos (j : Nat) : 0<half j := by
  unfold half; split <;> simp [Nat.pow_pos]

theorem hsum_succ (j : Nat) : hsum (j+1) = 2^j := by
  induction j with
  | zero => decide
  | succ j ih => rw [hsum,ih,half,ite_eq_right (by omega),Nat.add_sub_cancel,Nat.pow_succ]; omega

theorem hsum_eq_half (j : Nat) (hj : 0<j) : hsum j = half j := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  rw [hsum_succ,half,ite_eq_right (by omega)]; rfl

theorem half_twice (j : Nat) (hj : 0<j) : 2*half j = 2^j := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  rw [half,ite_eq_right (by omega),Nat.pow_succ]; simp; omega

def pp (m : Nat) : Nat -> Weight
  | 0 => fun _ => 0
  | k+1 => fun e => pp m k e + rect k m 0 (half k) e + rect k m 1 (half k) e

theorem pp_balanced (m k : Nat) (hkm : k<=m) : Balanced ends (pp m k) := by
  induction k with
  | zero => exact balanced_zero ends
  | succ k ih =>
    exact balanced_add (balanced_add (ih (by omega)) (rect_balanced k m 0 (half k) (by omega) (by decide)))
      (rect_balanced k m 1 (half k) (by omega) (by decide))

theorem pp_rung (m k j : Nat) (hkm : k<=m) :
    pp m k (ix j 0) = if j=m then 2*hsum k else if j<k then 2*half j else 0 := by
  induction k with
  | zero => simp [pp,hsum]
  | succ k ih =>
    simp only [pp]; rw [ih (by omega),rect_rung,rect_rung,hsum]
    by_cases hjm : j=m
    . simp [hjm]; omega
    . by_cases hjk : j=k
      . have hkne : k ≠ m := by omega
        simp [hjk,hkne]; omega
      . simp [hjm,hjk]; split <;> split <;> omega

theorem pp_rail (m k j t : Nat) (hkm : k<=m) (ht : 0<t) (ht' : t<5) :
    pp m k (ix j t) = if j<m then hsum (min k (j+1)) else 0 := by
  induction k with
  | zero => simp [pp,hsum]
  | succ k ih =>
    simp only [pp]; rw [ih (by omega),rect_at k m 0 (half k) j t ht',rect_at k m 1 (half k) j t ht']
    have ht0 : t ≠ 0 := by omega
    have hc : t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
    by_cases hjm : j<m
    . by_cases hkj : k<=j
      . have hm0 : min k (j+1)=k := Nat.min_eq_left (by omega)
        have hm1 : min (k+1) (j+1)=k+1 := Nat.min_eq_left (by omega)
        rcases hc with rfl | rfl | rfl | rfl <;> simp [hjm,hkj,hm0,hm1,hsum] <;> omega
      . have hm0 : min k (j+1)=j+1 := Nat.min_eq_right (by omega)
        have hm1 : min (k+1) (j+1)=j+1 := Nat.min_eq_right (by omega)
        simp [hjm,hkj,ht0,hm0,hm1]
    . simp [hjm,ht0]

def w : Weight := fun e => if e%5=0 then 2*half (e/5) else 2^(e/5)
def a (m : Nat) : Weight := pp m m

theorem w_at (j t : Nat) (ht : t<5) : w (ix j t) = if t=0 then 2*half j else 2^j := by
  simp [w,ix_div,ix_mod,ht]

theorem a_at (m j t : Nat) (hm : 0<m) (ht : t<5) :
    a m (ix j t) = if (t=0 ∧ j<=m) ∨ (t≠0 ∧ j<m) then w (ix j t) else 0 := by
  by_cases ht0 : t=0
  . subst t
    rw [a,pp_rung m m j (Nat.le_refl _),w_at j 0 (by decide)]
    by_cases h : j=m
    . simp [h,hsum_eq_half m hm]
    . simp [h]; split <;> split <;> omega
  . rw [a,pp_rail m m j t (Nat.le_refl _) (by omega) ht,w_at j t ht]
    by_cases hjm : j<m
    . simp [hjm,ht0,Nat.min_eq_right (Nat.succ_le_of_lt hjm),hsum_succ]
    . simp [hjm,ht0]

theorem a_le (m : Nat) (hm : 0<m) : forall e, a m e <= w e := by
  intro e
  have h := a_at m (e/5) (e%5) hm (by omega)
  rw [← edge_repr e] at h
  rw [h]; split <;> omega

theorem a_saturates (m N : Nat) (hm : 0<m) (hN : N<=5*m) : forall e, e<N -> a m e=w e := by
  intro e he
  have h := a_at m (e/5) (e%5) hm (by omega)
  rw [← edge_repr e] at h
  rw [h]
  split
  . rfl
  . omega

theorem a_finite (m : Nat) (hm : 0<m) : FiniteSupp (a m) := by
  refine ⟨List.range (5*(m+1)),?_⟩
  intro e he
  rw [List.mem_range]
  have h := a_at m (e/5) (e%5) hm (by omega)
  rw [← edge_repr e] at h
  split at h <;> omega

theorem w_balanced : Balanced ends w := by
  apply balanced_from_local ends w
  intro e
  let m := e+1
  refine ⟨a m,pp_balanced m m (Nat.le_refl _),a_le m (by dsimp [m]; omega),?_⟩
  exact a_saturates m (e+1) (by dsimp [m]; omega) (by dsimp [m]; omega) e (by omega)


def c : Weight := rect 0 1 0 1
def u : Weight := fun e => w e - c e
def residual (m : Nat) : Weight := fun e => w e - a m e

theorem c_at (j t : Nat) (ht : t<5) : c (ix j t) =
    if (t=0 ∧ j<=1) ∨ (j=0 ∧ (t=1 ∨ t=3)) then 1 else 0 := by
  rw [c,rect_at 0 1 0 1 j t ht]
  split <;> split <;> omega

theorem u_at (j t : Nat) (ht : t<5) : u (ix j t) =
    w (ix j t) - (if (t=0 ∧ j<=1) ∨ (j=0 ∧ (t=1 ∨ t=3)) then 1 else 0) := by
  simp [u,c_at j t ht]

theorem c_supported (e : Nat) (he : 6<=e) : c e=0 := by
  have h := c_at (e/5) (e%5) (by omega)
  rw [← edge_repr e] at h
  rw [h]; split <;> omega

theorem u_eq_off (e : Nat) (he : 6<=e) : w e=u e := by simp [u,c_supported e he]

theorem residual_at (m j t : Nat) (hm : 0<m) (ht : t<5) :
    residual m (ix j t) = if (t=0 ∧ m<j) ∨ (t≠0 ∧ m<=j) then w (ix j t) else 0 := by
  unfold residual
  rw [a_at m j t hm ht]
  split <;> split <;> omega

theorem rect_fits (z : Weight) (i m b q : Nat) (_hb : b<2)
    (hi : q<=z (ix i 0)) (hm : q<=z (ix m 0))
    (hT : forall j, i<=j -> j<m -> q<=z (ix j (1+b)))
    (hB : forall j, i<=j -> j<m -> q<=z (ix j (3+b))) :
    forall e, rect i m b q e <= z e := by
  intro e
  have h := rect_at i m b q (e/5) (e%5) (by omega)
  rw [← edge_repr e] at h
  rw [h]; split
  . rename_i hs
    rcases hs with ⟨ht,hj⟩ | ⟨hj,hj',ht⟩
    . have he : e=ix (e/5) 0 := by simpa [ht] using edge_repr e
      rcases hj with hj | hj
      . rw [he,hj]; exact hi
      . rw [he,hj]; exact hm
    . rcases ht with ht | ht
      . have he : e=ix (e/5) (1+b) := by simpa [ht] using edge_repr e
        rw [he]; exact hT _ hj hj'
      . have he : e=ix (e/5) (3+b) := by simpa [ht] using edge_repr e
        rw [he]; exact hB _ hj hj'
  . omega

theorem digon_fits (z : Weight) (j t q : Nat) (h1 : q<=z (ix j t))
    (h2 : q<=z (ix j (t+1))) : forall e, digon j t q e <= z e := by
  intro e; unfold digon
  split
  . rename_i h; rcases h with rfl | rfl <;> assumption
  . omega

theorem small_rect_fits : forall e, rect 0 1 1 1 e <= u e := by
  apply rect_fits u 0 1 1 1 (by decide)
  . decide
  . decide
  . intro j hj hj'
    have h : j=0 := by omega
    rw [h]; decide
  . intro j hj hj'
    have h : j=0 := by omega
    rw [h]; decide

theorem rung_u_large (j : Nat) (hj : 2<=j) :
    u (ix j 0) = 2^j := by
  rw [← u_eq_off (ix j 0) (by unfold ix; omega),w_at j 0 (by decide)]
  simp [half_twice j (by omega)]

theorem rail_u_large (j t : Nat) (hj : 1<=j) (ht : 0<t) (ht' : t<5) :
    u (ix j t) = 2^j := by
  rw [← u_eq_off (ix j t) (by unfold ix; omega),w_at j t ht']
  simp [show t≠0 by omega]

theorem u_local_blocks (j t : Nat) (ht : t<5) :
    exists a : Weight, Balanced ends a ∧ (forall f, a f <= u f) ∧ a (ix j t) = u (ix j t) := by
  by_cases hj : j=0 ∨ j=1 ∧ t=0
  . rcases hj with hj | ⟨hj,ht0⟩
    . rw [hj]
      have hc : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
      rcases hc with rfl | rfl | rfl | rfl | rfl
      . exact ⟨rect 0 1 1 1,rect_balanced 0 1 1 1 (by decide) (by decide),small_rect_fits,by decide⟩
      . exact ⟨fun _ => 0,balanced_zero ends,fun _ => Nat.zero_le _,by decide⟩
      . exact ⟨rect 0 1 1 1,rect_balanced 0 1 1 1 (by decide) (by decide),small_rect_fits,by decide⟩
      . exact ⟨fun _ => 0,balanced_zero ends,fun _ => Nat.zero_le _,by decide⟩
      . exact ⟨rect 0 1 1 1,rect_balanced 0 1 1 1 (by decide) (by decide),small_rect_fits,by decide⟩
    . rw [hj,ht0]
      exact ⟨rect 0 1 1 1,rect_balanced 0 1 1 1 (by decide) (by decide),small_rect_fits,by decide⟩
  . by_cases ht0 : t=0
    . have hj2 : 2<=j := by omega
      rw [ht0]
      refine ⟨rect j (j+1) 0 (2^j),rect_balanced j (j+1) 0 (2^j) (by omega) (by decide),?_,?_⟩
      . apply rect_fits u j (j+1) 0 (2^j) (by decide)
        . rw [rung_u_large j hj2]; exact Nat.le_refl _
        . rw [rung_u_large (j+1) (by omega),Nat.pow_succ]; omega
        . intro k hk hk'
          have h : k=j := by omega
          rw [h,rail_u_large j 1 (by omega) (by decide) (by decide)]; exact Nat.le_refl _
        . intro k hk hk'
          have h : k=j := by omega
          rw [h,rail_u_large j 3 (by omega) (by decide) (by decide)]; exact Nat.le_refl _
      . rw [rect_rung,rung_u_large j hj2]; simp
    . have hj1 : 1<=j := by omega
      have hc : t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
      let s := if t<=2 then 1 else 3
      have hs : s=1 ∨ s=3 := by dsimp [s]; split <;> simp
      have hst : t=s ∨ t=s+1 := by dsimp [s]; split <;> omega
      have hs0 : 0<s := by omega
      have hs5 : s+1<5 := by omega
      refine ⟨digon j s (2^j),digon_balanced j s (2^j) hs,?_,?_⟩
      . apply digon_fits u j s (2^j) <;> rw [rail_u_large j _ hj1 (by omega) (by omega)] <;> exact Nat.le_refl _
      . rw [rail_u_large j t hj1 (by omega) ht]
        unfold digon; split
        . rfl
        . rename_i h; rcases hst with hst | hst <;> simp_all

theorem u_balanced : Balanced ends u := by
  apply balanced_from_local ends u
  intro e
  obtain ⟨a,ha,hle,heq⟩ := u_local_blocks (e/5) (e%5) (by omega)
  exact ⟨a,ha,hle,by rw [← edge_repr e] at heq; exact heq⟩

theorem residual_local_blocks (m j t : Nat) (hm : 0<m) (ht : t<5) :
    exists a : Weight, Balanced ends a ∧ (forall f, a f <= residual m f) ∧ a (ix j t) = residual m (ix j t) := by
  by_cases hz : (t=0 ∧ m<j) ∨ (t≠0 ∧ m<=j)
  . rcases hz with ⟨ht0,hj⟩ | ⟨ht0,hj⟩
    . rw [ht0]
      refine ⟨rect j (j+1) 0 (2^j),rect_balanced j (j+1) 0 (2^j) (by omega) (by decide),?_,?_⟩
      . apply rect_fits (residual m) j (j+1) 0 (2^j) (by decide)
        . rw [residual_at m j 0 hm (by decide),w_at j 0 (by decide)]; simp [hj,half_twice j (by omega)]
        . rw [residual_at m (j+1) 0 hm (by decide),w_at (j+1) 0 (by decide)]
          simp [show m<j+1 by omega,half_twice (j+1) (by omega),Nat.pow_succ]; omega
        . intro k hk hk'
          have h : k=j := by omega
          rw [h,residual_at m j 1 hm (by decide),w_at j 1 (by decide)]; simp [show m<=j by omega]
        . intro k hk hk'
          have h : k=j := by omega
          rw [h,residual_at m j 3 hm (by decide),w_at j 3 (by decide)]; simp [show m<=j by omega]
      . rw [rect_rung,residual_at m j 0 hm (by decide),w_at j 0 (by decide)]
        simp [hj,half_twice j (by omega)]
    . let s := if t<=2 then 1 else 3
      have hs : s=1 ∨ s=3 := by dsimp [s]; split <;> simp
      have hst : t=s ∨ t=s+1 := by dsimp [s]; split <;> omega
      have hs0 : 0<s := by omega
      have hs5 : s+1<5 := by omega
      refine ⟨digon j s (2^j),digon_balanced j s (2^j) hs,?_,?_⟩
      . apply digon_fits (residual m) j s (2^j)
        . rw [residual_at m j s hm (by omega),w_at j s (by omega)]; simp [show s≠0 by omega,hj]
        . rw [residual_at m j (s+1) hm (by omega),w_at j (s+1) (by omega)]; simp [hj]
      . rw [residual_at m j t hm ht,w_at j t ht]; simp [ht0,hj]
        unfold digon; split
        . rfl
        . rename_i h; rcases hst with hst | hst <;> simp_all
  . exact ⟨fun _ => 0,balanced_zero ends,fun _ => Nat.zero_le _,by rw [residual_at m j t hm ht]; simp [hz]⟩

theorem residual_balanced (m : Nat) (hm : 0<m) : Balanced ends (residual m) := by
  apply balanced_from_local ends (residual m)
  intro e
  obtain ⟨a,ha,hle,heq⟩ := residual_local_blocks m (e/5) (e%5) hm (by omega)
  exact ⟨a,ha,hle,by rw [← edge_repr e] at heq; exact heq⟩


theorem c_le_w : forall (e : Nat), c e <= w e := by
  intro e
  by_cases he : 6<=e
  . rw [c_supported e he]; exact Nat.zero_le _
  . have hel : e<6 := Nat.lt_of_not_ge he
    have h : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 := by omega
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> decide

def b (m : Nat) : Weight := correct (a m) w u

theorem b_add_c (m : Nat) (hm : 2<=m) : forall e, b m e+c e=a m e := by
  intro e
  have hw := c_le_w e
  have ha := a_le m (by omega) e
  have hc : c e<=a m e := by
    by_cases he : 6<=e
    . rw [c_supported e he]; exact Nat.zero_le _
    . rw [a_saturates m 6 (by omega) (by omega) e (Nat.lt_of_not_ge he)]; exact hw
  unfold b correct SafeSaturation.correct u
  omega

def stripe : Cut := fun v => v%2 == 0

theorem stripe_rung (z : Weight) (j : Nat) :
    cutTerm ends stripe z (ix j 0) = z (ix j 0) := by
  unfold cutTerm; rw [ends_rung]; simp [stripe,Nat.add_mod]

theorem stripe_cross (j : Nat) : crosses ends stripe (ix j 0) := by
  unfold crosses; rw [ends_rung]; simp [stripe,Nat.add_mod]

theorem stripe_rail (z : Weight) (j t : Nat) (ht : 0<t) (ht' : t<5) :
    cutTerm ends stripe z (ix j t) = 0 := by
  have hc : t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  rcases hc with rfl | rfl | rfl | rfl
  . unfold cutTerm; rw [show 1=1+0 by decide,ends_top j 0 (by decide)]; simp [stripe]
  . unfold cutTerm; rw [show 2=1+1 by decide,ends_top j 1 (by decide)]; simp [stripe]
  . unfold cutTerm; rw [show 3=3+0 by decide,ends_bottom j 0 (by decide)]; simp [stripe,Nat.add_mod]
  . unfold cutTerm; rw [show 4=3+1 by decide,ends_bottom j 1 (by decide)]; simp [stripe,Nat.add_mod]

theorem stripe_block (z : Weight) (k : Nat) :
    cap ends stripe z (5*(k+1)) = cap ends stripe z (5*k) + z (ix k 0) := by
  rw [show 5*(k+1)=5*k+1+1+1+1+1 by omega,cap,cap,cap,cap,cap]
  rw [show 5*k+1+1+1+1=ix k 4 by unfold ix; omega,
      show 5*k+1+1+1=ix k 3 by unfold ix; omega,
      show 5*k+1+1=ix k 2 by unfold ix; omega,
      show 5*k+1=ix k 1 by unfold ix; omega,
      show 5*k=ix k 0 by unfold ix; omega]
  rw [stripe_rung z k,stripe_rail z k 1 (by decide) (by decide),stripe_rail z k 2 (by decide) (by decide),
    stripe_rail z k 3 (by decide) (by decide),stripe_rail z k 4 (by decide) (by decide)]
  rw [show ix k 0=5*k by unfold ix; omega]
  simp

theorem stripe_a (m k : Nat) (hm : 0<m) (hk : k<=m+1) :
    cap ends stripe (a m) (5*k) = 2*hsum k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [stripe_block,ih (by omega),a_at m k 0 hm (by decide),w_at k 0 (by decide),hsum]
    simp [show k<=m by omega]; omega

theorem stripe_c (k : Nat) : cap ends stripe c (5*k) = min k 2 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [stripe_block,ih,c_at k 0 (by decide)]
    simp; split <;> omega

theorem a_zero_after (m e : Nat) (hm : 0<m) (he : 5*(m+1)<=e) : a m e=0 := by
  have h := a_at m (e/5) (e%5) hm (by omega)
  rw [← edge_repr e] at h
  rw [h]; split <;> omega

theorem b_zero_after (m e : Nat) (hm : 2<=m) (he : 5*(m+1)<=e) : b m e=0 := by
  have h := b_add_c m hm e
  rw [a_zero_after m e (by omega) he] at h
  omega

theorem cap_upper_finite (E : Ends) (X : Cut) (z : Weight) (L : Nat)
    (hz : forall e, L<=e -> z e=0) (n : Nat) : cap E X z n<=cap E X z L := by
  by_cases h : n<=L
  . exact cap_mono E X z h
  . obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le (by omega : L<=n)
    have hall : forall k, cap E X z (L+k)=cap E X z L := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        have ht : cutTerm E X z (L+k)=0 := by unfold cutTerm; rw [hz _ (by omega)]; split <;> rfl
        rw [show L+(k+1)=L+k+1 by omega,cap,ht,ih]; simp
    rw [hall k]; exact Nat.le_refl _

theorem stripe_b_exact (m : Nat) (hm : 2<=m) :
    cap ends stripe (b m) (5*(m+1)) = 2^(m+1)-2 := by
  have h := cap_add_identity ends stripe stripe stripe (b m) c (a m) (fun e => by
    unfold cutTerm; split <;> simp [b_add_c m hm e]) (5*(m+1))
  rw [stripe_a m (m+1) (by omega) (Nat.le_refl _),stripe_c,hsum_succ] at h
  rw [Nat.pow_succ]; omega

theorem b_heavy (m : Nat) (hm : 2<=m) : b m (ix m 0)=2^m := by
  have h := b_add_c m hm (ix m 0)
  rw [c_supported (ix m 0) (by unfold ix; omega),a_at m m 0 (by omega) (by decide),w_at m 0 (by decide)] at h
  simp [half_twice m (by omega)] at h
  exact h

theorem b_not_balanced (m : Nat) (hm : 2<=m) : ¬ Balanced ends (b m) := by
  intro h
  obtain ⟨n,hn⟩ := h stripe (ix m 0) (stripe_cross m)
  rw [b_heavy m hm] at hn
  have hupper := cap_upper_finite ends stripe (b m) (5*(m+1)) (fun e he => b_zero_after m e hm he) n
  rw [stripe_b_exact m hm,Nat.pow_succ] at hupper
  have hp : 0<2^m := by simp [Nat.pow_pos]
  omega

theorem unbounded_counterexample :
    (forall e, 6<=e -> w e=u e) ∧ Balanced ends w ∧ Balanced ends u /\
    (forall N, exists m, 2<=m ∧ FiniteSupp (a m) /\
      (forall e, a m e<=w e) ∧ (forall e, e<N -> a m e=w e) /\
      Balanced ends (a m) ∧ Balanced ends (residual m) ∧ ¬ Balanced ends (b m)) := by
  refine ⟨u_eq_off,w_balanced,u_balanced,?_⟩
  intro N
  let m := N+2
  exact ⟨m,by dsimp [m]; omega,a_finite m (by dsimp [m]; omega),a_le m (by dsimp [m]; omega),
    a_saturates m N (by dsimp [m]; omega) (by dsimp [m]; omega),pp_balanced m m (Nat.le_refl _),
    residual_balanced m (by dsimp [m]; omega),b_not_balanced m (by dsimp [m]; omega)⟩

theorem not_uniform : ¬ Uniform ends w u 6 := by
  intro h
  obtain ⟨N,_,hN⟩ := h
  obtain ⟨m,hm,_,hle,hsat,hbal,_,hbad⟩ := unbounded_counterexample.2.2.2 N
  exact hbad (hN (a m) hle hsat hbal)

#print axioms rect_balanced
#print axioms digon_balanced
#print axioms pp_balanced
#print axioms a_saturates
#print axioms u_balanced
#print axioms residual_balanced
#print axioms stripe_b_exact
#print axioms unbounded_counterexample
#print axioms not_uniform

-- Exact incidence list of the doubled-rail ladder (no loops).
def incidence : Incidence := fun v =>
  let j := v/2
  let t := if v%2=0 then 1 else 3
  [ix j 0,ix j t,ix j (t+1)] ++
    if j=0 then [] else [ix (j-1) t,ix (j-1) (t+1)]

theorem even_paired (z : Weight)
    (hr : forall j, exists k, z (ix j 0)=2*k)
    (hp : forall j t, (t=1 ∨ t=3) -> z (ix j t)=z (ix j (t+1))) : EvenWeight incidence z := by
  intro v
  let j := v/2
  let t := if v%2=0 then 1 else 3
  have ht : t=1 ∨ t=3 := by dsimp [t]; split <;> simp
  obtain ⟨k,hk⟩ := hr j
  change exists l, (([ix j 0,ix j t,ix j (t+1)] ++
      (if j=0 then [] else [ix (j-1) t,ix (j-1) (t+1)])).map z).sum = 2*l
  by_cases hj : j=0
  . refine ⟨k+z (ix j t),?_⟩
    rw [ite_eq_left hj]
    change z (ix j 0) + (z (ix j t) + (z (ix j (t+1)) + 0)) = _
    have h := hp j t ht; omega
  . refine ⟨k+z (ix j t)+z (ix (j-1) t),?_⟩
    rw [ite_eq_right hj]
    change z (ix j 0) + (z (ix j t) + (z (ix j (t+1)) + (z (ix (j-1) t) + (z (ix (j-1) (t+1)) + 0)))) = _
    rw [hk,hp j t ht,hp (j-1) t ht]; omega

theorem w_even : EvenWeight incidence w := by
  apply even_paired w
  . intro j; exact ⟨half j,by rw [w_at j 0 (by decide)]; simp⟩
  . intro j t ht; rcases ht with rfl | rfl <;> rw [w_at j _ (by decide),w_at j _ (by decide)] <;> rfl

theorem a_even (m : Nat) (hm : 0<m) : EvenWeight incidence (a m) := by
  apply even_paired (a m)
  . intro j
    rw [a_at m j 0 hm (by decide),w_at j 0 (by decide)]
    by_cases hj : j<=m
    . exact ⟨half j,by simp [hj]⟩
    . exact ⟨0,by simp [hj]⟩
  . intro j t ht; rcases ht with rfl | rfl <;>
      rw [a_at m j _ hm (by decide),a_at m j _ hm (by decide),w_at j _ (by decide),w_at j _ (by decide)] <;> simp

theorem c_even : EvenWeight incidence c := by
  intro v
  by_cases hv : v<4
  . have h : v=0 ∨ v=1 ∨ v=2 ∨ v=3 := by omega
    rcases h with rfl | rfl | rfl | rfl <;> exact ⟨1,by decide⟩
  . refine ⟨0,?_⟩
    let j := v/2
    let t := if v%2=0 then 1 else 3
    have hj : 2<=j := by dsimp [j]; omega
    have ht : t=1 ∨ t=3 := by dsimp [t]; split <;> simp
    change (([ix j 0,ix j t,ix j (t+1)] ++
      (if j=0 then [] else [ix (j-1) t,ix (j-1) (t+1)])).map c).sum = 2*0
    rw [ite_eq_right (show j≠0 by omega)]
    change c (ix j 0) + (c (ix j t) + (c (ix j (t+1)) + (c (ix (j-1) t) + (c (ix (j-1) (t+1)) + 0)))) = _
    rw [c_supported (ix j 0) (by unfold ix; omega),c_supported (ix j t) (by unfold ix; omega),
      c_supported (ix j (t+1)) (by unfold ix; omega),c_supported (ix (j-1) t) (by unfold ix; omega),
      c_supported (ix (j-1) (t+1)) (by unfold ix; omega)]

theorem u_even : EvenWeight incidence u := by
  apply even_balance incidence u c w (fun _ => 0)
  . intro e; have h := c_le_w e; unfold u; omega
  . exact c_even
  . exact w_even
  . exact zero_even incidence

theorem residual_even (m : Nat) (hm : 0<m) : EvenWeight incidence (residual m) := by
  apply even_balance incidence (residual m) (a m) w (fun _ => 0)
  . intro e; have h := a_le m hm e; unfold residual; omega
  . exact a_even m hm
  . exact w_even
  . exact zero_even incidence

theorem even_unbounded_counterexample :
    (forall e, 6<=e -> w e=u e) ∧ EvenWeight incidence w ∧ EvenWeight incidence u /\
    Balanced ends w ∧ Balanced ends u /\
    (forall N, exists m, 2<=m ∧ FiniteSupp (a m) /\
      (forall e, a m e<=w e) ∧ (forall e, e<N -> a m e=w e) /\
      EvenWeight incidence (a m) ∧ EvenWeight incidence (residual m) /\
      Balanced ends (a m) ∧ Balanced ends (residual m) ∧ ¬ Balanced ends (b m)) := by
  refine ⟨u_eq_off,w_even,u_even,w_balanced,u_balanced,?_⟩
  intro N
  obtain ⟨m,hm,hfin,hle,hsat,hbal,hres,hbad⟩ := unbounded_counterexample.2.2.2 N
  exact ⟨m,hm,hfin,hle,hsat,a_even m (by omega),residual_even m (by omega),hbal,hres,hbad⟩

#print axioms w_even
#print axioms a_even
#print axioms c_even
#print axioms u_even
#print axioms residual_even
#print axioms even_unbounded_counterexample
end FiniteRepair56.Ladder
