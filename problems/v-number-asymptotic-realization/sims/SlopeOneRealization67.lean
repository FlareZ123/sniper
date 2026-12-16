import Std

/-
Exact exponent model for the Artinian realization family.
Variables: x; y,z; zs (d0 variables); ws (t variables).
Generators: x, each ws_i^2; z^c, each zs_i^2;
all degree-q monomials in y,z,zs divisible by y.
No external axioms. The algebraic bridge is in the companion proof.
-/
namespace SlopeOne67

def sqOrd : List Nat → Nat
  | [] => 0
  | a :: as => a / 2 + sqOrd as

theorem sqOrd_append (as bs : List Nat) :
    sqOrd (as ++ bs) = sqOrd as + sqOrd bs := by
  induction as with
  | nil => simp [sqOrd]
  | cons a as ih => simp [sqOrd, ih, Nat.add_assoc]

theorem sqOrd_lower (as : List Nat) : 2 * sqOrd as ≤ as.sum := by
  induction as with
  | nil => simp [sqOrd]
  | cons a as ih =>
    simp [sqOrd, Nat.mul_add]
    omega

theorem sqOrd_upper (as : List Nat) : as.sum ≤ 2 * sqOrd as + as.length := by
  induction as with
  | nil => simp [sqOrd]
  | cons a as ih =>
    simp [sqOrd, Nat.mul_add]
    omega

theorem sqOrd_odd_exact (as : List Nat) (h : ∀ a ∈ as, a % 2 = 1) :
    as.sum = 2 * sqOrd as + as.length := by
  induction as with
  | nil => simp [sqOrd]
  | cons a as ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ as, b % 2 = 1 := fun b hb => h b (by simp [hb])
    have he := ih ht
    simp [sqOrd, Nat.mul_add]
    omega

theorem sqOrd_replicate_zero (n : Nat) : sqOrd (List.replicate n 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, sqOrd, ih]

theorem sqOrd_replicate_one (n : Nat) : sqOrd (List.replicate n 1) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, sqOrd, ih]

theorem sum_replicate_zero (n : Nat) : (List.replicate n (0 : Nat)).sum = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih]

theorem sum_replicate_one (n : Nat) : (List.replicate n (1 : Nat)).sum = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih, Nat.add_comm]

-- Exponent capacities for the actual products of pure and mixed generators.
def AMem (q c k y z : Nat) (zs : List Nat) : Prop :=
  ∃ h r m : Nat, h + r + m = k ∧ c*h ≤ z ∧ r ≤ sqOrd zs ∧ m ≤ y ∧
    c*h + 2*r + q*m ≤ y+z+zs.sum

def IMem (q c k x y z : Nat) (zs ws : List Nat) : Prop :=
  ∃ j : Nat, j ≤ k ∧ j ≤ x+sqOrd ws ∧ AMem q c (k-j) y z zs

def deg (x y z : Nat) (zs ws : List Nat) : Nat := x+y+z+zs.sum+ws.sum

def Socle (q c k x y z : Nat) (zs ws : List Nat) : Prop :=
  ¬ IMem q c k x y z zs ws ∧
  IMem q c k (x+1) y z zs ws ∧
  IMem q c k x (y+1) z zs ws ∧
  IMem q c k x y (z+1) zs ws ∧
  (∀ pre a post, zs = pre ++ a :: post → IMem q c k x y z (pre ++ (a+1) :: post) ws) ∧
  (∀ pre a post, ws = pre ++ a :: post → IMem q c k x y z zs (pre ++ (a+1) :: post))

theorem amem_zero (q c y z : Nat) (zs : List Nat) : AMem q c 0 y z zs := by
  exact ⟨0,0,0, by simp, by simp, Nat.zero_le _, Nat.zero_le _, by simp⟩

theorem imem_outer (q c k x y z : Nat) (zs ws : List Nat)
    (h : k ≤ x+sqOrd ws) : IMem q c k x y z zs ws := by
  exact ⟨k, Nat.le_refl _, h, by simpa using amem_zero q c y z zs⟩

theorem imem_one_inner (q c k x y z : Nat) (zs ws : List Nat)
    (hk : 1 ≤ k) (hx : k-1 ≤ x+sqOrd ws) (hy : 1 ≤ y)
    (hd : q ≤ y+z+zs.sum) : IMem q c k x y z zs ws := by
  refine ⟨k-1, by omega, hx, 0,0,1, ?_, by simp, Nat.zero_le _, hy, ?_⟩
  · omega
  · simpa using hd

-- Pure power block: H=(z^c, zs_1^2,...,zs_d0^2).
theorem pure_high (c k z : Nat) (zs : List Nat) (hc : 2 ≤ c)
    (hd : c*k+zs.length ≤ z+zs.sum) : k ≤ z/c+sqOrd zs := by
  have hcp : 0 < c := by omega
  have hz0 := Nat.mod_add_div z c
  have hz1 := Nat.mod_lt z hcp
  have hs := sqOrd_upper zs
  have h2 := Nat.mul_le_mul_right (sqOrd zs) hc
  apply Classical.byContradiction
  intro hn
  have hlt : z/c+sqOrd zs < k := by omega
  have hmul := Nat.mul_le_mul_left c (show z/c+sqOrd zs+1 ≤ k by omega)
  simp [Nat.mul_add] at hmul
  omega

