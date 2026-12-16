import Std

namespace BalancedCentral6

-- All indices are zero-based. The original size is 2(l+d)+U, the
-- smaller balanced size is 2(l+d). Left and right side maps are arbitrary
-- functions on intervals of sizes l and l+d, respectively.
def size (l d U : Nat) := 2*(l+d)+U
def shift (d U i : Nat) := (i+(d-U%d))%d

def orig (l d U : Nat) (fl fr : Nat → Nat) (x : Nat) :=
  if x < l then l+2*d+U+fl x
  else if x < l+d+U then x+d
  else fr (x-(l+d+U))

def small (l d U : Nat) (fl fr : Nat → Nat) (y : Nat) :=
  if y < l then l+2*d+fl y
  else if y < l+d then l+d+shift d U (y-l)
  else fr (y-(l+d))

-- A deleted vertex projects to the next surviving vertex, after relabeling.
def proj (l d U : Nat) (x : Nat) :=
  if x < l+d then x
  else if x < l+d+U then l+d+shift d U (x-(l+d))
  else x-U

theorem shift_lt (d U i : Nat) (hd : 0<d) : shift d U i<d := by
  exact Nat.mod_lt _ hd

theorem shift_period (d U i : Nat) : shift d U (i+d)=shift d U i := by
  unfold shift
  rw [show i+d+(d-U%d)=i+(d-U%d)+d by omega, Nat.add_mod_right]

theorem shift_after (d U t : Nat) (hd : 0<d) (ht : t<d) : shift d U (U+t)=t := by
  have hu := Nat.mod_lt U hd
  unfold shift
  rw [show U+t+(d-U%d)=U+(t+(d-U%d)) by omega, ← Nat.mod_add_mod U d (t+(d-U%d))]
  rw [show U%d+(t+(d-U%d))=t+d by omega, Nat.add_mod_right, Nat.mod_eq_of_lt ht]

theorem shift_split (d U i : Nat) (hd : 0<d) (hi : i<d) :
    shift d U i = if i<U%d then d-U%d+i else i-U%d := by
  have hu := Nat.mod_lt U hd
  unfold shift
  split
  next h => rw [Nat.mod_eq_of_lt (by omega)]; omega
  next h => rw [Nat.mod_eq_sub_mod (by omega), show i+(d-U%d)-d=i-U%d by omega, Nat.mod_eq_of_lt (by omega)]

