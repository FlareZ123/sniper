import Std

namespace FKMTwoRow2

def prod (t : Int) (w : List Nat) : Int := w.foldr (fun (a : Nat) (z : Int) => (t + (a : Int)) * z) 1

def val (t : Int) (W : List (List Nat)) : Int := (W.map (prod t)).sum

def MonoidRep (A n : Nat) (f : Int → Int) : Prop :=
  ∃ W : List (List Nat), (∀ w ∈ W, w.length = n ∧ ∀ a ∈ w, a ≤ A) ∧ ∀ t, f t = val t W

theorem bounded_sum (A u k : Nat) (h : k ≤ A*u) :
    ∃ w : List Nat, w.length = u ∧ w.sum = k ∧ ∀ a ∈ w, a ≤ A := by
  induction u generalizing k with
  | zero =>
    have hz : k = 0 := by simp at h; omega
    subst k
    exact ⟨[], by simp⟩
  | succ u ih =>
    let a := min A k
    have ha : a ≤ A := Nat.min_le_left ..
    have hk : a ≤ k := Nat.min_le_right ..
    have hr : k-a ≤ A*u := by
      by_cases hh : A ≤ k
      · have he : a = A := Nat.min_eq_left hh
        rw [he]
        rw [Nat.mul_succ] at h
        omega
      · have he : a = k := Nat.min_eq_right (by omega)
        simp [he]
    obtain ⟨w, hw, hs, hb⟩ := ih (k-a) hr
    refine ⟨a::w, ?_, ?_, ?_⟩
    · simp [hw]
    · simp [hs]; omega
    · intro b hb'
      simp only [List.mem_cons] at hb'
      rcases hb' with rfl | hb'
      · exact ha
      · exact hb b hb'

theorem linear_value (t : Int) (w : List Nat) :
    val t (w.map (fun a => [a])) = (w.length : Int)*t + (w.sum : Int) := by
  induction w with
  | nil => simp [val]
  | cons a w ih =>
    simp [val, prod, List.map_map] at *
    grind

theorem linear_rep (A u k : Nat) (h : k ≤ A*u) :
    MonoidRep A 1 (fun t => (u : Int)*t + (k : Int)) := by
  obtain ⟨w, hw, hs, hb⟩ := bounded_sum A u k h
  refine ⟨w.map (fun a => [a]), ?_, ?_⟩
  · intro l hl
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hl
    simp [hb a ha]
  · intro t
    rw [linear_value, hw, hs]

theorem add_rep {A n : Nat} {f g : Int → Int}
    (hf : MonoidRep A n f) (hg : MonoidRep A n g) : MonoidRep A n (fun t => f t + g t) := by
  obtain ⟨F, hF, vF⟩ := hf
  obtain ⟨G, hG, vG⟩ := hg
  refine ⟨F++G, ?_, ?_⟩
  · intro w hw
    simp only [List.mem_append] at hw
    exact hw.elim (hF w) (hG w)
  · intro t
    simp [val, List.sum_append, vF, vG]

theorem prod_append (t : Int) (a b : List Nat) : prod t (a++b) = prod t a * prod t b := by
  induction a with
  | nil => simp [prod]
  | cons x a ih =>
    simp only [List.cons_append, prod, List.foldr_cons] at *
    rw [ih]
    exact (Int.mul_assoc ..).symm

theorem val_prefix (t : Int) (w : List Nat) (W : List (List Nat)) :
    val t (W.map (fun a => w++a)) = prod t w * val t W := by
  induction W with
  | nil => simp [val]
  | cons a W ih =>
    simp only [val, List.map_cons, List.sum_cons] at *
    rw [prod_append, ih, Int.mul_add]

