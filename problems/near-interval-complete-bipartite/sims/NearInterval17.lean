import Std

namespace NearInterval17

-- A proper matrix whose column (small-degree) palettes have bounded span.
def ColBound (A : Fin m → Fin n → Fin t) (L : Nat) : Prop :=
  ∀ j i i', (A i j).val < (A i' j).val + L

def RowInjective (A : Fin m → Fin n → Fin t) : Prop :=
  ∀ i, Function.Injective (A i)

def ColInjective (A : Fin m → Fin n → Fin t) : Prop :=
  ∀ j, Function.Injective (fun i => A i j)

theorem nodup_map_inj {α β : Type} {f : α → β}
    (hf : Function.Injective f) {l : List α} (hl : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hl.2⟩
    intro hm
    obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
    exact hl.1 (hf he ▸ hb)

theorem finite_injective_le {a b : Nat} (f : Fin a → Fin b)
    (hf : Function.Injective f) : a ≤ b := by
  have hn := nodup_map_inj hf (List.nodup_finRange a)
  have hs : (List.finRange a).map f ⊆ List.finRange b := by
    intro x hx
    exact List.mem_finRange x
  have h := List.Nodup.length_le_of_subset hn hs
  simpa only [List.length_map, List.length_finRange] using h

theorem finite_surjective {a : Nat} (f : Fin a → Fin a)
    (hf : Function.Injective f) (c : Fin a) : ∃ x, f x = c := by
  classical
  by_cases h : ∃ x, f x = c
  · exact h
  · exfalso
    have hn := nodup_map_inj hf (List.nodup_finRange a)
    have hnot : c ∉ (List.finRange a).map f := by
      intro hc
      obtain ⟨x, _, he⟩ := List.mem_map.mp hc
      exact h ⟨x, he⟩
    have hn' : (c :: (List.finRange a).map f).Nodup := List.nodup_cons.mpr ⟨hnot, hn⟩
    have hs : (c :: (List.finRange a).map f) ⊆ List.finRange a := by
      intro x hx
      exact List.mem_finRange x
    have hbad := List.Nodup.length_le_of_subset hn' hs
    simp only [List.length_cons, List.length_map, List.length_finRange] at hbad
    omega

theorem equal_of_close_mod {a b L : Nat} (hr : a % L = b % L)
    (hab : a < b+L) (hba : b < a+L) : a = b := by
  have ha := Nat.mod_add_div a L
  have hb := Nat.mod_add_div b L
  have hq : a / L = b / L := by
    rcases Nat.lt_trichotomy (a/L) (b/L) with h | h | h
    · have hp := Nat.mul_le_mul_left L (Nat.succ_le_of_lt h)
      rw [Nat.succ_eq_add_one, Nat.mul_add, Nat.mul_one] at hp
      omega
    · exact h
    · have hp := Nat.mul_le_mul_left L (Nat.succ_le_of_lt h)
      rw [Nat.succ_eq_add_one, Nat.mul_add, Nat.mul_one] at hp
      omega
  rw [hq] at ha
  omega

theorem encode_injective {a b c d k : Nat} (hb : b < k) (hd : d < k)
    (he : a*k+b = c*k+d) : a=c ∧ b=d := by
  have hmod := congrArg (fun x : Nat => x % k) he
  have hma : (a*k+b) % k = b := by
    rw [Nat.mul_comm a k, Nat.mul_add_mod, Nat.mod_eq_of_lt hb]
  have hmc : (c*k+d) % k = d := by
    rw [Nat.mul_comm c k, Nat.mul_add_mod, Nat.mod_eq_of_lt hd]
  rw [hma, hmc] at hmod
  refine ⟨?_,hmod⟩
  have hh : a*k = c*k := by omega
  exact Nat.mul_right_cancel (by omega) hh

theorem encode_lt {a b k n : Nat} (ha : a<n) (hb : b<k) : a*k+b<n*k := by
  have h := Nat.mul_le_mul_right k (Nat.succ_le_of_lt ha)
  rw [Nat.succ_eq_add_one, Nat.add_mul, Nat.one_mul] at h
  omega

theorem decode_lt {v m n : Nat} (hn : 0<n) (hv : v<m*n) : v/n<m :=
  (Nat.div_lt_iff_lt_mul hn).mpr (by simpa [Nat.mul_comm] using hv)

-- If all n colors are used in each row, k mutually L-spaced colors use
-- m*k different columns.  The proof constructs the injection literally.
theorem spaced_colors_bound {m n L k : Nat} (_hn : 0<n) (hL : 0<L)
    (hk : ∀ a : Fin k, a.val*L<n)
    (A : Fin m → Fin n → Fin n) (hr : RowInjective A)
    (hc : ColInjective A) (hs : ColBound A L) : k*m≤n := by
  classical
  by_cases hm : m=0
  · simp [hm]
  have hmpos : 0<m := by omega
  let row : Fin (k*m) → Fin m := fun x => ⟨x.val%m, Nat.mod_lt _ hmpos⟩
  let slot : Fin (k*m) → Fin k := fun x => ⟨x.val/m, decode_lt hmpos x.isLt⟩
  let color : Fin (k*m) → Fin n := fun x => ⟨(slot x).val*L, hk (slot x)⟩
  let f : Fin (k*m) → Fin n := fun x => Classical.choose (finite_surjective (A (row x)) (hr (row x)) (color x))
  have hf : ∀ x, A (row x) (f x) = color x := fun x => Classical.choose_spec (finite_surjective (A (row x)) (hr (row x)) (color x))
  apply finite_injective_le f
  intro x y he
  have hxy := hs (f x) (row x) (row y)
  have hyx := hs (f x) (row y) (row x)
  rw [hf x, he, hf y] at hxy
  rw [hf x, he, hf y] at hyx
  have hmod : (color x).val % L = (color y).val % L := by
    change ((slot x).val*L)%L=((slot y).val*L)%L
    rw [Nat.mul_mod_left, Nat.mul_mod_left]
  have hce := equal_of_close_mod hmod hxy hyx
  have hslot : (slot x).val = (slot y).val := by
    apply Nat.mul_right_cancel hL
    exact hce
  have hrow : row x = row y := by
    apply hc (f y)
    change A (row x) (f y) = A (row y) (f y)
    rw [← he, hf x, he, hf y]
    exact Fin.ext hce
  have hrval : x.val % m = y.val % m := congrArg Fin.val hrow
  have hsval : x.val / m = y.val / m := hslot
  apply Fin.ext
  have hx := Nat.mod_add_div x.val m
  have hy := Nat.mod_add_div y.val m
  rw [hsval, hrval] at hx
  omega


theorem short_color_index_lt {c L q H : Nat} (hL : 0<L)
    (hH : H≤L) (hc : c<q*L+H) (hr : H≤c%L) :
    (c/L)*(L-H)+(c%L-H) < q*(L-H) := by
  have hq : c/L<q := by
    by_cases h : c/L<q
    · exact h
    · have hp := Nat.mul_le_mul_right L (Nat.le_of_not_gt h)
      have hd := Nat.mod_add_div c L
      rw [Nat.mul_comm L (c/L)] at hd
      omega
  have hm := Nat.mod_lt c hL
  exact encode_lt hq (by omega)

theorem short_color_index_inj {a b L H : Nat} (hL : 0<L)
    (ha : H≤a%L) (hb : H≤b%L)
    (he : (a/L)*(L-H)+(a%L-H)=(b/L)*(L-H)+(b%L-H)) : a=b := by
  have hma := Nat.mod_lt a hL
  have hmb := Nat.mod_lt b hL
  obtain ⟨hd,hm⟩ := encode_injective (by omega : a%L-H<L-H) (by omega : b%L-H<L-H) he
  have hmr : a%L=b%L := by omega
  have hda := Nat.mod_add_div a L
  have hdb := Nat.mod_add_div b L
  rw [hd,hmr] at hda
  omega

-- A proper matrix with column span < L and t=q*L+H colors embeds
-- its cells in H*n long-residue/column slots plus q*(L-H)*m short-color/row slots.
-- No row-span assumption is needed for this counting theorem.
theorem long_residue_budget {m n L q H : Nat} (hn : 0<n) (hL : 0<L) (hH : H≤L)
    (A : Fin m → Fin n → Fin (q*L+H)) (hr : RowInjective A)
    (hc : ColInjective A) (hs : ColBound A L) :
    m*n ≤ H*n + m*(q*(L-H)) := by
  let row : Fin (m*n) → Fin m := fun x => ⟨x.val/n, decode_lt hn x.isLt⟩
  let col : Fin (m*n) → Fin n := fun x => ⟨x.val%n, Nat.mod_lt _ hn⟩
  let c : Fin (m*n) → Nat := fun x => (A (row x) (col x)).val
  let W := q*(L-H)
  let short : Fin (m*n) → Nat := fun x => (c x/L)*(L-H)+(c x%L-H)
  have shortLt : ∀ x, H≤c x%L → short x<W := by
    intro x h
    exact short_color_index_lt hL hH (A (row x) (col x)).isLt h
  let f : Fin (m*n) → Fin (H*n+m*W) := fun x =>
    if hx : c x%L<H then
      ⟨(c x%L)*n+(col x).val, by
        have h := encode_lt hx (col x).isLt
        omega⟩
    else
      ⟨H*n+(row x).val*W+short x, by
        have h := encode_lt (row x).isLt (shortLt x (by omega))
        omega⟩
  have longLt : ∀ x, c x%L<H → (f x).val<H*n := by
    intro x hx
    have hb := encode_lt hx (col x).isLt
    simpa [f,hx] using hb
  have shortGe : ∀ x, ¬c x%L<H → H*n≤(f x).val := by
    intro x hx
    simp [f,hx]
    omega
  have decode : ∀ x y, row x=row y → col x=col y → x=y := by
    intro x y heR heC
    have hrV : x.val/n=y.val/n := congrArg Fin.val heR
    have hcV : x.val%n=y.val%n := congrArg Fin.val heC
    have hx := Nat.mod_add_div x.val n
    have hy := Nat.mod_add_div y.val n
    rw [hrV,hcV] at hx
    exact Fin.ext (by omega)
  apply finite_injective_le f
  intro x y he
  have hv := congrArg Fin.val he
  by_cases hx : c x%L<H
  · by_cases hy : c y%L<H
    · have hcode : (c x%L)*n+(col x).val=(c y%L)*n+(col y).val := by
        simpa [f,hx,hy] using hv
      obtain ⟨hres,hcol⟩ := encode_injective (col x).isLt (col y).isLt hcode
      have heC : col x=col y := Fin.ext hcol
      have hab : c x < c y+L := by
        have h := hs (col x) (row x) (row y)
        change (A (row x) (col x)).val < (A (row y) (col x)).val+L at h
        rw [heC] at h
        change (A (row x) (col x)).val < (A (row y) (col y)).val+L
        rw [heC]
        exact h
      have hba : c y < c x+L := by
        have h := hs (col x) (row y) (row x)
        change (A (row y) (col x)).val < (A (row x) (col x)).val+L at h
        change (A (row y) (col y)).val < (A (row x) (col x)).val+L
        rw [← heC]
        exact h
      have hecolor := equal_of_close_mod hres hab hba
      have heR : row x=row y := by
        apply hc (col x)
        change A (row x) (col x)=A (row y) (col x)
        have h : A (row x) (col x)=A (row y) (col y) := Fin.ext hecolor
        rw [heC] at h
        rw [heC]
        exact h
      exact decode x y heR heC
    · have h1 := longLt x hx
      have h2 := shortGe y hy
      omega
  · by_cases hy : c y%L<H
    · have h1 := shortGe x hx
      have h2 := longLt y hy
      omega
    · have hcode0 : H*n+(row x).val*W+short x=H*n+(row y).val*W+short y := by
        simpa [f,hx,hy] using hv
      have hcode : (row x).val*W+short x=(row y).val*W+short y := by omega
      obtain ⟨hrow,hshort⟩ := encode_injective (shortLt x (by omega)) (shortLt y (by omega)) hcode
      have heR : row x=row y := Fin.ext hrow
      have hce : c x=c y := short_color_index_inj hL (by omega) (by omega) hshort
      have heC : col x=col y := by
        apply hr (row x)
        change A (row x) (col x)=A (row x) (col y)
        have h : A (row x) (col x)=A (row y) (col y) := Fin.ext hce
        rw [heR] at h
        rw [heR]
        exact h
      exact decode x y heR heC

theorem residue_extra_lower {m n L q d H r : Nat} (hn : n=q*L+d)
    (hn' : n=q*m+r) (hH : H≤L)
    (hb : m*n≤H*n+m*(q*(L-H))) : m*d≤r*H := by
  have hsplit : L-H+H=L := Nat.sub_add_cancel hH
  have hmul : q*L=q*(L-H)+q*H := calc
    q*L = q*(L-H+H) := congrArg (fun x => q*x) hsplit.symm
    _ = q*(L-H)+q*H := Nat.mul_add ..
  have hleft : m*n=m*(q*(L-H))+m*(q*H)+m*d := by
    rw [hn,hmul,Nat.mul_add,Nat.mul_add]
  have hright : H*n=m*(q*H)+r*H := by
    rw [hn',Nat.mul_add]
    ac_rfl
  rw [hleft,hright] at hb
  omega

-- Two-boundary arithmetic: core excess plus both endpoint excesses must
-- fit the one-hole-per-row budget (h actual holes).
theorem core_boundary_budget (m r d s h Hcore Hboundary : Nat)
    (hcore : (d-s)*(m-r)≤Hcore) (hend : m+h≤2*r+Hboundary)
    (hbudget : Hcore+Hboundary≤h) : (d-s)*(m-r)+m≤2*r := by
  omega

theorem clipped_two_groups (m r a b D : Nat) (hb : b≤D) :
    b*min m (r*(a+1))+(D-b)*min m (r*a) ≤ r*(a*D+b) := by
  have h1 := Nat.mul_le_mul_left b (Nat.min_le_right m (r*(a+1)))
  have h2 := Nat.mul_le_mul_left (D-b) (Nat.min_le_right m (r*a))
  have hs : b*(r*(a+1))+(D-b)*(r*a)=r*(a*D+b) := by
    have hd : (D-b)+b=D := Nat.sub_add_cancel hb
    calc
      b*(r*(a+1))+(D-b)*(r*a) = r*(a*((D-b)+b)+b) := by
        simp only [Nat.mul_add]
        ac_rfl
      _ = r*(a*D+b) := by rw [hd]
  omega


-- Two rotated row blocks, valid for h<=g and g>0.
def twoBlocks (g h i j : Nat) : Nat :=
  if i<g then i+j else (g-h)+(i-g)+((j+h+1)%(g+h+2))

theorem twoBlocks_range {g h i j : Nat} (hg : 0<g) (hh : h≤g)
    (hi : i<g+h) (hj : j<g+h+2) : twoBlocks g h i j < g+h+2+g-1 := by
  unfold twoBlocks
  split
  · omega
  · have hm := Nat.mod_lt (j+h+1) (by omega : 0<g+h+2)
    omega

theorem twoBlocks_row_injective {g h i j j' : Nat}
    (hj : j<g+h+2) (hj' : j'<g+h+2)
    (he : twoBlocks g h i j = twoBlocks g h i j') : j=j' := by
  by_cases hi : i<g
  · simp [twoBlocks,hi] at he
    omega
  · simp [twoBlocks,hi] at he
    have hmod : (j+h+1)%(g+h+2) = (j'+h+1)%(g+h+2) := by omega
    have heq := equal_of_close_mod hmod (by omega) (by omega)
    omega

theorem twoBlocks_row_span {g h i j j' : Nat}
    (hj : j<g+h+2) (hj' : j'<g+h+2) :
    twoBlocks g h i j < twoBlocks g h i j'+(g+h+2) := by
  by_cases hi : i<g
  · simp [twoBlocks,hi]; omega
  · simp [twoBlocks,hi]
    have hm := Nat.mod_lt (j+h+1) (by omega : 0<g+h+2)
    omega

theorem twoBlocks_column_unwrapped {g h i j : Nat} (hh : h≤g)
    (hi : g≤i) (hj : j+h+1<g+h+2) : twoBlocks g h i j = i+j+1 := by
  simp [twoBlocks,Nat.not_lt.mpr hi,Nat.mod_eq_of_lt hj]
  omega

theorem twoBlocks_column_wrapped {g h i j : Nat} (hh : h≤g)
    (hi : g≤i) (hj : j<g+h+2) (hw : g+h+2≤j+h+1) :
    twoBlocks g h i j+(g+h+2) = i+j+1 := by
  have hm : (j+h+1)%(g+h+2)=j+h+1-(g+h+2) := by
    rw [Nat.mod_eq_sub_mod hw,Nat.mod_eq_of_lt (by omega)]
  simp [twoBlocks,Nat.not_lt.mpr hi,hm]
  omega

theorem twoBlocks_column_injective {g h i i' j : Nat} (hh : h≤g)
    (hi : i<g+h) (hi' : i'<g+h) (hj : j<g+h+2)
    (he : twoBlocks g h i j = twoBlocks g h i' j) : i=i' := by
  by_cases hI : i<g <;> by_cases hI' : i'<g
  · simp [twoBlocks,hI,hI'] at he; omega
  · have hA : twoBlocks g h i j=i+j := by simp [twoBlocks,hI]
    by_cases hw : j+h+1<g+h+2
    · have hB := twoBlocks_column_unwrapped hh (by omega : g≤i') hw
      omega
    · have hB := twoBlocks_column_wrapped hh (by omega : g≤i') hj (by omega)
      omega
  · have hA : twoBlocks g h i' j=i'+j := by simp [twoBlocks,hI']
    by_cases hw : j+h+1<g+h+2
    · have hB := twoBlocks_column_unwrapped hh (by omega : g≤i) hw
      omega
    · have hB := twoBlocks_column_wrapped hh (by omega : g≤i) hj (by omega)
      omega
  · by_cases hw : j+h+1<g+h+2
    · have hB := twoBlocks_column_unwrapped hh (by omega : g≤i) hw
      have hB' := twoBlocks_column_unwrapped hh (by omega : g≤i') hw
      omega
    · have hB := twoBlocks_column_wrapped hh (by omega : g≤i) hj (by omega)
      have hB' := twoBlocks_column_wrapped hh (by omega : g≤i') hj (by omega)
      omega

theorem twoBlocks_column_span {g h i i' j : Nat} (hh : h≤g)
    (hi : i<g+h) (hi' : i'<g+h) (hj : j<g+h+2) :
    twoBlocks g h i j < twoBlocks g h i' j+(g+h+1) := by
  by_cases hI : i<g <;> by_cases hI' : i'<g
  · simp [twoBlocks,hI,hI']; omega
  · have hA : twoBlocks g h i j=i+j := by simp [twoBlocks,hI]
    by_cases hw : j+h+1<g+h+2
    · have hB := twoBlocks_column_unwrapped hh (by omega : g≤i') hw
      omega
    · have hB := twoBlocks_column_wrapped hh (by omega : g≤i') hj (by omega)
      omega
  · have hA : twoBlocks g h i' j=i'+j := by simp [twoBlocks,hI']
    by_cases hw : j+h+1<g+h+2
    · have hB := twoBlocks_column_unwrapped hh (by omega : g≤i) hw
      omega
    · have hB := twoBlocks_column_wrapped hh (by omega : g≤i) hj (by omega)
      omega
  · by_cases hw : j+h+1<g+h+2
    · have hB := twoBlocks_column_unwrapped hh (by omega : g≤i) hw
      have hB' := twoBlocks_column_unwrapped hh (by omega : g≤i') hw
      omega
    · have hB := twoBlocks_column_wrapped hh (by omega : g≤i) hj (by omega)
      have hB' := twoBlocks_column_wrapped hh (by omega : g≤i') hj (by omega)
      omega

theorem twoBlocks_valid {g h : Nat} (hg : 0<g) (hh : h≤g) :
    ∃ A : Fin (g+h) → Fin (g+h+2) → Fin (g+h+2+g-1),
      RowInjective A ∧ ColInjective A ∧ ColBound A (g+h+1) ∧
      (∀ i j j', (A i j).val < (A i j').val+(g+h+2)) ∧
      (∀ c, ∃ i j, A i j=c) := by
  let A : Fin (g+h) → Fin (g+h+2) → Fin (g+h+2+g-1) :=
    fun i j => ⟨twoBlocks g h i.val j.val,twoBlocks_range hg hh i.isLt j.isLt⟩
  refine ⟨A,?_,?_,?_,?_,?_⟩
  · intro i j j' he
    exact Fin.ext (twoBlocks_row_injective j.isLt j'.isLt (congrArg Fin.val he))
  · intro j i i' he
    exact Fin.ext (twoBlocks_column_injective hh i.isLt i'.isLt j.isLt (congrArg Fin.val he))
  · intro j i i'
    exact twoBlocks_column_span hh i.isLt i'.isLt j.isLt
  · intro i j j'
    exact twoBlocks_row_span j.isLt j'.isLt
  · intro c
    by_cases hc : c.val<g+h+2
    · refine ⟨⟨0,by omega⟩,⟨c.val,hc⟩,?_⟩
      apply Fin.ext
      simp [A,twoBlocks,hg]
    · refine ⟨⟨g-1,by omega⟩,⟨c.val-(g-1),by have h:=c.isLt; omega⟩,?_⟩
      apply Fin.ext
      have hgi : g-1<g := by omega
      simp [A,twoBlocks,hgi]
      omega

-- All proper m x (m+2) matrices with at most m+1 column span slots
-- need at least ceil(m/2)-1 additional colors, even without any row span.
theorem plus_two_lower {m s : Nat}
    (A : Fin m → Fin (m+2) → Fin (m+2+s))
    (hr : RowInjective A) (hc : ColInjective A) (hs : ColBound A (m+1)) :
    m ≤ 2*(s+1) := by
  by_cases hH : s+1≤m+1
  · have ht : m+2+s=1*(m+1)+(s+1) := by omega
    let B : Fin m → Fin (m+2) → Fin (1*(m+1)+(s+1)) :=
      fun i j => ⟨(A i j).val,by rw [←ht]; exact (A i j).isLt⟩
    have hR : RowInjective B := by
      intro i j j' h
      apply hr i
      have hv : (B i j).val = (B i j').val := congrArg Fin.val h
      exact Fin.ext hv
    have hC : ColInjective B := by
      intro j i i' h
      apply hc j
      have hv : (B i j).val = (B i' j).val := congrArg Fin.val h
      exact Fin.ext hv
    have hS : ColBound B (m+1) := hs
    have hb := long_residue_budget (by omega : 0<m+2) (by omega : 0<m+1) hH B hR hC hS
    have h := residue_extra_lower (q:=1) (d:=1) (r:=2) (by omega : m+2=1*(m+1)+1) (by omega : m+2=1*m+2) hH hb
    simpa using h
  · omega

end NearInterval17

#print axioms NearInterval17.spaced_colors_bound
#print axioms NearInterval17.long_residue_budget
#print axioms NearInterval17.residue_extra_lower
#print axioms NearInterval17.core_boundary_budget
#print axioms NearInterval17.clipped_two_groups
#print axioms NearInterval17.twoBlocks_valid
#print axioms NearInterval17.plus_two_lower
