import Std
open Lean.Grind Std
namespace BZero36
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A finite-coordinate Euclidean model over an ordered field.
abbrev Vec (R : Type) (n : Nat) := Fin n → R

def vsum : {n : Nat} → Vec R n → R
  | 0, _ => 0
  | n+1, f => f 0 + vsum (fun i : Fin n => f i.succ)

def dot {n : Nat} (x y : Vec R n) : R := vsum (fun i => x i * y i)
def normSq {n : Nat} (x : Vec R n) : R := dot x x
def zeroV {n : Nat} : Vec R n := fun _ => 0
def addV {n : Nat} (x y : Vec R n) : Vec R n := fun i => x i + y i
def scaleV {n : Nat} (a : R) (x : Vec R n) : Vec R n := fun i => a * x i
def subV {n : Nat} (x y : Vec R n) : Vec R n := addV x (scaleV (-1) y)

theorem sq_nonneg (a : R) : 0 ≤ a*a := by
  rcases (Std.le_total (a := (0 : R)) (b := a)) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

theorem vsum_add {n : Nat} (f g : Vec R n) :
    vsum (fun i => f i + g i) = vsum f + vsum g := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    rw [ih]
    grind

theorem vsum_scale {n : Nat} (a : R) (f : Vec R n) :
    vsum (fun i => a * f i) = a * vsum f := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    rw [ih]
    grind