theorem mul_rep {A n : Nat} {f : Int → Int} (hf : MonoidRep A n f)
    (w : List Nat) (hw : ∀ a ∈ w, a ≤ A) :
    MonoidRep A (w.length+n) (fun t => prod t w * f t) := by
  obtain ⟨W, hW, vW⟩ := hf
  refine ⟨W.map (fun a => w++a), ?_, ?_⟩
  · intro l hl
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hl
    obtain ⟨hlen, hb⟩ := hW a ha
    constructor
    · simp [hlen]
    · intro x hx
      simp only [List.mem_append] at hx
      exact hx.elim (hw x) (hb x)
  · intro t
    rw [val_prefix]
    change prod t w * f t = prod t w * val t W
    rw [vW]

def lefts (ps : List (Nat×Nat)) := ps.map Prod.fst

def rights (ps : List (Nat×Nat)) := ps.map Prod.snd

def residual (u C : Nat) (ps : List (Nat×Nat)) (t : Int) : Int :=
  (u : Int)*t*prod t (lefts ps) - (C : Int)*(t-1)*prod t (rights ps)

inductive Chain (A C : Nat) : Nat → List (Nat×Nat) → Prop where
  | nil (u : Nat) (h : C ≤ u) (hcap : C ≤ A*(u-C)) : Chain A C u []
  | cons (u v x y : Nat) (ps : List (Nat×Nat))
      (hx : x ≤ A) (hy : y ≤ A) (hu : v ≤ u)
      (h0 : v*y ≤ u*x) (h1 : u*x-v*y ≤ A*(u-v))
      (tail : Chain A C v ps) : Chain A C u ((x,y)::ps)

theorem chain_bounds {A C u : Nat} {ps : List (Nat×Nat)} (h : Chain A C u ps) :
    ∀ x ∈ lefts ps, x ≤ A := by
  induction h with
  | nil => simp [lefts]
  | cons u v x y ps hx hy hu h0 h1 tail ih =>
    intro z hz
    simp only [lefts, List.map_cons, List.mem_cons] at hz
    exact hz.elim (fun h => h ▸ hx) (ih z)

theorem chain_rep {A C u : Nat} {ps : List (Nat×Nat)} (h : Chain A C u ps) :
    MonoidRep A (ps.length+1) (residual u C ps) := by
  induction h with
  | nil u hu hc =>
    have h := linear_rep A (u-C) C hc
    obtain ⟨W, hW, vW⟩ := h
    refine ⟨W, hW, ?_⟩
    intro t
    rw [← vW t]
    simp [residual, lefts, rights, prod, Int.natCast_sub hu]
    grind
  | cons u v x y ps hx hy hu h0 h1 tail ih =>
    have hlin := linear_rep A (u-v) (u*x-v*y) h1
    let w := 0::lefts ps
    have hw : ∀ a ∈ w, a ≤ A := by
      intro a ha
      simp only [w, List.mem_cons] at ha
      exact ha.elim (fun h => h ▸ Nat.zero_le A) (chain_bounds tail a)
    have hleft := mul_rep hlin w hw
    have hright := mul_rep ih [y] (by simp [hy])
    have hllen : w.length+1 = ((x,y)::ps).length+1 := by simp [w,lefts]
    have hrlen : ([y] : List Nat).length+(ps.length+1) = ((x,y)::ps).length+1 := by simp; omega
    rw [hllen] at hleft
    rw [hrlen] at hright
    obtain ⟨W, hW, vW⟩ := add_rep hleft hright
    refine ⟨W,hW,?_⟩
    intro t
    rw [← vW t]
    simp only [residual, lefts, rights, List.map_cons, prod, List.foldr_cons, Int.natCast_sub hu, Int.natCast_sub h0, Int.natCast_mul]
    simp [w,lefts]
    grind

