import Std

/-! A literal margin construction for complete bipartite blocks over an
arbitrary Abelian group of size at least three, and exact cycle-gluing
spectrum. No abstract group-connectivity theorem is assumed. -/
namespace ResidueSpectrum22

structure Ops (A : Type) where
  zero : A
  add : A → A → A
  neg : A → A
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero

variable {A : Type} (G : Ops A)

def sub (x y : A) : A := G.add x (G.neg y)

theorem add_zero (x : A) : G.add x G.zero = x := by rw [G.comm,G.zero_add]
theorem add_neg (x : A) : G.add x (G.neg x) = G.zero := by rw [G.comm,G.neg_add]
theorem add_sub (x y : A) : G.add y (sub G x y) = x := by
  unfold sub
  rw [← G.assoc,G.comm y x,G.assoc,add_neg G,add_zero G]
theorem sub_add (x y : A) : G.add (sub G x y) y = x := by
  rw [G.comm,add_sub G]
theorem cancel_left {x y z : A} (h : G.add x y = G.add x z) : y=z := by
  have t := congrArg (fun a => G.add (G.neg x) a) h
  simp only [← G.assoc,G.neg_add,G.zero_add] at t
  exact t
theorem cancel_right {x y z : A} (h : G.add x z = G.add y z) : x=y := by
  apply cancel_left G (x:=z)
  simpa only [G.comm z x,G.comm z y] using h
theorem sub_nonzero {x y : A} (h : y≠x) : sub G x y ≠ G.zero := by
  intro h0
  have ht := add_sub G x y
  rw [h0,add_zero G] at ht
  exact h ht

theorem add_swap (a b c d : A) : G.add (G.add a b) (G.add c d) = G.add (G.add a c) (G.add b d) := by
  rw [G.assoc a b,← G.assoc b c d,G.comm b c,G.assoc c b,← G.assoc a c]

theorem add_eq_iff_sub_eq (a b c : A) : G.add a b = c ↔ b = sub G c a := by
  constructor
  · intro h
    apply cancel_left G (x:=a)
    rw [h,add_sub G]
  · intro h
    rw [h,add_sub G]

-- Existence of an element outside {0,a}, exactly the size>=3 condition.
def Three : Prop := ∀ a : A, ∃ x : A, x≠G.zero ∧ x≠a

def sum (n : Nat) (f : Nat → A) : A :=
  match n with
  | 0 => G.zero
  | n+1 => G.add (sum n f) (f n)

theorem sum_congr (n : Nat) {f g : Nat → A} (h : ∀ i, i<n → f i=g i) : sum G n f = sum G n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum]
    rw [ih (fun i hi => h i (by omega)),h n (by omega)]

theorem sum_add (n : Nat) (f g : Nat → A) :
    sum G n (fun i=>G.add (f i) (g i)) = G.add (sum G n f) (sum G n g) := by
  induction n with
  | zero => exact (G.zero_add _).symm
  | succ n ih =>
    simp only [sum,ih]
    exact add_swap G _ _ _ _

theorem sum_zero (n : Nat) : sum G n (fun _=>G.zero) = G.zero := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum,ih,G.zero_add]

theorem sum_sub (n : Nat) (f g : Nat → A) :
    sum G n (fun i=>sub G (f i) (g i)) = sub G (sum G n f) (sum G n g) := by
  apply cancel_left G (x:=sum G n g)
  rw [add_sub G,← sum_add G]
  apply sum_congr G
  intro i hi
  exact add_sub G _ _

theorem sum_commute (n m : Nat) (f : Nat → Nat → A) :
    sum G n (fun i=>sum G m (f i)) = sum G m (fun j=>sum G n (fun i=>f i j)) := by
  induction n with
  | zero => simp only [sum,sum_zero G]
  | succ n ih => simp only [sum,ih,sum_add G]

-- First two coordinates reserved; tail contains exactly n coordinates.
def join2 (a b : A) (f : Nat → A) (i : Nat) : A :=
  if i=0 then a else if i=1 then b else f (i-2)