theorem pure_allocate (c n z : Nat) (zs : List Nat) (hc : 2 ≤ c)
    (hd : c*n+zs.length ≤ z+zs.sum) :
    ∃ h r : Nat, h+r=n ∧ c*h≤z ∧ r≤sqOrd zs := by
  let h := min n (z/c)
  let r := n-h
  have hh : h≤n := Nat.min_le_left _ _
  have hz : h≤z/c := Nat.min_le_right _ _
  have hh' : c*h≤z := by
    have hb := (Nat.le_div_iff_mul_le (show 0<c by omega)).mp hz
    simpa [Nat.mul_comm] using hb
  have hsum := pure_high c n z zs hc hd
  have hr : r≤sqOrd zs := by
    dsimp [h,r]
    omega
  exact ⟨h,r,by omega,hh',hr⟩

-- High-degree monomials in the inner block are always in its kth power.
theorem amem_high (q c k y z : Nat) (zs : List Nat)
    (hq : 2 ≤ q) (hqc : q≤c) (hd : c*k+zs.length ≤ y+z+zs.sum) :
    AMem q c k y z zs := by
  have hc : 2≤c := by omega
  by_cases hy : k≤y
  · refine ⟨0,0,k,by simp,by simp,Nat.zero_le _,hy,?_⟩
    have h := Nat.mul_le_mul_right k hqc
    simp
    omega
  · have hyn : y≤k := by omega
    have hyc : y≤c*y := by
      have hh := Nat.mul_le_mul_right y (show 1≤c by omega)
      simpa using hh
    have hsplit : c*(k-y)+c*y = c*k := by
      rw [← Nat.mul_add, Nat.sub_add_cancel hyn]
    have hinner : c*(k-y)+zs.length ≤ z+zs.sum := by omega
    obtain ⟨h,r,hs,hz,hr⟩ := pure_allocate c (k-y) z zs hc hinner
    refine ⟨h,r,y,by omega,hz,hr,Nat.le_refl _,?_⟩
    have hr2 := Nat.mul_le_mul_right r hc
    have hy2 := Nat.mul_le_mul_right y hqc
    have hsum : c*h+c*r+c*y = c*k := by
      rw [← Nat.mul_add, hs, hsplit]
    omega

theorem amem_yzero (q c k z : Nat) (zs : List Nat) (hc : 2≤c) :
    AMem q c k 0 z zs ↔ k≤z/c+sqOrd zs := by
  constructor
  · rintro ⟨h,r,m,hs,hz,hr,hm,_⟩
    have hh := (Nat.le_div_iff_mul_le (show 0<c by omega)).mpr (by simpa [Nat.mul_comm] using hz)
    omega
  · intro hk
    let h := min k (z/c)
    let r := k-h
    have hh : h≤k := Nat.min_le_left _ _
    have hz : h≤z/c := Nat.min_le_right _ _
    have hh' : c*h≤z := by
      have hb := (Nat.le_div_iff_mul_le (show 0<c by omega)).mp hz
      simpa [Nat.mul_comm] using hb
    have hr : r≤sqOrd zs := by dsimp [h,r]; omega
    have h2 := Nat.mul_le_mul_left 2 hr
    have h3 := sqOrd_lower zs
    refine ⟨h,r,0,by omega,hh',hr,by simp,?_⟩
    simp
    omega

-- Exact maximum degree outside the outer ideal.
theorem imem_high (q c k x y z : Nat) (zs ws : List Nat)
    (hq : 2≤q) (hqc : q≤c)
    (hd : c*k+zs.length+ws.length ≤ deg x y z zs ws) :
    IMem q c k x y z zs ws := by
  have hc : 2≤c := by omega
  by_cases ho : k≤x+sqOrd ws
  · exact imem_outer q c k x y z zs ws ho
  · let j := x+sqOrd ws
    have hj : j≤k := by dsimp [j]; omega
    have hsum := sqOrd_upper ws
    have hx := Nat.mul_le_mul_right x (show 1≤c by omega)
    have h2 := Nat.mul_le_mul_right (sqOrd ws) hc
    have houter : x+ws.sum≤c*j+ws.length := by
      dsimp [j]
      rw [Nat.mul_add]
      simp at hx
      omega
    have hsplit : c*(k-j)+c*j=c*k := by rw [← Nat.mul_add, Nat.sub_add_cancel hj]
    have hinner : c*(k-j)+zs.length≤y+z+zs.sum := by
      unfold deg at hd
      omega
    exact ⟨j,hj,Nat.le_refl _,amem_high q c (k-j) y z zs hq hqc hinner⟩

