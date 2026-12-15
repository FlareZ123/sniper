import Lean

namespace CriticalResidual36

-- All quantities are integer-valued. a = h-r > 0, c = r * number of layers.
-- t is the number of crossing supports meeting a layer, d the sum of their
-- missing short-neighbor degrees, and l the integral number of lost local colors.
def charge (a r c t d : Int) : Int := a*r*t+(c-r)*d

theorem layer_charge (a r c l t d : Int)
    (ha : 0 < a) (hr : 0 < r) (hc : a+r < c)
        (hcap : d ≤ a*t) (hb : r*t+d ≤ r+(a+r)*l) :
    charge a r c t d ≤ a*r+a*c*l := by
  have hac : 0 ≤ a*c := Int.mul_nonneg (Int.le_of_lt ha) (by omega)
  have har : 0 < a*r := Int.mul_pos ha hr
  unfold charge
  by_cases htl : t ≤ l
  · have hm := Int.mul_le_mul_of_nonneg_left hcap (show 0 ≤ c-r by omega)
    calc
      a*r*t+(c-r)*d ≤ a*r*t+(c-r)*(a*t) := Int.add_le_add_left hm _
      _ = a*c*t := by grind
      _ ≤ a*c*l := Int.mul_le_mul_of_nonneg_left htl hac
      _ ≤ a*r+a*c*l := by omega
  · have htl' : l+1 ≤ t := by omega
    have hm := Int.mul_le_mul_of_nonneg_left htl' (Int.le_of_lt hr)
    have he : r*(l+1) = r*l+r := by grind
    have he' : (a+r)*l = a*l+r*l := by grind
    have hdl : d ≤ a*l := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left hb (Int.le_of_lt ha)
    have h2 := Int.mul_le_mul_of_nonneg_left hdl (show 0 ≤ c-(a+r) by omega)
    calc
      a*r*t+(c-r)*d = a*(r*t+d)+(c-(a+r))*d := by grind
      _ ≤ a*(r+(a+r)*l)+(c-(a+r))*(a*l) := Int.add_le_add h1 h2
      _ = a*r+a*c*l := by grind

theorem proper_support_strict (a r c m d : Int)
    (ha : 0 < a) (hr : 0 < r) (hc : r ≤ c)
    (hm : 2 ≤ m) (hd : a ≤ d) :
    a*c < charge a r c m d := by
  have har : 0 < a*r := Int.mul_pos ha hr
  have h1 := Int.mul_le_mul_of_nonneg_left hm (Int.le_of_lt har)
  have h2 := Int.mul_le_mul_of_nonneg_left hd (Int.sub_nonneg.mpr hc)
  unfold charge
  have he : a*r*2+(c-r)*a = a*c+a*r := by grind
  omega

theorem full_support_bound (a r c n d : Int)
    (hc : c = r*n) (hcr : r ≤ c) (hd : 0 ≤ d) :
    a*c ≤ charge a r c n d := by
  have h1 := Int.mul_nonneg (Int.sub_nonneg.mpr hcr) hd
  have he : a*r*n = a*c := by rw [hc]; grind
  unfold charge
  omega

theorem positive_loss_strict (a r c l t : Int)
    (ha : 0 < a) (hc : a+r < c) (hl : 0 < l)
    (hb : r*t ≤ r+(a+r)*l) :
    charge a r c t 0 < a*r+a*c*l := by
  have h1 := Int.mul_le_mul_of_nonneg_left hb (Int.le_of_lt ha)
  have hp := Int.mul_pos (Int.mul_pos ha (show 0 < c-(a+r) by omega)) hl
  have he : a*(r+(a+r)*l)+a*(c-(a+r))*l = a*r+a*c*l := by grind
  have he' : a*(r*t) = a*r*t := by grind
  unfold charge
  simp only [Int.mul_zero, Int.add_zero]
  omega

-- Summation infrastructure, with explicit elementwise equality recovery.
def total (xs : List α) (f : α → Int) : Int := (xs.map f).sum

