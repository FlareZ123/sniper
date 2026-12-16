import GewirtzFull69
namespace GewirtzFull69

theorem S_perm {l m : List a} (p : l.Perm m) (f : a -> Int) : S l f = S m f := by
  induction p with
  | nil => rfl
  | cons x p ih => simp [ih]
  | swap x y l => simp only [S_cons]; omega
  | trans p q ih1 ih2 => omega

theorem S_partition (l : List a) (p : a -> Bool) (f : a -> Int) :
    S l f = S (l.filter p) f + S (l.filter (fun x => !p x)) f := by
  induction l with
  | nil => simp
  | cons x l ih => cases h : p x <;> simp [h] <;> omega

theorem filter_length_partition (l : List a) (p : a -> Bool) :
    l.length = (l.filter p).length + (l.filter (fun x => !p x)).length := by
  induction l with
  | nil => simp
  | cons x l ih => cases h : p x <;> simp [h] <;> omega

theorem vertices_nodup : vertices.Nodup := List.nodup_finRange _
theorem vertex_mem (x : V) : x ∈ vertices := List.mem_finRange x

def inside (b : List V) := vertices.filter (fun x => b.contains x)
def outside (b : List V) := vertices.filter (fun x => !b.contains x)

theorem inside_perm (b : List V) (hn : b.Nodup) : (inside b).Perm b := by
  apply (List.perm_ext_iff_of_nodup (List.filter_sublist.nodup vertices_nodup) hn).mpr
  intro x
  simp [inside,vertex_mem,List.contains_iff_mem]

theorem outside_length (b : List V) (hn : b.Nodup) : (outside b).length + b.length = 56 := by
  have h := filter_length_partition vertices (fun x => b.contains x)
  have he := (inside_perm b hn).length_eq
  change vertices.length = (inside b).length + (outside b).length at h
  have hv : vertices.length = 56 := List.length_finRange
  omega

def Cross (a b : List V) : Prop := forall i, i ∈ a -> forall j, j ∈ b -> cl i j = 0

theorem Cross.symm {a b : List V} (h : Cross a b) : Cross b a := by
  intro i hi j hj
  rw [cl_symm]
  exact h j hj i hi

theorem c_zero {a b : List V} (h : Cross a b) (x : V) (hx : x ∈ b) : c a x = 0 := by
  unfold c
  rw [S_congr a _ (fun _ => 0) (fun i hi => h i hi x hx), S_const]
  simp

theorem outside_moments (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b) :
    S (outside b) (c a) = 11*(a.length : Int) /\
    S (outside b) (fun x => c a x*c a x) = 2*(a.length : Int)*(a.length : Int)+9*(a.length : Int) := by
  have h1 := S_partition vertices (fun x => b.contains x) (c a)
  have h2 := S_partition vertices (fun x => b.contains x) (fun x => c a x*c a x)
  change S vertices (c a) = S (inside b) (c a) + S (outside b) (c a) at h1
  change S vertices (fun x => c a x*c a x) = S (inside b) (fun x => c a x*c a x) + S (outside b) (fun x => c a x*c a x) at h2
  rw [S_perm (inside_perm b hb) (c a)] at h1
  rw [S_perm (inside_perm b hb) (fun x => c a x*c a x)] at h2
  have hz1 : S b (c a) = 0 := by rw [S_congr b _ (fun _ => 0) (c_zero h), S_const]; simp
  have hz2 : S b (fun x => c a x*c a x) = 0 := by
    rw [S_congr b _ (fun _ => 0) (by intro x hx; simp [c_zero h x hx]), S_const]
    simp
  rw [hz1, Int.zero_add, incidence1] at h1
  rw [hz2, Int.zero_add, incidence2 a ha] at h2
  exact And.intro h1.symm h2.symm

theorem mix_bound (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b) (hp : 0 < a.length) :
    2*(a.length : Int)*(b.length : Int)+9*((a.length : Int)+(b.length : Int)) <= 504 := by
  have hm := outside_moments a b ha hb h
  have hc := cauchy (outside b) (c a)
  rw [hm.1, hm.2] at hc
  have hlen := outside_length b hb
  have hl : ((outside b).length : Int) = 56-(b.length : Int) := by omega
  rw [hl] at hc
  have hpos : (0 : Int) < (a.length : Int) := by omega
  have hmul : (a.length : Int)*(2*(a.length : Int)*(b.length : Int)+9*((a.length : Int)+(b.length : Int))) <= (a.length : Int)*504 := by grind
  exact Int.le_of_mul_le_mul_left hmul hpos