theorem div_pred_mul (c k : Nat) (hc : 2≤c) (hk : 1≤k) :
    (c*k-1)/c=k-1 := by
  have hsplit : c*(k-1)+c=c*k := by
    rw [← Nat.mul_succ]
    congr 1
    omega
  apply (Nat.div_eq_iff (show 0<c by omega)).mpr
  constructor <;> rw [Nat.mul_comm (k-1) c] <;> omega

theorem max_witness (q c k d0 t : Nat) (hc : 2≤c) (hk : 1≤k) :
    ¬IMem q c k 0 0 (c*k-1) (List.replicate d0 1) (List.replicate t 1) ∧
    deg 0 0 (c*k-1) (List.replicate d0 1) (List.replicate t 1)=c*k+d0+t-1 := by
  constructor
  · rintro ⟨j,hjk,hj,hm⟩
    have hj0 : j=0 := by simpa [sqOrd_replicate_one] using hj
    subst j
    have hm' := (amem_yzero q c (k-0) (c*k-1) (List.replicate d0 1) hc).mp hm
    simp [sqOrd_replicate_one, div_pred_mul c k hc hk] at hm'
    omega
  · have hkprod : 1≤c*k := by
      have hh := Nat.mul_le_mul_left c hk
      simp at hh
      omega
    simp [deg]
    omega

-- A socle monomial must have odd exponent on each outer square variable.
theorem socle_odd (q c k x y z : Nat) (zs ws : List Nat)
    (h : Socle q c k x y z zs ws) : ∀ a ∈ ws, a%2=1 := by
  intro a ha
  have ⟨pre,post,hw⟩ := List.mem_iff_append.mp ha
  apply Classical.byContradiction
  intro hnot
  have he : a/2=(a+1)/2 := by omega
  have hm := h.2.2.2.2.2 pre a post hw
  apply h.1
  rw [hw]
  unfold IMem at hm ⊢
  simpa [sqOrd_append,sqOrd,he] using hm

-- Actual y-multiplication of any socle witness must use a mixed generator.
theorem mixed_required (q c n y z : Nat) (zs : List Nat)
    (hn : ¬ AMem q c n y z zs) (hm : AMem q c n (y+1) z zs) :
    ∃ h r m : Nat, h+r+m=n ∧ c*h≤z ∧ r≤sqOrd zs ∧ 1≤m ∧
      m≤y+1 ∧ c*h+2*r+q*m≤y+1+z+zs.sum := by
  obtain ⟨h,r,m,hs,hz,hr,hy,hd⟩ := hm
  have hmpos : 1≤m := by
    apply Classical.byContradiction
    intro hnpos
    have hmzero : m=0 := by omega
    subst m
    apply hn
    have hr2 := Nat.mul_le_mul_left 2 hr
    have hs2 := sqOrd_lower zs
    refine ⟨h,r,0,hs,hz,hr,by simp,?_⟩
    simp
    omega
  exact ⟨h,r,m,hs,hz,hr,hmpos,hy,hd⟩

theorem qmul_bound (q m : Nat) (hq : 2≤q) (hm : 1≤m) : q+m≤q*m+1 := by
  have h := Nat.mul_le_mul_right (m-1) (show 1≤q by omega)
  simp at h
  have hs : q*(m-1)+q=q*m := by
    rw [← Nat.mul_succ]
    congr 1
    omega
  omega

-- Lower bound for every socle exponent, with arbitrary length lists.
theorem socle_lower (q c k x y z : Nat) (zs ws : List Nat)
    (hq : 2≤q) (hqc : q≤c) (hs : Socle q c k x y z zs ws) :
    k+q+ws.length≤deg x y z zs ws+2 := by
  have hc : 2≤c := by omega
  have hodd := sqOrd_odd_exact ws (socle_odd q c k x y z zs ws hs)
  obtain ⟨j,hjk,hjo,hy⟩ := hs.2.2.1
  have hnot : ¬ AMem q c (k-j) y z zs := fun h => hs.1 ⟨j,hjk,hjo,h⟩
  obtain ⟨h,r,m,hn,hz,hr,hm,hy',hd⟩ := mixed_required q c (k-j) y z zs hnot hy
  have hqmul := qmul_bound q m hq hm
  have hcmul := Nat.mul_le_mul_right h (show 1≤c by omega)
  simp at hcmul
  unfold deg
  omega

-- Helper: all entries in a replicate have the replicated value.
theorem replicate_mem_eq (n v a : Nat) (h : a∈List.replicate n v) : a=v := by
  simp at h
  exact h.2

