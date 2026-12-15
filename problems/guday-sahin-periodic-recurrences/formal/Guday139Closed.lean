import Guday139Count
namespace Guday139Closed
open Guday139Count
set_option maxHeartbeats 200000

-- All nonnegative triples of a prescribed sum, without upper bounds.
def row (d : Nat) : List Triple := (List.range (d+1)).map fun b => (0,b,d-b)
def incA (v : Triple) : Triple := (v.1+1,v.2)
def tri : Nat → List Triple
  | 0 => [(0,0,0)]
  | n+1 => row (n+1) ++ (tri n).map incA

theorem mem_row (d : Nat) (v : Triple) : v∈row d ↔ v.1=0 ∧ total v=d := by
  rcases v with ⟨a,b,c⟩
  simp only [row,List.mem_map,List.mem_range,Prod.mk.injEq,Nat.lt_succ_iff,total]
  constructor
  · rintro ⟨j,hj,h0,rfl,rfl⟩; omega
  · intro ⟨ha,h⟩
    exact ⟨b,by omega,ha.symm,rfl,by omega⟩

theorem mem_tri (d : Nat) (v : Triple) : v∈tri d ↔ total v=d := by
  induction d generalizing v with
  | zero =>
    rcases v with ⟨a,b,c⟩
    simp [tri,total]; omega
  | succ d ih =>
    rcases v with ⟨a,b,c⟩
    simp only [tri,List.mem_append,mem_row,List.mem_map,ih]
    constructor
    · rintro (h|⟨u,hu,he⟩)
      · exact h.2
      · rw [←he]; rcases u with ⟨i,j,k⟩; simp [incA,total] at *; omega
    · intro h
      by_cases ha : a=0
      · exact Or.inl ⟨ha,h⟩
      · apply Or.inr
        refine ⟨(a-1,b,c),?_,?_⟩
        · simp [total] at *; omega
        · simp [incA]; omega

theorem row_nodup (d : Nat) : (row d).Nodup := by
  unfold row List.Nodup
  rw [List.pairwise_map]
  apply List.Pairwise.imp _ List.nodup_range
  intro a b h he
  exact h (congrArg (fun v : Triple => v.2.1) he)

theorem tri_nodup (d : Nat) : (tri d).Nodup := by
  induction d with
  | zero => simp [tri]
  | succ n ih =>
    unfold tri
    rw [List.nodup_append]
    refine ⟨row_nodup _,?_,?_⟩
    · unfold List.Nodup at *
      rw [List.pairwise_map]
      apply List.Pairwise.imp _ ih
      intro u v h he
      rcases u with ⟨a,b,c⟩; rcases v with ⟨i,j,k⟩
      simp [incA] at he h; omega
    · intro x hx y hy he
      have hx0 := (mem_row _ x).1 hx
      obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hy
      rw [he] at hx0
      simp [incA] at hx0

theorem twice_tri_len (d : Nat) : 2*(tri d).length=(d+1)*(d+2) := by
  induction d with
  | zero => decide
  | succ n ih =>
    simp only [tri,List.length_append,List.length_map,row,List.length_range]
    rw [Nat.mul_add,ih]
    simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul]
    omega

-- A lower bound in each coordinate is removed by subtracting it.
def shift (a b c : Nat) (v : Triple) : Triple := (v.1+a,v.2.1+b,v.2.2+c)
def low (a b c : Nat) (v : Triple) : Bool := decide (a≤v.1 ∧ b≤v.2.1 ∧ c≤v.2.2)
def lowerCount (d a b c : Nat) : Nat := ((tri d).filter (low a b c)).length