@[simp] theorem join2_zero (a b : A) (f : Nat → A) : join2 a b f 0=a := rfl
@[simp] theorem join2_one (a b : A) (f : Nat → A) : join2 a b f 1=b := rfl
@[simp] theorem join2_tail (a b : A) (f : Nat → A) (i : Nat) : join2 a b f (i+2)=f i := by
  simp [join2,show i+2≠1 by omega]

theorem sum_join2 (n : Nat) (a b : A) (f : Nat → A) :
    sum G (n+2) (join2 a b f) = G.add (G.add a b) (sum G n f) := by
  induction n with
  | zero => simp [sum,join2,G.zero_add,add_zero G]
  | succ n ih =>
    have he : n+1+2=(n+2)+1 := by omega
    rw [he,sum,ih,join2_tail,sum,G.assoc]

theorem sum_split2 (n : Nat) (f : Nat → A) :
    sum G (n+2) f = G.add (G.add (f 0) (f 1)) (sum G n (fun i=>f (i+2))) := by
  rw [← sum_join2 G]
  apply sum_congr G
  intro i hi
  by_cases h0:i=0
  · simp [h0]
  by_cases h1:i=1
  · simp [h1]
  have he : i-2+2=i := by omega
  simp [join2,h0,h1,he]

theorem two_nonzero_sum (hG : Three G) (a : A) : ∃ x y : A, x≠G.zero ∧ y≠G.zero ∧ G.add x y=a := by
  obtain ⟨x,hx,hxa⟩ := hG a
  exact ⟨x,sub G a x,hx,sub_nonzero G hxa,add_sub G _ _⟩

-- Any prescribed sum of >=2 coordinates can use only nonzero entries.
theorem nonzero_sum (hG : Three G) (n : Nat) (hn : 2≤n) (a : A) :
    ∃ f : Nat → A, (∀ i, i<n → f i≠G.zero) ∧ sum G n f=a := by
  have h : ∀ m : Nat, ∀ b : A,
      ∃ f : Nat → A, (∀ i, i<m+2 → f i≠G.zero) ∧ sum G (m+2) f=b := by
    intro m
    induction m with
    | zero =>
      intro b
      obtain ⟨x,y,hx,hy,hxy⟩ := two_nonzero_sum G hG b
      refine ⟨join2 x y (fun _=>x),?_,?_⟩
      · intro i hi
        have he : i=0 ∨ i=1 := by omega
        rcases he with h0|h1 <;> simp_all
      · rw [sum_join2,sum,add_zero G,hxy]
    | succ m ih =>
      intro b
      obtain ⟨x,hx,_⟩ := hG b
      obtain ⟨f,hf,hs⟩ := ih (sub G b x)
      refine ⟨fun i=>if i=m+2 then x else f i,?_,?_⟩
      · intro i hi
        by_cases he : i=m+2
        · simp [he,hx]
        · simp [he,hf i (by omega)]
      · have he : m+1+2=(m+2)+1 := by omega
        rw [he,sum]
        rw [sum_congr G (m+2) (g:=f) (by intro i hi; simp [show i≠m+2 by omega]),hs,if_pos rfl,sub_add G]
  have he : n-2+2=n := by omega
  simpa only [he] using h (n-2) a

-- All the edges of a rectangular complete bipartite graph occur here.
-- Rows and columns are its two vertex classes, labels may be nonzero.
def Margins (r c : Nat) (a b : Nat → A) (f : Nat → Nat → A) : Prop :=
  (∀ i, i<r → ∀ j, j<c → f i j≠G.zero) ∧
  (∀ i, i<r → sum G c (f i)=a i) ∧
  (∀ j, j<c → sum G r (fun i=>f i j)=b j)