-- The exact Pascal-row choice u*x=v*(y+1) implies the linear step
-- has nonnegative integer coefficients and constant <= A*leading.
theorem pascal_step (A u v x y : Nat) (hx : x ≤ A) (hxy : x ≤ y)
    (he : u*x = v*(y+1)) (hpos : 0 < x) :
    v ≤ u ∧ v*y ≤ u*x ∧ u*x-v*y ≤ A*(u-v) := by
  have h1 : v*x ≤ u*x := calc
    v*x ≤ v*(y+1) := Nat.mul_le_mul_left v (by omega)
    _ = u*x := he.symm
  have hv : v ≤ u := Nat.le_of_mul_le_mul_right h1 hpos
  have hvy : v*y ≤ u*x := by rw [he,Nat.mul_succ]; omega
  have hd : u*x-v*y = v := by rw [he,Nat.mul_succ]; omega
  have hdiff : v ≤ (u-v)*x := by
    rw [Nat.mul_sub_right_distrib,he,Nat.mul_succ]
    have ht : v*x ≤ v*y := Nat.mul_le_mul_left v hxy
    omega
  refine ⟨hv,hvy,?_⟩
  rw [hd]
  exact Nat.le_trans hdiff (by simpa [Nat.mul_comm] using Nat.mul_le_mul_left (u-v) hx)

-- Additional copies of the smaller product may be appended, if the
-- first intermediate binomial coefficient is less than the original B.
theorem initial_rep {A B u C : Nat} {ps : List (Nat×Nat)}
    (hu : u ≤ B) (h : Chain A C u ps) : MonoidRep A (ps.length+1) (residual B C ps) := by
  let w := 0::lefts ps
  have hw : ∀ a ∈ w, a ≤ A := by
    intro a ha
    simp only [w,List.mem_cons] at ha
    exact ha.elim (fun h => h ▸ Nat.zero_le A) (chain_bounds h a)
  have hconst := linear_rep A (B-u) 0 (by omega)
  -- use the linear factor t, and prefix only the smaller shifts
  have hleft := mul_rep hconst (lefts ps) (chain_bounds h)
  have he : (lefts ps).length+1 = ps.length+1 := by simp [lefts]
  rw [he] at hleft
  obtain ⟨W,hW,vW⟩ := add_rep hleft (chain_rep h)
  refine ⟨W,hW,?_⟩
  intro t
  rw [← vW t]
  simp [residual, Int.natCast_sub hu]
  grind

-- Binomial coefficients and the adjacent-coefficient relation, proved here
-- from Pascal recursion (no Mathlib dependencies).
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_adjacent_int (n k : Nat) :
    ((k : Int)+1)*(choose n (k+1) : Int) = ((n : Int)-(k : Int))*(choose n k : Int) := by
  induction n generalizing k with
  | zero =>
    cases k <;> simp [choose]
  | succ n ih =>
    cases k with
    | zero =>
      have hh := ih 0
      simp [choose] at hh ⊢
      grind
    | succ k =>
      have h0 := ih k
      have h1 := ih (k+1)
      simp only [choose, Int.natCast_add, Int.natCast_succ] at ⊢
      simp only [Int.natCast_succ] at h1
      grind

theorem choose_lower_int (n k : Nat) :
    ((k : Int)+1)*(choose (n+1) (k+1) : Int) = ((n : Int)+1)*(choose n k : Int) := by
  have h := choose_adjacent_int n k
  simp only [choose,Int.natCast_add]
  grind

theorem choose_upper_int (n k : Nat) :
    ((n : Int)+1-(k : Int))*(choose (n+1) k : Int) = ((n : Int)+1)*(choose n k : Int) := by
  cases k with
  | zero => simp [choose]
  | succ k =>
    have h := choose_adjacent_int n k
    simp only [choose, Int.natCast_add, Int.natCast_succ]
    grind

theorem choose_adjacent (n k : Nat) (h : k ≤ n) :
    (k+1)*choose n (k+1) = (n-k)*choose n k := by
  have hh := choose_adjacent_int n k
  apply Int.ofNat_inj.mp
  simp only [Int.natCast_mul,Int.natCast_add,Int.natCast_sub h,Int.natCast_one]
  exact hh

theorem choose_lower (n k : Nat) :
    (k+1)*choose (n+1) (k+1) = (n+1)*choose n k := by
  apply Int.ofNat_inj.mp
  simp only [Int.natCast_mul,Int.natCast_add,Int.natCast_one]
  exact choose_lower_int n k

