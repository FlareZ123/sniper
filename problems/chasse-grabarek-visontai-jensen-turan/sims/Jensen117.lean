import Std

/-! Rational-coordinate checks for the all-order Jensen-Turan strengthening.
The real/complex analytic bridges (Hadamard, Gauss-Lucas, eigenvalue
inclusion) remain in the manuscript. -/
namespace Jensen117

abbrev C := Rat × Rat

def nsq (z : C) : Rat := z.1*z.1+z.2*z.2

def disk (b : Rat) (z : C) : Prop := nsq z ≤ b*z.1

def add (z w : C) : C := (z.1+w.1,z.2+w.2)
def smul (a : Rat) (z : C) : C := (a*z.1,a*z.2)

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a:=0) (b:=x)) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have he := Rat.mul_nonneg hn hn
    grind

theorem norm_nonneg (z : C) : 0 ≤ nsq z := by
  unfold nsq
  have h1 := sq_nonneg z.1
  have h2 := sq_nonneg z.2
  grind

theorem disk_re_nonneg {b : Rat} {z : C} (hb : 0 < b) (h : disk b z) : 0 ≤ z.1 := by
  have hn := norm_nonneg z
  unfold disk at h
  by_cases hnz : 0 ≤ z.1
  · exact hnz
  · have hlt : z.1 < 0 := by grind
    have hp := Rat.mul_lt_mul_of_pos_left hlt hb
    grind

theorem scaled_disk {b t m : Rat} {z : C} (hb : 0 < b) (ht : 0 ≤ t)
    (hm : t ≤ m) (hz : disk b z) : disk (m*b) (smul t z) := by
  have hr := disk_re_nonneg hb hz
  have ht2 := sq_nonneg t
  have h1 := Rat.mul_le_mul_of_nonneg_left hz ht2
  have h2 := Rat.mul_le_mul_of_nonneg_right hm (Rat.mul_nonneg ht (Rat.mul_nonneg (Rat.le_of_lt hb) hr))
  unfold disk nsq smul at *
  grind

/-- The weighted Cauchy identity proves Minkowski addition of the diameter
    disks with no square roots and no assumptions on the imaginary signs. -/
theorem disk_add {a b : Rat} {z w : C} (ha : 0 < a) (hb : 0 < b)
    (hz : disk a z) (hw : disk b w) : disk (a+b) (add z w) := by
  have hn1 := sq_nonneg (b*z.1-a*w.1)
  have hn2 := sq_nonneg (b*z.2-a*w.2)
  have hab := Rat.mul_pos ha hb
  have hsum : 0 ≤ a+b := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hz (Rat.le_of_lt hb)
  have h2 := Rat.mul_le_mul_of_nonneg_left hw (Rat.le_of_lt ha)
  have h3 : b*nsq z+a*nsq w ≤ a*b*(z.1+w.1) := by grind [disk]
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hsum
  have h5 : a*b*nsq (add z w) ≤ (a+b)*(b*nsq z+a*nsq w) := by
    unfold nsq add
    grind
  have h6 : a*b*nsq (add z w) ≤ a*b*((a+b)*(z.1+w.1)) := by grind
  have hc := Rat.le_of_mul_le_mul_left h6 hab
  exact hc

/-- The bound extends to all lengths, with no numerical cutoff. -/
def vecSum : List (Rat × C) → C
  | [] => (0,0)
  | z::zs => add z.2 (vecSum zs)

def budget : List (Rat × C) → Rat
  | [] => 0
  | z::zs => z.1+budget zs

theorem budget_pos (z : Rat × C) (zs : List (Rat × C))
    (h : ∀ t ∈ z::zs, 0 < t.1) : 0 < budget (z::zs) := by
  induction zs generalizing z with
  | nil =>
    have hp := h z (by simp)
    simp [budget,Rat.add_zero,hp]
  | cons w ws ih =>
    have hp := h z (by simp)
    have hw := ih w (fun t ht => h t (by simp [ht]))
    change 0 < z.1+budget (w::ws)
    grind