theorem proj_mid (l d U x : Nat) (hd : 0<d)
    (hx : l+d≤x) (hx' : x<l+2*d+U) :
    proj l d U x = l+d+shift d U (x-(l+d)) := by
  unfold proj
  simp only [ite_eq_right (by omega : ¬ x<l+d)]
  split
  next _ => rfl
  next hh =>
    have ht : x-(l+d+U)<d := by omega
    rw [show x-(l+d)=U+(x-(l+d+U)) by omega, shift_after d U _ hd ht]
    omega

theorem proj_bound (l d U x : Nat) (hd : 0<d) (hx : x<size l d U) :
    proj l d U x<size l d 0 := by
  unfold proj size at *
  split
  next h => omega
  next h =>
    split
    next h' => have hs := shift_lt d U (x-(l+d)) hd; omega
    next h' => omega

theorem proj_surj (l d U y : Nat) (hy : y<size l d 0) :
    ∃ x, x<size l d U ∧ proj l d U x=y := by
  by_cases h : y<l+d
  · refine ⟨y, ?_, ?_⟩
    · unfold size at *; omega
    · simp [proj,h]
  · refine ⟨y+U, ?_, ?_⟩
    · unfold size at *; omega
    · unfold proj; rw [ite_eq_right (by omega),ite_eq_right (by omega)]; omega

theorem orig_bound (l d U : Nat) (fl fr : Nat → Nat)
    (hf : ∀ i, i<l → fl i<l) (hr : ∀ i, i<l+d → fr i<l+d)
    (x : Nat) (hx : x<size l d U) : orig l d U fl fr x<size l d U := by
  unfold orig size at *
  split
  next h => have h1 := hf x h; omega
  next h =>
    split
    next h' => omega
    next h' => have h1 := hr (x-(l+d+U)) (by omega); omega

theorem small_bound (l d U : Nat) (fl fr : Nat → Nat) (hd : 0<d)
    (hf : ∀ i, i<l → fl i<l) (hr : ∀ i, i<l+d → fr i<l+d)
    (y : Nat) (hy : y<size l d 0) : small l d U fl fr y<size l d 0 := by
  unfold small size at *
  split
  next h => have h1 := hf y h; omega
  next h =>
    split
    next h' => have h1 := shift_lt d U (y-l) hd; omega
    next h' => have h1 := hr (y-(l+d)) (by omega); omega

theorem proj_step (l d U : Nat) (fl fr : Nat → Nat) (hd : 0<d)
    (hf : ∀ i, i<l → fl i<l) (hr : ∀ i, i<l+d → fr i<l+d)
    (x : Nat) (hx : x<size l d U) :
    proj l d U (orig l d U fl fr x)=proj l d U x ∨
    proj l d U (orig l d U fl fr x)=small l d U fl fr (proj l d U x) := by
  by_cases h1 : x<l
  · right
    rw [orig,ite_eq_left h1,show proj l d U x=x by simp [proj,show x<l+d by omega],small,ite_eq_left h1]
    unfold proj
    rw [ite_eq_right (by omega),ite_eq_right (by omega)]
    omega
  · by_cases h2 : x<l+d
    · right
      rw [orig,ite_eq_right h1,ite_eq_left (by omega),show proj l d U x=x by simp [proj,h2],small,ite_eq_right h1,ite_eq_left h2]
      rw [proj_mid l d U _ hd (by omega) (by omega),show x+d-(l+d)=x-l by omega]
    · by_cases h3 : x<l+d+U
      · left
        rw [orig,ite_eq_right h1,ite_eq_left h3,proj_mid l d U _ hd (by omega) (by omega),proj_mid l d U x hd (by omega) (by omega)]
        rw [show x+d-(l+d)=x-(l+d)+d by omega,shift_period]
      · right
        rw [orig,ite_eq_right h1,ite_eq_right h3]
        have h4 := hr (x-(l+d+U)) (by unfold size at hx; omega)
        rw [show proj l d U (fr (x-(l+d+U)))=fr (x-(l+d+U)) by simp [proj,h4]]
        rw [show proj l d U x=x-U by simp [proj,h2,h3],small,ite_eq_right (by omega),ite_eq_right (by omega)]
        rw [show x-U-(l+d)=x-(l+d+U) by omega]

-- Reachability is the literal iteration relation for a directed map.
inductive Reach (f : Nat → Nat) (x : Nat) : Nat → Prop where
  | refl : Reach f x x
  | step {y : Nat} : Reach f x y → Reach f x (f y)

def TransitiveOn (f : Nat → Nat) (n : Nat) : Prop :=
  ∀ x, x<n → ∀ y, y<n → Reach f x y

theorem map_reach {f g pi : Nat → Nat} {n : Nat}
    (closed : ∀ x, x<n → f x<n)
    (step : ∀ x, x<n → pi (f x)=pi x ∨ pi (f x)=g (pi x))
    {x y : Nat} (hx : x<n) (h : Reach f x y) :
    y<n ∧ Reach g (pi x) (pi y) := by
  induction h with
  | refl => exact ⟨hx,Reach.refl⟩
  | @step z hz ih =>
    obtain ⟨hz',hreach⟩ := ih
    refine ⟨closed z hz',?_⟩
    rcases step z hz' with heq|heq
    · rw [heq]; exact hreach
    · rw [heq]; exact Reach.step hreach

theorem central_transitive (l d U : Nat) (fl fr : Nat → Nat) (hd : 0<d)
    (hf : ∀ i, i<l → fl i<l) (hr : ∀ i, i<l+d → fr i<l+d)
    (h : TransitiveOn (orig l d U fl fr) (size l d U)) :
    TransitiveOn (small l d U fl fr) (size l d 0) := by
  intro x hx y hy
  obtain ⟨X,hX,eX⟩ := proj_surj l d U x hx
  obtain ⟨Y,hY,eY⟩ := proj_surj l d U y hy
  have H := (map_reach (orig_bound l d U fl fr hf hr) (proj_step l d U fl fr hd hf hr) hX (h X hX Y hY)).2
  rw [eX,eY] at H
  exact H

#print axioms shift_split
#print axioms proj_step
#print axioms central_transitive

-- Literal reverse-layered permutation on zero-based position indices.
def encode : List Nat → Nat → Nat
  | [], x => x
  | a::p, x => if x<a then p.sum+x else encode p (x-a)

theorem encode_bound (p : List Nat) (x : Nat) (hx : x<p.sum) : encode p x<p.sum := by
  induction p generalizing x with
  | nil => simp at hx
  | cons a p ih =>
    simp only [encode,List.sum_cons] at *
    split
    next h => omega
    next h => have h1 := ih (x-a) (by omega); omega

theorem encode_append (p q : List Nat) (x : Nat) :
    encode (p++q) x = if x<p.sum then q.sum+encode p x else encode q (x-p.sum) := by
  induction p generalizing x with
  | nil => simp [encode]
  | cons a p ih =>
    simp only [List.cons_append,encode,List.sum_cons,List.sum_append]
    by_cases h : x<a
    · simp [h,show x<a+p.sum by omega]; omega
    · simp only [ite_eq_right h]
      rw [ih]
      by_cases h2 : x<a+p.sum
      · rw [ite_eq_left (show x-a<p.sum by omega),ite_eq_left h2]
      · rw [ite_eq_right (show ¬x-a<p.sum by omega),ite_eq_right h2]
        congr 1 <;> omega

def smallParts (d U : Nat) : List Nat :=
  if U%d=0 then [d] else [U%d,d-U%d]

theorem smallParts_sum (d U : Nat) (hd : 0<d) : (smallParts d U).sum=d := by
  have h := Nat.mod_lt U hd
  unfold smallParts
  split <;> simp <;> omega

theorem smallParts_encode (d U i : Nat) (hd : 0<d) (hi : i<d) :
    encode (smallParts d U) i=shift d U i := by
  rw [shift_split d U i hd hi]
  have hu := Nat.mod_lt U hd
  unfold smallParts
  split
  next h => simp [encode,h,hi]
  next h =>
    by_cases h2 : i<U%d
    · simp [encode,h2]
    · have h3 : i-U%d<d-U%d := by omega
      simp [encode,h2,h3]

theorem encode_orig (P Q : List Nat) (d U : Nat) (hQ : Q.sum=P.sum+d) :
    encode (P++[d+U]++Q) = orig P.sum d U (encode P) (encode Q) := by
  funext x
  rw [encode_append]
  unfold orig
  simp only [List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero]
  rw [encode_append]
  simp only [List.sum_cons,List.sum_nil,Nat.add_zero] at *
  by_cases h : x<P.sum
  · rw [ite_eq_left (show x<P.sum+(d+U) by omega),ite_eq_left h,ite_eq_left h]
    omega
  · rw [ite_eq_right h]
    by_cases h2 : x<P.sum+(d+U)
    · rw [ite_eq_left h2,ite_eq_right h,ite_eq_left (show x<P.sum+d+U by omega)]
      simp [encode,show x-P.sum<d+U by omega]
      omega
    · rw [ite_eq_right h2,ite_eq_right h,ite_eq_right (show ¬x<P.sum+d+U by omega)]
      congr 1 <;> omega

theorem encode_small (P Q : List Nat) (d U : Nat) (hd : 0<d) (hQ : Q.sum=P.sum+d) :
    encode (P++smallParts d U++Q) = small P.sum d U (encode P) (encode Q) := by
  funext x
  rw [encode_append]
  unfold small
  simp only [List.sum_append,smallParts_sum d U hd]
  rw [encode_append]
  simp only [List.sum_cons,List.sum_nil,Nat.add_zero,smallParts_sum d U hd] at *
  by_cases h : x<P.sum
  · rw [ite_eq_left (show x<P.sum+d by omega),ite_eq_left h,ite_eq_left h]
    omega
  · rw [ite_eq_right h]
    by_cases h2 : x<P.sum+d
    · rw [ite_eq_left h2,ite_eq_right h,ite_eq_left h2]
      rw [smallParts_encode d U _ hd (by omega)]
      omega
    · rw [ite_eq_right h2,ite_eq_right h,ite_eq_right h2]

theorem central_composition_transitive (P Q : List Nat) (d U : Nat)
    (hd : 0<d) (hQ : Q.sum=P.sum+d)
    (h : TransitiveOn (encode (P++[d+U]++Q)) (P++[d+U]++Q).sum) :
    TransitiveOn (encode (P++smallParts d U++Q)) (P++smallParts d U++Q).sum := by
  rw [encode_orig P Q d U hQ] at h
  rw [encode_small P Q d U hd hQ]
  simp only [List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero] at h ⊢
  rw [smallParts_sum d U hd]
  have hsize : P.sum+(d+U)+Q.sum=size P.sum d U := by unfold size; omega
  have hsize' : P.sum+d+Q.sum=size P.sum d 0 := by unfold size; omega
  rw [hsize] at h
  rw [hsize']
  exact central_transitive _ _ _ _ _ hd (encode_bound P) (fun i hi => by have ht := encode_bound Q i (by omega); omega) h

#print axioms central_composition_transitive

-- A transposition joining two disjoint cyclic permutations is cyclic.
theorem Reach.trans {f : Nat → Nat} {x y z : Nat} (h1 : Reach f x y) (h2 : Reach f y z) : Reach f x z := by
  induction h2 with
  | refl => exact h1
  | step _ ih => exact Reach.step ih

theorem reach_closed {f : Nat → Nat} {n x y : Nat}
    (hf : ∀ i, i<n → f i<n) (hx : x<n) (h : Reach f x y) : y<n := by
  induction h with
  | refl => exact hx
  | step _ ih => exact hf _ ih

theorem transitive_predecessor {f : Nat → Nat} {n a : Nat}
    (hf : ∀ i, i<n → f i<n) (ha : a<n) (h : TransitiveOn f n) :
    ∃ y, y<n ∧ f y=a := by
  have helper : ∀ {x y}, x<n → Reach f x y → x=y ∨ (∃ z, z<n ∧ f z=y) := by
    intro x y hx H
    induction H with
    | refl => exact Or.inl rfl
    | @step z hz ih => exact Or.inr ⟨z,reach_closed hf hx hz,rfl⟩
  rcases helper (hf a ha) (h (f a) (hf a ha) a ha) with he|he
  · exact ⟨a,ha,he⟩
  · exact he

def join (n a b : Nat) (f g : Nat → Nat) (x : Nat) : Nat :=
  if x<n then if f x=a then n+b else f x
  else if g (x-n)=b then a else n+g (x-n)

theorem join_left_from_seam (n a b : Nat) (f g : Nat → Nat)
    (hf : ∀ i, i<n → f i<n) (ha : a<n)
    {x : Nat} (h : Reach f a x) : Reach (join n a b f g) a x := by
  induction h with
  | refl => exact Reach.refl
  | @step y hy ih =>
    by_cases hya : f y=a
    · rw [hya]; exact Reach.refl
    · have hlt := reach_closed hf ha hy
      have he : join n a b f g y=f y := by simp [join,hlt,hya]
      rw [← he]; exact Reach.step ih

theorem join_right_from_seam (n m a b : Nat) (f g : Nat → Nat)
    (hg : ∀ i, i<m → g i<m) (hb : b<m)
    {x : Nat} (h : Reach g b x) : Reach (join n a b f g) (n+b) (n+x) := by
  induction h with
  | refl => exact Reach.refl
  | @step y hy ih =>
    by_cases hyb : g y=b
    · rw [hyb]; exact Reach.refl
    · have he : join n a b f g (n+y)=n+g y := by simp [join,show ¬n+y<n by omega,hyb]
      rw [← he]; exact Reach.step ih

theorem join_seams (n m a b : Nat) (f g : Nat → Nat)
    (hf : ∀ i, i<n → f i<n) (hg : ∀ i, i<m → g i<m)
    (ha : a<n) (hb : b<m) (tf : TransitiveOn f n) (tg : TransitiveOn g m) :
    Reach (join n a b f g) a (n+b) ∧ Reach (join n a b f g) (n+b) a := by
  obtain ⟨x,hx,he⟩ := transitive_predecessor hf ha tf
  obtain ⟨y,hy,he'⟩ := transitive_predecessor hg hb tg
  constructor
  · have H := join_left_from_seam n a b f g hf ha (tf a ha x hx)
    have he2 : join n a b f g x=n+b := by simp [join,hx,he]
    rw [← he2]; exact Reach.step H
  · have H := join_right_from_seam n m a b f g hg hb (tg b hb y hy)
    have he2 : join n a b f g (n+y)=a := by simp [join,show ¬n+y<n by omega,he']
    have H2 := Reach.step H
    rw [he2] at H2
    exact H2

theorem join_left_reach (n a b : Nat) (f g : Nat → Nat)
    (hf : ∀ i, i<n → f i<n)
    (s : Reach (join n a b f g) (n+b) a)
    {x y : Nat} (hx : x<n) (h : Reach f x y) : Reach (join n a b f g) x y := by
  induction h with
  | refl => exact Reach.refl
  | @step z hz ih =>
    have hlt := reach_closed hf hx hz
    by_cases hza : f z=a
    · have he : join n a b f g z=n+b := by simp [join,hlt,hza]
      have H := Reach.step ih
      rw [he] at H
      rw [hza]; exact H.trans s
    · have he : join n a b f g z=f z := by simp [join,hlt,hza]
      rw [← he]; exact Reach.step ih

theorem join_right_reach (n m a b : Nat) (f g : Nat → Nat)
    (hg : ∀ i, i<m → g i<m)
    (s : Reach (join n a b f g) a (n+b))
    {x y : Nat} (hx : x<m) (h : Reach g x y) : Reach (join n a b f g) (n+x) (n+y) := by
  induction h with
  | refl => exact Reach.refl
  | @step z hz ih =>
    by_cases hzb : g z=b
    · have he : join n a b f g (n+z)=a := by simp [join,show ¬n+z<n by omega,hzb]
      have H := Reach.step ih
      rw [he] at H
      rw [hzb]; exact H.trans s
    · have he : join n a b f g (n+z)=n+g z := by simp [join,show ¬n+z<n by omega,hzb]
      rw [← he]; exact Reach.step ih

theorem join_transitive (n m a b : Nat) (f g : Nat → Nat)
    (hf : ∀ i, i<n → f i<n) (hg : ∀ i, i<m → g i<m)
    (ha : a<n) (hb : b<m) (tf : TransitiveOn f n) (tg : TransitiveOn g m) :
    TransitiveOn (join n a b f g) (n+m) := by
  obtain ⟨s,t⟩ := join_seams n m a b f g hf hg ha hb tf tg
  have L : ∀ x, x<n → ∀ y, y<n → Reach (join n a b f g) x y := by
    intro x hx y hy; exact join_left_reach n a b f g hf t hx (tf x hx y hy)
  have R : ∀ x, x<m → ∀ y, y<m → Reach (join n a b f g) (n+x) (n+y) := by
    intro x hx y hy; exact join_right_reach n m a b f g hg s hx (tg x hx y hy)
  intro x hx y hy
  by_cases h1 : x<n
  · by_cases h2 : y<n
    · exact L x h1 y h2
    · have H := (L x h1 a ha).trans (s.trans (R b hb (y-n) (by omega)))
      rwa [show n+(y-n)=y by omega] at H
  · by_cases h2 : y<n
    · have H := (R (x-n) (by omega) b hb).trans (t.trans (L a ha y h2))
      rwa [show n+(x-n)=x by omega] at H
    · have H := R (x-n) (by omega) (y-n) (by omega)
      rwa [show n+(x-n)=x by omega,show n+(y-n)=y by omega] at H

#print axioms join_transitive

-- Each part reverses its own interval (rather than the order of intervals).
def reflect : List Nat → Nat → Nat
  | [], x => x
  | a::p,x => if x<a then a-1-x else a+reflect p (x-a)

theorem reflect_bound (p : List Nat) (x : Nat) (h : x<p.sum) : reflect p x<p.sum := by
  induction p generalizing x with
  | nil => simp at h
  | cons a p ih =>
    simp only [reflect,List.sum_cons] at *
    split
    next hh => omega
    next hh => have hh' := ih (x-a) (by omega); omega

theorem reflect_append (p q : List Nat) (x : Nat) :
    reflect (p++q) x = if x<p.sum then reflect p x else p.sum+reflect q (x-p.sum) := by
  induction p generalizing x with
  | nil => simp [reflect]
  | cons a p ih =>
    simp only [List.cons_append,reflect,List.sum_cons]
    by_cases h : x<a
    · simp [h,show x<a+p.sum by omega]
    · simp only [ite_eq_right h]
      rw [ih]
      by_cases h2 : x<a+p.sum
      · rw [ite_eq_left (show x-a<p.sum by omega),ite_eq_left h2]
      · rw [ite_eq_right (show ¬x-a<p.sum by omega),ite_eq_right h2]
        rw [show x-a-p.sum=x-(a+p.sum) by omega]
        omega

theorem reflect_involutive (p : List Nat) (x : Nat) (h : x<p.sum) : reflect p (reflect p x)=x := by
  induction p generalizing x with
  | nil => simp at h
  | cons a p ih =>
    simp only [reflect,List.sum_cons] at *
    by_cases h1 : x<a
    · simp only [ite_eq_left h1,ite_eq_left (show a-1-x<a by omega)]
      omega
    · simp only [ite_eq_right h1,ite_eq_right (show ¬a+reflect p (x-a)<a by omega)]
      rw [Nat.add_sub_cancel_left,ih (x-a) (by omega)]
      omega

theorem encode_reflect (p : List Nat) (x : Nat) (h : x<p.sum) : encode p x=p.sum-1-reflect p x := by
  induction p generalizing x with
  | nil => simp at h
  | cons a p ih =>
    simp only [encode,reflect,List.sum_cons] at *
    by_cases h1 : x<a
    · simp only [ite_eq_left h1]; omega
    · simp only [ite_eq_right h1]
      rw [ih (x-a) (by omega)]
      have hb := reflect_bound p (x-a) (by omega)
      omega

theorem reflect_reverse (p : List Nat) (x : Nat) (h : x<p.sum) :
    reflect p.reverse (p.sum-1-x)=p.sum-1-reflect p x := by
  induction p generalizing x with
  | nil => simp at h
  | cons a p ih =>
    simp only [List.reverse_cons,List.sum_cons,reflect] at *
    rw [reflect_append]
    simp only [List.sum_reverse]
    by_cases h1 : x<a
    · rw [ite_eq_right (show ¬a+p.sum-1-x<p.sum by omega),ite_eq_left h1]
      simp only [reflect]
      rw [ite_eq_left (show a+p.sum-1-x-p.sum<a by omega)]
      omega
    · rw [ite_eq_left (show a+p.sum-1-x<p.sum by omega),ite_eq_right h1]
      rw [show a+p.sum-1-x=p.sum-1-(x-a) by omega,ih (x-a) (by omega)]
      have hb := reflect_bound p (x-a) (by omega)
      omega

def prodReflect (P V : List Nat) (x : Nat) := reflect V (reflect P x)

theorem prodReflect_bound (P V : List Nat) (he : P.sum=V.sum) (x : Nat) (hx : x<P.sum) :
    prodReflect P V x<P.sum := by
  unfold prodReflect
  have h := reflect_bound P x hx
  rw [he] at h ⊢
  exact reflect_bound V _ h

-- The two singleton blocks at the seam become one length-two block.
theorem merge_reflect (L R : List Nat) (x : Nat) :
    reflect (L++[2]++R) x =
      if x<L.sum+1 then
        if reflect (L++[1]) x=L.sum then L.sum+1 else reflect (L++[1]) x
      else
        if reflect (1::R) (x-(L.sum+1))=0 then L.sum
        else L.sum+1+reflect (1::R) (x-(L.sum+1)) := by
  simp only [reflect_append,List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero]
  by_cases h : x<L.sum
  · rw [ite_eq_left (show x<L.sum+2 by omega),ite_eq_left h,ite_eq_left (show x<L.sum+1 by omega)]
    have hb := reflect_bound L x h
    simp [h,show reflect L x≠L.sum by omega]
  · rw [ite_eq_right h]
    by_cases h1 : x=L.sum
    · subst x
      simp [reflect]
    · by_cases h2 : x=L.sum+1
      · rw [h2]
        simp [reflect]
      · have h3 : L.sum+2≤x := by omega
        rw [ite_eq_right (show ¬x<L.sum+2 by omega),ite_eq_right (show ¬x<L.sum+1 by omega)]
        simp only [reflect,ite_eq_right (show ¬x-(L.sum+1)<1 by omega)]
        simp only [show 1+reflect R (x-(L.sum+1)-1)≠0 by omega,ite_false]
        rw [show x-(L.sum+1)-1=x-(L.sum+2) by omega]
        omega

theorem glued_product_eq (P L Q R : List Nat)
    (hP : P.sum=L.sum+1) (hQ : Q.sum=1+R.sum)
    (x : Nat) (hx : x<P.sum+Q.sum) :
    prodReflect (P++Q) (L++[2]++R) x =
      join P.sum (P.sum-1) 0 (prodReflect P (L++[1])) (prodReflect Q (1::R)) x := by
  unfold prodReflect join
  rw [merge_reflect]
  simp only [reflect_append]
  by_cases h : x<P.sum
  · rw [ite_eq_left h,ite_eq_left h]
    have h' := reflect_bound P x h
    rw [ite_eq_left (show reflect P x<L.sum+1 by omega)]
    rw [show P.sum-1=L.sum by omega]
    simp [hP]
  · rw [ite_eq_right h,ite_eq_right h]
    rw [ite_eq_right (show ¬P.sum+reflect Q (x-P.sum)<L.sum+1 by omega)]
    rw [show P.sum+reflect Q (x-P.sum)-(L.sum+1)=reflect Q (x-P.sum) by omega]
    rw [show P.sum-1=L.sum by omega]
    simp [hP]

theorem glued_product_transitive (P L Q R : List Nat)
    (hP : P.sum=L.sum+1) (hQ : Q.sum=1+R.sum)
    (tP : TransitiveOn (prodReflect P (L++[1])) P.sum)
    (tQ : TransitiveOn (prodReflect Q (1::R)) Q.sum) :
    TransitiveOn (prodReflect (P++Q) (L++[2]++R)) (P.sum+Q.sum) := by
  have eP : P.sum=(L++[1]).sum := by simp [hP]
  have eQ : Q.sum=(1::R).sum := by simp [hQ]
  let f := prodReflect P (L++[1])
  let g := prodReflect Q (1::R)
  let j := join P.sum (P.sum-1) 0 f g
  have t := join_transitive P.sum Q.sum (P.sum-1) 0 f g
    (prodReflect_bound P (L++[1]) eP) (prodReflect_bound Q (1::R) eQ)
    (by omega) (by omega) tP tQ
  have hc : ∀ i, i<P.sum+Q.sum → j i<P.sum+Q.sum := by
    intro i hi
    unfold j join
    split
    next h =>
      have hb := prodReflect_bound P (L++[1]) eP i h
      unfold f
      split <;> omega
    next h =>
      have hb := prodReflect_bound Q (1::R) eQ (i-P.sum) (by omega)
      unfold g
      split <;> omega
  intro x hx y hy
  have H := map_reach (f:=j) (g:=prodReflect (P++Q) (L++[2]++R)) (pi:=id) hc
    (fun z hz => Or.inr (glued_product_eq P L Q R hP hQ z hz).symm) hx (t x hx y hy)
  exact H.2

#print axioms glued_product_transitive

-- Passing between a balanced composition and the product on its two halves.
theorem encode_surj (p : List Nat) (y : Nat) (hy : y<p.sum) :
    ∃ x, x<p.sum ∧ encode p x=y := by
  have hy' : p.sum-1-y<p.sum := by omega
  let x := reflect p (p.sum-1-y)
  have hx : x<p.sum := reflect_bound p _ hy'
  refine ⟨x,hx,?_⟩
  rw [encode_reflect p x hx]
  unfold x
  rw [reflect_involutive p _ hy']
  omega

def bipartite (n : Nat) (f g : Nat → Nat) (x : Nat) := if x<n then n+f x else g (x-n)

theorem bipartite_bound (n : Nat) (f g : Nat → Nat)
    (hf : ∀ i, i<n → f i<n) (hg : ∀ i, i<n → g i<n) (x : Nat) (hx : x<2*n) :
    bipartite n f g x<2*n := by
  unfold bipartite
  split
  next h => have h1 := hf x h; omega
  next h => have h1 := hg (x-n) (by omega); omega

theorem bipartite_to_prod (n : Nat) (f g : Nat → Nat)
    (hf : ∀ i, i<n → f i<n) (hg : ∀ i, i<n → g i<n)
    {x y : Nat} (hx : x<n) (h : Reach (bipartite n f g) x y) :
    (y<n ∧ Reach (fun z => g (f z)) x y) ∨
    (∃ z, z<n ∧ Reach (fun z => g (f z)) x z ∧ y=n+f z) := by
  induction h with
  | refl => exact Or.inl ⟨hx,Reach.refl⟩
  | @step z hz ih =>
    rcases ih with H|H
    · right
      exact ⟨z,H.1,H.2,by simp [bipartite,H.1]⟩
    · obtain ⟨w,hw,hr,he⟩ := H
      left
      rw [he]
      have he' : bipartite n f g (n+f w)=g (f w) := by simp [bipartite,show ¬n+f w<n by omega]
      rw [he']
      exact ⟨hg _ (hf _ hw),Reach.step hr⟩

theorem prod_to_bipartite (n : Nat) (f g : Nat → Nat)
    (hf : ∀ i, i<n → f i<n) (hg : ∀ i, i<n → g i<n)
    {x y : Nat} (hx : x<n) (h : Reach (fun z => g (f z)) x y) :
    Reach (bipartite n f g) x y := by
  induction h with
  | refl => exact Reach.refl
  | @step z hz ih =>
    have hb := reach_closed (f:=fun i => g (f i)) (fun i hi => hg _ (hf _ hi)) hx hz
    have H := Reach.step (Reach.step ih)
    have he : bipartite n f g (bipartite n f g z)=g (f z) := by simp [bipartite,hb,show ¬n+f z<n by omega]
    rw [he] at H; exact H

theorem bipartite_iff (n : Nat) (f g : Nat → Nat)
    (hf : ∀ i, i<n → f i<n) (hg : ∀ i, i<n → g i<n)
    (hs : ∀ y, y<n → ∃ x, x<n ∧ f x=y) :
    TransitiveOn (bipartite n f g) (2*n) ↔ TransitiveOn (fun z => g (f z)) n := by
  constructor
  · intro h x hx y hy
    rcases bipartite_to_prod n f g hf hg hx (h x (by omega) y (by omega)) with H|H
    · exact H.2
    · obtain ⟨z,hz,hr,he⟩ := H; omega
  · intro t x hx y hy
    have left : ∀ x, x<n → ∀ y, y<2*n → Reach (bipartite n f g) x y := by
      intro a ha b hb
      by_cases h : b<n
      · exact prod_to_bipartite n f g hf hg ha (t a ha b h)
      · obtain ⟨z,hz,he⟩ := hs (b-n) (by omega)
        have H := Reach.step (prod_to_bipartite n f g hf hg ha (t a ha z hz))
        have he' : bipartite n f g z=b := by simp [bipartite,hz,he]; omega
        rw [he'] at H; exact H
    by_cases h : x<n
    · exact left x h y hy
    · have h' : g (x-n)<n := hg _ (by omega)
      have H : Reach (bipartite n f g) x (bipartite n f g x) := Reach.step Reach.refl
      rw [show bipartite n f g x=g (x-n) by simp [bipartite,h]] at H
      exact H.trans (left _ h' y hy)

theorem transitive_congr {f g : Nat → Nat} {n : Nat}
    (hf : ∀ x, x<n → f x<n) (hg : ∀ x, x<n → g x<n)
    (he : ∀ x, x<n → f x=g x) : TransitiveOn f n ↔ TransitiveOn g n := by
  constructor
  · intro h x hx y hy
    exact (map_reach (pi:=id) hf (fun z hz => Or.inr (he z hz)) hx (h x hx y hy)).2
  · intro h x hx y hy
    exact (map_reach (pi:=id) hg (fun z hz => Or.inr (he z hz).symm) hx (h x hx y hy)).2

theorem balanced_iff (P Q : List Nat) (h : P.sum=Q.sum) :
    TransitiveOn (encode (P++Q)) (2*P.sum) ↔ TransitiveOn (prodReflect P Q.reverse) P.sum := by
  have h1 : TransitiveOn (encode (P++Q)) (2*P.sum) ↔ TransitiveOn (bipartite P.sum (encode P) (encode Q)) (2*P.sum) := by
    apply transitive_congr
    · intro x hx
      have hs : (P++Q).sum=2*P.sum := by simp [h]; omega
      rw [← hs] at hx ⊢; exact encode_bound _ _ hx
    · exact bipartite_bound P.sum (encode P) (encode Q) (encode_bound P) (fun i hi => by rw [h]; exact encode_bound Q i (by omega))
    · intro x hx
      rw [encode_append]; simp [bipartite,h]
  have h2 := bipartite_iff P.sum (encode P) (encode Q) (encode_bound P)
    (fun i hi => by rw [h]; exact encode_bound Q i (by omega)) (encode_surj P)
  have he : ∀ x, x<P.sum → encode Q (encode P x)=prodReflect P Q.reverse x := by
    intro x hx
    rw [encode_reflect Q _ (by have hb := encode_bound P x hx; omega),encode_reflect P x hx]
    unfold prodReflect
    have hb := reflect_bound P x hx
    have H := reflect_reverse Q.reverse (reflect P x) (by simp; omega)
    simp only [List.reverse_reverse,List.sum_reverse] at H
    rw [← h] at H
    rw [← h,H]
    have hb2 := reflect_bound Q.reverse (reflect P x) (by simp; omega)
    simp only [List.sum_reverse] at hb2
    omega
  rw [h1,h2]
  apply transitive_congr
  · intro x hx
    have hb := encode_bound P x hx
    have hb' := encode_bound Q (encode P x) (by omega)
    omega
  · exact prodReflect_bound P Q.reverse (by simpa using h)
  · exact he

#print axioms balanced_iff

end BalancedCentral6
