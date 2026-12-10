import Std
set_option autoImplicit false
set_option linter.unusedVariables false
namespace Q1Multipartite8

def sumR (l : List Rat) (f : Rat → Rat) : Rat := (l.map f).sum

theorem sum_add (l : List Rat) (f g : Rat → Rat) :
    sumR l (fun x => f x + g x) = sumR l f + sumR l g := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons] at *
    grind

theorem sum_sub (l : List Rat) (f g : Rat → Rat) :
    sumR l (fun x => f x - g x) = sumR l f - sumR l g := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons] at *
    grind

theorem sum_mul (l : List Rat) (c : Rat) (f : Rat → Rat) :
    sumR l (fun x => c * f x) = c * sumR l f := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons] at *
    grind

theorem sum_const (l : List Rat) (c : Rat) :
    sumR l (fun _ => c) = (l.length : Rat)*c := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons, List.length_cons] at *
    grind

theorem sum_nonneg (l : List Rat) (f : Rat → Rat)
    (h : ∀ x ∈ l, 0 ≤ f x) : 0 ≤ sumR l f := by
  induction l with
  | nil => simp [sumR] <;> grind
  | cons a l ih =>
    simp only [sumR, List.map_cons, List.sum_cons]
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    unfold sumR at ht
    exact Rat.add_nonneg ha ht

theorem sum_le (l : List Rat) (f g : Rat → Rat)
    (h : ∀ x ∈ l, f x ≤ g x) : sumR l f ≤ sumR l g := by
  have hh := sum_nonneg l (fun x => g x - f x) (fun x hx => by have h1 := h x hx; grind)
  rw [sum_sub] at hh
  grind

theorem sum_pos (l : List Rat) (f : Rat → Rat)
    (h : ∀ x ∈ l, 0 ≤ f x) (hex : ∃ x ∈ l, 0 < f x) :
    0 < sumR l f := by
  induction l with
  | nil => simp at hex
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ l, 0 ≤ f x := fun x hx => h x (by simp [hx])
    have hn := sum_nonneg l f ht
    obtain ⟨x, hx, hp⟩ := hex
    simp only [List.mem_cons] at hx
    simp only [sumR, List.map_cons, List.sum_cons]
    unfold sumR at hn
    cases hx with
    | inl he =>
      subst x
      grind
    | inr hm =>
      have hh := ih ht ⟨x, hm, hp⟩
      unfold sumR at hh
      grind

theorem rat_div_pos (a b : Rat) (ha : 0 < a) (hb : 0 < b) : 0 < a/b := by
  apply (Rat.lt_div_iff hb).2
  grind

theorem inv_order (u v : Rat) (hu : 0 < u) (hv : u ≤ v) : 1/v ≤ 1/u := by
  have hvp : 0 < v := by grind
  apply Classical.byContradiction
  intro hn
  have h : 1/u < 1/v := by grind
  have h' := (Rat.lt_div_iff hvp).1 h
  have h'' := Rat.mul_lt_mul_of_pos_right h' hu
  have heq : (1/u*v)*u=v := by grind
  rw [heq] at h''
  grind

theorem inv_strict (u v : Rat) (hu : 0 < u) (hv : u < v) : 1/v < 1/u := by
  apply (Rat.lt_div_iff hu).2
  have hvp : 0 < v := by grind
  have h := Rat.mul_lt_mul_of_pos_left hv (rat_div_pos 1 v (by decide) hvp)
  grind

