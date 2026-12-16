import TightTorus46

namespace TightTorus46

/-- Exact radius test on a cycle: the difference of two lifts has a
representative in the integer interval [-d,d]. -/
def Close (m d : Nat) (x y : Int) : Prop :=
  ∃ q : Int, -(d:Int) ≤ y-x+q*(m:Int) ∧ y-x+q*(m:Int) ≤ d

theorem close_symm {m d : Nat} {x y : Int} (h : Close m d x y) :
    Close m d y x := by
  obtain ⟨q, h1, h2⟩ := h
  refine ⟨-q, ?_, ?_⟩ <;> rw [Int.neg_mul] <;> omega

theorem close_shift_right {m d : Nat} {x y : Int} (h : Close m d x y) (q : Int) :
    Close m d x (y+q*(m:Int)) := by
  obtain ⟨r, h1,h2⟩ := h
  refine ⟨r-q, ?_, ?_⟩ <;> rw [Int.sub_mul] <;> omega

theorem close_shift_left {m d : Nat} {x y : Int} (h : Close m d x y) (q : Int) :
    Close m d (x+q*(m:Int)) y := close_symm (close_shift_right (close_symm h) q)

theorem close_translate {m d : Nat} {x y : Int} (h : Close m d x y) (z : Int) :
    Close m d (x+z) (y+z) := by
  obtain ⟨q,h1,h2⟩ := h
  exact ⟨q, by omega, by omega⟩

theorem arc_not_close (m P arc : Nat) (x : Int) (hp : 0 < P)
    (hl : P ≤ arc) (hu : arc+P ≤ m) : ¬Close m (P-1) x (x+(arc:Int)) := by
  intro h
  obtain ⟨q,h1,h2⟩ := h
  by_cases hq : 0 ≤ q
  · have hm : 0 ≤ q*(m:Int) := Int.mul_nonneg hq (by omega)
    omega
  · have hm : 0 ≤ (-q-1)*(m:Int) := Int.mul_nonneg (by omega) (by omega)
    rw [Int.sub_mul, Int.neg_mul, Int.one_mul] at hm
    omega

theorem span_total_all (g : Nat → Nat) (K n : Nat)
    (per : ∀ i, g (i+K)=g i) (h : span g 0 K=n) : ∀ i, span g i K=n := by
  intro i
  have h1 := span_add g 0 i K
  have h2 := span_add g 0 K i
  rw [Nat.add_comm i K] at h1
  simp only [Nat.zero_add] at h1 h2
  rw [show K = 0+K by omega, span_period g K per] at h2
  simp only [Nat.zero_add, h] at h2
  omega

theorem span_prefix (g : Nat → Nat) (i h : Nat) :
    span g 0 (i+h)=span g 0 i+span g i h := by
  simpa using span_add g 0 i h

theorem span_prefix_period (g : Nat → Nat) (K n : Nat)
    (per : ∀ i, g (i+K)=g i) (total : span g 0 K=n) (i : Nat) :
    span g 0 (i+K)=span g 0 i+n := by
  rw [span_prefix, span_total_all g K n per total]

theorem span_prefix_multiple (g : Nat → Nat) (K n : Nat)
    (per : ∀ i, g (i+K)=g i) (total : span g 0 K=n) (q r : Nat) :
    span g 0 (r+q*K)=span g 0 r+q*n := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc, span_prefix_period g K n per total, ih, Nat.succ_mul]
    omega

/-- Any strictly increasing prefix sequence starting at zero brackets every
nonnegative integer, with no bound or enumeration assumption. -/
theorem bracket (f : Nat → Nat) (h0 : f 0=0) (inc : ∀ k, f k<f (k+1)) :
    ∀ t, ∃ k, f k≤t ∧ t<f (k+1) := by
  intro t
  induction t with
  | zero => exact ⟨0, by omega, by have := inc 0; omega⟩
  | succ t ih =>
    obtain ⟨k,h1,h2⟩ := ih
    by_cases h3 : t+1<f (k+1)
    · exact ⟨k,by omega,h3⟩
    · exact ⟨k+1,by omega,by have := inc (k+1); omega⟩