-- Step 1: the lower n rows have the correct row sums and their first
-- two column sums are the entire demanded column sums.
theorem fill_bottom (hG : Three G) (n m : Nat) (hn:2≤n) (hm:2≤m)
    (a : Nat → A) (b0 b1 : A) :
    ∃ f : Nat → Nat → A,
    (∀ i, i<n → ∀ j, j<m+2 → f i j≠G.zero) ∧
    (∀ i, i<n → sum G (m+2) (f i)=a i) ∧
    sum G n (fun i=>f i 0)=b0 ∧ sum G n (fun i=>f i 1)=b1 := by
  classical
  obtain ⟨x,hx,hxs⟩ := nonzero_sum G hG n hn b0
  obtain ⟨y,hy,hys⟩ := nonzero_sum G hG n hn b1
  let rest : Nat → Nat → A := fun i=>Classical.choose (nonzero_sum G hG m hm (sub G (a i) (G.add (x i) (y i))))
  have hrest := fun i=>Classical.choose_spec (nonzero_sum G hG m hm (sub G (a i) (G.add (x i) (y i))))
  refine ⟨fun i=>join2 (x i) (y i) (rest i),?_,?_,?_,?_⟩
  · intro i hi j hj
    by_cases h0:j=0
    · simp [h0,hx i hi]
    by_cases h1:j=1
    · simp [h1,hy i hi]
    have hr := (hrest i).1 (j-2) (by omega)
    simpa [join2,h0,h1,rest] using hr
  · intro i hi
    rw [sum_join2]
    change G.add (G.add (x i) (y i)) (sum G m (rest i))=a i
    rw [show sum G m (rest i)=sub G (a i) (G.add (x i) (y i)) from (hrest i).2,add_sub G]
  · simpa only [join2_zero] using hxs
  · simpa only [join2_one] using hys

-- Step 2: residual column sums in the first two positions are zero.
-- Fill two rows with all entries nonzero and the prescribed first row sum.
theorem fill_top (hG : Three G) (m : Nat) (b : Nat → A) (hb0:b 0=G.zero) (hb1:b 1=G.zero)
    (r : A) :
    ∃ x y : Nat → A,
    (∀ j, j<m+2 → x j≠G.zero ∧ y j≠G.zero ∧ G.add (x j) (y j)=b j) ∧
    sum G (m+2) x=r := by
  classical
  let f : Nat → A := fun j=>Classical.choose (hG (b (j+2)))
  have hf := fun j=>Classical.choose_spec (hG (b (j+2)))
  obtain ⟨u,v,hu,hv,hs⟩ := two_nonzero_sum G hG (sub G r (sum G m f))
  let x := join2 u v f
  let y := fun j=>sub G (b j) (x j)
  refine ⟨x,y,?_,?_⟩
  · intro j hj
    have hnx : x j≠G.zero := by
      by_cases h0:j=0
      · simpa [x,h0] using hu
      by_cases h1:j=1
      · simpa [x,h1] using hv
      simpa [x,join2,h0,h1,f] using (hf (j-2)).1
    have hxd : x j≠b j := by
      by_cases h0:j=0
      · simpa [h0,hb0] using hnx
      by_cases h1:j=1
      · simpa [h1,hb1] using hnx
      have he : j-2+2=j := by omega
      simpa [x,join2,h0,h1,f,he] using (hf (j-2)).2
    exact ⟨hnx,sub_nonzero G hxd,add_sub G _ _⟩
  · rw [show x=join2 u v f from rfl,sum_join2,hs,sub_add G]