theorem sum_reciprocal (l : List Rat) (t : Rat)
    (ht : 0 < t) (hpos : ∀ z ∈ l, 0 < z)
    (hmean : sumR l id = (l.length : Rat)*t) :
    (l.length : Rat) ≤ t * sumR l (fun z => 1/z) := by
  have h := sum_nonneg l (fun z => (z-t)*(z-t)/z) (fun z hz => by
    have hz' := hpos z hz
    by_cases hzt : 0 ≤ z-t
    · have hsq := Rat.mul_nonneg hzt hzt
      have h := Rat.mul_nonneg hsq (Rat.le_of_lt (rat_div_pos 1 z (by decide) hz'))
      grind
    · have ht' : 0 ≤ t-z := by grind
      have hsq := Rat.mul_nonneg ht' ht'
      have h := Rat.mul_nonneg hsq (Rat.le_of_lt (rat_div_pos 1 z (by decide) hz'))
      grind)
  have he : sumR l (fun z => (z-t)*(z-t)/z) =
      sumR l id - (l.length : Rat)*(2*t) +
      (t*t)*sumR l (fun z => 1/z) := by
    have hpoint : ∀ z ∈ l, (z-t)*(z-t)/z = z - 2*t + (t*t)*(1/z) := by
      intro z hz
      have hp := hpos z hz
      grind
    have hle := sum_le l (fun z => (z-t)*(z-t)/z) (fun z => z-2*t+(t*t)*(1/z))
      (fun z hz => by rw [hpoint z hz]; grind)
    have hge := sum_le l (fun z => z-2*t+(t*t)*(1/z)) (fun z => (z-t)*(z-t)/z)
      (fun z hz => by rw [hpoint z hz]; grind)
    have hh := Rat.le_antisymm hle hge
    rw [hh, sum_add, sum_sub, sum_const, sum_mul]
    rfl
  rw [he, hmean] at h
  apply Classical.byContradiction
  intro hn
  have hlt : t * sumR l (fun z => 1/z) < (l.length : Rat) := by grind
  have hmul := Rat.mul_lt_mul_of_pos_left hlt ht
  grind

theorem endpoint_low (a b c n d e R M : Rat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 0 < c)
    (hn : n = a+b+c) (hd : d=b+c) (he : e=a+c)
    (hR : R=1-1/d-1/e) (hM : M=n*n-2*n+b) :
    0 < (a*d+b*e+c*(a+b))*M - n*R*e*e*(2*b) := by
  have hp : 0 < n := by grind
  have hdp : 0 < d := by grind
  have hep : 0 < e := by grind
  have hbd : 0 ≤ b-1 := by grind
  have h1 := Rat.mul_nonneg (Rat.le_of_lt hp) hbd
  have h2 := Rat.mul_pos (Rat.mul_pos hp hep) (rat_div_pos 1 d (by decide) hdp)
  have hgap : 0 < M - n*e*R := by
    have hid : M-n*e*R = n*(b-1)+b+n*e/d := by grind
    rw [hid]
    grind
  have hMpos : 0 < M := by
    have hsq := Rat.mul_pos (show 0 < n-1 by grind) (show 0 < n-1 by grind)
    grind
  have hW : 2*b*e ≤ a*d+b*e+c*(a+b) := by
    have hp := Rat.mul_nonneg (show 0 ≤ a by grind) (show 0 ≤ c by grind)
    have heq : a*d+b*e+c*(a+b)-2*b*e=2*a*c := by grind
    grind
  have hle := Rat.mul_le_mul_of_nonneg_right hW (Rat.le_of_lt hMpos)
  have hgt := Rat.mul_lt_mul_of_pos_left (show n*e*R < M by grind)
    (Rat.mul_pos (Rat.mul_pos (by decide : (0:Rat)<2) (show 0 < b by grind)) hep)
  grind

theorem endpoint_high (a b c n d e R M : Rat)
    (ha : 1 ≤ a) (hab : a ≤ b) (hc : 0 < c)
    (hn : n = a+b+c) (hd : d=b+c) (he : e=a+c)
    (hR : R=1-1/d-1/e) (hM : M=n*n-2*n+b) :
    0 < (a*d+b*e+c*e)*M - n*R*e*e*d := by
  have hp : 0 < n := by grind
  have hdp : 0 < d := by grind
  have hep : 0 < e := by grind
  have hb : 1 ≤ b := by grind
  have h1 := Rat.mul_pos (show 0 < a by grind) (show 0 < n-b-1 by grind)
  have h2 := Rat.mul_pos hp (show 0 < b by grind)
  have hgap : 0 < M - R*d*e := by
    have hid : M-R*d*e = a*(n-b-1)+n*b := by grind
    rw [hid]
    grind
  have hMpos : 0 < M := by
    have hsq := Rat.mul_pos (show 0 < n-1 by grind) (show 0 < n-1 by grind)
    grind
  have hW : n*e ≤ a*d+b*e+c*e := by
    have h := Rat.mul_nonneg (show 0 ≤ a by grind) (show 0 ≤ b-a by grind)
    have heq : a*d+b*e+c*e-n*e=a*(b-a) := by grind
    grind
  have hle := Rat.mul_le_mul_of_nonneg_right hW (Rat.le_of_lt hMpos)
  have hgt := Rat.mul_lt_mul_of_pos_left (show R*d*e < M by grind) (Rat.mul_pos hp hep)
  grind

theorem affine_positive (A B lo hi t : Rat)
    (hlo : lo ≤ t) (hhi : t ≤ hi)
    (h1 : 0 < A+B*lo) (h2 : 0 < A+B*hi) :
    0 < A+B*t := by
  by_cases hb : 0 ≤ B
  · have h := Rat.mul_le_mul_of_nonneg_left hlo hb
    grind
  · have hb' : 0 ≤ -B := by grind
    have h := Rat.mul_le_mul_of_nonneg_left hhi hb'
    grind

theorem bound_second (a b c n d e R M t : Rat)
    (ha : 1 ≤ a) (hab : a ≤ b) (hc : 0 < c)
    (hn : n = a+b+c) (hd : d=b+c) (he : e=a+c)
    (hR : R=1-1/d-1/e) (hM : M=n*n-2*n+b)
    (ht0 : a+b ≤ t) (ht1 : t ≤ e) :
    0 < (a*d+b*e+c*t)*M - n*R*e*e*(t+b-a) := by
  have h1 := endpoint_low a b c n d e R M ha (show 1 ≤ b by grind) hc hn hd he hR hM
  have h2 := endpoint_high a b c n d e R M ha hab hc hn hd he hR hM
  let A := (a*d+b*e)*M-n*R*e*e*(b-a)
  let B := c*M-n*R*e*e
  have hA1 : 0 < A+B*(a+b) := by dsimp [A,B]; grind
  have hA2 : 0 < A+B*e := by dsimp [A,B]; grind
  have h := affine_positive A B (a+b) e t ht0 ht1 hA1 hA2
  dsimp [A,B] at h
  grind


theorem div_cancel_pos (u v : Rat) (hv : 0<v) : (u/v)*v=u := by grind

theorem strict_trial_scalar (a b c n d e R M N A B t W x y H P Q : Rat)
    (ha : 1 ≤ a) (hab : a ≤ b) (hc : 0 < c)
    (hn : n=a+b+c) (hd : d=b+c) (he : e=a+c)
    (hx : x=1/d) (hy : y=1/e)
    (hR : R=1-x-y) (hRp : 0<R)
    (hM : M=n*n-2*n+a) (hN : N=n*n-2*n+b)
    (hA : A=M/(d*d)) (hB : B=N/(e*e))
    (ht0 : a+b≤t) (ht1 : t≤e)
    (hW : W=a*d+b*e+c*t)
    (hH : c≤t*H)
    (hP : P=H-c*y) (hQ : Q=H-c*x)
    (hPn : 0≤P) (hQp : 0<Q) :
    (1-1/n)*(x+y)-(A*P+B*Q)/(n*n*R) < x+y-2/W := by
  have hb : 1≤b := by grind
  have hnp : 0<n := by grind
  have hdp : 0<d := by grind
  have hep : 0<e := by grind
  have htp : 0<t := by grind
  have hxpos : 0<x := by rw [hx]; exact rat_div_pos 1 d (by decide) hdp
  have hypos : 0<y := by rw [hy]; exact rat_div_pos 1 e (by decide) hep
  have hRlt : R<1 := by grind
  have hWge : n*t≤W := by
    have h1 := Rat.mul_nonneg (show 0≤a by grind) (show 0≤d-t by grind)
    have h2 := Rat.mul_nonneg (show 0≤b by grind) (show 0≤e-t by grind)
    have hid : W-n*t=a*(d-t)+b*(e-t) := by grind
    grind
  have hWpos : 0<W := by
    have h := Rat.mul_pos hnp htp
    grind
  have hd2 : 0<d*d := Rat.mul_pos hdp hdp
  have he2 : 0<e*e := Rat.mul_pos hep hep
  have hn2R : 0<n*n*R := Rat.mul_pos (Rat.mul_pos hnp hnp) hRp
  have hAge : 1≤A := by
    have h1 := Rat.mul_nonneg (show 0≤a-1 by grind) (show 0≤2*n-a by grind)
    have hid : M-d*d=(a-1)*(2*n-a) := by grind
    have h2 : A*(d*d)=M := by rw [hA]; exact div_cancel_pos M (d*d) hd2
    have hp := Rat.mul_pos hdp hdp
    apply Classical.byContradiction
    intro hn
    have hlt : A<1 := by grind
    have hm := Rat.mul_lt_mul_of_pos_right hlt hp
    grind
  have hfirst : n*R*(t-(b-a))<W*A := by
    have h1 := Rat.mul_le_mul_of_nonneg_left hAge (Rat.le_of_lt hWpos)
    have h2 := Rat.mul_le_mul_of_nonneg_left (show t-(b-a)≤t by grind) (Rat.le_of_lt hRp)
    have h3 := Rat.mul_lt_mul_of_pos_right hRlt htp
    have h4 : R*(t-(b-a))<t := by grind
    have h5 := Rat.mul_lt_mul_of_pos_left h4 hnp
    have h6 : n*(R*(t-(b-a)))=n*R*(t-(b-a)) := by grind
    rw [h6] at h5
    grind
  have hsecond : n*R*(t+(b-a))<W*B := by
    have hR' : R=1-1/d-1/e := by grind
    have h := bound_second a b c n d e R N t ha hab hc hn hd he hR' hN ht0 ht1
    have hp := Rat.mul_pos hep hep
    have hbn : B*(e*e)=N := by rw [hB]; exact div_cancel_pos N (e*e) he2
    have hid : (W*B-n*R*(t+(b-a)))*(e*e) =
       (a*d+b*e+c*t)*N-n*R*e*e*(t+b-a) := by
      clear hA hB hM hN hx hy hR hP hQ hfirst hAge
      have hh : (W*B-n*R*(t+(b-a)))*(e*e)=W*(B*(e*e))-n*R*e*e*(t+b-a) := by grind
      rw [hh,hbn,hW]
    have h1 : 0<(W*B-n*R*(t+(b-a)))*(e*e) := by rw [hid]; exact h
    apply Classical.byContradiction
    intro hn
    have h2 : W*B-n*R*(t+(b-a))≤0 := by grind
    have h3 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt hp)
    grind
  have hweighted : n*R*((t-(b-a))*P+(t+(b-a))*Q) < W*(A*P+B*Q) := by
    have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hfirst) hPn
    have h2 := Rat.mul_lt_mul_of_pos_right hsecond hQp
    have hid1 : n*R*((t-(b-a))*P+(t+(b-a))*Q)=
      (n*R*(t-(b-a)))*P+(n*R*(t+(b-a)))*Q := by grind
    have hid2 : W*(A*P+B*Q)=(W*A)*P+(W*B)*Q := by grind
    rw [hid1,hid2]
    grind
  have hmean : 2*n-W*(x+y)≤(t-(b-a))*P+(t+(b-a))*Q := by
    have hcross : (a*d+b*e)*(x+y)+c*(b-a)*(y-x)=2*(a+b) := by
      clear hA hB hM hN hR hW hH hP hQ hfirst hsecond hweighted
      have h1 : a*d+b*e-c*(b-a)=2*a*d := by grind
      have h2 : a*d+b*e+c*(b-a)=2*b*e := by grind
      have hid : (a*d+b*e)*(x+y)+c*(b-a)*(y-x) =
        x*(a*d+b*e-c*(b-a))+y*(a*d+b*e+c*(b-a)) := by grind
      rw [hid,h1,h2]
      grind
    have hid : ((t-(b-a))*P+(t+(b-a))*Q)-(2*n-W*(x+y))=2*(t*H-c) := by
      clear hA hB hM hN hR hfirst hsecond hweighted
      grind
    grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hmean (Rat.le_of_lt (Rat.mul_pos hnp hRp))
  have hgap : 0<W*(A*P+B*Q)-n*R*(2*n-W*(x+y)) := by grind
  have hid : ((x+y-2/W)-((1-1/n)*(x+y)-(A*P+B*Q)/(n*n*R)))*(W*n*n*R)
      = W*(A*P+B*Q)-n*R*(2*n-W*(x+y)) := by
    clear hA hB hM hN hx hy hR hW hP hQ hfirst hsecond hweighted hmean
    grind
  have hprod := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos hWpos hnp) hnp) hRp
  apply Classical.byContradiction
  intro hn
  have hneg : (x+y-2/W)-((1-1/n)*(x+y)-(A*P+B*Q)/(n*n*R))≤0 := by grind
  have hbad := Rat.mul_le_mul_of_nonneg_right hneg (Rat.le_of_lt hprod)
  rw [hid] at hbad
  grind