-- Explicit socle monomial: x^(k-1) y^(q-1) product ws_i.
theorem min_witness (q c k d0 t : Nat) (hq : 2≤q) (hqc : q≤c) (hk : 1≤k) :
    Socle q c k (k-1) (q-1) 0 (List.replicate d0 0) (List.replicate t 1) ∧
    deg (k-1) (q-1) 0 (List.replicate d0 0) (List.replicate t 1)=k+q+t-2 := by
  have hc : 2≤c := by omega
  have hsq0 := sqOrd_replicate_zero d0
  have hsq1 := sqOrd_replicate_one t
  have hsum0 := sum_replicate_zero d0
  have hsum1 := sum_replicate_one t
  constructor
  · refine ⟨?_,?_,?_,?_,?_,?_⟩
    · rintro ⟨j,hjk,hjo,h,r,m,hs,hz,hr,hm,hd⟩
      have hh : h=0 := by
        apply Classical.byContradiction
        intro hne
        have hh := Nat.mul_le_mul_left c (show 1≤h by omega)
        simp at hh
        omega
      have hr0 : r=0 := by omega
      have hjlt : j<k := by omega
      have hmpos : 1≤m := by omega
      have hqmul := Nat.mul_le_mul_left q hmpos
      simp at hqmul
      simp [hh,hr0,hsum0] at hd
      omega
    · apply imem_outer
      simp [hsq1]
      omega
    · apply imem_one_inner
      · exact hk
      · simp [hsq1]
      · omega
      · simp [hsum0]
        omega
    · apply imem_one_inner
      · exact hk
      · simp [hsq1]
      · omega
      · simp [hsum0]
        omega
    · intro pre a post he
      have hmem : a∈List.replicate d0 0 := by rw [he]; simp
      have ha := replicate_mem_eq d0 0 a hmem
      have hsum : pre.sum+a+post.sum=0 := by
        rw [he,List.sum_append,List.sum_cons] at hsum0
        omega
      apply imem_one_inner
      · exact hk
      · simp [hsq1]
      · omega
      · simp [List.sum_append]
        omega
    · intro pre a post he
      have hmem : a∈List.replicate t 1 := by rw [he]; simp
      have ha := replicate_mem_eq t 1 a hmem
      apply imem_outer
      simp [sqOrd_append,sqOrd,ha]
      omega
  · simp [deg,hsum0,hsum1]
    omega

-- Combined statement: literal exponent upper/lower bounds with witnesses.
theorem exact_realization (q c k d0 t : Nat)
    (hq : 2≤q) (hqc : q≤c) (hk : 1≤k) :
    (∀ x y z zs ws, zs.length=d0 → ws.length=t →
       ¬ IMem q c k x y z zs ws → deg x y z zs ws+1≤c*k+d0+t) ∧
    (∃ x y z zs ws, zs.length=d0 ∧ ws.length=t ∧
       ¬IMem q c k x y z zs ws ∧ deg x y z zs ws+1=c*k+d0+t) ∧
    (∀ x y z zs ws, zs.length=d0 → ws.length=t →
       Socle q c k x y z zs ws → k+q+t≤deg x y z zs ws+2) ∧
    (∃ x y z zs ws, zs.length=d0 ∧ ws.length=t ∧
       Socle q c k x y z zs ws ∧ deg x y z zs ws+2=k+q+t) := by
  have hc : 2≤c := by omega
  have hkprod : 1≤c*k := by
    have hh := Nat.mul_le_mul_left c hk
    simp at hh
    omega
  refine ⟨?_,?_,?_,?_⟩
  · intro x y z zs ws hz hw hm
    apply Classical.byContradiction
    intro hbad
    apply hm
    apply imem_high q c k x y z zs ws hq hqc
    omega
  · obtain ⟨hn,hd⟩ := max_witness q c k d0 t hc hk
    exact ⟨0,0,c*k-1,List.replicate d0 1,List.replicate t 1,by simp,by simp,hn,by omega⟩
  · intro x y z zs ws hz hw hs
    have hh := socle_lower q c k x y z zs ws hq hqc hs
    omega
  · obtain ⟨hs,hd⟩ := min_witness q c k d0 t hq hqc hk
    exact ⟨k-1,q-1,0,List.replicate d0 0,List.replicate t 1,by simp,by simp,hs,by omega⟩

-- Parameter coverage for the entire claimed region.
theorem parameter_split (b c d : Nat) (hc : 2≤c) (hb : b+2≤c+d) :
    ∃ q d0 t : Nat, 2≤q ∧ q≤c ∧ d0+t=d ∧ q+t=b+2 := by
  let t := b+2-c
  let q := b+2-t
  let d0 := d-t
  refine ⟨q,d0,t,?_,?_,?_,?_⟩ <;> dsimp [q,d0,t] <;> omega

#print axioms pure_high
#print axioms amem_high
#print axioms imem_high
#print axioms max_witness
#print axioms socle_lower
#print axioms min_witness
#print axioms exact_realization
#print axioms parameter_split
/- Literal generator products. Split describes componentwise sum, not a
relaxation: removing a generator subtracts each exponent from capacity. -/
inductive Split : List Nat → List Nat → List Nat → Prop where
  | nil : Split [] [] []
  | cons {x a b : Nat} {xs as bs : List Nat} (h : x=a+b) (t : Split xs as bs) :
      Split (x::xs) (a::as) (b::bs)

