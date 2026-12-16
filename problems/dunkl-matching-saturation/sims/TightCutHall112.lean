import Std

/-! Weighted tight-block Hall obstruction.  The hypotheses are the actual
    incidence/count consequences of disjoint maximal tight A-sets.  No
    field, numerical rank or native decision premise is used. -/
namespace TightCutHall112

set_option maxHeartbeats 3000000

private theorem sumAdd (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem sumLe (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp only [List.map_cons, List.sum_cons]
    omega

private theorem sumMul (xs : List α) (f : α → Nat) (k : Nat) :
    (xs.map (fun x => k * f x)).sum = k * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

private theorem sumSwap (xs : List α) (ys : List β) (f : α → β → Nat) :
    (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum =
    (xs.map (fun x => (ys.map (f x)).sum)).sum := by
  induction xs with
  | nil => simp [List.map_const', List.sum_replicate_nat]
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [sumAdd, ih]

structure Block where
  cost : Nat         -- number of rows of the maximal tight set
  touched : Nat      -- number among these rows neighboring Z
  zsize : Nat        -- size of intersection of the tight neighborhood with Z
  incident : Nat → Bool -- incidence with the Y vertices

def exc (b : Block) : Prop := b.touched < b.zsize
instance (b : Block) : Decidable (exc b) := inferInstanceAs (Decidable (b.touched < b.zsize))

def ecost (b : Block) : Nat := if exc b then b.cost else 0
def nload (b : Block) (v : Nat) : Nat := if exc b then 0 else if b.incident v then b.zsize else 0
def eload (b : Block) (v : Nat) : Nat := if exc b then if b.incident v then b.zsize else 0 else 0
def ycount (b : Block) (ys : List Nat) : Nat := (ys.map (fun v => if b.incident v then 1 else 0)).sum

def valid (d : Nat) (ys : List Nat) (b : Block) : Prop :=
    0 < b.cost ∧ b.touched ≤ b.cost ∧
    (b.touched < b.cost → b.zsize ≤ b.touched) ∧
    b.zsize + ycount b ys ≤ d + b.cost

-- The quadratic bound is exact for integer a,b with a+b <= d+1.
theorem pair_efficiency (a b d : Nat) (h : a+b ≤ d+1) :
    a*b ≤ (d+1)^2/4 := by
  apply (Nat.le_div_iff_mul_le (by decide : 0 < (4:Nat))).mpr
  have hsq := Nat.mul_self_le_mul_self h
  have h1 : 4*a*b ≤ (a+b)*(a+b) := by
    by_cases hab : a ≤ b
    · have h' : (b-a)* (b-a) + 4*a*b = (a+b)*(a+b) := by
        have hs : b-a+a = b := Nat.sub_add_cancel hab
        grind
      omega
    · have h' : (a-b)* (a-b) + 4*a*b = (a+b)*(a+b) := by
        have hs : a-b+b = a := Nat.sub_add_cancel (by omega : b ≤ a)
        grind
      omega
  calc
    a*b*4 = 4*a*b := by grind
    _ ≤ (a+b)*(a+b) := h1
    _ ≤ (d+1)^2 := by simpa [Nat.pow_two] using hsq

theorem exceptional_all_touched (d : Nat) (ys : List Nat) (b : Block)
    (h : valid d ys b) (he : exc b) : b.cost=b.touched := by
  unfold valid at h
  unfold exc at he
  by_cases hn : b.touched < b.cost
  · have := h.2.2.1 hn
    omega
  · omega

theorem exceptional_bound (d : Nat) (ys : List Nat) (b : Block) (h : valid d ys b) :
    (ys.map (eload b)).sum ≤ ((d+1)^2/4) * ecost b := by
  by_cases he : exc b
  · have hc := exceptional_all_touched d ys b h he
    have hz : b.cost < b.zsize := by unfold exc at he; omega
    let w := b.zsize-b.cost
    have hw : w+b.cost=b.zsize := Nat.sub_add_cancel (by omega)
    have hwb : w+ycount b ys ≤ d := by have := h.2.2.2; omega
    have hp := pair_efficiency (1+w) (ycount b ys) d (by omega)
    have hm : b.zsize ≤ b.cost * (1+w) := by
      have hm' := Nat.le_mul_of_pos_left w h.1
      rw [Nat.mul_add,Nat.mul_one]
      omega
    have hs : (ys.map (eload b)).sum = b.zsize * ycount b ys := by
      unfold eload ycount
      simp only [he, ite_true]
      rw [← sumMul]
      apply congrArg List.sum
      apply List.map_congr_left
      intro v _
      split <;> simp
    rw [hs, ecost, ite_eq_left he]
    calc
      b.zsize * ycount b ys ≤ (b.cost * (1+w)) * ycount b ys := Nat.mul_le_mul_right _ hm
      _ = b.cost * ((1+w)*ycount b ys) := Nat.mul_assoc ..
      _ ≤ b.cost * ((d+1)^2/4) := Nat.mul_le_mul_left _ hp
      _ = ((d+1)^2/4)*b.cost := Nat.mul_comm ..
  · have hh : eload b = fun _ => 0 := by funext v; simp [eload,he]
    rw [hh]
    simp [ecost,he,List.map_const',List.sum_replicate_nat]

theorem normal_and_cost (d : Nat) (ys : List Nat) (b : Block) (v : Nat)
    (h : valid d ys b) : nload b v + ecost b ≤ b.touched := by
  by_cases he : exc b
  · simp [nload,ecost,he,exceptional_all_touched d ys b h he]
  · unfold exc at he
    have hz : b.zsize ≤ b.touched := by omega
    simp only [nload,ecost,show ¬ exc b from he,ite_false,Nat.add_zero]
    split <;> omega

-- A cover of Z x Y by the tight neighborhoods supplies the pointwise hypothesis.
-- The conclusion counts the exceptional blocks' total row cost C explicitly.
theorem tight_cut_budget (d m r : Nat) (ys : List Nat) (bs : List Block)
    (hv : ∀ b ∈ bs, valid d ys b)
    (hrows : (bs.map Block.touched).sum ≤ r)
    (hcover : ∀ v ∈ ys, m ≤ (bs.map (fun b => if b.incident v then b.zsize else 0)).sum) :
    let C := (bs.map ecost).sum
    (m+C)*ys.length ≤ r*ys.length + ((d+1)^2/4)*C ∧ C ≤ r := by
  dsimp only
  let C := (bs.map ecost).sum
  have hpoint (v : Nat) : (bs.map (fun b => if b.incident v then b.zsize else 0)).sum =
      (bs.map (nload · v)).sum + (bs.map (eload · v)).sum := by
    rw [← sumAdd]
    apply congrArg List.sum
    apply List.map_congr_left
    intro b _
    by_cases he : exc b <;> simp [nload,eload,he]
  have hnc (v : Nat) : (bs.map (nload · v)).sum + C ≤ r := by
    have h := sumLe bs (fun b => nload b v + ecost b) Block.touched
      (fun b hb => normal_and_cost d ys b v (hv b hb))
    rw [sumAdd] at h
    omega
  have hC : C ≤ r := by have := hnc 0; omega
  have hloc : ∀ v ∈ ys, m+C ≤ r+(bs.map (eload · v)).sum := by
    intro v hmem
    have h := hcover v hmem
    rw [hpoint] at h
    have := hnc v
    omega
  have hs := sumLe ys (fun _ => m+C) (fun v => r+(bs.map (eload · v)).sum) hloc
  rw [sumAdd ys (fun _ => r) (fun v => (bs.map (eload · v)).sum), List.map_const', List.sum_replicate_nat, List.map_const', List.sum_replicate_nat, sumSwap bs ys eload] at hs
  have he := sumLe bs (fun b => (ys.map (eload b)).sum) (fun b => ((d+1)^2/4)*ecost b)
    (fun b hb => exceptional_bound d ys b (hv b hb))
  rw [sumMul] at he
  change (bs.map (fun b => (ys.map (eload b)).sum)).sum ≤ ((d+1)^2/4)*C at he
  change (m+C)*ys.length ≤ r*ys.length + ((d+1)^2/4)*C ∧ C ≤ r
  rw [Nat.mul_comm (m+C),Nat.mul_comm r ys.length]
  exact ⟨by omega,hC⟩

-- If the opposite cut has at least L vertices, no subset Z violates Hall.
theorem hall_large_side (L m r C y : Nat)
    (hy : 0 < y) (hL : L ≤ y) (hbudget : (m+C)*y ≤ r*y+L*C) : m ≤ r := by
  have h := Nat.mul_le_mul_right C hL
  rw [Nat.add_mul] at hbudget
  have hc : L*C ≤ C*y := by simpa [Nat.mul_comm] using h
  have hmr : m*y ≤ r*y := by omega
  exact Nat.le_of_mul_le_mul_right hmr hy

-- The smaller-side refinement used for residual d=7, y=15.
theorem hall_deficit_budget (L m r C y : Nat)
    (hC : C ≤ r) (hy : y ≤ L) (hr : r ≤ m)
    (hbudget : (m+C)*y ≤ r*y+L*C) : (m-r)*y ≤ (L-y)*r := by
  have hm := Nat.sub_add_cancel hr
  have hL := Nat.sub_add_cancel hy
  have h1 : m*y = (m-r)*y + r*y := by rw [← Nat.add_mul,hm]
  have h2 : L*C = (L-y)*C + y*C := by rw [← Nat.add_mul,hL]
  rw [Nat.add_mul,h1,h2] at hbudget
  have h3 := Nat.mul_le_mul_left (L-y) hC
  rw [Nat.mul_comm y C] at hbudget
  omega

-- Exact scaled partition-cost lower bounds for the only small cut checks.
def cost7 (a : Nat) : Nat := if a ≤ 7 then 420/(8-a) else 420

def uncapped28 (a : Nat) : Nat := if a ≤ 7 then 420/(8-a) else 420+15*(a-7)

def costTable (n : Nat) : Nat := ([0,60,70,84,105,140,168,189,210,245,273,294,315,350,378,399,420,455] : List Nat)[n]?.getD 0

theorem capped_table : ∀ a n : Fin 15, 0 < a.val → a.val ≤ n.val →
    costTable n.val ≤ costTable (n.val-a.val)+cost7 a.val := by decide +kernel

theorem uncapped_table : ∀ a n : Fin 18, 0 < a.val → a.val ≤ n.val →
    costTable n.val ≤ costTable (n.val-a.val)+uncapped28 a.val := by decide +kernel

private theorem partitionLower (cost tab : Nat → Nat) (N : Nat)
    (hzero : tab 0 = 0)
    (hstep : ∀ a n : Nat, 0<a → a≤n → n≤N → tab n≤tab (n-a)+cost a)
    (parts : List Nat) (hpos : ∀ a ∈ parts, 0<a) (hbound : parts.sum≤N) :
    tab parts.sum ≤ (parts.map cost).sum := by
  induction parts with
  | nil => simpa using Nat.le_of_eq hzero
  | cons a ps ih =>
    have ha := hpos a (by simp)
    have hps : ∀ b ∈ ps, 0<b := fun b hb => hpos b (by simp [hb])
    simp only [List.sum_cons] at hbound ⊢
    have hi := ih hps (by omega)
    have hs := hstep a (a+ps.sum) ha (by omega) hbound
    have he : a+ps.sum-a=ps.sum := by omega
    rw [he] at hs
    simp only [List.map_cons,List.sum_cons]
    omega

theorem capped_partition (parts : List Nat) (hpos : ∀ a ∈ parts, 0<a) (hb : parts.sum≤14) :
    costTable parts.sum≤(parts.map cost7).sum := by
  apply partitionLower cost7 costTable 14 (by decide) _ parts hpos hb
  intro a n ha han hn
  exact capped_table ⟨a,by omega⟩ ⟨n,by omega⟩ ha han

theorem uncapped_partition (parts : List Nat) (hpos : ∀ a ∈ parts, 0<a) (hb : parts.sum≤17) :
    costTable parts.sum≤(parts.map uncapped28).sum := by
  apply partitionLower uncapped28 costTable 17 (by decide) _ parts hpos hb
  intro a n ha han hn
  exact uncapped_table ⟨a,by omega⟩ ⟨n,by omega⟩ ha han

theorem cutoff_costs : costTable 7*16>420*7 ∧ costTable 14*8>420*7 ∧
    costTable 9*14>420*8 ∧ costTable 17*28>420*30 := by decide

theorem three_part_cap : ∀ c : Fin 9, 0<c.val → (7+c.val)^2/3≤21*c.val := by decide

theorem d7_large_cut (x y p : Nat) (hx : 17≤x) (hy : 17≤y)
    (hq : 50≤x+y) (hp : p+15≤x+y) : 16*p<x*y := by
  have h1 : (x-17)*(y-17)+17*(x+y)=x*y+289 := by
    have hxa := Nat.sub_add_cancel hx
    have hya := Nat.sub_add_cancel hy
    grind
  omega

theorem d7_medium_cut (x y p : Nat) (hx : 18≤x) (hy : 18≤y)
    (hq : 43≤x+y) (hp : p+15≤x+y) : 16*p<x*y := by
  have h1 : (x-18)*(y-18)+18*(x+y)=x*y+324 := by
    have hxa := Nat.sub_add_cancel hx
    have hya := Nat.sub_add_cancel hy
    grind
  omega

theorem d7_fifteen_deficit_impossible (m r C p : Nat)
    (hp : p≤34) (hr : r+9≤p) (hw : r+2≤m) (hc : C≤r)
    (hbudget : (m+C)*15≤r*15+16*C) : False := by omega

#print axioms pair_efficiency
#print axioms exceptional_all_touched
#print axioms exceptional_bound
#print axioms normal_and_cost
#print axioms tight_cut_budget
#print axioms hall_large_side
#print axioms hall_deficit_budget
#print axioms capped_partition
#print axioms uncapped_partition
#print axioms cutoff_costs
#print axioms three_part_cap
#print axioms d7_large_cut
#print axioms d7_medium_cut
#print axioms d7_fifteen_deficit_impossible

end TightCutHall112