theorem choose_upper (n k : Nat) (h : k ≤ n+1) :
    (n+1-k)*choose (n+1) k = (n+1)*choose n k := by
  apply Int.ofNat_inj.mp
  simp only [Int.natCast_mul,Int.natCast_sub h,Int.natCast_add,Int.natCast_one]
  exact choose_upper_int n k

def pairs : Nat → Nat → Nat → List (Nat×Nat)
  | _, _, 0 => []
  | m, M, s+1 => (m-1,M)::pairs (m-1) (M+1) s

theorem pairs_length (m M s : Nat) : (pairs m M s).length = s := by
  induction s generalizing m M with
  | zero => rfl
  | succ s ih => simp [pairs,ih]

def middle (N m : Nat) : Nat := 2*choose (N-1) (m-1)

theorem middle_step (N m M : Nat) (hm : 2 ≤ m) (hN : N=m+M) :
    middle N m*(m-1) = middle N (m-1)*(M+1) := by
  have h := choose_adjacent (N-1) (m-2) (by omega)
  have he : m-2+1 = m-1 := by omega
  have hq : N-1-(m-2) = M+1 := by omega
  have hz : (m-1)-1=m-2 := by omega
  rw [he,hq] at h
  simp only [middle,hz]
  grind

theorem middle_initial (N m M : Nat) (hm : 0 < m) (hN : N=m+M)
    (hmm : m ≤ M) : middle N m ≤ choose N m := by
  have hn : N-1+1=N := by omega
  have hh : m-1+1=m := by omega
  have h := choose_lower (N-1) (m-1)
  rw [hh,hn] at h
  have he : N*middle N m = (2*m)*choose N m := by
    simp only [middle]
    grind
  have hb : (2*m)*choose N m ≤ N*choose N m :=
    Nat.mul_le_mul_right _ (by omega)
  rw [← he] at hb
  exact Nat.le_of_mul_le_mul_left hb (by omega)

theorem middle_terminal (N r a A : Nat) (hr : 0 < r) (hN : N=r+a)
    (hc : N ≤ 2*(a+1)) (hA : N ≤ A*(2*(a+1)-N)) :
    choose N (r-1) ≤ middle N r ∧
      choose N (r-1) ≤ A*(middle N r-choose N (r-1)) := by
  let C := choose N (r-1)
  let U := middle N r
  have hn : N-1+1=N := by omega
  have hh : N-(r-1)=a+1 := by omega
  have h := choose_upper (N-1) (r-1) (by omega)
  rw [hn,hh] at h
  have he : N*U = 2*(a+1)*C := by
    simp only [U,middle,C]
    grind
  have hcu : C ≤ U := by
    apply Nat.le_of_mul_le_mul_left (c:=N) _ (by omega)
    rw [he]
    exact Nat.mul_le_mul_right C hc
  have hd : N*(U-C) = (2*(a+1)-N)*C := by
    rw [Nat.mul_sub_left_distrib,he,Nat.mul_sub_right_distrib]
  have hgoal : N*C ≤ N*(A*(U-C)) := calc
    N*C ≤ (A*(2*(a+1)-N))*C := Nat.mul_le_mul_right C hA
    _ = N*(A*(U-C)) := by grind
  exact ⟨hcu,Nat.le_of_mul_le_mul_left hgoal (by omega)⟩

theorem bin_chain (A N m M s C : Nat) (hs : s < m) (hN : N=m+M)
    (hmm : m ≤ M) (hA : M+s-1 ≤ A)
    (hC : C ≤ middle N (m-s))
    (hcap : C ≤ A*(middle N (m-s)-C)) :
    Chain A C (middle N m) (pairs m M s) := by
  induction s generalizing m M with
  | zero =>
    simp only [Nat.sub_zero] at hC hcap
    exact Chain.nil _ hC hcap
  | succ s ih =>
    have hm : 2 ≤ m := by omega
    have he := middle_step N m M hm hN
    obtain ⟨h0,h1,h2⟩ := pascal_step A (middle N m) (middle N (m-1)) (m-1) M
      (by omega) (by omega) he (by omega)
    have hh : m-1-s=m-(s+1) := by omega
    have ht : Chain A C (middle N (m-1)) (pairs (m-1) (M+1) s) := by
      apply ih (m-1) (M+1) (by omega) (by omega) (by omega) (by omega)
      · rw [hh]; exact hC
      · rw [hh]; exact hcap
    exact Chain.cons _ _ _ _ _ (by omega) (by omega) h0 h1 h2 ht