-- Full arbitrary compatible margins iff all entries can be nonzero.
theorem complete_bipartite_margins (hG : Three G) (n m : Nat) (hn:2≤n) (hm:2≤m)
    (a b : Nat → A) :
    (∃ f, Margins G (n+2) (m+2) a b f) ↔ sum G (n+2) a=sum G (m+2) b := by
  constructor
  · rintro ⟨f,hf,hr,hc⟩
    calc
      _ = sum G (n+2) (fun i=>sum G (m+2) (f i)) := sum_congr G _ (fun i hi=>(hr i hi).symm)
      _ = sum G (m+2) (fun j=>sum G (n+2) (fun i=>f i j)) := sum_commute G _ _ _
      _ = _ := sum_congr G _ hc
  · intro hab
    obtain ⟨f,hf,hr,hc0,hc1⟩ := fill_bottom G hG n m hn hm (fun i=>a (i+2)) (b 0) (b 1)
    let br := fun j=>sub G (b j) (sum G n (fun i=>f i j))
    have hb0 : br 0=G.zero := by
      dsimp [br]; rw [hc0]; exact add_neg G _
    have hb1 : br 1=G.zero := by
      dsimp [br]; rw [hc1]; exact add_neg G _
    obtain ⟨x,y,hxy,hxs⟩ := fill_top G hG m br hb0 hb1 (a 0)
    let F : Nat → Nat → A := fun i j=>join2 (x j) (y j) (fun k=>f k j) i
    have hcol : ∀ j, j<m+2 → sum G (n+2) (fun i=>F i j)=b j := by
      intro j hj
      change sum G (n+2) (join2 (x j) (y j) (fun k=>f k j))=b j
      rw [sum_join2,(hxy j hj).2.2]
      exact sub_add G _ _
    have hrow0 : sum G (m+2) (F 0)=a 0 := by
      calc
        _ = sum G (m+2) x := sum_congr G _ (by intro j hj; rfl)
        _ = _ := hxs
    have hrowtail : ∀ i, i<n → sum G (m+2) (F (i+2))=a (i+2) := by
      intro i hi
      calc
        _ = sum G (m+2) (f i) := sum_congr G _ (by intro j hj; exact join2_tail _ _ _ _)
        _ = _ := hr i hi
    have hsum : sum G (n+2) (fun i=>sum G (m+2) (F i))=sum G (n+2) a := by
      rw [sum_commute G]
      exact (sum_congr G _ hcol).trans hab.symm
    rw [sum_split2 G n (fun i=>sum G (m+2) (F i)),sum_split2 G n a,hrow0,
      sum_congr G n (g:=fun i=>a (i+2)) hrowtail] at hsum
    have hrow1 := cancel_left G (cancel_right G hsum)
    refine ⟨F,?_,?_,hcol⟩
    · intro i hi j hj
      by_cases hi0:i=0
      · simpa [F,hi0] using (hxy j hj).1
      by_cases hi1:i=1
      · simpa [F,hi1] using (hxy j hj).2.1
      simpa [F,join2,hi0,hi1] using hf (i-2) (by omega) j hj
    · intro i hi
      by_cases hi0:i=0
      · simpa [hi0] using hrow0
      by_cases hi1:i=1
      · simpa [hi1] using hrow1
      have he : i-2+2=i := by omega
      simpa [he] using hrowtail (i-2) (by omega)

#print axioms ResidueSpectrum22.complete_bipartite_margins

theorem sub_zero (a : A) : sub G a G.zero=a := by
  have h := add_sub G a G.zero
  simpa only [G.zero_add] using h

def first (a : A) (i : Nat) : A := if i=0 then a else G.zero

theorem sum_first (n : Nat) (a : A) : sum G (n+1) (first G a)=a := by
  induction n with
  | zero => simp [sum,first,G.zero_add]
  | succ n ih =>
    change G.add (sum G (n+1) (first G a)) (first G a (n+1))=a
    rw [ih]
    simp [first,add_zero G]

def target (h v : A) (i : Nat) : A := sub G h (first G v i)

theorem sum_target (n : Nat) (h v : A) :
    sum G (n+1) (target G h v)=sub G (sum G (n+1) (fun _=>h)) v := by
  unfold target
  rw [sum_sub G,sum_first G]

-- Rearrangement of the exact signed cut equation.
theorem cut_equation (r c x y : A) :
    sub G r x = sub G c y ↔ G.add x (sub G c r)=y := by
  constructor
  · intro h
    apply cancel_right G (z:=sub G r x)
    calc
      _ = G.add (G.add x (sub G r x)) (sub G c r) := by rw [G.assoc,G.comm (sub G c r),← G.assoc]
      _ = c := by rw [add_sub G,add_sub G]
      _ = _ := by rw [h,add_sub G]
  · intro h
    apply cancel_left G (x:=y)
    calc
      G.add y (sub G r x) = G.add (G.add x (sub G c r)) (sub G r x) := by rw [h]
      _ = G.add (G.add x (sub G r x)) (sub G c r) := by rw [G.assoc,G.comm (sub G c r),← G.assoc]
      _ = c := by rw [add_sub G,add_sub G]
      _ = G.add y (sub G c y) := (add_sub G _ _).symm