theorem residual_scalar (a b : Int) (h1 : b <= 2*a) (h2 : a <= 2*b)
    (hmix : 2*a*b + 9*(a+b) <= 504) : a+b <= 24 := by
  have hp := Int.mul_nonneg (show 0 <= 2*a-b by omega) (show 0 <= 2*b-a by omega)
  have hprod : 2*(a+b)*(a+b) <= 9*a*b := by grind
  have hquad : 4*(a+b)*(a+b)+81*(a+b) <= 4536 := by grind
  have h25 : a+b <= 25 := by
    by_cases hn : a+b <= 25
    . exact hn
    have hlarge : 26 <= a+b := by omega
    have hsq := Int.mul_nonneg (show 0 <= a+b-26 by omega) (show 0 <= a+b+26 by omega)
    have hsquare : 676 <= (a+b)*(a+b) := by grind
    have hfour : 2704 <= 4*(a+b)*(a+b) := by grind
    omega
  by_cases hn : a+b <= 24
  . exact hn
  have he : a+b=25 := by omega
  have ha : 9 <= a := by omega
  have hb : 9 <= b := by omega
  have hh := Int.mul_nonneg (show 0 <= a-9 by omega) (show 0 <= b-9 by omega)
  have h144 : 144 <= a*b := by grind
  have h288 : 288 <= 2*a*b := by grind
  omega

theorem consecutive_nonneg (z : Int) : 0 <= z*(z-1) := by
  by_cases h : 0 <= z-1
  . exact Int.mul_nonneg (by omega) h
  . have h1 : 0 <= -z := by omega
    have h2 : 0 <= 1-z := by omega
    have hh := Int.mul_nonneg h1 h2
    grind

theorem moment_formula (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b) (k : Int) :
    S (outside b) (fun x => (c a x-k)*(c a x-k-1)) = 2*(a.length : Int)*(a.length : Int)+9*(a.length : Int)-(2*k+1)*11*(a.length : Int)+(56-(b.length : Int))*k*(k+1) := by
  let l := outside b
  have he : S l (fun x => (c a x-k)*(c a x-k-1)) = S l (fun x => c a x*c a x)+(-(2*k+1))*S l (c a)+(l.length : Int)*(k*(k+1)) := by
    calc
      _ = S l (fun x => c a x*c a x + (-(2*k+1))*c a x + k*(k+1)) := S_congr _ _ _ (by intros; grind)
      _ = _ := by rw [S_add, S_add, S_mul, S_const]
  change S (outside b) (fun x => (c a x-k)*(c a x-k-1)) = _
  rw [he]
  change S (outside b) (fun x => c a x*c a x)+(-(2*k+1))*S (outside b) (c a)+((outside b).length : Int)*(k*(k+1)) = _
  have hm := outside_moments a b ha hb h
  have hlen := outside_length b hb
  have hl : ((outside b).length : Int) = 56-(b.length : Int) := by omega
  rw [hm.1, hm.2, hl]
  grind

theorem moment_gap (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b) (k : Int) :
    0 <= 2*(a.length : Int)*(a.length : Int)+9*(a.length : Int)-(2*k+1)*11*(a.length : Int)+(56-(b.length : Int))*k*(k+1) := by
  rw [← moment_formula a b ha hb h k]
  exact S_nonneg _ _ (fun x _ => consecutive_nonneg (c a x-k))

theorem equality_shore (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b)
    (hr : a.length+b.length=24) (h1 : a.length <= b.length) (h2 : b.length <= 2*a.length) :
    a.length=8 \/ a.length=12 := by
  have hm := moment_gap a b ha hb h 2
  have h8 : 8 <= a.length := by omega
  have h12 : a.length <= 12 := by omega
  have hp : 0 <= ((a.length : Int)-8)*((a.length : Int)-12) := by grind
  by_cases hn : a.length=8 \/ a.length=12
  . exact hn
  have h9 : 9 <= a.length := by omega
  have h11 : a.length <= 11 := by omega
  have hneg := Int.mul_pos (show (0 : Int) < (a.length : Int)-8 by omega) (show (0 : Int) < 12-(a.length : Int) by omega)
  grind