theorem finite_disk_sum (zs : List (Rat × C))
    (h : ∀ z ∈ zs, 0 < z.1 ∧ disk z.1 z.2) : disk (budget zs) (vecSum zs) := by
  induction zs with
  | nil => simp [disk,budget,vecSum,nsq,Rat.zero_add]
  | cons z zs ih =>
    have hz := h z (by simp)
    cases zs with
    | nil => simpa [budget,vecSum,add,Rat.add_zero] using hz.2
    | cons w ws =>
      have ht : ∀ t ∈ w::ws, 0 < t.1 ∧ disk t.1 t.2 := fun t ht => h t (by simp [ht])
      have hp := budget_pos w ws (fun t ht' => (ht t ht').1)
      exact disk_add hz.1 hp hz.2 (ih ht)

/-- u=b/(1+bw) lies in the disk with diameter [0,b], when Re w>=0.
    Instead of dividing, specify the exact complex product identity. -/
theorem reciprocal_disk {b : Rat} {w u : C} (hb : 0 < b) (hw : 0 ≤ w.1)
    (hr : u.1*(1+b*w.1)-u.2*(b*w.2)=b)
    (hi : u.1*(b*w.2)+u.2*(1+b*w.1)=0) : disk b u := by
  have he : (1+b*w.1)*nsq u=b*u.1 := by
    unfold nsq
    grind
  have hn := norm_nonneg u
  have hm := Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hb) hw) hn
  unfold disk
  grind

/-- Algebraic equivalence between the new c-disk and the smaller x-disk
    under c=a+1/x, clearing the positive squared modulus of x. -/
theorem drift_disk_equiv {a B : Rat} {x c : C} (hx : 0 < nsq x)
    (hr : (c.1-a)*x.1-c.2*x.2=1)
    (hi : (c.1-a)*x.2+c.2*x.1=0) :
    nsq c+B*c.1 ≤ 0 ↔ 1+(2*a+B)*x.1+a*(a+B)*nsq x ≤ 0 := by
  have hr1 : (c.1-a)*nsq x=x.1 := by unfold nsq; grind
  have hi1 : c.2*nsq x= -x.2 := by unfold nsq; grind
  have hh : ((c.1-a)*(c.1-a)+c.2*c.2)*nsq x=1 := by
    unfold nsq
    grind
  have he : (nsq c+B*c.1)*nsq x=1+(2*a+B)*x.1+a*(a+B)*nsq x := by
    unfold nsq at *
    grind
  constructor
  · intro h
    rw [← he]
    have hp := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hx)
    simpa using hp
  · intro h
    rw [← he] at h
    have hp : (nsq c+B*c.1)*nsq x ≤ 0*nsq x := by simpa using h
    exact Rat.le_of_mul_le_mul_right hp hx

/-- Elementary symmetric coefficient of a finite product. -/
def es : List Rat → Nat → Rat
  | [],0 => 1
  | [],_+1 => 0
  | _::_,0 => 1
  | b::bs,k+1 => es bs (k+1)+b*es bs k

theorem es_nonneg (bs : List Rat) (h : ∀ b ∈ bs, 0 ≤ b) (q : Nat) : 0 ≤ es bs q := by
  induction bs generalizing q with
  | nil => cases q <;> simp [es] <;> decide
  | cons b bs ih =>
    cases q with
    | zero => simp [es]; decide
    | succ q =>
      have hb := h b (by simp)
      have hs : ∀ z ∈ bs, 0 ≤ z := by intro z hz; exact h z (by simp [hz])
      have h1 := ih hs (q+1)
      have h2 := Rat.mul_nonneg hb (ih hs q)
      simp only [es]
      grind

