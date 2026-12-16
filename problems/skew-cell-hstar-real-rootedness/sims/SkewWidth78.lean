import Std

/- Geometry of connected skew diagrams, normalized to columns 0,...,c.
   The row intervals are [lo i, hi i] (both endpoints inclusive).
   Their endpoints are weakly decreasing downwards.  Consecutive
   row intervals intersect. Width at most two is encoded by exclusion
   of any three cells of increasing row index and decreasing column index.
   This is exactly the antichain predicate for the cell poset. -/
namespace SkewWidth78

def Shape (r c : Nat) (lo hi : Nat → Nat) : Prop :=
  2 ≤ r ∧ 2 ≤ c ∧ lo r = 0 ∧ hi 0 = c ∧
  (∀ i, i ≤ r → lo i ≤ hi i) ∧
  (∀ i j, i ≤ j → j ≤ r → lo j ≤ lo i ∧ hi j ≤ hi i) ∧
  (∀ i, i < r → lo i ≤ hi (i+1))

def Cell (r : Nat) (lo hi : Nat → Nat) (i j : Nat) : Prop :=
  i ≤ r ∧ lo i ≤ j ∧ j ≤ hi i

def WidthTwo (r : Nat) (lo hi : Nat → Nat) : Prop :=
  ¬ ∃ i j k a b c, i < j ∧ j < k ∧ c < b ∧ b < a ∧
     Cell r lo hi i a ∧ Cell r lo hi j b ∧ Cell r lo hi k c

def Hook (r c : Nat) (lo hi : Nat → Nat) : Prop :=
  (∀ i, i ≤ r → lo i = 0) ∧ hi 0 = c ∧
    ∀ i, 0 < i → i ≤ r → hi i = 0

def DualHook (r c : Nat) (lo hi : Nat → Nat) : Prop :=
  lo r = 0 ∧ (∀ i, i < r → lo i = c) ∧
    ∀ i, i ≤ r → hi i = c

theorem noInteriorCell {r c : Nat} {lo hi : Nat → Nat}
    (hs : Shape r c lo hi) (hw : WidthTwo r lo hi)
    {i j : Nat} (hi0 : 0 < i) (hir : i < r) (hj0 : 0 < j) (hjc : j < c) :
    ¬ Cell r lo hi i j := by
  rcases hs with ⟨hr, hc, hlo, hhi, hnon, hmono, hov⟩
  intro hcell
  apply hw
  refine ⟨0,i,r,c,j,0,hi0,hir,hj0,hjc,?_,hcell,?_⟩
  · exact ⟨by omega, by rw [← hhi]; exact hnon 0 (by omega), by rw [hhi]; exact Nat.le_refl c⟩
  · exact ⟨by omega, by omega, by omega⟩

theorem interiorSingleton {r c : Nat} {lo hi : Nat → Nat}
    (hs : Shape r c lo hi) (hw : WidthTwo r lo hi)
    {i : Nat} (hi0 : 0 < i) (hir : i < r) :
    (lo i = 0 ∧ hi i = 0) ∨ (lo i = c ∧ hi i = c) := by
  have hnon := hs.2.2.2.2.1 i (by omega)
  have hupper : hi i ≤ c := by
    have hh := (hs.2.2.2.2.2.1 0 i (by omega) (by omega)).2
    rw [hs.2.2.2.1] at hh
    exact hh
  have he : ¬ (lo i ≤ 1 ∧ 1 ≤ hi i) := by
    intro h
    exact noInteriorCell hs hw hi0 hir (by omega) (by have := hs.2.1; omega)
      ⟨by omega,h.1,h.2⟩
  by_cases hlo : lo i = 0
  · left; omega
  · right
    by_cases h : lo i = c
    · omega
    · have hjc : lo i < c := by omega
      exact False.elim (noInteriorCell hs hw hi0 hir (by omega) hjc ⟨by omega,by omega,hnon⟩)