theorem S_nonneg_zero (l : List a) (f : a -> Int) (h : forall x, x ∈ l -> 0 <= f x)
    (hz : S l f = 0) : forall x, x ∈ l -> f x = 0 := by
  induction l with
  | nil => simp
  | cons y l ih =>
    have hy := h y (by simp)
    have ht : forall x, x ∈ l -> 0 <= f x := fun x hx => h x (by simp [hx])
    have hsum := S_nonneg l f ht
    simp only [S_cons] at hz
    have hy0 : f y = 0 := by omega
    have ht0 : S l f = 0 := by omega
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    . subst x; exact hy0
    . exact ih ht ht0 x hm

theorem outside_mem (b : List V) (x : V) (h : x ∉ b) : x ∈ outside b := by
  simp [outside, vertex_mem, h]

theorem consecutive_counts (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b) (k : Int)
    (hz : 2*(a.length : Int)*(a.length : Int)+9*(a.length : Int)-(2*k+1)*11*(a.length : Int)+(56-(b.length : Int))*k*(k+1)=0)
    (x : V) (hx : x ∉ b) : c a x = k ∨ c a x = k+1 := by
  have hs := (moment_formula a b ha hb h k).trans hz
  have h0 := S_nonneg_zero _ _ (fun x _ => consecutive_nonneg (c a x-k)) hs x (outside_mem b x hx)
  rcases Int.mul_eq_zero.mp h0 with h1 | h2
  . left; omega
  . right; omega

theorem small_counts (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b)
    (h8 : a.length=8) (h16 : b.length=16) (x : V) (hx : x ∉ b) : c a x=2 ∨ c a x=3 := by
  apply consecutive_counts a b ha hb h 2 _ x hx
  simp [h8,h16]

theorem large_counts (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b)
    (h16 : a.length=16) (h8 : b.length=8) (x : V) (hx : x ∉ b) : c a x=3 ∨ c a x=4 := by
  apply consecutive_counts a b ha hb h 3 _ x hx
  simp [h8,h16]

theorem equal_counts (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b)
    (ha12 : a.length=12) (hb12 : b.length=12) (x : V) (hx : x ∉ b) : c a x=3 := by
  have hm := outside_moments a b ha hb h
  have hlen := outside_length b hb
  have hl : ((outside b).length : Int) = 44 := by omega
  have he : S (outside b) (fun y => (c a y-3)*(c a y-3)) = 0 := by
    calc
      _ = S (outside b) (fun y => c a y*c a y + (-6)*c a y + 9) := S_congr _ _ _ (by intros; grind)
      _ = _ := by rw [S_add,S_add,S_mul,S_const,hm.1,hm.2,ha12,hl]; decide
  have h0 := S_nonneg_zero _ _ (fun y _ => by simpa [Int.pow_succ] using Int.sq_nonneg (c a y-3)) he x (outside_mem b x hx)
  have h1 := Int.mul_eq_zero.mp h0
  omega


theorem self_cl (x : V) : cl x x = 1 := by simp [cl,closedBool]

theorem Cross.not_mem {a b : List V} (h : Cross a b) {x : V} (hx : x ∈ a) : x ∉ b := by
  intro hb
  have hz := h x hx x hb
  rw [self_cl] at hz
  omega

theorem Cross.append_right {a b d : List V} (hab : Cross a b) (had : Cross a d) : Cross a (b++d) := by
  intro i hi j hj
  rcases List.mem_append.mp hj with h | h
  . exact hab i hi j h
  . exact had i hi j h

theorem Cross.nodup_append {a b : List V} (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b) : (a++b).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨ha,hb,?_⟩
  intro x hx y hy he
  subst y
  exact h.not_mem hx hy

theorem c_append (a b : List V) (x : V) : c (a++b) x = c a x + c b x := S_append a b _