theorem vsum_zero (n : Nat) : vsum (fun _ : Fin n => (0:R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [vsum, ih]; grind

theorem vsum_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 ≤ f i) : 0 ≤ vsum f := by
  induction n with
  | zero => simp only [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    have ht := ih (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    grind

theorem vsum_eq_zero_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 ≤ f i)
    (hz : vsum f = 0) : ∀ i, f i = 0 := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    simp only [vsum] at hz
    have ht := vsum_nonneg (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    have h0 : f 0 = 0 := by grind
    have htail : vsum (fun i : Fin n => f i.succ) = 0 := by grind
    exact Fin.cases h0 (ih _ (fun i => h i.succ) htail)

theorem dot_comm {n : Nat} (x y : Vec R n) : dot x y = dot y x := by
  unfold dot
  congr 1
  funext i
  grind

theorem dot_add {n : Nat} (x y z : Vec R n) :
    dot (addV x y) z = dot x z + dot y z := by
  unfold dot addV
  have he : (fun i => (x i + y i) * z i) = (fun i => x i * z i + y i * z i) := by
    funext i; grind
  rw [he, vsum_add]

theorem dot_scale {n : Nat} (a : R) (x y : Vec R n) :
    dot (scaleV a x) y = a * dot x y := by
  unfold dot scaleV
  have he : (fun i => a * x i * y i) = (fun i => a * (x i * y i)) := by
    funext i; grind
  rw [he, vsum_scale]

theorem dot_add_right {n : Nat} (x y z : Vec R n) :
    dot x (addV y z) = dot x y + dot x z := by
  rw [dot_comm x (addV y z), dot_add, dot_comm y x, dot_comm z x]

theorem dot_scale_right {n : Nat} (a : R) (x y : Vec R n) :
    dot x (scaleV a y) = a * dot x y := by
  rw [dot_comm x (scaleV a y), dot_scale, dot_comm y x]

theorem dot_zero {n : Nat} (x : Vec R n) : dot zeroV x = 0 := by
  unfold dot zeroV
  have he : (fun i : Fin n => (0:R) * x i) = (fun _ => 0) := by funext i; grind
  rw [he, vsum_zero]

theorem norm_nonneg {n : Nat} (x : Vec R n) : 0 ≤ normSq x :=
  vsum_nonneg _ (fun i => sq_nonneg (x i))

theorem norm_zero {n : Nat} (x : Vec R n) (h : normSq x = 0) : x = zeroV := by
  have h' := vsum_eq_zero_nonneg (fun i => x i * x i) (fun i => sq_nonneg (x i)) h
  funext i
  have hi := h' i
  change x i = 0
  grind

theorem norm_pos {n : Nat} (x : Vec R n) (h : x ≠ zeroV) : 0 < normSq x := by
  have hn := norm_nonneg x
  have hz : normSq x ≠ 0 := fun h0 => h (norm_zero x h0)
  grind

theorem norm_scale {n : Nat} (a : R) (x : Vec R n) :
    normSq (scaleV a x) = a*a*normSq x := by
  unfold normSq
  rw [dot_scale, dot_scale_right]
  grind

theorem norm_add {n : Nat} (x y : Vec R n) :
    normSq (addV x y) = normSq x + 2*dot x y + normSq y := by
  unfold normSq
  rw [dot_add, dot_add_right, dot_add_right, dot_comm y x]
  grind

theorem norm_sub {n : Nat} (x y : Vec R n) :
    normSq (subV x y) = normSq x - 2*dot x y + normSq y := by
  unfold subV
  rw [norm_add, dot_scale_right, norm_scale]
  grind

theorem dot_sub {n : Nat} (x y z : Vec R n) :
    dot (subV x y) z = dot x z - dot y z := by
  unfold subV
  rw [dot_add, dot_scale]
  grind

theorem vsum_swap {m n : Nat} (f : Fin m → Fin n → R) :
    vsum (fun i => vsum (f i)) = vsum (fun j => vsum (fun i => f i j)) := by
  induction m with
  | zero => simp [vsum, vsum_zero]
  | succ m ih =>
    change vsum (f 0) + vsum (fun i : Fin m => vsum (f i.succ)) =
      vsum (fun j => f 0 j + vsum (fun i : Fin m => f i.succ j))
    rw [ih, vsum_add]

theorem vsum_le {n : Nat} (f g : Vec R n) (h : ∀ i, f i ≤ g i) : vsum f ≤ vsum g := by
  induction n with
  | zero => simp [vsum]
  | succ n ih =>
    simp only [vsum]
    have hh := h 0
    have ht := ih _ _ (fun i => h i.succ)
    grind


variable [DecidableLE R]
abbrev Mat (R : Type) (n : Nat) := Fin n → Fin n → R

def rowSum {n : Nat} (M : Mat R n) (i : Fin n) : R := vsum (M i)
def quad {n : Nat} (M : Mat R n) (z : Vec R n) : R :=
  vsum (fun i => vsum (fun j => M i j*z i*z j))
def symm {n : Nat} (M : Mat R n) : Prop := ∀ i j, M i j=M j i

def rmin (a b : R) : R := if a<=b then a else b

theorem rmin_comm (a b : R) : rmin a b=rmin b a := by
  unfold rmin
  split <;> split <;> grind

theorem rmin_le_left (a b : R) : rmin a b<=a := by unfold rmin; split <;> grind

theorem rmin_le_right (a b : R) : rmin a b<=b := by unfold rmin; split <;> grind

def kernel (base : R) : List R → R → R → R
  | [], _, _ => 0
  | t::ts, a,b => (if t<=a ∧ t<=b then t-base else 0)+kernel t ts a b

def cut (base : R) : List R → R → R
  | [], _ => 0
  | t::ts, c => (if t<=c then t-base else 0)+cut t ts c

theorem kernel_cut (base : R) (ts : List R) (a b : R) :
    kernel base ts a b=cut base ts (rmin a b) := by
  induction ts generalizing base with
  | nil => rfl
  | cons t ts ih =>
    simp only [kernel,cut,ih]
    unfold rmin
    by_cases h : a<=b
    · rw [if_pos h]
      by_cases hta : t<=a
      · have htb : t<=b := by grind
        simp [hta,htb]
      · simp [hta]
    · rw [if_neg h]
      by_cases htb : t<=b
      · have hta : t<=a := by grind
        simp [hta,htb]
      · simp [htb]

theorem cut_below (base c : R) (ts : List R) (hs : ts.Pairwise (·<=·))
    (hb : ∀ t∈ts, base<=t) (hc : c<=base) : cut base ts c=0 := by
  induction ts generalizing base with
  | nil => rfl
  | cons t ts ih =>
    have ht := hb t (List.mem_cons_self)
    have htail := List.pairwise_cons.mp hs
    have hc' : c<=t := by grind
    have H := ih t htail.2 htail.1 hc'
    simp only [cut,H]
    by_cases h : t<=c
    · rw [if_pos h]; grind
    · rw [if_neg h]; grind

theorem cut_at_member (base c : R) (ts : List R) (hs : ts.Pairwise (·<=·))
    (hb : ∀ t∈ts, base<=t) (hc : c∈ts) : cut base ts c=c-base := by
  induction ts generalizing base with
  | nil => simp at hc
  | cons t ts ih =>
    have ht := hb t (List.mem_cons_self)
    have htail := List.pairwise_cons.mp hs
    simp only [List.mem_cons] at hc
    rcases hc with h | h
    · subst c
      have H := cut_below t t ts htail.2 htail.1 (by grind)
      simp only [cut,H,if_pos (show t<=t by grind)]
      grind
    · have htc := htail.1 c h
      have H := ih t htail.2 htail.1 h
      simp only [cut,H,if_pos htc]
      grind

-- Sorted finite threshold list, including repetitions, covers all r_i.
def thresholds {n : Nat} (r : Vec R n) : List R :=
  (List.ofFn r).mergeSort (fun a b => decide (a<=b))

theorem thresholds_sorted {n : Nat} (r : Vec R n) : (thresholds r).Pairwise (·<=·) := by
  have h := List.pairwise_mergeSort (le:=fun (a b : R) => decide (a<=b))
    (by intro a b c hab hbc; simp_all; grind)
    (by intro a b; simp; exact Std.le_total) (List.ofFn r)
  exact List.Pairwise.imp (by intro a b hab; simpa using hab) h

theorem thresholds_mem {n : Nat} (r : Vec R n) (i : Fin n) : r i∈thresholds r := by
  unfold thresholds
  rw [List.mem_mergeSort,List.mem_ofFn]
  exact ⟨i,rfl⟩

theorem thresholds_nonneg {n : Nat} (r : Vec R n) (hr : ∀ i, 0<=r i) (t : R)
    (ht : t∈thresholds r) : 0<=t := by
  unfold thresholds at ht
  rw [List.mem_mergeSort,List.mem_ofFn] at ht
  obtain ⟨i,hi⟩:=ht
  rw [←hi]; exact hr i

theorem kernel_min {n : Nat} (r : Vec R n) (hr : ∀ i, 0<=r i) (i j : Fin n) :
    kernel 0 (thresholds r) (r i) (r j)=rmin (r i) (r j) := by
  rw [kernel_cut]
  have hm : rmin (r i) (r j) ∈ thresholds r := by
    unfold rmin; split
    · exact thresholds_mem r i
    · exact thresholds_mem r j
  have h := cut_at_member 0 _ _ (thresholds_sorted r) (thresholds_nonneg r hr) hm
  grind

def layerQuad {n : Nat} (base : R) : List R → Vec R n → Vec R n → R
  | [], _, _ => 0
  | t::ts, r,z => (t-base)*(vsum (fun i => if t<=r i then z i else 0))*(vsum (fun i => if t<=r i then z i else 0)) + layerQuad t ts r z

theorem quad_add {n : Nat} (M N : Mat R n) (z : Vec R n) :
    quad (fun i j => M i j+N i j) z=quad M z+quad N z := by
  unfold quad
  have h : (fun i => vsum (fun j => (M i j+N i j)*z i*z j)) =
      (fun i => vsum (fun j => M i j*z i*z j)+vsum (fun j => N i j*z i*z j)) := by
    funext i
    rw [←vsum_add]
    congr 1; funext j; grind
  rw [h,vsum_add]

theorem rankone_quad {n : Nat} (w : R) (f z : Vec R n) :
    quad (fun i j => w*f i*f j) z = w*(dot f z)*(dot f z) := by
  unfold quad dot
  have h : (fun i => vsum (fun j => w*f i*f j*z i*z j)) =
      (fun i => (w*(f i*z i))*vsum (fun j => f j*z j)) := by
    funext i; rw [←vsum_scale]
    congr 1; funext j; grind
  rw [h]
  have he : (fun i => w*(f i*z i)*vsum (fun j => f j*z j)) =
      (fun i => (w*vsum (fun j => f j*z j))*(f i*z i)) := by funext i; grind
  rw [he,vsum_scale]

theorem layer_quad_identity {n : Nat} (base : R) (ts : List R) (r z : Vec R n) :
    quad (fun i j => kernel base ts (r i) (r j)) z=layerQuad base ts r z := by
  induction ts generalizing base with
  | nil =>
    simp only [kernel,layerQuad,quad]
    have h : (fun i : Fin n => vsum (fun j : Fin n => (0:R)*z i*z j)) = fun _ => 0 := by
      funext i
      have he : (fun j : Fin n => (0:R)*z i*z j)=fun _ => 0 := by funext j; grind
      rw [he,vsum_zero]
    rw [h,vsum_zero]
  | cons t ts ih =>
    let f : Vec R n := fun i => if t<=r i then 1 else 0
    have h : (fun i j => kernel base (t::ts) (r i) (r j)) =
        (fun i j => (t-base)*f i*f j+kernel t ts (r i) (r j)) := by
      funext i j
      simp only [kernel,f]
      by_cases hi : t<=r i <;> by_cases hj : t<=r j <;> simp [hi,hj] <;> grind
    rw [h,quad_add,rankone_quad,ih]
    have hdot : dot f z=vsum (fun i => if t<=r i then z i else 0) := by
      unfold dot f
      congr 1; funext i; split <;> grind
    rw [hdot]
    rfl

theorem layer_nonneg {n : Nat} (base : R) (ts : List R) (r z : Vec R n)
    (hs : ts.Pairwise (·<=·)) (hb : ∀ t∈ts, base<=t) : 0<=layerQuad base ts r z := by
  induction ts generalizing base with
  | nil => simp [layerQuad]
  | cons t ts ih =>
    have h := hb t List.mem_cons_self
    have htail := List.pairwise_cons.mp hs
    have ht := ih t htail.2 htail.1
    have hp := OrderedRing.mul_nonneg (show 0<=t-base by grind) (sq_nonneg (vsum (fun i => if t<=r i then z i else 0)))
    simp only [layerQuad]
    grind

theorem min_kernel_psd {n : Nat} (r z : Vec R n) (hr : ∀ i, 0<=r i) :
    0<=quad (fun i j => rmin (r i) (r j)) z := by
  have he : (fun i j => rmin (r i) (r j))=(fun i j => kernel 0 (thresholds r) (r i) (r j)) := by
    funext i j; exact (kernel_min r hr i j).symm
  rw [he,layer_quad_identity]
  exact layer_nonneg _ _ _ _ (thresholds_sorted r) (thresholds_nonneg r hr)


-- Symmetric diagonally dominant Z part, expressed as explicit weighted squares.
def rowQuad {n : Nat} (D : Mat R n) (z : Vec R n) : R := vsum (fun i => rowSum D i*z i*z i)
def edgeQuad {n : Nat} (D : Mat R n) (z : Vec R n) : R :=
  vsum (fun i => vsum (fun j => (if i=j then 0 else -D i j)*(z i-z j)*(z i-z j)))

theorem row_expand {n : Nat} (D : Mat R n) (z : Vec R n) :
    rowQuad D z=vsum (fun i => vsum (fun j => D i j*z i*z i)) := by
  unfold rowQuad rowSum
  congr 1; funext i
  have h : (fun j => D i j*z i*z i)=(fun j => (z i*z i)*D i j) := by funext j; grind
  rw [h,vsum_scale]
  grind

theorem row_expand_right {n : Nat} (D : Mat R n) (z : Vec R n) (H : symm D) :
    rowQuad D z=vsum (fun i => vsum (fun j => D i j*z j*z j)) := by
  rw [vsum_swap]
  rw [row_expand]
  congr 1; funext i
  congr 1; funext j
  rw [H i j]

theorem zpart_identity {n : Nat} (D : Mat R n) (z : Vec R n) (H : symm D) :
    quad D z=rowQuad D z+(1/2:R)*edgeQuad D z := by
  have he : edgeQuad D z=2*quad D z-2*rowQuad D z := by
    unfold edgeQuad
    have hl : (fun i => vsum (fun j => (if i=j then 0 else -D i j)*(z i-z j)*(z i-z j)))=
      (fun i => vsum (fun j => 2*(D i j*z i*z j)+(-1)*(D i j*z i*z i)+(-1)*(D i j*z j*z j))) := by
      funext i; congr 1; funext j
      by_cases h : i=j
      · subst j; simp; grind
      · simp [h]; grind
    rw [hl]
    simp only [vsum_add,vsum_scale]
    rw [←row_expand D z,←row_expand_right D z H]
    unfold quad
    grind
  rw [he]
  grind

theorem zpart_nonneg {n : Nat} (D : Mat R n) (z : Vec R n) (H : symm D)
    (hr : ∀ i, 0<=rowSum D i) (ho : ∀ i j, i≠j → D i j<=0) : 0<=quad D z := by
  rw [zpart_identity D z H]
  have h1 : 0<=rowQuad D z := by
    unfold rowQuad
    apply vsum_nonneg
    intro i
    have ht := OrderedRing.mul_nonneg (hr i) (sq_nonneg (z i))
    grind
  have h2 : 0<=edgeQuad D z := by
    unfold edgeQuad
    apply vsum_nonneg
    intro i
    apply vsum_nonneg
    intro j
    by_cases h : i=j
    · simp [h]; grind
    · simp [h]
      have hn : 0<= -D i j := by have := ho i j h; grind
      have hp := OrderedRing.mul_nonneg hn (sq_nonneg (z i-z j))
      grind
  grind

-- Use any nonnegative vector r satisfying M_ij<=r_i off diagonal and rowSum M>=N*r_i.
def zpart {n : Nat} (M : Mat R n) (r : Vec R n) : Mat R n := fun i j => M i j-rmin (r i) (r j)
def sizeR (n : Nat) : R := vsum (fun _ : Fin n => (1:R))

theorem zpart_symm {n : Nat} (M : Mat R n) (r : Vec R n) (H : symm M) : symm (zpart M r) := by
  intro i j
  unfold zpart
  rw [H i j,rmin_comm]

theorem zpart_offdiag {n : Nat} (M : Mat R n) (r : Vec R n) (H : symm M)
    (ho : ∀ i j, i≠j → M i j<=r i) (i j : Fin n) (hij : i≠j) : zpart M r i j<=0 := by
  have h1 := ho i j hij
  have h2 := ho j i (Ne.symm hij)
  rw [←H i j] at h2
  unfold zpart rmin
  split <;> grind

theorem zpart_row {n : Nat} (M : Mat R n) (r : Vec R n)
    (hr : ∀ i, sizeR n*r i<=rowSum M i) (i : Fin n) : 0<=rowSum (zpart M r) i := by
  have h : vsum (fun j : Fin n => rmin (r i) (r j))<=vsum (fun _ : Fin n => r i) :=
    vsum_le _ _ (fun j => rmin_le_left (r i) (r j))
  have hconst : vsum (fun _ : Fin n => r i)=sizeR n*r i := by
    have he : (fun _ : Fin n => r i)=(fun _ : Fin n => r i*(1:R)) := by funext j; grind
    rw [he,vsum_scale]
    unfold sizeR
    grind
  rw [hconst] at h
  have he : rowSum (zpart M r) i=rowSum M i-vsum (fun j => rmin (r i) (r j)) := by
    unfold rowSum zpart
    have he : (fun j => M i j-rmin (r i) (r j))=(fun j => M i j+(-1:R)*rmin (r i) (r j)) := by funext j; grind
    rw [he,vsum_add,vsum_scale]
    grind
  rw [he]
  have hh := hr i
  grind

theorem matrix_decomposition {n : Nat} (M : Mat R n) (r z : Vec R n) (H : symm M)
    (hr : ∀ i, 0<=r i) :
    quad M z=layerQuad 0 (thresholds r) r z+rowQuad (zpart M r) z+(1/2:R)*edgeQuad (zpart M r) z := by
  have he : M=(fun i j => kernel 0 (thresholds r) (r i) (r j)+zpart M r i j) := by
    funext i j
    rw [kernel_min r hr i j]
    unfold zpart
    grind
  conv => lhs; rw [he]
  rw [quad_add,layer_quad_identity,zpart_identity _ _ (zpart_symm M r H)]
  grind

theorem matrix_psd_from_r {n : Nat} (M : Mat R n) (r z : Vec R n) (H : symm M)
    (hr : ∀ i, 0<=r i) (hrow : ∀ i, sizeR n*r i<=rowSum M i)
    (ho : ∀ i j, i≠j → M i j<=r i) : 0<=quad M z := by
  have he : M=(fun i j => rmin (r i) (r j)+zpart M r i j) := by funext i j; unfold zpart; grind
  rw [he,quad_add]
  have h1 := min_kernel_psd r z hr
  have h2 := zpart_nonneg (zpart M r) z (zpart_symm M r H) (zpart_row M r hrow) (zpart_offdiag M r H ho)
  -- Avoid rewriting M inside zpart a second time.
  change 0<=quad (fun i j => rmin (r i) (r j)) z+quad (zpart M r) z
  grind

theorem sizeR_succ (n : Nat) : sizeR (R:=R) (n+1)=1+sizeR (R:=R) n := rfl

theorem sizeR_nonneg (n : Nat) : 0<=sizeR (R:=R) n := by
  induction n with
  | zero => change (0:R)<=0; grind
  | succ n ih => rw [sizeR_succ]; grind

theorem sizeR_pos {n : Nat} (hn : n>0) : 0<sizeR (R:=R) n := by
  cases n with
  | zero => omega
  | succ n => rw [sizeR_succ]; have := sizeR_nonneg (R:=R) n; grind

-- Preprint B0 conditions, multiplied by the positive dimension (no division convention).
def B0 {n : Nat} (M : Mat R n) : Prop :=
  symm M ∧ (∀ i, 0<=rowSum M i) ∧ (∀ i j, i≠j → sizeR n*M i j<=rowSum M i)

def journalB0 {n : Nat} (M : Mat R n) : Prop :=
  symm M ∧ (∀ i, 0<=rowSum M i) ∧ (∀ i j, i≠j → 2*sizeR n*M i j<=rowSum M i)

theorem journal_implies_preprint {n : Nat} (M : Mat R n) (H : journalB0 M) : B0 M := by
  refine ⟨H.1,H.2.1,?_⟩
  intro i j hij
  have h := H.2.2 i j hij
  have hrow := H.2.1 i
  grind

theorem avg_nonneg {n : Nat} (M : Mat R n) (H : B0 M) (hn : n>0) (i : Fin n) : 0<=rowSum M i/sizeR n := by
  have hp := sizeR_pos (R:=R) hn
  have hne : sizeR (R:=R) n≠0 := by grind
  have he := Field.div_mul_cancel (x:=rowSum M i) hne
  have hr := H.2.1 i
  by_cases h : 0<=rowSum M i/sizeR n
  · exact h
  · have hh := OrderedRing.mul_pos (show 0< -(rowSum M i/sizeR n) by grind) hp
    grind

theorem avg_row {n : Nat} (M : Mat R n) (hn : n>0) (i : Fin n) : sizeR n*(rowSum M i/sizeR n)=rowSum M i := by
  have hp := sizeR_pos (R:=R) hn
  have hne : sizeR (R:=R) n≠0 := by grind
  have he := Field.div_mul_cancel (x:=rowSum M i) hne
  grind

theorem avg_offdiag {n : Nat} (M : Mat R n) (H : B0 M) (hn : n>0) (i j : Fin n) (hij : i≠j) : M i j<=rowSum M i/sizeR n := by
  have hp := sizeR_pos (R:=R) hn
  have hrow := avg_row M hn i
  have hh := H.2.2 i j hij
  by_cases h : M i j<=rowSum M i/sizeR n
  · exact h
  · have ht := OrderedRing.mul_pos hp (show 0<M i j-rowSum M i/sizeR n by grind)
    grind

theorem b0_explicit_squares {n : Nat} (M : Mat R n) (H : B0 M) (hn : n>0) (z : Vec R n) :
    let r : Vec R n := fun i => rowSum M i/sizeR n
    quad M z=layerQuad 0 (thresholds r) r z+rowQuad (zpart M r) z+(1/2:R)*edgeQuad (zpart M r) z ∧
    (∀ i, 0<=r i) ∧ (∀ i, 0<=rowSum (zpart M r) i) ∧ (∀ i j, i≠j → 0<= -zpart M r i j) := by
  dsimp only
  let r : Vec R n := fun i => rowSum M i/sizeR n
  have hr : ∀ i, 0<=r i := avg_nonneg M H hn
  have hrow : ∀ i, sizeR n*r i<=rowSum M i := by intro i; have := avg_row M hn i; dsimp [r]; grind
  have ho : ∀ i j, i≠j → M i j<=r i := avg_offdiag M H hn
  refine ⟨matrix_decomposition M r z H.1 hr,hr,zpart_row M r hrow,?_⟩
  intro i j hij
  have := zpart_offdiag M r H.1 ho i j hij
  grind

theorem b0_psd {n : Nat} (M : Mat R n) (H : B0 M) (hn : n>0) (z : Vec R n) : 0<=quad M z := by
  apply matrix_psd_from_r M (fun i => rowSum M i/sizeR n) z H.1 (avg_nonneg M H hn) _ (avg_offdiag M H hn)
  intro i; have := avg_row M hn i; grind

theorem journal_b0_psd {n : Nat} (M : Mat R n) (H : journalB0 M) (hn : n>0) (z : Vec R n) : 0<=quad M z :=
  b0_psd M (journal_implies_preprint M H) hn z


-- Convert every weighted square to an actual finite list of ordinary squares.
def sos {n : Nat} : List (Vec R n) → Vec R n → R
  | [], _ => 0
  | c::cs, z => dot c z*dot c z+sos cs z

theorem sos_append {n : Nat} (a b : List (Vec R n)) (z : Vec R n) :
    sos (a++b) z=sos a z+sos b z := by
  induction a with
  | nil => simp [sos]; grind
  | cons c cs ih => simp only [List.cons_append,sos,ih]; grind

theorem sos_ofFn {n k : Nat} (f : Fin k → Vec R n) (z : Vec R n) :
    sos (List.ofFn f) z=vsum (fun i => dot (f i) z*dot (f i) z) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.ofFn_succ]
    simp only [sos,vsum,ih]

-- For the double edge sum, turn a finite array of lists into one list.
def concatVec {n : Nat} : {k : Nat} → (Fin k → List (Vec R n)) → List (Vec R n)
  | 0, _ => []
  | k+1, f => f 0 ++ concatVec (fun i : Fin k => f i.succ)

theorem sos_concatVec {n k : Nat} (f : Fin k → List (Vec R n)) (z : Vec R n) :
    sos (concatVec f) z=vsum (fun i => sos (f i) z) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [concatVec,vsum,sos_append,ih]

theorem weighted_sqrt {n : Nat} (w : R) (hw : 0<=w) (f : Vec R n)
    (Hsqrt : ∀ a : R, 0<=a → ∃ b : R, b*b=a) :
    ∃ c : Vec R n, ∀ z, dot c z*dot c z=w*dot f z*dot f z := by
  obtain ⟨b,hb⟩:=Hsqrt w hw
  refine ⟨scaleV b f,?_⟩
  intro z
  rw [dot_scale]
  grind

theorem layer_sos {n : Nat} (base : R) (ts : List R) (r : Vec R n)
    (hs : ts.Pairwise (·<=·)) (hb : ∀ t∈ts, base<=t)
    (Hsqrt : ∀ a : R, 0<=a → ∃ b : R, b*b=a) :
    ∃ cs : List (Vec R n), ∀ z, sos cs z=layerQuad base ts r z := by
  induction ts generalizing base with
  | nil => exact ⟨[],fun _ => rfl⟩
  | cons t ts ih =>
    have ht := hb t List.mem_cons_self
    have htail := List.pairwise_cons.mp hs
    obtain ⟨cs,hcs⟩ := ih t htail.2 htail.1
    let f : Vec R n := fun i => if t<=r i then 1 else 0
    obtain ⟨c,hc⟩ := weighted_sqrt (t-base) (by grind) f Hsqrt
    refine ⟨c::cs,?_⟩
    intro z
    simp only [sos,layerQuad,hc,hcs]
    have he : dot f z=vsum (fun i => if t<=r i then z i else 0) := by
      unfold dot f
      congr 1; funext i; split <;> grind
    rw [he]

theorem vsum_delta {n : Nat} (f : Vec R n) (j : Fin n) :
    vsum (fun i => if i=j then f i else 0) = f j := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [vsum, Fin.succ_ne_zero, vsum_zero]
      grind
    · simp only [vsum, Ne.symm (Fin.succ_ne_zero j), ite_false, Fin.succ_inj]
      rw [ih (fun i => f i.succ) j]
      grind


theorem row_sos {n : Nat} (D : Mat R n) (hr : ∀ i, 0<=rowSum D i)
    (Hsqrt : ∀ a : R, 0<=a → ∃ b : R, b*b=a) :
    ∃ cs : List (Vec R n), ∀ z, sos cs z=rowQuad D z := by
  have h : ∀ i : Fin n, ∃ c : Vec R n, ∀ z, dot c z*dot c z=rowSum D i*z i*z i := by
    intro i
    let f : Vec R n := fun j => if j=i then 1 else 0
    obtain ⟨c,hc⟩:=weighted_sqrt (rowSum D i) (hr i) f Hsqrt
    refine ⟨c,?_⟩
    intro z
    rw [hc]
    have he : dot f z=z i := by
      unfold dot f
      have ht : (fun j => (if j=i then (1:R) else 0)*z j)=(fun j => if j=i then z j else 0) := by
        funext j; split <;> grind
      rw [ht,vsum_delta]
    rw [he]
  let c : Fin n → Vec R n := fun i => Classical.choose (h i)
  refine ⟨List.ofFn c,?_⟩
  intro z
  rw [sos_ofFn]
  unfold rowQuad
  congr 1; funext i
  exact Classical.choose_spec (h i) z

theorem edge_sos {n : Nat} (D : Mat R n) (ho : ∀ i j, i≠j → D i j<=0)
    (Hsqrt : ∀ a : R, 0<=a → ∃ b : R, b*b=a) :
    ∃ cs : List (Vec R n), ∀ z, sos cs z=(1/2:R)*edgeQuad D z := by
  let w : Fin n → Fin n → R := fun i j => (1/2:R)*(if i=j then 0 else -D i j)
  have hw : ∀ i j, 0<=w i j := by
    intro i j
    by_cases h : i=j
    · simp [w,h]; grind
    · have hh:=ho i j h
      simp [w,h]; grind
  have h : ∀ i j : Fin n, ∃ c : Vec R n, ∀ z, dot c z*dot c z=w i j*(z i-z j)*(z i-z j) := by
    intro i j
    let f : Vec R n := fun k => (if k=i then 1 else 0)-(if k=j then 1 else 0)
    obtain ⟨c,hc⟩:=weighted_sqrt (w i j) (hw i j) f Hsqrt
    refine ⟨c,?_⟩
    intro z
    rw [hc]
    have he : dot f z=z i-z j := by
      unfold dot f
      have ht : (fun k => ((if k=i then (1:R) else 0)-(if k=j then 1 else 0))*z k)=
          (fun k => (if k=i then z k else 0)+(-1:R)*(if k=j then z k else 0)) := by
        funext k
        by_cases hi : k=i <;> by_cases hj : k=j <;> simp [hi,hj] <;> grind
      rw [ht,vsum_add,vsum_scale,vsum_delta,vsum_delta]
      grind
    rw [he]
  let c : Fin n → Fin n → Vec R n := fun i j => Classical.choose (h i j)
  refine ⟨concatVec (fun i => List.ofFn (c i)),?_⟩
  intro z
  rw [sos_concatVec]
  have he : (fun i => sos (List.ofFn (c i)) z)=(fun i => vsum (fun j => w i j*(z i-z j)*(z i-z j))) := by
    funext i; rw [sos_ofFn]
    congr 1; funext j
    exact Classical.choose_spec (h i j) z
  rw [he]
  unfold edgeQuad
  have ht : (fun i => vsum (fun j => w i j*(z i-z j)*(z i-z j)))=
      (fun i => (1/2:R)*vsum (fun j => (if i=j then 0 else -D i j)*(z i-z j)*(z i-z j))) := by
    funext i; rw [←vsum_scale]
    congr 1; funext j; unfold w; grind
  rw [ht,vsum_scale]

theorem b0_finite_sos {n : Nat} (M : Mat R n) (H : B0 M) (hn : n>0)
    (Hsqrt : ∀ a : R, 0<=a → ∃ b : R, b*b=a) :
    ∃ cs : List (Vec R n), ∀ z, quad M z=sos cs z := by
  let r : Vec R n := fun i => rowSum M i/sizeR n
  let D := zpart M r
  have hr : ∀ i, 0<=r i := avg_nonneg M H hn
  have hrow : ∀ i, 0<=rowSum D i := by
    apply zpart_row
    intro i; have := avg_row M hn i; dsimp [r]; grind
  have ho : ∀ i j, i≠j → D i j<=0 := zpart_offdiag M r H.1 (avg_offdiag M H hn)
  obtain ⟨cs1,h1⟩:=layer_sos 0 (thresholds r) r (thresholds_sorted r) (thresholds_nonneg r hr) Hsqrt
  obtain ⟨cs2,h2⟩:=row_sos D hrow Hsqrt
  obtain ⟨cs3,h3⟩:=edge_sos D ho Hsqrt
  refine ⟨cs1++cs2++cs3,?_⟩
  intro z
  rw [sos_append,sos_append,h1,h2,h3]
  exact matrix_decomposition M r z H.1 hr

theorem journal_b0_finite_sos {n : Nat} (M : Mat R n) (H : journalB0 M) (hn : n>0)
    (Hsqrt : ∀ a : R, 0<=a → ∃ b : R, b*b=a) :
    ∃ cs : List (Vec R n), ∀ z, quad M z=sos cs z :=
  b0_finite_sos M (journal_implies_preprint M H) hn Hsqrt

#print axioms kernel_min
#print axioms layer_quad_identity
#print axioms min_kernel_psd
#print axioms zpart_identity
#print axioms matrix_decomposition
#print axioms b0_explicit_squares
#print axioms journal_implies_preprint
#print axioms b0_psd
#print axioms journal_b0_psd
#print axioms b0_finite_sos
#print axioms journal_b0_finite_sos
end BZero36