theorem hookOrDual {r c : Nat} {lo hi : Nat → Nat}
    (hs : Shape r c lo hi) (hw : WidthTwo r lo hi) :
    Hook r c lo hi ∨ DualHook r c lo hi := by
  have hr := hs.1
  have hnon := hs.2.2.2.2.1
  have hmono := hs.2.2.2.2.2.1
  have hov := hs.2.2.2.2.2.2
  rcases interiorSingleton hs hw (i:=1) (by omega) (by omega) with h | h
  · left
    have hlo0 : lo 0 = 0 := by have hh := hov 0 (by omega); simp at hh; omega
    refine ⟨?_, hs.2.2.2.1, ?_⟩
    · intro i hi
      have hh := (hmono 0 i (by omega) hi).1
      omega
    · intro i hi0 hir
      have hh := (hmono 1 i (by omega) hir).2
      omega
  · right
    have hh : ∀ i, 0 < i → i < r → lo i = c ∧ hi i = c := by
      intro i
      induction i with
      | zero => omega
      | succ i ih =>
        intro hi0 hir
        by_cases hz : i = 0
        · subst i; exact h
        · have hp := ih (by omega) (by omega)
          have hov' := hov i (by omega)
          rcases interiorSingleton hs hw (i:=i+1) (by omega) hir with h0 | hc
          · have hc2 := hs.2.1
            omega
          · exact hc
    have hl0 : lo 0 = c := by
      have hm := (hmono 0 1 (by omega) (by omega)).1
      have hn := hnon 0 (by omega)
      have hhi := hs.2.2.2.1
      omega
    have hhr : hi r = c := by
      have hp := hh (r-1) (by omega) (by omega)
      have ho := hov (r-1) (by omega)
      have hrr : r-1+1=r := by omega
      rw [hrr] at ho
      have hm := (hmono 0 r (by omega) (by omega)).2
      have hhi := hs.2.2.2.1
      omega
    refine ⟨hs.2.2.1, ?_, ?_⟩
    · intro i hi
      by_cases hz : i = 0
      · subst i; exact hl0
      · exact (hh i (by omega) hi).1
    · intro i hi
      have hm1 := (hmono i r hi (by omega)).2
      have hm2 := (hmono 0 i (by omega) hi).2
      have hhi := hs.2.2.2.1
      omega

/- Four-antichain exclusion implies all strictly interior cells lie on
   one row or one column. -/
def WidthThree (r : Nat) (lo hi : Nat → Nat) : Prop :=
  ¬ ∃ i j k l a b c d, i < j ∧ j < k ∧ k < l ∧
    d < c ∧ c < b ∧ b < a ∧ Cell r lo hi i a ∧
    Cell r lo hi j b ∧ Cell r lo hi k c ∧ Cell r lo hi l d

def Interior (r c : Nat) (lo hi : Nat → Nat) (i j : Nat) : Prop :=
  0 < i ∧ i < r ∧ 0 < j ∧ j < c ∧ Cell r lo hi i j

theorem distinctInteriorRows {r c : Nat} {lo hi : Nat → Nat}
    (hs : Shape r c lo hi) (hw : WidthThree r lo hi)
    {i j a b : Nat} (hij : i < j)
    (ha : Interior r c lo hi i a) (hb : Interior r c lo hi j b) : a = b := by
  rcases hs with ⟨hr,hc,hlo,hhi,hnon,hmono,hov⟩
  rcases ha with ⟨hi0,hir,ha0,hac,hca⟩
  rcases hb with ⟨hj0,hjr,hb0,hbc,hcb⟩
  have htop : Cell r lo hi 0 c := by
    exact ⟨by omega,by rw [← hhi]; exact hnon 0 (by omega),by omega⟩
  have hbottom : Cell r lo hi r 0 := by exact ⟨by omega,by omega,by omega⟩
  have hnot : ∀ x y, 0 < y → y < x → x < c →
      Cell r lo hi i x → Cell r lo hi j y → False := by
    intro x y hy hyx hx hcx hcy
    exact hw ⟨0,i,j,r,c,x,y,0,hi0,hij,hjr,hy,hyx,hx,htop,hcx,hcy,hbottom⟩
  by_cases hab : a < b
  · have hm := hmono i j (by omega) (by omega)
    rcases hca with ⟨h1,h2,h3⟩
    rcases hcb with ⟨h4,h5,h6⟩
    exact False.elim (hnot b a ha0 hab hbc
      ⟨h1,by omega,by omega⟩ ⟨h4,by omega,by omega⟩)
  · by_cases hba : b < a
    · exact False.elim (hnot a b hb0 hba hac hca hcb)
    · omega