theorem Split.sums {xs as bs : List Nat} (h : Split xs as bs) : xs.sum=as.sum+bs.sum := by
  induction h with
  | nil => simp
  | cons h t ih => simp; omega

theorem Split.sq_le {xs as bs : List Nat} (h : Split xs as bs) : sqOrd bs≤sqOrd xs := by
  induction h with
  | nil => simp [sqOrd]
  | cons h t ih => simp [sqOrd]; omega

theorem Split.lengths {xs as bs : List Nat} (h : Split xs as bs) :
    xs.length=as.length ∧ xs.length=bs.length := by
  induction h with
  | nil => simp
  | cons h t ih => simp [ih]; omega

-- Allocate any requested degree at most the sum of available capacities.
theorem split_degree (xs : List Nat) (n : Nat) (h : n≤xs.sum) :
    ∃ as bs, Split xs as bs ∧ as.sum=n := by
  induction xs generalizing n with
  | nil =>
    have he : n=0 := by simpa using h
    exact ⟨[],[],Split.nil,by simp [he]⟩
  | cons x xs ih =>
    let a := min x n
    let b := x-a
    have ha : a≤x := Nat.min_le_left _ _
    have ha' : a≤n := Nat.min_le_right _ _
    have hn : n-a≤xs.sum := by simp at h; dsimp [a]; omega
    obtain ⟨as,bs,hs,hsum⟩ := ih (n-a) hn
    exact ⟨a::as,b::bs,Split.cons (by dsimp [b]; omega) hs,by simp; omega⟩

-- One literal inner generator, removed from a monomial.
inductive AStep (q c : Nat) : Nat → Nat → List Nat → Nat → Nat → List Nat → Prop where
  | main (y z : Nat) (zs : List Nat) : AStep q c y (c+z) zs y z zs
  | sq (y z : Nat) (pre : List Nat) (a : Nat) (post : List Nat) :
      AStep q c y z (pre++(a+2)::post) y z (pre++a::post)
  | mixed {y gy z gz : Nat} {zs gs rs : List Nat}
      (hy : 1≤gy) (hd : gy+gz+gs.sum=q) (hs : Split zs gs rs) :
      AStep q c (gy+y) (gz+z) zs y z rs