/-- Actual cyclic packing of prefix coordinates, not only local span tests. -/
theorem packing (g u : Nat → Nat) (a P D K m n b : Nat)
    (ha : 2≤a) (hm : m=a*P) (tight : (a-1)*D<P)
    (pg : ∀ i, g (i+K)=g i) (pu : ∀ i, u (i+K)=u i)
    (tg : span g 0 K=n) (tx : span (fun i=>P+u i) 0 K=b*m)
    (vmin : ∀ k, P≤span g k a) (shift : ∀ k, u k≤D)
    (short : ∀ k, span g k (a-1)<P → span u k (a-1)=0)
    (i j : Nat) (hij : i<j) (hj : j<K) :
    ¬(Close m (P-1) (span (fun k=>P+u k) 0 i) (span (fun k=>P+u k) 0 j) ∧
      Close n (P-1) (span g 0 i) (span g 0 j)) := by
  let x := fun k => span (fun k=>P+u k) 0 k
  let y := fun k => span g 0 k
  let h := j-i
  let r := i+K-j
  have hh : 1≤h := by dsimp [h]; omega
  have hr : 1≤r := by dsimp [r]; omega
  have eh : i+h=j := by dsimp [h]; omega
  have er : j+r=i+K := by dsimp [r]; omega
  have hx : x j=x i+span (fun k=>P+u k) i h := by
    dsimp [x]; rw [← span_prefix, eh]
  have hy : y j=y i+span g i h := by dsimp [y]; rw [← span_prefix,eh]
  have hxrev : x (i+K)=x j+span (fun k=>P+u k) j r := by
    dsimp [x]; rw [← span_prefix,er]
  have hyrev : y (i+K)=y j+span g j r := by dsimp [y]; rw [← span_prefix,er]
  have yperiod : y (i+K)=y i+n := span_prefix_period g K n pg tg i
  have xperiod : x (i+K)=x i+b*m := by
    apply span_prefix_period _ K _ _ tx
    intro k; rw [pu]
  have hp : 0<P := by omega
  intro hc
  change Close m (P-1) (x i:Int) (x j:Int) ∧ Close n (P-1) (y i:Int) (y j:Int) at hc
  by_cases hf : span g i h<P
  · have ⟨hl,hu⟩ := short_vertical_packing g u a P D i h ha hh tight vmin shift short hf
    rw [← hm] at hu
    have H := arc_not_close m P (span (fun k=>P+u k) i h) (x i:Int) hp hl hu
    apply H
    rw [hx] at hc
    exact hc.1
  · by_cases hb : span g j r<P
    · have ⟨hl,hu⟩ := short_vertical_packing g u a P D j r ha hr tight vmin shift short hb
      rw [← hm] at hu
      have H := arc_not_close m P (span (fun k=>P+u k) j r) (x j:Int) hp hl hu
      have hc' := close_shift_right (close_symm hc.1) (b:Int)
      have he : (x (i+K):Int)=(x i:Int)+(b:Int)*(m:Int) := by rw [xperiod]; simp
      rw [← he,hxrev] at hc'
      exact H hc'
    · have hu : span g i h+P≤n := by omega
      have H := arc_not_close n P (span g i h) (y i:Int) hp (by omega) hu
      rw [hy] at hc
      exact H hc.2


