import Std
set_option warningAsError true
open Lean.Grind
namespace MinimalRF69

abbrev Vec (n : Nat) := Fin n → Int
def NN {n : Nat} (x : Vec n) : Prop := ∀ i, 0 ≤ x i
def add {n : Nat} (x y : Vec n) : Vec n := fun i => x i+y i
def sub {n : Nat} (x y : Vec n) : Vec n := fun i => x i-y i
def unit {n : Nat} (i : Fin n) : Vec n := fun j => if j=i then 1 else 0
def zero (n : Nat) : Vec n := fun _ => 0

def deg : {n : Nat} → Vec n → Vec n → Int
  | 0, _, _ => 0
  | n+1, g, x => g 0 * x 0 + deg (n := n) (fun i => g i.succ) (fun i => x i.succ)

theorem deg_add {n : Nat} (g x y : Vec n) :
    deg g (add x y)=deg g x+deg g y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [deg, add]
    have he := ih (fun i => g i.succ) (fun i => x i.succ) (fun i => y i.succ)
    change deg (fun i : Fin n => g i.succ) (fun i => x i.succ + y i.succ) = _ at he
    rw [he]
    grind

theorem deg_sub {n : Nat} (g x y : Vec n) :
    deg g (sub x y)=deg g x-deg g y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [deg, sub]
    have he := ih (fun i => g i.succ) (fun i => x i.succ) (fun i => y i.succ)
    change deg (fun i : Fin n => g i.succ) (fun i => x i.succ - y i.succ) = _ at he
    rw [he]
    grind

theorem deg_zero {n : Nat} (g : Vec n) : deg g (zero n)=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [deg, zero]
    have he := ih (fun i => g i.succ)
    change deg (fun i : Fin n => g i.succ) (fun _ => 0) = 0 at he
    rw [he]
    grind