theorem lowerCount_closed (d a b c : Nat) :
    lowerCount d a b c = if a+b+c≤d then (tri (d-(a+b+c))).length else 0 := by
  by_cases h : a+b+c≤d
  · simp only [h, ite_true]
    unfold lowerCount
    have hl := List.Pairwise.filter (low a b c) (tri_nodup d)
    have hr : ((tri (d-(a+b+c))).map (shift a b c)).Nodup := by
      unfold List.Nodup
      rw [List.pairwise_map]
      apply List.Pairwise.imp _ (tri_nodup _)
      intro u v hn he
      rcases u with ⟨x,y,z⟩; rcases v with ⟨i,j,k⟩
      simp [shift] at he hn
      omega
    have hp : ((tri d).filter (low a b c)).Perm ((tri (d-(a+b+c))).map (shift a b c)) := by
      apply (List.perm_ext_iff_of_nodup hl hr).2
      intro v
      rcases v with ⟨x,y,z⟩
      simp only [List.mem_filter,List.mem_map,mem_tri]
      constructor
      · intro ⟨ht,hl⟩
        change decide (a≤x ∧ b≤y ∧ c≤z)=true at hl
        have hs := of_decide_eq_true hl
        refine ⟨(x-a,y-b,z-c),?_,?_⟩
        · simp [total] at *; omega
        · simp [shift]; omega
      · rintro ⟨u,hu,he⟩
        rw [←he]
        rcases u with ⟨i,j,k⟩
        constructor
        · simp [shift,total] at *; omega
        · unfold low; apply decide_eq_true; simp [shift]
    simpa using hp.length_eq
  · simp only [h, ite_false]
    unfold lowerCount
    apply List.length_eq_zero_iff.mpr
    apply List.filter_eq_nil_iff.mpr
    intro v hv
    have ht := (mem_tri d v).mp hv
    rcases v with ⟨x,y,z⟩
    have hn : ¬ (a≤x ∧ b≤y ∧ c≤z) := by simp [total] at ht; omega
    simp [low,hn]

-- Twice the count is a polynomial on each side of the lower-bound sum.
def twiceT (d s : Nat) : Nat := if s≤d then (d-s+1)*(d-s+2) else 0

theorem twice_lowerCount (d a b c : Nat) :
    2*lowerCount d a b c=twiceT d (a+b+c) := by
  rw [lowerCount_closed]
  unfold twiceT
  split <;> simp [twice_tri_len]

def high (a b c : Nat) (v : Triple) : Bool := decide (v.1≤a ∧ v.2.1≤b ∧ v.2.2≤c)
def boundedCount (d a b c : Nat) : Nat := ((tri d).filter (high a b c)).length

theorem incl_excl_list (l : List Triple) (a b c : Nat) :
    (l.filter (high a b c)).length +
    (l.filter (low (a+1) 0 0)).length +
    (l.filter (low 0 (b+1) 0)).length +
    (l.filter (low 0 0 (c+1))).length +
    (l.filter (low (a+1) (b+1) (c+1))).length =
    l.length + (l.filter (low (a+1) (b+1) 0)).length +
    (l.filter (low (a+1) 0 (c+1))).length +
    (l.filter (low 0 (b+1) (c+1))).length := by
  induction l with
  | nil => simp
  | cons v l ih =>
    rcases v with ⟨x,y,z⟩
    by_cases ha : x≤a <;> by_cases hb : y≤b <;> by_cases hc : z≤c <;>
      simp [high,low,ha,hb,hc,Nat.succ_le_iff, Nat.lt_of_not_ge] <;> omega

-- A fixed eight-term exact formula; no enumeration appears on the right.
theorem bounded_closed (d a b c : Nat) :
    2*boundedCount d a b c + twiceT d (a+1) + twiceT d (b+1) + twiceT d (c+1) +
      twiceT d (a+1+(b+1)+(c+1)) =
    twiceT d 0 + twiceT d (a+1+(b+1)) + twiceT d (a+1+(c+1)) + twiceT d (b+1+(c+1)) := by
  have h := incl_excl_list (tri d) a b c
  change boundedCount d a b c + lowerCount d (a+1) 0 0 + lowerCount d 0 (b+1) 0 +
    lowerCount d 0 0 (c+1) + lowerCount d (a+1) (b+1) (c+1) =
    (tri d).length + lowerCount d (a+1) (b+1) 0 + lowerCount d (a+1) 0 (c+1) +
    lowerCount d 0 (b+1) (c+1) at h
  have h2 := congrArg (fun x : Nat => 2*x) h
  simp only [Nat.mul_add,twice_lowerCount,Nat.add_zero,Nat.zero_add,twice_tri_len] at h2
  simpa [twiceT,Nat.mul_add] using h2

theorem Wcount_boundedCount (m d : Nat) : Wcount m d = boundedCount d m m m := by
  unfold Wcount boundedCount
  have hl := List.Pairwise.filter (W d) (nodup_triples m)
  have hr := List.Pairwise.filter (high m m m) (tri_nodup d)
  have hp := (List.perm_ext_iff_of_nodup hl hr).2
    (fun v => by
      rw [List.mem_filter,List.mem_filter,mem_triples,mem_tri]
      change (_ ∧ decide (total v=d)=true) ↔ (_ ∧ decide (v.1≤m ∧ v.2.1≤m ∧ v.2.2≤m)=true)
      simp only [decide_eq_true_eq]
      exact and_comm)
  exact hp.length_eq