@[simp] theorem total_nil (f : α → Int) : total [] f = 0 := rfl

@[simp] theorem total_cons (x : α) (xs : List α) (f : α → Int) :
    total (x::xs) f = f x + total xs f := rfl

theorem total_le (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : total xs f ≤ total xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [total_cons]
    exact Int.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem total_eq_pointwise (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) (he : total xs f = total xs g) :
    ∀ x ∈ xs, f x = g x := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hhead := h x (by simp)
    have htail : ∀ y ∈ xs, f y ≤ g y := fun y hy => h y (by simp [hy])
    have hsum := total_le xs f g htail
    simp only [total_cons] at he
    have hehead : f x = g x := by omega
    have hetail : total xs f = total xs g := by omega
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hehead
    · exact ih htail hetail y hy

theorem total_const (xs : List α) (c : Int) : total xs (fun _ => c) = c * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [total_cons, ih, List.length_cons, Int.natCast_succ]
    grind

theorem total_add (xs : List α) (f g : α → Int) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [total_cons, ih]; omega

theorem total_mul (xs : List α) (c : Int) (f : α → Int) :
    total xs (fun x => c * f x) = c * total xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [total_cons, ih, Int.mul_add]

theorem total_zero (xs : List α) (f : α → Int) (h : ∀ x ∈ xs, f x = 0) :
    total xs f = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [total_cons, h x (by simp), ih (fun y hy => h y (by simp [hy])), Int.zero_add]

-- Fubini for the two finite index lists: no probabilistic or floating point step.
theorem total_swap (xs : List α) (ys : List β) (f : α → β → Int) :
    total xs (fun x => total ys (f x)) = total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [total_const]
  | cons x xs ih =>
    simp only [total_cons, ih, total_add]

structure Row where
  size : Int
  deficit : Int

structure Layer where
  count : Int
  deficit : Int
  loss : Int

def GoodRow (a n : Int) (s : Row) : Prop :=
  2 ≤ s.size ∧ s.size ≤ n ∧ 0 ≤ s.deficit ∧
  (s.size < n → a ≤ s.deficit) ∧ (s.size = n → s.deficit = 0)

def GoodLayer (a r : Int) (s : Layer) : Prop :=
  0 ≤ s.count ∧ 0 ≤ s.deficit ∧ 0 ≤ s.loss ∧
  s.deficit ≤ a*s.count ∧ r*s.count+s.deficit ≤ r+(a+r)*s.loss

theorem row_bound (a r c n : Int) (ha : 0 < a) (hr : 0 < r)
    (hc : a+r < c) (hcn : c = r*n) (s : Row) (hs : GoodRow a n s) :
    a*c ≤ charge a r c s.size s.deficit := by
  by_cases hh : s.size = n
  · rw [hh]
    exact full_support_bound a r c n s.deficit hcn (by omega) hs.2.2.1
  · exact Int.le_of_lt (proper_support_strict a r c s.size s.deficit ha hr (by omega)
      hs.1 (hs.2.2.2.1 (by have := hs.2.1; omega)))

-- The exact critical-layer count, including rigidity of every extremizer.
-- The graph interpretation supplies GoodRow by edge connectivity, GoodLayer
-- by the minimum-degree size bound, and the two double-counting identities.
theorem critical_rigidity (a r c : Int) (rows : List Row) (layers : List Layer)
    (ha : 0 < a) (hr : 0 < r) (hc : a+r < c)
    (hcn : c = r * (layers.length : Int))
    (hrows : ∀ s ∈ rows, GoodRow a (layers.length : Int) s)
    (hlayers : ∀ s ∈ layers, GoodLayer a r s)
    (hcount : total rows Row.size = total layers Layer.count)
    (hdef : total rows Row.deficit = total layers Layer.deficit)
    :
    (rows.length : Int) ≤ 1+total layers Layer.loss ∧
    ((rows.length : Int) = 1+total layers Layer.loss →
      rows.length = 1 ∧
      (∀ s ∈ rows, s.size = (layers.length : Int) ∧ s.deficit = 0) ∧
      (∀ s ∈ layers, s.loss = 0)) := by
  let rf : Row → Int := fun s => charge a r c s.size s.deficit
  let lf : Layer → Int := fun s => charge a r c s.count s.deficit
  let lb : Layer → Int := fun s => a*r+a*c*s.loss
  have hrl : total rows rf = total layers lf := by
    dsimp [rf, lf, charge]
    rw [total_add, total_add, total_mul, total_mul, total_mul, total_mul, hcount, hdef]
  have hrb : ∀ s ∈ rows, a*c ≤ rf s := fun s hs =>
    row_bound a r c (layers.length : Int) ha hr hc hcn s (hrows s hs)
  have hlb : ∀ s ∈ layers, lf s ≤ lb s := by
    intro s hs
    have hh := hlayers s hs
    exact layer_charge a r c s.loss s.count s.deficit ha hr hc hh.2.2.2.1 hh.2.2.2.2
  have hlow := total_le rows (fun _ => a*c) rf hrb
  have hupp := total_le layers lf lb hlb
  have hls : total layers lb = a*c*(1+total layers Layer.loss) := by
    dsimp [lb]
    rw [total_add, total_const, total_mul]
    rw [hcn]
    grind
  have hrs : total rows (fun _ => a*c) = a*c*(rows.length : Int) := total_const rows _
  have hprod : a*c*(rows.length : Int) ≤ a*c*(1+total layers Layer.loss) := by
    omega
  have hac : 0 < a*c := Int.mul_pos ha (by omega)
  have hmain : (rows.length : Int) ≤ 1+total layers Layer.loss := by
    apply Classical.byContradiction
    intro hn
    have hlt : 1+total layers Layer.loss < (rows.length : Int) := by omega
    have hh := Int.mul_lt_mul_of_pos_left hlt hac
    omega
  refine ⟨hmain, ?_⟩
  intro he
  have hp : a*c*(rows.length : Int) = a*c*(1+total layers Layer.loss) := by rw [he]
  have her : total rows (fun _ => a*c) = total rows rf := by omega
  have hel : total layers lf = total layers lb := by omega
  have hallr := total_eq_pointwise rows (fun _ => a*c) rf hrb her
  have halll := total_eq_pointwise layers lf lb hlb hel
  have hwhole : ∀ s ∈ rows, s.size = (layers.length : Int) ∧ s.deficit = 0 := by
    intro s hs
    have hh := hrows s hs
    have hrc := hallr s hs
    have heq : s.size = (layers.length : Int) := by
      apply Classical.byContradiction
      intro hn
      have hlt : s.size < (layers.length : Int) := by have := hh.2.1; omega
      have hstrict := proper_support_strict a r c s.size s.deficit ha hr (by omega) hh.1 (hh.2.2.2.1 hlt)
      change a*c = charge a r c s.size s.deficit at hrc
      omega
    exact ⟨heq, hh.2.2.2.2 heq⟩
  have hzr := total_zero rows Row.deficit (fun s hs => (hwhole s hs).2)
  have hzl : total layers Layer.deficit = 0 := by omega
  have hzc : total layers (fun _ => (0 : Int)) = 0 := by simp [total_const]
  have hdz : ∀ s ∈ layers, s.deficit = 0 := by
    have heq := total_eq_pointwise layers (fun _ => (0 : Int)) Layer.deficit
      (fun s hs => (hlayers s hs).2.1) (by omega)
    exact fun s hs => (heq s hs).symm
  have hnoloss : ∀ s ∈ layers, s.loss = 0 := by
    intro s hs
    have hh := hlayers s hs
    have hd := hdz s hs
    have hle := hh.2.2.2.2
    have hl0 := hh.2.2.1
    have hcl := halll s hs
    change charge a r c s.count s.deficit = a*r+a*c*s.loss at hcl
    apply Classical.byContradiction
    intro hn
    have hpos : 0 < s.loss := by omega
    have hstrict := positive_loss_strict a r c s.loss s.count ha hc hpos (by omega)
    rw [hd] at hcl
    omega
  have hsum := total_zero layers Layer.loss hnoloss
  exact ⟨by omega, hwhole, hnoloss⟩

-- Translate a concrete finite incidence matrix to the row/column statistics.
-- An absent incidence is none; a present incidence records its missing degree.
def hit : Option Nat → Int
  | none => 0
  | some _ => 1

def missing : Option Nat → Int
  | none => 0
  | some d => d

theorem total_map (xs : List α) (f : α → β) (g : β → Int) :
    total (xs.map f) g = total xs (fun x => g (f x)) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, total_cons, ih]