/-- All outside vertices are represented, with multiplicity, by their degrees. -/
theorem multipartite_trial_strict (a b : Rat) (ds : List Rat)
    (ha : 1≤a) (hab : a≤b) (hc : 0<(ds.length : Rat))
    (hds : ∀ z ∈ ds, a+b≤z ∧ z≤a+(ds.length : Rat))
    (hirr : ∃ z ∈ ds, z<b+(ds.length : Rat))
    (hR : 0<1-1/(b+(ds.length : Rat))-1/(a+(ds.length : Rat))) :
    let c := (ds.length : Rat)
    let n := a+b+c
    let d := b+c
    let e := a+c
    let x := 1/d
    let y := 1/e
    let R := 1-x-y
    let W := a*d+b*e+sumR ds id
    let A := (n*n-2*n+a)/(d*d)
    let B := (n*n-2*n+b)/(e*e)
    let P := sumR ds (fun z => 1/z-y)
    let Q := sumR ds (fun z => 1/z-x)
    (1-1/n)*(x+y)-(A*P+B*Q)/(n*n*R)<x+y-2/W := by
  let c := (ds.length : Rat)
  let n := a+b+c
  let d := b+c
  let e := a+c
  let x := 1/d
  let y := 1/e
  let R := 1-x-y
  let t := sumR ds id/c
  let H := sumR ds (fun z => 1/z)
  let W := a*d+b*e+sumR ds id
  let M := n*n-2*n+a
  let N := n*n-2*n+b
  let A := M/(d*d)
  let B := N/(e*e)
  let P := sumR ds (fun z => 1/z-y)
  let Q := sumR ds (fun z => 1/z-x)
  change (1-1/n)*(x+y)-(A*P+B*Q)/(n*n*R)<x+y-2/W
  have hcp : 0<c := hc
  have hcb : c≠0 := by grind
  have hmean : sumR ds id=c*t := by dsimp [t]; grind
  have hlo : a+b≤t := by
    have h := sum_le ds (fun _ => a+b) id (fun z hz => (hds z hz).1)
    rw [sum_const] at h
    change c*(a+b)≤sumR ds id at h
    rw [hmean] at h
    exact Rat.le_of_mul_le_mul_left h hcp
  have hhi : t≤e := by
    have h := sum_le ds id (fun _ => e) (fun z hz => (hds z hz).2)
    rw [sum_const,hmean] at h
    exact Rat.le_of_mul_le_mul_left h hcp
  have htp : 0<t := by grind
  have hpos : ∀ z∈ds, 0<z := by
    intro z hz
    have h := (hds z hz).1
    grind
  have hH : c≤t*H := sum_reciprocal ds t htp hpos hmean
  have hp : P=H-c*y := by
    dsimp [P,H]
    rw [sum_sub,sum_const]
  have hq : Q=H-c*x := by
    dsimp [Q,H]
    rw [sum_sub,sum_const]
  have hpn : 0≤P := sum_nonneg ds (fun z => 1/z-y) (fun z hz => by
    have h := inv_order z e (hpos z hz) (hds z hz).2
    change y≤1/z at h
    grind)
  have hqp : 0<Q := sum_pos ds (fun z => 1/z-x) (fun z hz => by
    have hz' : z≤d := by
      have hh := (hds z hz).2
      dsimp [d,c]
      grind
    have h := inv_order z d (hpos z hz) hz'
    change x≤1/z at h
    grind) (by
      obtain ⟨z,hz,hzlt⟩ := hirr
      have h := inv_strict z d (hpos z hz) hzlt
      change x<1/z at h
      exact ⟨z,hz,by grind⟩)
  apply strict_trial_scalar a b c n d e R M N A B t W x y H P Q ha hab hcp
    rfl rfl rfl rfl rfl rfl hR rfl rfl rfl rfl hlo hhi
  · dsimp [W]; rw [hmean]
  · exact hH
  · exact hp
  · exact hq
  · exact hpn
  · exact hqp

#print axioms sum_reciprocal
#print axioms endpoint_low
#print axioms endpoint_high
#print axioms affine_positive
#print axioms bound_second
#print axioms strict_trial_scalar
#print axioms multipartite_trial_strict

end Q1Multipartite8