-- Canonical order of residues 0,1,2. The six reorderings are distinct.
def lift6 (v : Triple) : List Triple :=
  let x := 3*v.1
  let y := 3*v.2.1+1
  let z := 3*v.2.2+2
  [(x,y,z),(x,z,y),(y,x,z),(y,z,x),(z,x,y),(z,y,x)]

theorem lift6_len (v : Triple) : (lift6 v).length=6 := by rfl

theorem lift6_nodup (v : Triple) : (lift6 v).Nodup := by
  rcases v with ⟨x,y,z⟩
  simp [lift6,List.nodup_cons] <;> omega

theorem lift6_disjoint (u v w : Triple) (hu : w∈lift6 u) (hv : w∈lift6 v) : u=v := by
  rcases u with ⟨a,b,c⟩; rcases v with ⟨x,y,z⟩
  simp [lift6] at hu hv
  rcases hu with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases hv with h|h|h|h|h|h <;> simp only [Prod.mk.injEq] at h ⊢ <;> omega

def base (m d : Nat) : List Triple :=
  (tri (d/3-1)).filter (high (m/3) ((m-1)/3) ((m-2)/3))

theorem base_nodup (m d : Nat) : (base m d).Nodup :=
  List.Pairwise.filter _ (tri_nodup _)

theorem lift6_base_nodup (m d : Nat) : ((base m d).flatMap lift6).Nodup := by
  unfold List.Nodup
  rw [List.pairwise_flatMap]
  refine ⟨fun v _ => lift6_nodup v,?_⟩
  apply List.Pairwise.imp _ (base_nodup m d)
  intro u v hn x hx y hy he
  subst y
  exact hn (lift6_disjoint u v x hx hy)

theorem mem_base (m d : Nat) (v : Triple) : v∈base m d ↔
    total v=d/3-1 ∧ v.1≤m/3 ∧ v.2.1≤(m-1)/3 ∧ v.2.2≤(m-2)/3 := by
  unfold base
  rw [List.mem_filter,mem_tri]
  change (_ ∧ decide (_ ∧ _ ∧ _)=true) ↔ _
  simp only [decide_eq_true_eq]

theorem mem_R (m d : Nat) (v : Triple) : v∈(triples m).filter (R d) ↔
    (v.1≤m ∧ v.2.1≤m ∧ v.2.2≤m) ∧ total v=d ∧ resDistinct v := by
  rw [List.mem_filter,mem_triples]
  change (_ ∧ decide (_ ∧ _)=true) ↔ _
  simp only [decide_eq_true_eq]

theorem lift6_base_mem (m d : Nat) (hm : 2≤m) (hd3 : 3≤d) (hd : d%3=0) (v : Triple) :
    v∈(base m d).flatMap lift6 ↔ v∈(triples m).filter (R d) := by
  rw [List.mem_flatMap,mem_R]
  constructor
  · rintro ⟨⟨a,b,c⟩,hu,hv⟩
    rw [mem_base] at hu
    simp only [total] at hu
    simp [lift6] at hv
    rcases hv with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp only [total,resDistinct] <;> omega
  · rcases v with ⟨x,y,z⟩
    rintro ⟨⟨hx,hy,hz⟩,hs,hr⟩
    change x≤m at hx
    change y≤m at hy
    change z≤m at hz
    change x+y+z=d at hs
    change x%3≠y%3 ∧ x%3≠z%3 ∧ y%3≠z%3 at hr
    have order : (x%3=0 ∧ y%3=1 ∧ z%3=2) ∨ (x%3=0 ∧ y%3=2 ∧ z%3=1) ∨
        (x%3=1 ∧ y%3=0 ∧ z%3=2) ∨ (x%3=1 ∧ y%3=2 ∧ z%3=0) ∨
        (x%3=2 ∧ y%3=0 ∧ z%3=1) ∨ (x%3=2 ∧ y%3=1 ∧ z%3=0) := by
      have xx : x%3=0 ∨ x%3=1 ∨ x%3=2 := by omega
      have yy : y%3=0 ∨ y%3=1 ∨ y%3=2 := by omega
      have zz : z%3=0 ∨ z%3=1 ∨ z%3=2 := by omega
      rcases xx with h1|h1|h1 <;> rcases yy with h2|h2|h2 <;> rcases zz with h3|h3|h3 <;>
        simp [h1,h2,h3] at hr ⊢
    rcases order with h|h|h|h|h|h
    · refine ⟨(x/3,y/3,z/3),?_,?_⟩
      · rw [mem_base]; simp only [total]; omega
      · simp only [lift6,List.mem_cons,List.not_mem_nil,or_false]
        left; simp only [Prod.mk.injEq]; omega
    · refine ⟨(x/3,z/3,y/3),?_,?_⟩
      · rw [mem_base]; simp only [total]; omega
      · simp only [lift6,List.mem_cons,List.not_mem_nil,or_false]
        right; left; simp only [Prod.mk.injEq]; omega
    · refine ⟨(y/3,x/3,z/3),?_,?_⟩
      · rw [mem_base]; simp only [total]; omega
      · simp only [lift6,List.mem_cons,List.not_mem_nil,or_false]
        right; right; left; simp only [Prod.mk.injEq]; omega
    · refine ⟨(z/3,x/3,y/3),?_,?_⟩
      · rw [mem_base]; simp only [total]; omega
      · simp only [lift6,List.mem_cons,List.not_mem_nil,or_false]
        right; right; right; left; simp only [Prod.mk.injEq]; omega
    · refine ⟨(y/3,z/3,x/3),?_,?_⟩
      · rw [mem_base]; simp only [total]; omega
      · simp only [lift6,List.mem_cons,List.not_mem_nil,or_false]
        right; right; right; right; left; simp only [Prod.mk.injEq]; omega
    · refine ⟨(z/3,y/3,x/3),?_,?_⟩
      · rw [mem_base]; simp only [total]; omega
      · simp only [lift6,List.mem_cons,List.not_mem_nil,or_false]
        right; right; right; right; right; simp only [Prod.mk.injEq]; omega