-- All edges of the graph: connector labels x(0),...,x(n-1) and
-- one rectangular matrix per block. x(n)=x(0) is the cyclic wraparound.
-- Block i has r(i)+2 row vertices and c(i)+2 column vertices;
-- its incoming edge is incident to row 0, outgoing edge to column 0.
def CycleIndex (n : Nat) (r c : Nat → Nat) (h : A) : Prop :=
  ∃ x : Nat → A, x n=x 0 ∧ (∀ i, i≤n → x i≠G.zero) ∧
  ∃ F : Nat → Nat → Nat → A, ∀ i, i<n →
    Margins G (r i+2) (c i+2) (target G h (x i)) (target G h (x (i+1))) (F i)

def step (r c : Nat → Nat) (h : A) (i : Nat) : A :=
  sub G (sum G (c i+2) (fun _=>h)) (sum G (r i+2) (fun _=>h))

def cumulative (r c : Nat → Nat) (h : A) (i : Nat) : A :=
  sum G i (step G r c h)

theorem cut_matrix (hG : Three G) (r c : Nat → Nat) (i : Nat) (h x y : A)
    (hr : 2≤r i) (hc : 2≤c i) :
    (∃ f, Margins G (r i+2) (c i+2) (target G h x) (target G h y) f) ↔
    G.add x (step G r c h i)=y := by
  rw [complete_bipartite_margins G hG _ _ hr hc]
  change sum G ((r i+1)+1) (target G h x)=sum G ((c i+1)+1) (target G h y) ↔ _
  rw [sum_target G,sum_target G,cut_equation G]
  rfl

-- Exact spectrum for cyclic chains, with no assumed compatibility oracle.
theorem cycle_exact_spectrum (hG : Three G) (n : Nat) (r c : Nat → Nat) (h : A)
    (hr : ∀ i, i<n → 2≤r i) (hc : ∀ i, i<n → 2≤c i) :
    CycleIndex G n r c h ↔
    cumulative G r c h n=G.zero ∧
    ∃ a : A, ∀ i, i≤n → G.add a (cumulative G r c h i)≠G.zero := by
  constructor
  · rintro ⟨x,hwrap,hnz,F,hF⟩
    have he : ∀ i, i≤n → x i=G.add (x 0) (cumulative G r c h i) := by
      intro i
      induction i with
      | zero => intro _; exact (add_zero G _).symm
      | succ i ih =>
        intro hi
        have hs := (cut_matrix G hG r c i h (x i) (x (i+1)) (hr i (by omega)) (hc i (by omega))).mp ⟨F i,hF i (by omega)⟩
        rw [ih (by omega)] at hs
        unfold cumulative at *
        rw [sum,← G.assoc]
        exact hs.symm
    constructor
    · apply cancel_left G (x:=x 0)
      rw [← he n (by omega),hwrap,add_zero G]
    · exact ⟨x 0,fun i hi=>by rw [← he i hi]; exact hnz i hi⟩
  · rintro ⟨hbal,a,ha⟩
    classical
    let x := fun i=>G.add a (cumulative G r c h i)
    have hwrap : x n=x 0 := by
      change G.add a (cumulative G r c h n)=G.add a G.zero
      rw [hbal]
    have hmat : ∀ i : Fin n, ∃ f, Margins G (r i+2) (c i+2) (target G h (x i)) (target G h (x (i+1))) f := by
      intro i
      apply (cut_matrix G hG r c i h (x i) (x (i+1)) (hr i i.isLt) (hc i i.isLt)).mpr
      change G.add (G.add a (cumulative G r c h i)) (step G r c h i) = G.add a (cumulative G r c h (i+1))
      rw [G.assoc]
      rfl
    let F : Nat → Nat → Nat → A := fun i=>if hi:i<n then Classical.choose (hmat ⟨i,hi⟩) else fun _ _=>G.zero
    refine ⟨x,hwrap,ha,F,?_⟩
    intro i hi
    simpa [F,hi] using Classical.choose_spec (hmat ⟨i,hi⟩)

#print axioms ResidueSpectrum22.cut_matrix
#print axioms ResidueSpectrum22.cycle_exact_spectrum
end ResidueSpectrum22