-- A=a-1 works unless both rows coincide completely.  A=a works for
-- rectangles.  The following proof includes all small cases.
def cap (m M r : Nat) : Nat := if m=M ∧ r=M then M else M+(m-r)-1

theorem cap_end (m M r : Nat) (hr : 0 < r) (hm : r ≤ m) (hM : m ≤ M) :
    M+m ≤ cap m M r * (2*(M+(m-r)+1)-(M+m)) := by
  unfold cap
  split
  · rename_i h
    obtain ⟨he,hf⟩ := h
    subst m
    subst r
    have he : 2*(M+1)-(M+M)=2 := by omega
    rw [Nat.sub_self,Nat.add_zero,he]
    omega
  · rename_i h
    have hmp : M ≤ M+(m-r) := by omega
    by_cases hmr : r < m
    · have hA : M ≤ M+(m-r)-1 := by omega
      have hd : 2 ≤ 2*(M+(m-r)+1)-(M+m) := by omega
      have h := Nat.mul_le_mul hA hd
      omega
    · have he : r=m := by omega
      have hs : m<M := by omega
      have hA : M-1 ≤ M+(m-r)-1 := by omega
      have hd : 3 ≤ 2*(M+(m-r)+1)-(M+m) := by omega
      have h := Nat.mul_le_mul hA hd
      omega

theorem cap_large (m M r : Nat) : M+(m-r)-1 ≤ cap m M r := by
  unfold cap
  split <;> omega

def common (M r : Nat) : List Nat := List.range M ++ (List.range (r-1)).map Nat.succ

def twoRowNumerator (m M r : Nat) (t : Int) : Int :=
  prod t (common M r) * residual (choose (m+M) m) (choose (m+M) (r-1)) (pairs m M (m-r)) t

theorem two_row_monoid (m M r : Nat) (hr : 0 < r) (hm : r ≤ m) (hM : m ≤ M) :
    MonoidRep (cap m M r) (m+M) (twoRowNumerator m M r) := by
  let N := m+M
  let s := m-r
  let A := cap m M r
  let C := choose N (r-1)
  have hA : M+s-1 ≤ A := cap_large m M r
  have hN : N = r+(M+s) := by dsimp [N,s]; omega
  have hcap : N ≤ A*(2*(M+s+1)-N) := by
    simpa [N,A,s,Nat.add_comm] using cap_end m M r hr hm hM
  have ht := middle_terminal N r (M+s) A hr hN (by omega) hcap
  have he : m-s=r := by dsimp [s]; omega
  have hc : Chain A C (middle N m) (pairs m M s) := by
    apply bin_chain A N m M s C (by dsimp [s]; omega) rfl hM hA
    · rw [he]; exact ht.1
    · rw [he]; exact ht.2
  have hinit := middle_initial N m M (by omega) rfl hM
  have hrep := initial_rep hinit hc
  have hb : ∀ a ∈ common M r, a ≤ A := by
    intro a ha
    simp only [common,List.mem_append,List.mem_range,List.mem_map] at ha
    rcases ha with h | h
    · omega
    · obtain ⟨q,hq,rfl⟩ := h
      omega
  have hfull := mul_rep hrep (common M r) hb
  have hlen : (common M r).length+((pairs m M s).length+1)=m+M := by
    simp [common,pairs_length]
    dsimp [s]
    omega
  rw [hlen] at hfull
  exact hfull

-- Literal cleared two-by-two Kreweras determinant, with N! distributed
-- over its two products.  Only the classical counting determinant itself
-- is imported mathematically; its factorization is checked below.
def clearedDet (m M r : Nat) (t : Int) : Int :=
    (choose (m+M) m : Int)*prod t (List.range m)*prod t (List.range M) -
      (choose (m+M) (r-1) : Int)*(t-1)*prod t (List.range (M+(m-r)))*
        prod t ((List.range (r-1)).map Nat.succ)