theorem interiorLine {r c : Nat} {lo hi : Nat → Nat}
    (hs : Shape r c lo hi) (hw : WidthThree r lo hi) :
    (∃ k, ∀ i j, Interior r c lo hi i j → i = k) ∨
    (∃ a, ∀ i j, Interior r c lo hi i j → j = a) := by
  classical
  by_cases h : ∃ i j a b, i < j ∧ Interior r c lo hi i a ∧ Interior r c lo hi j b
  · rcases h with ⟨i,j,a,b,hij,ha,hb⟩
    have heq := distinctInteriorRows hs hw hij ha hb
    right
    refine ⟨a,?_⟩
    intro k t ht
    by_cases hki : k < i
    · exact distinctInteriorRows hs hw hki ht ha
    · by_cases hik : i < k
      · exact (distinctInteriorRows hs hw hik ha ht).symm
      · have hkj : k < j := by omega
        have htb := distinctInteriorRows hs hw hkj ht hb
        omega
  · left
    by_cases hn : ∃ i j, Interior r c lo hi i j
    · rcases hn with ⟨k,a,ha⟩
      refine ⟨k,?_⟩
      intro i j hj
      by_cases hik : i < k
      · exact False.elim (h ⟨i,k,j,a,hik,hj,ha⟩)
      · by_cases hki : k < i
        · exact False.elim (h ⟨k,i,a,j,hki,ha,hj⟩)
        · omega
    · exact ⟨0,fun i j hj => False.elim (hn ⟨i,j,hj⟩)⟩

theorem noInteriorRowSingleton {r c : Nat} {lo hi : Nat → Nat}
    (hs : Shape r c lo hi) {i : Nat} (hi0 : 0 < i) (hir : i < r)
    (hn : ∀ a, ¬ Interior r c lo hi i a) :
    (lo i = 0 ∧ hi i = 0) ∨ (lo i = c ∧ hi i = c) := by
  have hnon := hs.2.2.2.2.1 i (by omega)
  have hupper : hi i ≤ c := by
    have hh := (hs.2.2.2.2.2.1 0 i (by omega) (by omega)).2
    rw [hs.2.2.2.1] at hh
    exact hh
  have he : ¬ (lo i ≤ 1 ∧ 1 ≤ hi i) := by
    intro h
    exact hn 1 ⟨hi0,hir,by omega,by have := hs.2.1; omega,by omega,h.1,h.2⟩
  by_cases h0 : lo i = 0
  · left; omega
  · right
    by_cases h : lo i = c
    · omega
    · exact False.elim (hn (lo i) ⟨hi0,hir,by omega,by omega,by omega,by omega,hnon⟩)

theorem singleInteriorRowTails {r c : Nat} {lo hi : Nat → Nat} {k a : Nat}
    (hs : Shape r c lo hi) (ha : Interior r c lo hi k a)
    (hone : ∀ i j, Interior r c lo hi i j → i = k) :
    (∀ i, 0 < i → i < k → lo i = c ∧ hi i = c) ∧
    (∀ i, k < i → i < r → lo i = 0 ∧ hi i = 0) ∧
    (1 < k → lo 0 = c ∧ hi k = c) ∧
    (k+1 < r → hi r = 0 ∧ lo k = 0) := by
  rcases ha with ⟨hk0,hkr,ha0,hac,hca⟩
  rcases hca with ⟨hkn,hla,hah⟩
  have hmono := hs.2.2.2.2.2.1
  have hnon := hs.2.2.2.2.1
  have hov := hs.2.2.2.2.2.2
  have htop := hs.2.2.2.1
  have hbottom := hs.2.2.1
  have hup : ∀ i, 0 < i → i < k → lo i = c ∧ hi i = c := by
    intro i hi0 hik
    rcases noInteriorRowSingleton hs hi0 (by omega) (fun j hj => by have h := hone i j hj; omega) with hz | hc
    · have hmk := (hmono i k (by omega) (by omega)).2
      omega
    · exact hc
  have hdown : ∀ i, k < i → i < r → lo i = 0 ∧ hi i = 0 := by
    intro i hki hir
    rcases noInteriorRowSingleton hs (by omega) hir (fun j hj => by have h := hone i j hj; omega) with hz | hc
    · exact hz
    · have hmk := (hmono k i (by omega) (by omega)).1
      omega
  refine ⟨hup,hdown,?_,?_⟩
  · intro hk1
    have h1 := hup 1 (by omega) hk1
    have h2 := hup (k-1) (by omega) (by omega)
    have h3 := (hmono 0 1 (by omega) (by omega)).1
    have h4 := hnon 0 (by omega)
    have h5 := hov (k-1) (by omega)
    have hh : k-1+1=k := by omega
    rw [hh] at h5
    have h6 := (hmono 0 k (by omega) (by omega)).2
    omega
  · intro hkr1
    have h1 := hdown (k+1) (by omega) hkr1
    have h2 := hdown (r-1) (by omega) (by omega)
    have h3 := (hmono (k+1) r (by omega) (by omega)).2
    have h4 := hov k hkr
    omega

#print axioms noInteriorCell
#print axioms interiorSingleton
#print axioms hookOrDual
#print axioms distinctInteriorRows
#print axioms interiorLine
#print axioms noInteriorRowSingleton
#print axioms singleInteriorRowTails
end SkewWidth78