theorem two_shore_regular (a b : List V) (ha : a.Nodup) (hb : b.Nodup) (h : Cross a b)
    (ha12 : a.length=12) (hb12 : b.length=12) (x : V) : c (a++b) x = if x ∈ a++b then 3 else 6 := by
  rw [c_append]
  by_cases hxa : x ∈ a
  . have hxb := h.not_mem hxa
    have h1 := equal_counts a b ha hb h ha12 hb12 x hxb
    have h2 := c_zero h.symm x hxa
    simp [hxa,h1,h2]
  by_cases hxb : x ∈ b
  . have h1 := c_zero h x hxb
    have h2 := equal_counts b a hb ha h.symm hb12 ha12 x hxa
    simp [hxb,h1,h2]
  . have h1 := equal_counts a b ha hb h ha12 hb12 x hxb
    have h2 := equal_counts b a hb ha h.symm hb12 ha12 x hxa
    simp [hxa,hxb,h1,h2]

theorem three_shore_member (a b d : List V) (ha : a.Nodup) (hb : b.Nodup) (hd : d.Nodup)
    (hab : Cross a b) (had : Cross a d) (hbd : Cross b d)
    (ha8 : a.length=8) (hb8 : b.length=8) (hd8 : d.length=8) (x : V) (hx : x ∈ a) : c a x=3 := by
  have hxb := hab.not_mem hx
  have hxd := had.not_mem hx
  have hxrest : x ∉ b++d := by simp [hxb,hxd]
  have hlen : (b++d).length=16 := by simp [hb8,hd8]
  have hs := small_counts a (b++d) ha (hbd.nodup_append hb hd) (hab.append_right had) ha8 hlen x hxrest
  have hlen2 : (a++b).length=16 := by simp [ha8,hb8]
  have hl := large_counts (a++b) d (hab.nodup_append ha hb) hd (had.symm.append_right hbd.symm).symm hlen2 hd8 x hxd
  rw [c_append,c_zero hab.symm x hx,Int.add_zero] at hl
  omega

theorem three_shore_regular (a b d : List V) (ha : a.Nodup) (hb : b.Nodup) (hd : d.Nodup)
    (hab : Cross a b) (had : Cross a d) (hbd : Cross b d)
    (ha8 : a.length=8) (hb8 : b.length=8) (hd8 : d.length=8) (x : V) : c (a++b++d) x = if x ∈ a++b++d then 3 else 6 := by
  rw [c_append,c_append]
  by_cases hxa : x ∈ a
  . have h1 := three_shore_member a b d ha hb hd hab had hbd ha8 hb8 hd8 x hxa
    have h2 := c_zero hab.symm x hxa
    have h3 := c_zero had.symm x hxa
    simp [hxa,h1,h2,h3]
  by_cases hxb : x ∈ b
  . have h1 := c_zero hab x hxb
    have h2 := three_shore_member b a d hb ha hd hab.symm hbd had hb8 ha8 hd8 x hxb
    have h3 := c_zero hbd.symm x hxb
    simp [hxb,h1,h2,h3]
  by_cases hxd : x ∈ d
  . have h1 := c_zero had x hxd
    have h2 := c_zero hbd x hxd
    have h3 := three_shore_member d a b hd ha hb had.symm hbd.symm hab hd8 ha8 hb8 x hxd
    simp [hxd,h1,h2,h3]
  . have hs1 := small_counts a (b++d) ha (hbd.nodup_append hb hd) (hab.append_right had) ha8 (by simp [hb8,hd8]) x (by simp [hxb,hxd])
    have hs2 := small_counts b (a++d) hb (had.nodup_append ha hd) (hab.symm.append_right hbd) hb8 (by simp [ha8,hd8]) x (by simp [hxa,hxd])
    have hs3 := small_counts d (a++b) hd (hab.nodup_append ha hb) (had.symm.append_right hbd.symm) hd8 (by simp [ha8,hb8]) x (by simp [hxa,hxb])
    have hl1 := large_counts (a++b) d (hab.nodup_append ha hb) hd (had.symm.append_right hbd.symm).symm (by simp [ha8,hb8]) hd8 x hxd
    have hl2 := large_counts (a++d) b (had.nodup_append ha hd) hb (hab.symm.append_right hbd).symm (by simp [ha8,hd8]) hb8 x hxb
    rw [c_append] at hl1 hl2
    simp [hxa,hxb,hxd]
    omega

#print axioms closed_dot
#print axioms incidence2
#print axioms cauchy
#print axioms mix_bound
#print axioms residual_scalar
#print axioms equality_shore
#print axioms two_shore_regular
#print axioms three_shore_regular
end GewirtzFull69