theorem range_step (t : Int) (n : Nat) : prod t (List.range (n+1)) =
    prod t (List.range n)*(t+(n : Int)) := by
  rw [List.range_succ,prod_append]
  simp [prod]

theorem left_pairs (t : Int) (m M s : Nat) (hs : s < m) :
    prod t (lefts (pairs m M s))*prod t (List.range (m-s)) = prod t (List.range m) := by
  induction s generalizing m M with
  | zero => simp [pairs,lefts,prod]
  | succ s ih =>
    have he : m-1-s=m-(s+1) := by omega
    have hh := ih (m-1) (M+1) (by omega)
    rw [he] at hh
    have hstep := range_step t (m-1)
    have hm : m-1+1=m := by omega
    rw [hm] at hstep
    simp only [pairs,lefts,List.map_cons,prod,List.foldr_cons] at ⊢ hh
    simp only [prod] at hstep
    grind

theorem right_pairs (t : Int) (m M s : Nat) :
    prod t (List.range M)*prod t (rights (pairs m M s)) = prod t (List.range (M+s)) := by
  induction s generalizing m M with
  | zero => simp [pairs,rights,prod]
  | succ s ih =>
    have h := ih (m-1) (M+1)
    have he : M+1+s=M+(s+1) := by omega
    rw [he,range_step] at h
    simp only [pairs,rights,List.map_cons,prod,List.foldr_cons] at ⊢ h
    grind

theorem range_head (t : Int) (r : Nat) (hr : 0 < r) :
    prod t (List.range r) = t*prod t ((List.range (r-1)).map Nat.succ) := by
  have he : r-1+1=r := by omega
  have h := List.range_succ_eq_map (n:=r-1)
  rw [he] at h
  rw [h]
  simp [prod]

theorem factor_determinant (m M r : Nat) (hr : 0 < r) (hm : r ≤ m) (t : Int) :
    clearedDet m M r t = twoRowNumerator m M r t := by
  let s := m-r
  have h := left_pairs t m M s (by dsimp [s]; omega)
  have he : m-s=r := by dsimp [s]; omega
  rw [he,range_head t r hr] at h
  have h2 := right_pairs t m M s
  simp only [clearedDet,twoRowNumerator,common,residual,prod_append]
  dsimp [s] at h h2
  grind

theorem cleared_determinant_monoid (m M r : Nat) (hr : 0 < r) (hm : r ≤ m) (hM : m ≤ M) :
    MonoidRep (cap m M r) (m+M) (clearedDet m M r) := by
  obtain ⟨W,hW,vW⟩ := two_row_monoid m M r hr hm hM
  exact ⟨W,hW,fun t => (factor_determinant m M r hr hm t).trans (vW t)⟩

-- The six-cell skew height-only failure has a real cone coefficient -24.
def poly6 (t : Int) : Int := t*(t+1)*(t+2)*(19*t^3+54*t^2+35*t+12)
example : poly6 (-2) = 0 := by decide
-- Exact degree-three residual identity gives a shift-3 integer witness.
theorem six_cell_rep (t : Int) :
    19*t^3+54*t^2+35*t+12 =
      t^3+t^2*(t+2)+6*t^2*(t+3)+t*(t+1)^2+9*(t+1)^3+(t+1)^2*(t+3) := by grind

#print axioms bounded_sum
#print axioms linear_rep
#print axioms chain_rep
#print axioms pascal_step
#print axioms initial_rep
#print axioms choose_adjacent_int
#print axioms choose_lower
#print axioms choose_upper
#print axioms middle_step
#print axioms middle_initial
#print axioms middle_terminal
#print axioms bin_chain
#print axioms cap_end
#print axioms two_row_monoid
#print axioms factor_determinant
#print axioms cleared_determinant_monoid
#print axioms six_cell_rep
end FKMTwoRow2