def rowOf (ys : List β) (inc : α → β → Option Nat) (x : α) : Row :=
  ⟨total ys (fun y => hit (inc x y)), total ys (fun y => missing (inc x y))⟩

def layerOf (xs : List α) (inc : α → β → Option Nat) (loss : β → Int) (y : β) : Layer :=
  ⟨total xs (fun x => hit (inc x y)), total xs (fun x => missing (inc x y)), loss y⟩

theorem incidence_rigidity (xs : List α) (ys : List β) (inc : α → β → Option Nat)
    (loss : β → Int) (a r c : Int)
    (ha : 0 < a) (hr : 0 < r) (hc : a+r < c)
    (hcn : c = r * (ys.length : Int))
    (hrows : ∀ x ∈ xs, GoodRow a (ys.length : Int) (rowOf ys inc x))
    (hlayers : ∀ y ∈ ys, GoodLayer a r (layerOf xs inc loss y)) :
    (xs.length : Int) ≤ 1+total ys loss ∧
    ((xs.length : Int) = 1+total ys loss →
      xs.length = 1 ∧
      (∀ x ∈ xs, (rowOf ys inc x).size = (ys.length : Int) ∧ (rowOf ys inc x).deficit = 0) ∧
      (∀ y ∈ ys, loss y = 0)) := by
  let rs := xs.map (rowOf ys inc)
  let ls := ys.map (layerOf xs inc loss)
  have hrr : ∀ s ∈ rs, GoodRow a (ls.length : Int) s := by
    intro s hs
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hs
    simpa [ls] using hrows x hx
  have hll : ∀ s ∈ ls, GoodLayer a r s := by
    intro s hs
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hs
    exact hlayers y hy
  have hcnt : total rs Row.size = total ls Layer.count := by
    dsimp [rs, ls]
    rw [total_map, total_map]
    exact total_swap xs ys (fun x y => hit (inc x y))
  have hdef : total rs Row.deficit = total ls Layer.deficit := by
    dsimp [rs, ls]
    rw [total_map, total_map]
    exact total_swap xs ys (fun x y => missing (inc x y))
  have hh := critical_rigidity a r c rs ls ha hr hc (by simpa [ls] using hcn) hrr hll hcnt hdef
  have hlo : total ls Layer.loss = total ys loss := by simp [ls, total_map, layerOf]
  have hxlen : rs.length = xs.length := by simp [rs]
  have hylen : ls.length = ys.length := by simp [ls]
  rw [hlo, hxlen, hylen] at hh
  refine ⟨hh.1, ?_⟩
  intro he
  obtain ⟨hlen, hr, hl⟩ := hh.2 he
  refine ⟨hlen, ?_, ?_⟩
  · intro x hx
    exact hr _ (List.mem_map.mpr ⟨x, hx, rfl⟩)
  · intro y hy
    exact hl _ (List.mem_map.mpr ⟨y, hy, rfl⟩)

#print axioms layer_charge
#print axioms proper_support_strict
#print axioms full_support_bound
#print axioms positive_loss_strict
#print axioms total_swap
#print axioms critical_rigidity
#print axioms incidence_rigidity

end CriticalResidual36