theorem es_pos (bs : List Rat) (h : ∀ b ∈ bs, 0 < b) (q : Nat)
    (hq : q ≤ bs.length) : 0 < es bs q := by
  induction bs generalizing q with
  | nil =>
    have he : q=0 := by simpa using hq
    subst q
    decide
  | cons b bs ih =>
    cases q with
    | zero => simp [es]; decide
    | succ q =>
      have hb := h b (by simp)
      have hs : ∀ z ∈ bs, 0 < z := by intro z hz; exact h z (by simp [hz])
      have h1 := ih hs q (by simpa using hq)
      have h2 := es_nonneg bs (fun z hz => Rat.le_of_lt (hs z hz)) (q+1)
      have h3 := Rat.mul_pos hb h1
      simp only [es]
      grind

theorem es_zero (bs : List Rat) (q : Nat) (hq : bs.length < q) : es bs q=0 := by
  induction bs generalizing q with
  | nil => cases q with
    | zero => simp at hq
    | succ q => rfl
  | cons b bs ih =>
    cases q with
    | zero => simp at hq
    | succ q =>
      have hq' : bs.length<q := by simpa using hq
      simp [es,ih q hq',ih (q+1) (by omega),Rat.add_zero]

/-- For real reciprocal roots, the squared reciprocal factors give strictly
    positive extended Laguerre coefficient after an inherited simple zero. -/
theorem squared_es_pos (rs : List Rat) (h : ∀ r ∈ rs, r ≠ 0)
    (q h0 : Nat) (_hh : h0 ≤ 1) (_hq : 1 ≤ q) (hl : q ≤ rs.length+h0)
    (A : Rat) (hA : A ≠ 0) : 0 < A*A*es (rs.map fun r => r*r) (q-h0) := by
  have h1 : ∀ r ∈ rs.map (fun r => r*r), 0 < r := by
    intro r hr
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
    have hn := sq_nonneg s
    have hne := h s hs
    have hnn : s*s ≠ 0 := by intro he; exact hne ((Rat.mul_eq_zero.mp he).elim id id)
    grind
  have h2 := es_pos _ h1 (q-h0) (by simp; omega)
  have hn := sq_nonneg A
  have hnn : A*A ≠ 0 := by intro he; exact hA ((Rat.mul_eq_zero.mp he).elim id id)
  exact Rat.mul_pos (by grind) h2

/-- Exact coefficient-level shift derivative at zero. -/
abbrev Coeff := Nat → Rat

def shifted (c : Rat) (p : Coeff) : Coeff := fun k => (k+1:Nat)*p (k+1)+c*p k

def ord (p : Coeff) (h : Nat) : Prop := (∀ j<h, p j=0) ∧ p h≠0

theorem inherited_order_drop (c : Rat) (p : Coeff) (h : Nat) (hp : ord p (h+1)) :
    ord (shifted c p) h := by
  constructor
  · intro j hj
    unfold shifted
    rw [hp.1 j (by omega), hp.1 (j+1) (by omega)]
    grind
  · unfold shifted
    rw [hp.1 h (by omega)]
    have hn : ((h+1:Nat):Rat) ≠ 0 := by grind
    have hph := hp.2
    intro he
    have hz : ((h+1:Nat):Rat)*p (h+1)=0 := by grind
    exact (Rat.mul_eq_zero.mp hz).elim hn hph

/-- A new root is simple whenever the logarithmic derivative has strict
    negative slope there. Here the slope numerator is expressed in actual
    Taylor coefficients. -/
theorem new_root_simple (c : Rat) (p : Coeff) (_hp : p 0≠0)
    (hlog : 2*p 0*p 2-p 1*p 1<0) (hz : shifted c p 0=0) : ord (shifted c p) 1 := by
  constructor
  · intro j hj
    have : j=0 := by omega
    simpa [this] using hz
  · intro h
    unfold shifted at hz h
    simp at hz h
    have he : 2*p 0*p 2-p 1*p 1=0 := by grind
    grind

/-- The nonnegative sorted-weight separation inequality used in weak
    majorization. This is summation by parts for actual arbitrary-length
    finite prefixes, not a check of a bounded collection of vectors. -/
def prefixSum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => prefixSum f n + f n

def dot (w f : Nat → Rat) (n : Nat) : Rat := prefixSum (fun i => w i*f i) n

theorem abel_identity (w f : Nat → Rat) (n : Nat) :
    dot w f (n+1) = w n * prefixSum f (n+1) +
      prefixSum (fun i => (w i-w (i+1))*prefixSum f (i+1)) n := by
  induction n with
  | zero => simp [dot,prefixSum,Rat.zero_add,Rat.add_zero]
  | succ n ih =>
    change dot w f (n+1)+w (n+1)*f (n+1) =
      w (n+1)*(prefixSum f (n+1)+f (n+1)) +
      (prefixSum (fun i => (w i-w (i+1))*prefixSum f (i+1)) n+
      (w n-w (n+1))*prefixSum f (n+1))
    rw [ih]
    grind

theorem partial_nonneg (f : Nat → Rat) (n : Nat) (h : ∀ i<n, 0≤f i) :
    0≤prefixSum f n := by
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp only [prefixSum]
    grind

theorem sorted_weight_nonneg (w f : Nat → Rat) (n : Nat)
    (hw : ∀ i<n, 0≤w i) (hs : ∀ i, i+1<n → w (i+1)≤w i)
    (hf : ∀ k≤n, 0≤prefixSum f k) : 0≤dot w f n := by
  cases n with
  | zero => simp [dot,prefixSum]
  | succ n =>
    rw [abel_identity]
    have h1 := Rat.mul_nonneg (hw n (by omega)) (hf (n+1) (by omega))
    have h2 := partial_nonneg (fun i => (w i-w (i+1))*prefixSum f (i+1)) n (by
      intro i hi
      have hw' := hs i (by omega)
      have hf' := hf (i+1) (by omega)
      exact Rat.mul_nonneg (by grind) hf')
    grind

theorem partial_diff (x y : Nat → Rat) (n : Nat) :
    prefixSum (fun i => y i-x i) n=prefixSum y n-prefixSum x n := by
  induction n with
  | zero => simp [prefixSum,Rat.sub_self]
  | succ n ih => simp only [prefixSum,ih]; grind

theorem dot_diff (w x y : Nat → Rat) (n : Nat) :
    dot w (fun i => y i-x i) n=dot w y n-dot w x n := by
  induction n with
  | zero => simp [dot,prefixSum,Rat.sub_self]
  | succ n ih =>
    change dot w (fun i => y i-x i) n+w n*(y n-x n) =
      (dot w y n+w n*y n)-(dot w x n+w n*x n)
    rw [ih]
    grind

theorem weak_majorization_weighted (w x y : Nat → Rat) (n : Nat)
    (hw : ∀ i<n, 0≤w i) (hs : ∀ i, i+1<n → w (i+1)≤w i)
    (hxy : ∀ k≤n, prefixSum x k≤prefixSum y k) : dot w x n≤dot w y n := by
  have h := sorted_weight_nonneg w (fun i => y i-x i) n hw hs (by
    intro k hk
    rw [partial_diff]
    have h' := hxy k hk
    grind)
  rw [dot_diff] at h
  grind

#print axioms norm_nonneg
#print axioms disk_re_nonneg
#print axioms scaled_disk
#print axioms disk_add
#print axioms finite_disk_sum
#print axioms reciprocal_disk
#print axioms drift_disk_equiv
#print axioms es_nonneg
#print axioms es_pos
#print axioms es_zero
#print axioms squared_es_pos
#print axioms inherited_order_drop
#print axioms new_root_simple
#print axioms abel_identity
#print axioms sorted_weight_nonneg
#print axioms weak_majorization_weighted
end Jensen117