-- Exactly k generators divide a monomial (residual exponents unrestricted).
inductive AProd (q c : Nat) : Nat → Nat → Nat → List Nat → Prop where
  | zero (y z : Nat) (zs : List Nat) : AProd q c 0 y z zs
  | succ {k y z y' z' : Nat} {zs zs' : List Nat}
      (s : AStep q c y z zs y' z' zs') (p : AProd q c k y' z' zs') :
      AProd q c (k+1) y z zs

theorem amem_step {q c k y z y' z' : Nat} {zs zs' : List Nat}
    (s : AStep q c y z zs y' z' zs') (p : AMem q c k y' z' zs') :
    AMem q c (k+1) y z zs := by
  obtain ⟨h,r,m,hn,hz,hr,hy,hd⟩ := p
  cases s with
  | main y z zs =>
    refine ⟨h+1,r,m,by omega,?_,hr,hy,?_⟩ <;> simp [Nat.mul_add] <;> omega
  | sq y z pre a post =>
    simp [sqOrd_append,sqOrd] at hr
    simp [List.sum_append] at hd
    refine ⟨h,r+1,m,by omega,hz,?_,hy,?_⟩
    · simp [sqOrd_append,sqOrd]; omega
    · simp [List.sum_append]; omega
  | mixed hy' hd' hs =>
    have hsum := hs.sums
    have hsq := hs.sq_le
    refine ⟨h,r,m+1,by omega,by omega,by omega,by omega,?_⟩
    simp [Nat.mul_add]
    omega

theorem aprod_to_mem {q c k y z : Nat} {zs : List Nat} (p : AProd q c k y z zs) :
    AMem q c k y z zs := by
  induction p with
  | zero y z zs => exact amem_zero q c y z zs
  | succ s p ih => exact amem_step s ih

-- Build a mixed-only generator product by reserving one y per factor.
theorem mixed_prod (q c m y z : Nat) (zs : List Nat) (hq : 1≤q)
    (hy : m≤y) (hd : q*m≤y+z+zs.sum) : AProd q c m y z zs := by
  induction m generalizing y z zs with
  | zero => exact AProd.zero _ _ _
  | succ m ih =>
    have hqmul := Nat.mul_le_mul_right m hq
    simp at hqmul
    rw [Nat.mul_succ] at hd
    have hc : q-1 ≤ ((y-(m+1))::z::zs).sum := by simp; omega
    obtain ⟨gs,rs,hs,hsum⟩ := split_degree ((y-(m+1))::z::zs) (q-1) hc
    cases hs with
    | cons h1 hrest =>
      cases hrest with
      | cons h2 htail =>
        rename_i gy ry gz rz gs' rs'
        -- Names of indexed fields are inferred by elaboration below.
        have htailSum := htail.sums
        simp at hsum
        -- residual y includes the m units reserved for future generators.
        have hnewy : m ≤ m+ry := by omega
        have hnewd : q*m ≤ (m+ry)+rz+rs'.sum := by omega
        have hp := ih (m+ry) rz rs' hnewy hnewd
        have hstep := AStep.mixed (q:=q) (c:=c) (y:=m+ry) (gy:=gy+1)
          (z:=rz) (gz:=gz) (by omega) (by omega) htail
        have hprod := AProd.succ hstep hp
        have he : gy+1+(m+ry)=y := by omega
        rw [he, ← h2] at hprod
        exact hprod

-- A positive square capacity identifies an actual removable square.
theorem find_sq (zs : List Nat) (h : 0<sqOrd zs) :
    ∃ pre a post, zs=pre++(a+2)::post := by
  induction zs with
  | nil => simp [sqOrd] at h
  | cons z zs ih =>
    by_cases hz : 2≤z
    · exact ⟨[],z-2,zs,by simp; omega⟩
    · have htail : 0<sqOrd zs := by simp [sqOrd] at h; omega
      obtain ⟨pre,a,post,he⟩ := ih htail
      exact ⟨z::pre,a,post,by simp [he]⟩

theorem mixed_sq_prod (q c r m y z : Nat) (zs : List Nat) (hq : 1≤q)
    (hr : r≤sqOrd zs) (hy : m≤y) (hd : 2*r+q*m≤y+z+zs.sum) :
    AProd q c (r+m) y z zs := by
  induction r generalizing zs with
  | zero => simpa using mixed_prod q c m y z zs hq hy (by omega)
  | succ r ih =>
    obtain ⟨pre,a,post,he⟩ := find_sq zs (by omega)
    rw [he] at hr hd ⊢
    have hr' : r≤sqOrd (pre++a::post) := by simp [sqOrd_append,sqOrd] at *; omega
    have hd' : 2*r+q*m≤y+z+(pre++a::post).sum := by simp [List.sum_append] at *; omega
    have hp := ih (pre++a::post) hr' hd'
    have hprod := AProd.succ (AStep.sq (q:=q) (c:=c) y z pre a post) hp
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hprod

theorem add_main (q c h k y z : Nat) (zs : List Nat) (p : AProd q c k y z zs) :
    AProd q c (h+k) y (c*h+z) zs := by
  induction h with
  | zero => simpa using p
  | succ h ih =>
    have hprod := AProd.succ (AStep.main (q:=q) (c:=c) y (c*h+z) zs) ih
    simpa [Nat.mul_succ,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hprod

theorem amem_to_prod {q c k y z : Nat} {zs : List Nat} (hq : 1≤q)
    (hmem : AMem q c k y z zs) : AProd q c k y z zs := by
  obtain ⟨h,r,m,hn,hz,hr,hy,hd⟩ := hmem
  have hd' : 2*r+q*m≤y+(z-c*h)+zs.sum := by omega
  have hp := mixed_sq_prod q c r m y (z-c*h) zs hq hr hy hd'
  have hprod := add_main q c h (r+m) y (z-c*h) zs hp
  have h1 : h+(r+m)=k := by omega
  have h2 : c*h+(z-c*h)=z := by omega
  rw [h1,h2] at hprod
  exact hprod

theorem amem_literal (q c k y z : Nat) (zs : List Nat) (hq : 1≤q) :
    AMem q c k y z zs ↔ AProd q c k y z zs :=
  ⟨amem_to_prod hq,aprod_to_mem⟩

-- Outer generators x and each ws_i^2, or a single inner generator.
inductive IStep (q c : Nat) : Nat → Nat → Nat → List Nat → List Nat →
    Nat → Nat → Nat → List Nat → List Nat → Prop where
  | x (x y z : Nat) (zs ws : List Nat) : IStep q c (x+1) y z zs ws x y z zs ws
  | sq (x y z : Nat) (zs pre : List Nat) (a : Nat) (post : List Nat) :
      IStep q c x y z zs (pre++(a+2)::post) x y z zs (pre++a::post)
  | inner {y z y' z' : Nat} {zs zs' : List Nat} (x : Nat) (ws : List Nat)
      (s : AStep q c y z zs y' z' zs') : IStep q c x y z zs ws x y' z' zs' ws

inductive IProd (q c : Nat) : Nat → Nat → Nat → Nat → List Nat → List Nat → Prop where
  | zero (x y z : Nat) (zs ws : List Nat) : IProd q c 0 x y z zs ws
  | succ {k x y z x' y' z' : Nat} {zs ws zs' ws' : List Nat}
      (s : IStep q c x y z zs ws x' y' z' zs' ws') (p : IProd q c k x' y' z' zs' ws') :
      IProd q c (k+1) x y z zs ws

theorem imem_step {q c k x y z x' y' z' : Nat} {zs ws zs' ws' : List Nat}
    (s : IStep q c x y z zs ws x' y' z' zs' ws') (p : IMem q c k x' y' z' zs' ws') :
    IMem q c (k+1) x y z zs ws := by
  obtain ⟨j,hjk,hjo,hm⟩ := p
  cases s with
  | x x y z zs ws =>
    refine ⟨j+1,by omega,by omega,?_⟩
    simpa only [show k+1-(j+1)=k-j by omega] using hm
  | sq x y z zs pre a post =>
    refine ⟨j+1,by omega,?_,?_⟩
    · simp [sqOrd_append,sqOrd] at *; omega
    · simpa only [show k+1-(j+1)=k-j by omega] using hm
  | inner x ws s =>
    refine ⟨j,by omega,hjo,?_⟩
    have hp := amem_step s hm
    simpa only [show (k-j)+1=k+1-j by omega] using hp

theorem iprod_to_mem {q c k x y z : Nat} {zs ws : List Nat} (p : IProd q c k x y z zs ws) :
    IMem q c k x y z zs ws := by
  induction p with
  | zero x y z zs ws => exact imem_outer q c 0 x y z zs ws (Nat.zero_le _)
  | succ s p ih => exact imem_step s ih

theorem lift_inner {q c k y z : Nat} {zs : List Nat} (p : AProd q c k y z zs)
    (x : Nat) (ws : List Nat) : IProd q c k x y z zs ws := by
  induction p with
  | zero y z zs => exact IProd.zero x y z zs ws
  | succ s p ih => exact IProd.succ (IStep.inner x ws s) ih

theorem lift_squares {q c k y z : Nat} {zs : List Nat} (p : AProd q c k y z zs)
    (x r : Nat) (ws : List Nat) (hr : r≤sqOrd ws) : IProd q c (r+k) x y z zs ws := by
  induction r generalizing ws with
  | zero => simpa using lift_inner p x ws
  | succ r ih =>
    obtain ⟨pre,a,post,he⟩ := find_sq ws (by omega)
    rw [he] at hr ⊢
    have hr' : r≤sqOrd (pre++a::post) := by simp [sqOrd_append,sqOrd] at *; omega
    have hp := ih (pre++a::post) hr'
    have hprod := IProd.succ (IStep.sq (q:=q) (c:=c) x y z zs pre a post) hp
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hprod

theorem add_x {q c k x y z : Nat} {zs ws : List Nat} (p : IProd q c k x y z zs ws)
    (e : Nat) : IProd q c (e+k) (e+x) y z zs ws := by
  induction e with
  | zero => simpa using p
  | succ e ih =>
    have hp := IProd.succ (IStep.x (q:=q) (c:=c) (e+x) y z zs ws) ih
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hp

theorem imem_to_prod {q c k x y z : Nat} {zs ws : List Nat} (hq : 1≤q)
    (hmem : IMem q c k x y z zs ws) : IProd q c k x y z zs ws := by
  obtain ⟨j,hjk,hjo,hm⟩ := hmem
  let e := min j x
  let r := j-e
  have he : e≤x := Nat.min_le_right _ _
  have he' : e≤j := Nat.min_le_left _ _
  have hr : r≤sqOrd ws := by dsimp [r,e]; omega
  have hp := amem_to_prod hq hm
  have hprod := lift_squares hp (x-e) r ws hr
  have hprod' := add_x hprod e
  have h1 : e+(r+(k-j))=k := by dsimp [r]; omega
  have h2 : e+(x-e)=x := by omega
  rw [h1,h2] at hprod'
  exact hprod'

theorem imem_literal (q c k x y z : Nat) (zs ws : List Nat) (hq : 1≤q) :
    IMem q c k x y z zs ws ↔ IProd q c k x y z zs ws :=
  ⟨imem_to_prod hq,iprod_to_mem⟩

-- The literal socle condition is multiplication by each variable, encoded
-- by its exact exponent increment. All list positions are quantified.
def LiteralSocle (q c k x y z : Nat) (zs ws : List Nat) : Prop :=
  ¬ IProd q c k x y z zs ws ∧
  IProd q c k (x+1) y z zs ws ∧
  IProd q c k x (y+1) z zs ws ∧
  IProd q c k x y (z+1) zs ws ∧
  (∀ pre a post, zs = pre ++ a :: post → IProd q c k x y z (pre ++ (a+1) :: post) ws) ∧
  (∀ pre a post, ws = pre ++ a :: post → IProd q c k x y z zs (pre ++ (a+1) :: post))

theorem literal_socle (q c k x y z : Nat) (zs ws : List Nat) (hq : 1≤q) :
    Socle q c k x y z zs ws ↔ LiteralSocle q c k x y z zs ws := by
  unfold Socle LiteralSocle
  simp only [← imem_literal q c _ _ _ _ _ _ hq]

-- Final theorem about actual factor products, not a numeric surrogate.
theorem literal_realization (q c k d0 t : Nat)
    (hq : 2≤q) (hqc : q≤c) (hk : 1≤k) :
    (∀ x y z zs ws, zs.length=d0 → ws.length=t →
       ¬ IProd q c k x y z zs ws → deg x y z zs ws+1≤c*k+d0+t) ∧
    (∃ x y z zs ws, zs.length=d0 ∧ ws.length=t ∧
       ¬IProd q c k x y z zs ws ∧ deg x y z zs ws+1=c*k+d0+t) ∧
    (∀ x y z zs ws, zs.length=d0 → ws.length=t →
       LiteralSocle q c k x y z zs ws → k+q+t≤deg x y z zs ws+2) ∧
    (∃ x y z zs ws, zs.length=d0 ∧ ws.length=t ∧
       LiteralSocle q c k x y z zs ws ∧ deg x y z zs ws+2=k+q+t) := by
  have hq1 : 1≤q := by omega
  simp only [← imem_literal q c _ _ _ _ _ _ hq1, ← literal_socle q c _ _ _ _ _ _ hq1]
  exact exact_realization q c k d0 t hq hqc hk

#print axioms split_degree
#print axioms amem_literal
#print axioms imem_literal
#print axioms literal_socle
#print axioms literal_realization

/- The obstruction for an arbitrary Artinian monomial ideal, at a chosen
pure-power variable. Minimality of the pure power says that every other
minimal generator has selected-coordinate exponent strictly below s. -/
def Divides (g f : List Nat) : Prop := ∃ r, Split f g r

inductive GProd (G : List Nat → Prop) : Nat → List Nat → Prop where
  | zero (f : List Nat) : GProd G 0 f
  | succ {k : Nat} {f g r : List Nat} (hg : G g) (hs : Split f g r)
      (p : GProd G k r) : GProd G (k+1) f

theorem Split.zero_left {f g r : List Nat} (h : Split f g r)
    (hz : ∀ a ∈ g, a=0) : f=r := by
  induction h with
  | nil => rfl
  | cons h t ih =>
    rename_i x a b fs gs rs
    have ha := hz a (by simp)
    have ht : ∀ u ∈ gs, u=0 := fun u hu => hz u (by simp [hu])
    have he := ih ht
    simp [h,ha,he]

theorem pure_pump_outside (G : List Nat → Prop) (s k z : Nat) (xs : List Nat)
    (hs : 1≤s)
    (hgen : ∀ g, G g → g=s::List.replicate xs.length 0 ∨
        ∃ a as, g=a::as ∧ a<s)
    (hout : ∀ g, G g → ¬ Divides g ((s-1)::xs))
    (hz : z<s*k) : ¬ GProd G k (z::xs) := by
  induction k generalizing z with
  | zero => simp at hz
  | succ k ih =>
    intro hp
    cases hp with
    | succ hg hsplit hp' =>
      rename_i g r
      obtain he | ⟨a,as,he,ha⟩ := hgen g hg
      · subst g
        cases hsplit with
        | cons hhead htail =>
          rename_i rz rs
          have heq : xs=rs := htail.zero_left (fun u hu => by
            have := replicate_mem_eq xs.length 0 u hu
            exact this)
          subst rs
          rw [Nat.mul_succ] at hz
          exact ih rz (by omega) hp'
      · subst g
        cases hsplit with
        | cons hhead htail =>
          apply hout (a::as) hg
          refine ⟨(s-1-a)::_ ,Split.cons ?_ htail⟩
          omega

-- A monomial at the pure-power boundary, once multiplied by k-1 copies
-- of that pure power, is outside the kth power. The initial hypothesis
-- is exactly that no generator divides the boundary monomial.
theorem pure_boundary_pump (G : List Nat → Prop) (s k : Nat) (xs : List Nat)
    (hs : 1≤s) (hk : 1≤k)
    (hgen : ∀ g, G g → g=s::List.replicate xs.length 0 ∨
        ∃ a as, g=a::as ∧ a<s)
    (hout : ∀ g, G g → ¬ Divides g ((s-1)::xs)) :
    ¬ GProd G k ((s*k-1)::xs) := by
  have hpos : 1≤s*k := by
    have hm := Nat.mul_le_mul_left s hk
    simp at hm
    omega
  exact pure_pump_outside G s k (s*k-1) xs hs hgen hout (by omega)

-- Translation of the two extremal inequalities to the intercept bound.
-- For large k: v=k+b, reg=c*k+d; u is the degree of the first-power
-- boundary socle. The pumped monomial gives reg>=c*(k-1)+u+1.
theorem necessary_intercept (b c d k u : Nat) (hk : 1≤k)
    (hv : k+b≤k-1+u) (hr : c*(k-1)+u+1≤c*k+d) : b+2≤c+d := by
  have hs : c*(k-1)+c=c*k := by
    rw [← Nat.mul_succ]
    congr 1
    omega
  omega

#print axioms pure_pump_outside
#print axioms pure_boundary_pump
#print axioms necessary_intercept

end SlopeOne67