theorem lift6_flatMap_length (l : List Triple) : (l.flatMap lift6).length=6*l.length := by
  induction l with
  | nil => simp
  | cons v l ih => simp [List.flatMap_cons,lift6_len,ih,Nat.mul_add,Nat.add_comm]

theorem Rcount_boundedCount (m d : Nat) (hm : 2≤m) (hd3 : 3≤d) (hd : d%3=0) :
    Rcount m d = 6*boundedCount (d/3-1) (m/3) ((m-1)/3) ((m-2)/3) := by
  have hr := List.Pairwise.filter (R d) (nodup_triples m)
  have hp := (List.perm_ext_iff_of_nodup (lift6_base_nodup m d) hr).2
    (lift6_base_mem m d hm hd3 hd)
  have h := hp.length_eq
  rw [lift6_flatMap_length] at h
  exact h.symm

theorem Rcount_edge (m d : Nat) (h : m<2 ∨ d<3) : Rcount m d=0 := by
  unfold Rcount
  apply List.length_eq_zero_iff.mpr
  by_cases hn : (triples m).filter (R d)=[]
  · exact hn
  · obtain ⟨v,hv⟩ := List.exists_mem_of_ne_nil _ hn
    rw [mem_R] at hv
    rcases v with ⟨x,y,z⟩
    obtain ⟨hb,ht,hr⟩ := hv
    change x≤m ∧ y≤m ∧ z≤m at hb
    change x+y+z=d at ht
    change x%3≠y%3 ∧ x%3≠z%3 ∧ y%3≠z%3 at hr
    have hxy : x≠y := by intro he; exact hr.1 (congrArg (·%3) he)
    have hxz : x≠z := by intro he; exact hr.2.1 (congrArg (·%3) he)
    have hyz : y≠z := by intro he; exact hr.2.2 (congrArg (·%3) he)
    omega

-- The exact corrected count uses two bounded-composition counts, each computed
-- by the fixed eight-term formula above.
theorem Acount_closed (m d : Nat) (hd : d%3=0) :
    Acount m d + 3*(if m<2 ∨ d<3 then 0 else
      boundedCount (d/3-1) (m/3) ((m-1)/3) ((m-2)/3)) = boundedCount d m m m := by
  have h := corrected_count m d hd
  rw [Wcount_boundedCount] at h
  by_cases he : m<2 ∨ d<3
  · rw [Rcount_edge m d he] at h
    simp [he]; omega
  · have hm : 2≤m := by omega
    have hd3 : 3≤d := by omega
    rw [Rcount_boundedCount m d hm hd3 hd] at h
    simp [he]; omega

#print axioms lift6_nodup
#print axioms lift6_disjoint
#print axioms lift6_base_mem
#print axioms Rcount_boundedCount
#print axioms Rcount_edge
#print axioms Acount_closed
#print axioms incl_excl_list
#print axioms bounded_closed
#print axioms Wcount_boundedCount
#print axioms mem_tri
#print axioms tri_nodup
#print axioms twice_tri_len
#print axioms lowerCount_closed
#print axioms twice_lowerCount
end Guday139Closed