/-- Coverage of one cycle by consecutive points with gaps and closing gap
at most 2d+1, proven directly using the integer-radius test. -/
theorem cover_cycle (f : Nat → Nat) (m d a : Nat)
    (ha : 1≤a) (hm : 0<m) (h0 : f 0=0)
    (inc : ∀ k, f k<f (k+1)) (gap : ∀ k, f (k+1)≤f k+2*d+1)
    (endlo : f (a-1)<m) (endhi : m≤f (a-1)+2*d+1)
    (x : Nat) (hx : x<m) : ∃ t, t<a ∧ Close m d (x:Int) (f t:Int) := by
  by_cases he : f (a-1)≤x
  · by_cases hnear : x≤f (a-1)+d
    · exact ⟨a-1, by omega, 0, by simp; omega, by simp; omega⟩
    · have hwrap : m≤x+d := by omega
      refine ⟨0, by omega, 1, ?_, ?_⟩ <;> simp [h0] <;> omega
  · obtain ⟨k,h1,h2⟩ := bracket f h0 inc x
    have mono : ∀ r s, r≤s → f r≤f s := by
      intro r s hrs
      induction s with
      | zero =>
        have h : r=0 := by omega
        simp [h]
      | succ s ih =>
        by_cases h : r=s+1
        · simp [h]
        · have := ih (by omega); have := inc s; omega
    have hk : k<a-1 := by
      apply Classical.byContradiction
      intro h
      have := mono (a-1) k (by omega)
      omega
    by_cases hnear : x≤f k+d
    · exact ⟨k,by omega,0,by simp; omega,by simp; omega⟩
    · have := gap k
      exact ⟨k+1,by omega,0,by simp; omega,by simp; omega⟩

/-- The same coverage theorem for any translate of the first center. -/
theorem cover_translate (f : Nat → Nat) (m d a : Nat)
    (ha : 1≤a) (hm : 0<m) (h0 : f 0=0)
    (inc : ∀ k, f k<f (k+1)) (gap : ∀ k, f (k+1)≤f k+2*d+1)
    (endlo : f (a-1)<m) (endhi : m≤f (a-1)+2*d+1)
    (x z : Int) : ∃ t, t<a ∧ Close m d x ((f t:Int)+z) := by
  let r := (x-z)%(m:Int)
  have hn : 0≤r := Int.emod_nonneg _ (by omega)
  have hlt : r<(m:Int) := Int.emod_lt_of_pos _ (by omega)
  have hr : (r.toNat:Int)=r := Int.toNat_of_nonneg hn
  have he : r+(x-z)/(m:Int)*(m:Int)=x-z := Int.emod_add_ediv_mul _ _
  obtain ⟨t,ht,htclose⟩ := cover_cycle f m d a ha hm h0 inc gap endlo endhi r.toNat (by omega)
  rw [hr] at htclose
  have hh := close_shift_left (close_translate htclose z) ((x-z)/(m:Int))
  have hx : r+z+(x-z)/(m:Int)*(m:Int)=x := by omega
  rw [hx] at hh
  exact ⟨t,ht,hh⟩