theorem deg_unit {n : Nat} (g : Vec n) (i : Fin n) : deg g (unit i)=g i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · have he := deg_zero (fun k : Fin n => g k.succ)
      simp [deg,unit,Fin.succ_ne_zero]
      change deg (fun i : Fin n => g i.succ) (fun _ => 0) = 0 at he
      rw [he]; omega
    · have hz : (0 : Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp [deg,unit,hz,Fin.succ_inj]
      exact ih (fun k => g k.succ) j

theorem deg_nonneg {n : Nat} (g x : Vec n) (hg : NN g) (hx : NN x) : 0 ≤ deg g x := by
  induction n with
  | zero => simp [deg]
  | succ n ih =>
    simp only [deg]
    have ha := Int.mul_nonneg (hg 0) (hx 0)
    have hb := ih (fun i => g i.succ) (fun i => x i.succ) (fun i => hg i.succ) (fun i => hx i.succ)
    omega

theorem nn_add {n : Nat} {x y : Vec n} (hx : NN x) (hy : NN y) : NN (add x y) := by
  intro i
  unfold add
  have h1 := hx i
  have h2 := hy i
  omega

theorem nn_unit {n : Nat} (i : Fin n) : NN (unit i) := by
  intro j
  unfold unit
  split <;> decide

theorem nn_remove {n : Nat} {x : Vec n} {i : Fin n} (hx : NN x) (hi : 0 < x i) : NN (sub x (unit i)) := by
  intro j
  simp only [sub,unit]
  split
  next he => subst j; omega
  next _ => have h := hx j; omega

theorem remove_add {n : Nat} (x : Vec n) (i : Fin n) : add (sub x (unit i)) (unit i)=x := by
  funext j
  simp only [add,sub]
  omega

theorem add_assoc {n : Nat} (x y z : Vec n) : add (add x y) z=add x (add y z) := by
  funext i; simp only [add]; omega

theorem add_zero {n : Nat} (x : Vec n) : add x (zero n)=x := by
  funext i; simp only [add,zero]; omega

def S {n : Nat} (g : Vec n) (b : Int) : Prop := ∃ x : Vec n, NN x ∧ deg g x=b

theorem S_zero {n : Nat} (g : Vec n) : S g 0 := by
  exact ⟨zero n, (fun _ => by simp [zero]), deg_zero g⟩

theorem S_gen {n : Nat} (g : Vec n) (i : Fin n) : S g (g i) :=
  ⟨unit i, nn_unit i, deg_unit g i⟩

theorem S_add {n : Nat} {g : Vec n} {a b : Int} (ha : S g a) (hb : S g b) : S g (a+b) := by
  obtain ⟨x,hx,hxa⟩ := ha
  obtain ⟨y,hy,hyb⟩ := hb
  exact ⟨add x y, nn_add hx hy, by rw [deg_add,hxa,hyb]⟩

def PF {n : Nat} (g : Vec n) (p : Int) : Prop :=
  ¬S g p ∧ ∀ s, 0 < s → S g s → S g (p+s)

theorem bounded_max (P : Int → Prop) (C : Int) (hbound : ∀ a, P a → a ≤ C)
    (hex : ∃ a, P a) : ∃ a, P a ∧ ∀ b, P b → b ≤ a := by
  obtain ⟨a,ha⟩ := hex
  have H (k : Nat) : ∀ a, P a → (C-a).toNat=k → ∃ a, P a ∧ ∀ b, P b → b ≤ a := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro a ha he
      by_cases hm : ∀ b, P b → b ≤ a
      · exact ⟨a,ha,hm⟩
      · have hbex : ∃ b, P b ∧ a < b := by
          by_cases h : ∃ b, P b ∧ a < b
          · exact h
          · exfalso; apply hm; intro b hb
            by_cases hc : b ≤ a
            · exact hc
            · exact False.elim (h ⟨b,hb,by omega⟩)
        obtain ⟨b,hb,hab⟩ := hbex
        have haC := hbound a ha
        have hbC := hbound b hb
        have hlt : (C-b).toNat < k := by omega
        exact ih (C-b).toNat hlt b hb rfl
  exact H (C-a).toNat a ha rfl

theorem extend_gap {n : Nat} (g : Vec n) (C q : Int)
    (hcof : ∀ b, C ≤ b → S g b) (hq : ¬S g q) :
    ∃ p, PF g p ∧ S g (p-q) := by
  let P : Int → Prop := fun p => ¬S g p ∧ S g (p-q)
  have hbound : ∀ a, P a → a ≤ C := by
    intro a ha
    by_cases h : C ≤ a
    · exact False.elim (ha.1 (hcof a h))
    · omega
  have hzero : S g (q-q) := by simp only [Int.sub_self]; exact S_zero g
  obtain ⟨p,hp,hm⟩ := bounded_max P C hbound ⟨q,hq,hzero⟩
  refine ⟨p,⟨hp.1,?_⟩,hp.2⟩
  intro s hs hsS
  by_cases h : S g (p+s)
  · exact h
  · have hs' := S_add hp.2 hsS
    have he : p+s-q=p-q+s := by omega
    have hp' : P (p+s) := ⟨h,by rw [he]; exact hs'⟩
    have hc := hm _ hp'
    omega

def Disjoint {n : Nat} (u v : Vec n) : Prop := ∀ i, u i=0 ∨ v i=0

def RFRow {n : Nat} (g : Vec n) (p : Int) (i : Fin n) (r : Vec n) : Prop :=
  r i = -1 ∧ (∀ j, j ≠ i → 0 ≤ r j) ∧ deg g r=p

def RFMatrix {n : Nat} (g : Vec n) (p : Int) (R : Fin n → Vec n) : Prop :=
  ∀ i, RFRow g p i (R i)

def Witness {n : Nat} (g u v : Vec n) (p : Int) (i j : Fin n) : Prop :=
  PF g p ∧ i ≠ j ∧ ∃ R : Fin n → Vec n, RFMatrix g p R ∧ sub (R i) (R j) = sub u v

def row {n : Nat} (u w : Vec n) (i j : Fin n) : Vec n := add (sub (sub u (unit i)) (unit j)) w

theorem row_deg {n : Nat} (g u w : Vec n) (i j : Fin n) :
    deg g (row u w i j)=deg g u-g i-g j+deg g w := by
  unfold row; rw [deg_add,deg_sub,deg_sub,deg_unit,deg_unit]

theorem row_good {n : Nat} (g u w : Vec n) (p : Int) (i j : Fin n)
    (hij : i ≠ j) (hu : NN u) (hw : NN w) (hui : u i=0) (huj : 0 < u j)
    (hwi : w i=0) (hwj : w j=0) (hd : deg g u-g i-g j+deg g w=p) :
    RFRow g p i (row u w i j) := by
  refine ⟨?_,?_,?_⟩
  · simp [row, add, sub, unit, hij, hui, hwi]
  · intro k hk
    by_cases hkj : k=j
    · subst k
      simp [row,add,sub,unit,hk,hwj]
      omega
    · simp [row,add,sub,unit,hk,hkj]
      have h1 := hu k
      have h2 := hw k
      omega
  · rw [row_deg]; exact hd

theorem row_swap {n : Nat} (u w : Vec n) (i j : Fin n) : row u w i j=row u w j i := by
  funext k; simp only [row,add,sub]; omega

theorem row_diff {n : Nat} (u v w : Vec n) (i j : Fin n) :
    sub (row u w i j) (row v w i j)=sub u v := by
  funext k; simp only [row,add,sub]; omega

theorem exists_rfrow {n : Nat} (g : Vec n) (p : Int) (hp : PF g p) (i : Fin n)
    (hg : 0 < g i) : ∃ r, RFRow g p i r := by
  obtain ⟨z,hz,hd⟩ := hp.2 (g i) hg (S_gen g i)
  have hzi : z i=0 := by
    by_cases h : 0 < z i
    · have hnn := nn_remove hz h
      have hp' : S g p := ⟨sub z (unit i),hnn,by rw [deg_sub,deg_unit,hd]; omega⟩
      exact False.elim (hp.1 hp')
    · have h0 := hz i; omega
  refine ⟨sub z (unit i), ?_,?_,?_⟩
  · simp [sub,unit,hzi]
  · intro j hj; simpa [sub,unit,hj] using hz j
  · rw [deg_sub,deg_unit,hd]; omega

theorem cross_gap_add {n : Nat} (g u v : Vec n) (i j : Fin n)
    (hu : NN u) (hv : NN v) (hd : deg g u=deg g v)
    (hui : 0 < v i) (huj : 0 < u j) :
    S g (deg g u-g i-g j+g i) ∧ S g (deg g u-g i-g j+g j) := by
  constructor
  · exact ⟨sub u (unit j),nn_remove hu huj,by rw [deg_sub,deg_unit]; omega⟩
  · exact ⟨sub v (unit i),nn_remove hv hui,by rw [deg_sub,deg_unit,←hd]; omega⟩

theorem witness_sufficient {n : Nat} (g u v : Vec n) (p : Int) (i j : Fin n)
    (hg : ∀ k, 0 < g k) (hu : NN u) (hv : NN v) (hdis : Disjoint u v)
    (hd : deg g u=deg g v) (hvi : 0 < v i) (huj : 0 < u j)
    (hp : PF g p) (hs : S g (p-(deg g u-g i-g j))) : Witness g u v p i j := by
  have hui : u i=0 := by rcases hdis i with h|h; exact h; omega
  have hvj : v j=0 := by rcases hdis j with h|h; omega; exact h
  have hij : i ≠ j := by intro h; subst j; omega
  obtain ⟨w,hw,hwd⟩ := hs
  have hadd := cross_gap_add g u v i j hu hv hd hvi huj
  have hwi : w i=0 := by
    by_cases h : 0 < w i
    · have ha : S g (deg g u-g i-g j+g i) := hadd.1
      have hb : S g (deg g w-g i) := ⟨sub w (unit i),nn_remove hw h,by rw [deg_sub,deg_unit]⟩
      have hh := S_add ha hb
      have he : deg g u-g i-g j+g i+(deg g w-g i)=p := by omega
      rw [he] at hh
      exact False.elim (hp.1 hh)
    · have h0 := hw i; omega
  have hwj : w j=0 := by
    by_cases h : 0 < w j
    · have ha : S g (deg g u-g i-g j+g j) := hadd.2
      have hb : S g (deg g w-g j) := ⟨sub w (unit j),nn_remove hw h,by rw [deg_sub,deg_unit]⟩
      have hh := S_add ha hb
      have he : deg g u-g i-g j+g j+(deg g w-g j)=p := by omega
      rw [he] at hh
      exact False.elim (hp.1 hh)
    · have h0 := hw j; omega
  have hri : RFRow g p i (row u w i j) := row_good g u w p i j hij hu hw hui huj hwi hwj (by omega)
  have hrj : RFRow g p j (row v w i j) := by
    rw [row_swap v w i j]
    exact row_good g v w p j i (Ne.symm hij) hv hw hvj hvi hwj hwi (by omega)
  let R : Fin n → Vec n := fun k => if k=i then row u w i j else if k=j then row v w i j else Classical.choose (exists_rfrow g p hp k (hg k))
  have hRi : R i=row u w i j := by simp [R]
  have hRj : R j=row v w i j := by simp [R,Ne.symm hij]
  have hR : RFMatrix g p R := by
    intro k
    by_cases hki : k=i
    · subst k; rw [hRi]; exact hri
    · by_cases hkj : k=j
      · subst k; rw [hRj]; exact hrj
      · simp [R,hki,hkj]
        exact Classical.choose_spec (exists_rfrow g p hp k (hg k))
  refine ⟨hp,hij,R,hR,?_⟩
  rw [hRi,hRj,row_diff]

theorem witness_necessary {n : Nat} (g u v : Vec n) (p : Int) (i j : Fin n)
    (hu : NN u) (hv : NN v) (hdis : Disjoint u v)
    (h : Witness g u v p i j) :
    0 < v i ∧ 0 < u j ∧ S g (p-(deg g u-g i-g j)) := by
  obtain ⟨hp,hij,R,hR,he⟩ := h
  have hri := hR i
  have hrj := hR j
  have hi := congrFun he i
  have hj := congrFun he j
  change R i i-R j i=u i-v i at hi
  change R i j-R j j=u j-v j at hj
  have hir := hri.1
  have hjr := hrj.1
  have hji := hrj.2.1 i hij
  have hij' := hri.2.1 j (Ne.symm hij)
  have hvi : 0 < v i := by have h0 := hu i; omega
  have huj : 0 < u j := by have h0 := hv j; omega
  have hui : u i=0 := by rcases hdis i with h|h; exact h; omega
  have hvj : v j=0 := by rcases hdis j with h|h; omega; exact h
  let w := add (add (sub (R i) u) (unit i)) (unit j)
  have hwi : w i=0 := by simp [w,add,sub,unit,hij,hir,hui]
  have hwj : w j=0 := by simp [w,add,sub,unit,Ne.symm hij]; omega
  have hw : NN w := by
    intro k
    by_cases hki : k=i
    · subst k; rw [hwi]; decide
    · by_cases hkj : k=j
      · subst k; rw [hwj]; decide
      · have hk := congrFun he k
        change R i k-R j k=u k-v k at hk
        have ha := hri.2.1 k hki
        have hb := hrj.2.1 k hkj
        simp [w,add,sub,unit,hki,hkj]
        rcases hdis k with h|h <;> omega
  have hwd : deg g w=p-(deg g u-g i-g j) := by
    unfold w
    rw [deg_add,deg_add,deg_sub,deg_unit,deg_unit,hri.2.2]
    omega
  exact ⟨hvi,huj,w,hw,hwd⟩

theorem witness_iff {n : Nat} (g u v : Vec n) (p : Int) (i j : Fin n)
    (hg : ∀ k, 0 < g k) (hu : NN u) (hv : NN v) (hdis : Disjoint u v)
    (hd : deg g u=deg g v) : Witness g u v p i j ↔
    PF g p ∧ 0 < v i ∧ 0 < u j ∧ S g (p-(deg g u-g i-g j)) := by
  constructor
  · intro h; exact ⟨h.1,witness_necessary g u v p i j hu hv hdis h⟩
  · intro h; exact witness_sufficient g u v p i j hg hu hv hdis hd h.2.1 h.2.2.1 h.1 h.2.2.2

theorem rf_iff_gap {n : Nat} (g u v : Vec n) (C : Int)
    (hcof : ∀ b, C ≤ b → S g b) (hg : ∀ k, 0 < g k)
    (hu : NN u) (hv : NN v) (hdis : Disjoint u v) (hd : deg g u=deg g v) :
    (∃ p i j, Witness g u v p i j) ↔
    ∃ i j, 0 < v i ∧ 0 < u j ∧ ¬S g (deg g u-g i-g j) := by
  constructor
  · intro h; obtain ⟨p,i,j,hw⟩ := h
    have H := (witness_iff g u v p i j hg hu hv hdis hd).mp hw
    refine ⟨i,j,H.2.1,H.2.2.1,?_⟩
    intro hq
    have hh := S_add hq H.2.2.2
    have he : deg g u-g i-g j+(p-(deg g u-g i-g j))=p := by omega
    rw [he] at hh
    exact H.1.1 hh
  · intro h; obtain ⟨i,j,hvi,huj,hq⟩ := h
    obtain ⟨p,hp,hs⟩ := extend_gap g C (deg g u-g i-g j) hcof hq
    exact ⟨p,i,j,witness_sufficient g u v p i j hg hu hv hdis hd hvi huj hp hs⟩

abbrev Rel (n : Nat) := Vec n → Vec n → Prop

-- Exactly the generated congruence on nonnegative integral factorizations:
-- generator applications have nonnegative context, and paths close under
-- reflexivity, symmetry and transitivity.
inductive Path {n : Nat} (P : Rel n) : Vec n → Vec n → Prop where
  | refl (a : Vec n) : Path P a a
  | gen (a b c : Vec n) : P a b → NN c → Path P (add a c) (add b c)
  | symm {a b : Vec n} : Path P a b → Path P b a
  | trans {a b c : Vec n} : Path P a b → Path P b c → Path P a c

def Valid {n : Nat} (g : Vec n) (P : Rel n) : Prop :=
  ∀ a b, P a b → NN a ∧ NN b ∧ deg g a=deg g b

def Presents {n : Nat} (g : Vec n) (P : Rel n) : Prop :=
  Valid g P ∧ ∀ a b, NN a → NN b → deg g a=deg g b → Path P a b

def removeRel {n : Nat} (P : Rel n) (u v : Vec n) : Rel n :=
  fun a b => P a b ∧ ¬(a=u ∧ b=v)

def Minimal {n : Nat} (g : Vec n) (P : Rel n) : Prop :=
  Presents g P ∧ ∀ u v, P u v → ¬Presents g (removeRel P u v)

theorem path_lift {n : Nat} {P : Rel n} {a b : Vec n} (h : Path P a b)
    (c : Vec n) (hc : NN c) : Path P (add a c) (add b c) := by
  induction h with
  | refl a => exact .refl _
  | gen a b d hab hd =>
    rw [add_assoc,add_assoc]
    exact .gen a b (add d c) hab (nn_add hd hc)
  | symm h ih => exact .symm ih
  | trans h1 h2 ih1 ih2 => exact .trans ih1 ih2

theorem path_generator {n : Nat} {P : Rel n} {a b : Vec n} (h : P a b) : Path P a b := by
  have hz : NN (zero n) := fun _ => by simp [zero]
  have he := Path.gen a b (zero n) h hz
  rwa [add_zero,add_zero] at he

theorem path_substitute {n : Nat} {P Q : Rel n} (hsub : ∀ a b, P a b → Path Q a b)
    {a b : Vec n} (h : Path P a b) : Path Q a b := by
  induction h with
  | refl a => exact .refl _
  | gen a b c hab hc => exact path_lift (hsub a b hab) c hc
  | symm h ih => exact .symm ih
  | trans h1 h2 ih1 ih2 => exact .trans ih1 ih2

theorem essential {n : Nat} (g : Vec n) (P : Rel n) (u v : Vec n)
    (hmin : Minimal g P) (huv : P u v) : ¬Path (removeRel P u v) u v := by
  intro hpath
  apply hmin.2 u v huv
  refine ⟨?_,?_⟩
  · intro a b h; exact hmin.1.1 a b h.1
  · intro a b ha hb hd
    apply path_substitute (P := P)
    · intro x y hxy
      by_cases he : x=u ∧ y=v
      · obtain ⟨hx,hy⟩ := he; subst x; subst y; exact hpath
      · exact path_generator (P := removeRel P u v) ⟨hxy,he⟩
    · exact hmin.1.2 a b ha hb hd

theorem path_degree {n : Nat} {g : Vec n} {P : Rel n} (hvalid : Valid g P)
    {a b : Vec n} (h : Path P a b) : deg g a=deg g b := by
  induction h with
  | refl a => rfl
  | gen a b c hab hc =>
    rw [deg_add,deg_add,(hvalid a b hab).2.2]
  | symm h ih => exact ih.symm
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem path_below {n : Nat} {g : Vec n} {P : Rel n} (hvalid : Valid g P)
    (hg : NN g) (u v : Vec n) {a b : Vec n} (h : Path P a b)
    (hsmall : deg g a < deg g u) : Path (removeRel P u v) a b := by
  induction h with
  | refl a => exact .refl _
  | gen a b c hab hc =>
    apply Path.gen a b c _ hc
    refine ⟨hab,?_⟩
    intro he
    obtain ⟨ha,hb⟩ := he
    subst a; subst b
    rw [deg_add] at hsmall
    have hnn := deg_nonneg g c hg hc
    omega
  | symm h ih =>
    have he := path_degree hvalid h
    exact .symm (ih (by omega))
  | trans h1 h2 ih1 ih2 =>
    have he := path_degree hvalid h1
    exact .trans (ih1 hsmall) (ih2 (by omega))

theorem share_below_path {n : Nat} (g : Vec n) (P : Rel n) (u v a b : Vec n) (i : Fin n)
    (hP : Presents g P) (hg : ∀ i, 0 < g i) (ha : NN a) (hb : NN b)
    (hda : deg g a=deg g u) (hdb : deg g b=deg g u)
    (hai : 0 < a i) (hbi : 0 < b i) : Path (removeRel P u v) a b := by
  have he : deg g (sub a (unit i))=deg g (sub b (unit i)) := by
    rw [deg_sub,deg_sub,deg_unit,hda,hdb]
  have h := hP.2 _ _ (nn_remove ha hai) (nn_remove hb hbi) he
  have hsmall : deg g (sub a (unit i)) < deg g u := by
    rw [deg_sub,deg_unit,hda]; have hpos := hg i; omega
  have hl := path_below hP.1 (fun k => Int.le_of_lt (hg k)) u v h hsmall
  have hp := path_lift hl (unit i) (nn_unit i)
  rwa [remove_add,remove_add] at hp

theorem minimal_disjoint {n : Nat} (g : Vec n) (P : Rel n) (u v : Vec n)
    (hg : ∀ i, 0 < g i) (hmin : Minimal g P) (huv : P u v) : Disjoint u v := by
  have h := hmin.1.1 u v huv
  have hess := essential g P u v hmin huv
  intro i
  by_cases hu : u i=0
  · exact Or.inl hu
  · by_cases hv : v i=0
    · exact Or.inr hv
    · exfalso; apply hess
      have ha := h.1 i; have hb := h.2.1 i
      exact share_below_path g P u v u v i hmin.1 hg h.1 h.2.1 rfl h.2.2.symm (by omega) (by omega)

theorem minimal_cross_gap {n : Nat} (g : Vec n) (P : Rel n) (u v : Vec n) (i j : Fin n)
    (hg : ∀ i, 0 < g i) (hmin : Minimal g P) (huv : P u v)
    (hvi : 0 < v i) (huj : 0 < u j) : ¬S g (deg g u-g i-g j) := by
  intro hS
  obtain ⟨z,hz,hzd⟩ := hS
  let w := add (add z (unit i)) (unit j)
  have hwn : NN w := nn_add (nn_add hz (nn_unit i)) (nn_unit j)
  have hwd : deg g w=deg g u := by
    unfold w; rw [deg_add,deg_add,deg_unit,deg_unit,hzd]; omega
  have hwi : 0 < w i := by
    have h0 := hz i
    have h1 := nn_unit j i
    simp [w,add,unit] at *
    omega
  have hwj : 0 < w j := by
    have h0 := hz j
    have h1 := nn_unit i j
    simp [w,add,unit] at *
    omega
  have h := hmin.1.1 u v huv
  have h1 := share_below_path g P u v u w j hmin.1 hg h.1 hwn rfl hwd huj hwj
  have h2 := share_below_path g P u v w v i hmin.1 hg hwn h.2.1 hwd h.2.2.symm hwi hvi
  exact essential g P u v hmin huv (.trans h1 h2)

theorem deg_positive_of_coord {n : Nat} (g x : Vec n) (i : Fin n)
    (hg : ∀ i, 0 < g i) (hx : NN x) (hi : 0 < x i) : 0 < deg g x := by
  have he := deg_sub g x (unit i)
  rw [deg_unit] at he
  have hnn := deg_nonneg g (sub x (unit i)) (fun k => Int.le_of_lt (hg k)) (nn_remove hx hi)
  have hgi := hg i
  omega

theorem zero_of_no_positive {n : Nat} (x : Vec n) (hx : NN x)
    (h : ¬∃ i, 0 < x i) : x=zero n := by
  funext i
  have hi := hx i
  have hj : ¬0 < x i := fun hpos => h ⟨i,hpos⟩
  unfold zero; omega

theorem minimal_nonzero {n : Nat} (g : Vec n) (P : Rel n) (u v : Vec n)
    (hg : ∀ i, 0 < g i) (hmin : Minimal g P) (huv : P u v) :
    (∃ i, 0 < v i) ∧ (∃ j, 0 < u j) := by
  have h := hmin.1.1 u v huv
  have hn : u ≠ v := by
    intro he; subst v
    exact essential g P u u hmin huv (.refl u)
  constructor
  · by_cases he : ∃ i, 0 < v i
    · exact he
    · have hv := zero_of_no_positive v h.2.1 he
      have hzero : deg g u=0 := by rw [h.2.2,hv,deg_zero]
      have hu : u=zero n := by
        apply zero_of_no_positive u h.1
        intro hp; obtain ⟨i,hi⟩ := hp
        have hpos := deg_positive_of_coord g u i hg h.1 hi
        omega
      exact False.elim (hn (hu.trans hv.symm))
  · by_cases he : ∃ j, 0 < u j
    · exact he
    · have hu := zero_of_no_positive u h.1 he
      have hzero : deg g v=0 := by rw [←h.2.2,hu,deg_zero]
      have hv : v=zero n := by
        apply zero_of_no_positive v h.2.1
        intro hp; obtain ⟨i,hi⟩ := hp
        have hpos := deg_positive_of_coord g v i hg h.2.1 hi
        omega
      exact False.elim (hn (hu.trans hv.symm))

-- Literal Problem 26, with the original congruence, PF and RF definitions.
theorem all_minimal_rf {n : Nat} (g : Vec n) (P : Rel n) (C : Int)
    (hcof : ∀ b, C ≤ b → S g b) (hg : ∀ k, 0 < g k) (hmin : Minimal g P)
    (u v : Vec n) (huv : P u v) : Disjoint u v ∧ ∃ p i j, Witness g u v p i j := by
  have h := hmin.1.1 u v huv
  have hd := minimal_disjoint g P u v hg hmin huv
  have hn := minimal_nonzero g P u v hg hmin huv
  obtain ⟨⟨i,hi⟩,⟨j,hj⟩⟩ := hn
  refine ⟨hd,(rf_iff_gap g u v C hcof hg h.1 h.2.1 hd h.2.2).mpr ?_⟩
  exact ⟨i,j,hi,hj,minimal_cross_gap g P u v i j hg hmin huv hi hj⟩

-- This identifies the positive and negative parts in the source definition.
def posPart {n : Nat} (x : Vec n) : Vec n := fun i => max (x i) 0
def negPart {n : Nat} (x : Vec n) : Vec n := fun i => max (-x i) 0

theorem disjoint_parts {n : Nat} (u v : Vec n) (hu : NN u) (hv : NN v)
    (hd : Disjoint u v) : posPart (sub u v)=u ∧ negPart (sub u v)=v := by
  constructor <;> funext i <;> simp only [posPart,negPart,sub]
  · have h1 := hu i; have h2 := hv i
    rcases hd i with h|h <;> omega
  · have h1 := hu i; have h2 := hv i
    rcases hd i with h|h <;> omega

theorem path_nn_iff {n : Nat} {g : Vec n} {P : Rel n} (hvalid : Valid g P)
    {a b : Vec n} (h : Path P a b) : NN a ↔ NN b := by
  induction h with
  | refl a => exact Iff.rfl
  | gen a b c hab hc =>
    have he := hvalid a b hab
    exact ⟨fun _ => nn_add he.2.1 hc, fun _ => nn_add he.1 hc⟩
  | symm h ih => exact ih.symm
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem all_minimal_rf_literal {n : Nat} (g : Vec n) (P : Rel n) (C : Int)
    (hcof : ∀ b, C ≤ b → S g b) (hg : ∀ k, 0 < g k) (hmin : Minimal g P)
    (u v : Vec n) (huv : P u v) :
    ∃ p i j, ∃ R : Fin n → Vec n, PF g p ∧ i ≠ j ∧ RFMatrix g p R ∧
      posPart (sub (R i) (R j))=u ∧ negPart (sub (R i) (R j))=v := by
  obtain ⟨hd,p,i,j,hp,hij,R,hR,he⟩ := all_minimal_rf g P C hcof hg hmin u v huv
  have h := hmin.1.1 u v huv
  obtain ⟨ha,hb⟩ := disjoint_parts u v h.1 h.2.1 hd
  exact ⟨p,i,j,R,hp,hij,hR,by rw [he,ha],by rw [he,hb]⟩

theorem every_cross_witness {n : Nat} (g : Vec n) (P : Rel n) (C : Int)
    (hcof : ∀ b, C ≤ b → S g b) (hg : ∀ k, 0 < g k) (hmin : Minimal g P)
    (u v : Vec n) (huv : P u v) (i j : Fin n) (hi : 0 < v i) (hj : 0 < u j) :
    ∃ p, Witness g u v p i j := by
  have hg0 := minimal_cross_gap g P u v i j hg hmin huv hi hj
  obtain ⟨p,hp,hs⟩ := extend_gap g C (deg g u-g i-g j) hcof hg0
  have h := hmin.1.1 u v huv
  exact ⟨p,witness_sufficient g u v p i j hg h.1 h.2.1 (minimal_disjoint g P u v hg hmin huv) h.2.2 hi hj hp hs⟩

#print axioms deg_add
#print axioms deg_sub
#print axioms deg_unit
#print axioms bounded_max
#print axioms extend_gap
#print axioms witness_sufficient
#print axioms witness_necessary
#print axioms witness_iff
#print axioms rf_iff_gap
#print axioms path_lift
#print axioms path_substitute
#print axioms essential
#print axioms path_degree
#print axioms path_below
#print axioms share_below_path
#print axioms minimal_disjoint
#print axioms minimal_cross_gap
#print axioms minimal_nonzero
#print axioms all_minimal_rf
#print axioms disjoint_parts
#print axioms path_nn_iff
#print axioms all_minimal_rf_literal
#print axioms every_cross_witness
end MinimalRF69