/-- Actual domination by the finite family of K periodic prefix coordinates.
The row chosen may wrap around; the final index reduction accounts for both
horizontal and vertical period lifts. -/
theorem domination (g u : Nat → Nat) (a P D K m n b d : Nat)
    (ha : 2≤a) (hK : 0<K) (hm : m=a*P) (tight : (a-1)*D<P)
    (hL : P+D=2*d+1) (hn : 2*d+1<n)
    (pg : ∀ i, g (i+K)=g i) (pu : ∀ i, u (i+K)=u i)
    (tg : span g 0 K=n) (tx : span (fun i=>P+u i) 0 K=b*m)
    (gpos : ∀ i, 0<g i) (vcap : ∀ k, span g k a≤P+D)
    (shift : ∀ k, u k≤D) (x y : Nat) (hy : y<n) :
    ∃ i, i<K ∧ Close m d (x:Int) (span (fun k=>P+u k) 0 i) ∧
      Close n d (y:Int) (span g 0 i) := by
  let X := fun k=>span (fun i=>P+u i) 0 k
  let Y := fun k=>span g 0 k
  let A := y+n-d
  have hA : 0<A := by dsimp [A]; omega
  have yinc : ∀ k, Y k<Y (k+1) := by
    intro k; dsimp [Y]; simp only [span,Nat.zero_add]; have := gpos k; omega
  obtain ⟨k, hk1, hk2⟩ := bracket Y rfl yinc (A-1)
  have hymin : A≤Y (k+1) := by omega
  have hymax : Y (k+a)≤y+n+d := by
    have h := span_prefix g k a
    have hcap := vcap k
    change Y (k+a)=Y k+span g k a at h
    dsimp [A] at *; omega
  let f := span (fun i=>P+u i) (k+1)
  obtain ⟨hgaps, closing,hcp,hcu,hce⟩ := horizontal_cover u a P D (k+1) ha tight shift
  have hmpos : 0<m := by rw [hm]; exact Nat.mul_pos (by omega) (by omega)
  have hfinc : ∀ t, f t<f (t+1) := by
    intro t; dsimp [f]; rw [span]; have := (hgaps (k+1+t)).1; omega
  have hfgap : ∀ t, f (t+1)≤f t+2*d+1 := by
    intro t; dsimp [f]; rw [span]; have := (hgaps (k+1+t)).2; omega
  change f (a-1)+closing=a*P at hce
  obtain ⟨t,ht,hxclose⟩ := cover_translate f m d a (by omega) hmpos rfl hfinc hfgap
    (by omega) (by omega) (x:Int) (X (k+1):Int)
  let j := k+1+t
  have hX : X j=X (k+1)+f t := span_prefix _ (k+1) t
  have heX : (f t:Int)+(X (k+1):Int)=(X j:Int) := by rw [hX]; simp [Int.add_comm]
  rw [heX] at hxclose
  have hyl : A≤Y j := by
    have h := span_mono g 0 (k+1) j (by dsimp [j]; omega)
    exact Nat.le_trans hymin h
  have hyu : Y j≤y+n+d := by
    have h := span_mono g 0 j (k+a) (by dsimp [j]; omega)
    exact Nat.le_trans h hymax
  have hyclose : Close n d (y:Int) (Y j:Int) := by
    refine ⟨-1,?_,?_⟩ <;> simp <;> dsimp [A] at * <;> omega
  let i := j%K
  let q := j/K
  have hi : i<K := Nat.mod_lt _ hK
  have e : j=i+q*K := by
    dsimp [i,q]; rw [Nat.mul_comm (j/K) K]; exact (Nat.mod_add_div j K).symm
  have Yeq : Y j=Y i+q*n := by
    rw [e]; exact span_prefix_multiple g K n pg tg q i
  have Xeq : X j=X i+q*(b*m) := by
    rw [e]; apply span_prefix_multiple _ K _ _ tx
    intro r; rw [pu]
  have hxeq : (X j:Int)+(-(q:Int)*(b:Int))*(m:Int)=(X i:Int) := by
    rw [Xeq]; simp only [Int.natCast_add, Int.natCast_mul, Int.neg_mul, Int.mul_assoc]; omega
  have hyeq : (Y j:Int)+(-(q:Int))*(n:Int)=(Y i:Int) := by
    rw [Yeq]; simp only [Int.natCast_add, Int.natCast_mul, Int.neg_mul]; omega
  have Hx := close_shift_right hxclose (-(q:Int)*(b:Int))
  have Hy := close_shift_right hyclose (-(q:Int))
  rw [hxeq] at Hx
  rw [hyeq] at Hy
  exact ⟨i,hi,Hx,Hy⟩

end TightTorus46

#print axioms TightTorus46.close_symm
#print axioms TightTorus46.close_shift_right
#print axioms TightTorus46.arc_not_close
#print axioms TightTorus46.span_total_all
#print axioms TightTorus46.span_prefix_multiple
#print axioms TightTorus46.bracket
#print axioms TightTorus46.packing

#print axioms TightTorus46.cover_cycle
#print axioms TightTorus46.cover_translate
#print axioms TightTorus46.domination
