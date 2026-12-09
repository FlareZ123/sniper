import Std

namespace TwinPalette79

-- Column multiplicities of weights 0,1,2,3. Choose i of the weight-one
-- and j of the weight-two columns to have a 1 in the first row.
def sector (n1 n2 n3 p1 p2 target : Nat) : Bool :=
  (List.range (n1+1)).any fun i =>
    (List.range (n2+1)).any fun j =>
      ((n3+i+j)%4 == target) &&
      ((0 < n1-i+j) || (((n3+n2-j)%2 == p1) && (p1 == p2)))

def check (n0 n1 n2 n3 p0 p1 p2 : Nat) : Bool :=
  sector n1 n2 n3 p1 p2 p0 || sector n3 n0 n1 p1 p2 (p0+2)

-- All compatible parity profiles at the only finite sizes left by
-- the interval proof (d >= 9 is handled analytically).
def generalCheck (d : Nat) : Bool :=
  (List.range (d+1)).all fun a =>
    (List.range (d-a+1)).all fun b =>
      (List.range (d-a-b+1)).all fun c =>
        let e := d-a-b-c
        (List.range 2).all fun p =>
          (List.range 2).all fun q =>
            check a b c e p q ((b+e+p+q)%2)

def twinCheck (d : Nat) : Bool :=
  (List.range (d+1)).all fun a =>
    (List.range (d-a+1)).all fun b =>
      (List.range (d-a-b+1)).all fun c =>
        let e := d-a-b-c
        let p := (b+e)%2
        check a b c e p (1-p) (1-p)

theorem general6 : generalCheck 6 = true := by decide
theorem general7 : generalCheck 7 = true := by decide
theorem general8 : generalCheck 8 = true := by decide
theorem twin5 : twinCheck 5 = true := by decide

-- When one column is free, replacing its initial residue by residue+2
-- leaves its parity intact. For the special twin row-parity profile,
-- this removes every exceptional configuration at d=2,3,4.
def freeColumnCheck (d : Nat) : Bool :=
  (List.range (d+1)).all fun a =>
    (List.range (d-a+1)).all fun b =>
      (List.range (d-a-b+1)).all fun c =>
        let e := d-a-b-c
        let p := (b+e)%2
        let q := 1-p
        let ok := check a b c e p q q
        (a == 0 || ok || check (a-1) b (c+1) e p q q) &&
        (b == 0 || ok || check a (b-1) c (e+1) p q q) &&
        (c == 0 || ok || check (a+1) b (c-1) e p q q) &&
        (e == 0 || ok || check a (b+1) c (e-1) p q q)

theorem free2 : freeColumnCheck 2 = true := by decide
theorem free3 : freeColumnCheck 3 = true := by decide
theorem free4 : freeColumnCheck 4 = true := by decide

-- A proper interior first-row count always permits a column with
-- exactly one spare-row 1. In fact a flexible column can be chosen
-- without any condition on the parity of that count.
theorem interior_flexible (a b t : Nat) (h0 : 0 < t) (h1 : t < a+b) :
    ∃ i j : Nat, i ≤ a ∧ j ≤ b ∧ i+j=t ∧ 0 < a-i+j := by
  by_cases h : t ≤ b
  · exact ⟨0,t,by omega,h,by omega,by omega⟩
  · exact ⟨t-b,b,by omega,by omega,by omega,by omega⟩

-- A block of at least five optional columns always has four strictly
-- interior first-row counts, hence any requested residue modulo four.
theorem long_interval (base width target : Nat) (hw : 5 ≤ width) (ht : target < 4) :
    ∃ r : Nat, base < r ∧ r < base+width ∧ r%4=target := by
  refine ⟨base+1+((target+4-(base+1)%4)%4), ?_, ?_, ?_⟩
  · omega
  · omega
  · omega

theorem sector_interior (n1 n2 n3 p1 p2 target : Nat)
    (hw : 5 ≤ n1+n2) (ht : target < 4) :
    sector n1 n2 n3 p1 p2 target = true := by
  obtain ⟨r, hr0, hr1, hrmod⟩ := long_interval n3 (n1+n2) target hw ht
  obtain ⟨i,j,hi,hj,hij,hflex⟩ := interior_flexible n1 n2 (r-n3) (by omega) (by omega)
  unfold sector
  apply List.any_eq_true.mpr
  refine ⟨i, List.mem_range.mpr (by omega), ?_⟩
  apply List.any_eq_true.mpr
  refine ⟨j, List.mem_range.mpr (by omega), ?_⟩
  have heq : (n3+i+j)%4 = target := by omega
  simp [heq, hflex]

theorem general_large (a b c e p q r : Nat)
    (hd : 9 ≤ a+b+c+e) (hp : p < 2) : check a b c e p q r = true := by
  unfold check
  rw [Bool.or_eq_true]
  by_cases h : 5 ≤ b+c
  · exact Or.inl (sector_interior b c e q r p h (by omega))
  · exact Or.inr (sector_interior e a b q r (p+2) (by omega) (by omega))

theorem general_extract (d a b c e p q : Nat)
    (h : generalCheck d = true) (hs : a+b+c+e=d) (hp : p<2) (hq : q<2) :
    check a b c e p q ((b+e+p+q)%2) = true := by
  unfold generalCheck at h
  have h1 := List.all_eq_true.mp h a (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 b (List.mem_range.mpr (by omega))
  have h3 := List.all_eq_true.mp h2 c (List.mem_range.mpr (by omega))
  have h4 := List.all_eq_true.mp h3 p (List.mem_range.mpr hp)
  have h5 := List.all_eq_true.mp h4 q (List.mem_range.mpr hq)
  have he : d-a-b-c=e := by omega
  simpa only [he] using h5

-- All degrees >= 6, all compatible row parities.
theorem general_matrix (a b c e p q r : Nat)
    (hd : 6 ≤ a+b+c+e) (hp : p<2) (hq : q<2) (hr : r=(b+e+p+q)%2) :
    check a b c e p q r = true := by
  by_cases hl : 9 ≤ a+b+c+e
  · exact general_large a b c e p q r hl hp
  · have hs : a+b+c+e=6 ∨ a+b+c+e=7 ∨ a+b+c+e=8 := by omega
    rw [hr]
    rcases hs with h6|h7|h8
    · exact general_extract 6 a b c e p q general6 h6 hp hq
    · exact general_extract 7 a b c e p q general7 h7 hp hq
    · exact general_extract 8 a b c e p q general8 h8 hp hq

theorem twin_extract (d a b c e : Nat)
    (h : twinCheck d = true) (hs : a+b+c+e=d) :
    check a b c e ((b+e)%2) (1-(b+e)%2) (1-(b+e)%2) = true := by
  unfold twinCheck at h
  have h1 := List.all_eq_true.mp h a (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 b (List.mem_range.mpr (by omega))
  have h3 := List.all_eq_true.mp h2 c (List.mem_range.mpr (by omega))
  have he : d-a-b-c=e := by omega
  simpa only [he] using h3

theorem twin_matrix (a b c e : Nat) (hd : 5 ≤ a+b+c+e) :
    check a b c e ((b+e)%2) (1-(b+e)%2) (1-(b+e)%2) = true := by
  by_cases h : 6 ≤ a+b+c+e
  · apply general_matrix a b c e ((b+e)%2) (1-(b+e)%2) (1-(b+e)%2) h <;> omega
  · exact twin_extract 5 a b c e twin5 (by omega)

-- A compressed actual binary 3-row matrix: each field is the number
-- of columns with the indicated triple of row entries.
structure MatrixCounts where
  c000 : Nat
  c001 : Nat
  c010 : Nat
  c011 : Nat
  c100 : Nat
  c101 : Nat
  c110 : Nat
  c111 : Nat

def MatrixCounts.realizes (x : MatrixCounts) (a b c e target q r : Nat) : Prop :=
  x.c000 = a ∧ x.c001+x.c010+x.c100 = b ∧
  x.c011+x.c101+x.c110 = c ∧ x.c111=e ∧
  (x.c100+x.c101+x.c110+x.c111)%4=target ∧
  (x.c010+x.c011+x.c110+x.c111)%2=q ∧
  (x.c001+x.c011+x.c101+x.c111)%2=r

theorem sector_construct (a b c e target q r : Nat)
    (h : sector b c e q r target = true)
    (hq : q<2) (hr : r=(b+e+target+q)%2) :
    ∃ x : MatrixCounts, x.realizes a b c e target q r := by
  unfold sector at h
  obtain ⟨i,hi,h⟩ := List.any_eq_true.mp h
  obtain ⟨j,hj,h⟩ := List.any_eq_true.mp h
  have hib : i≤b := by have := List.mem_range.mp hi; omega
  have hjc : j≤c := by have := List.mem_range.mp hj; omega
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  obtain ⟨h0,hf⟩ := h
  let forced := e+c-j
  let flex := b-i+j
  have ht : ∃ t : Nat, t≤flex ∧ (forced+t)%2=q := by
    rcases hf with hpos|⟨heq,_⟩
    · refine ⟨(q+forced)%2, ?_, ?_⟩
      · dsimp [flex]; omega
      · omega
    · exact ⟨0,by omega,by simpa [forced] using heq⟩
  obtain ⟨t,ht,htp⟩ := ht
  let u := min t (b-i)
  let v := t-u
  have hu : u≤b-i := Nat.min_le_right _ _
  have hut : u≤t := Nat.min_le_left _ _
  have huv : u+v=t := by dsimp [v]; omega
  have hv : v≤j := by
    dsimp [u,v,flex] at *
    omega
  refine ⟨⟨a,b-i-u,u,c-j,i,j-v,v,e⟩, ?_⟩
  dsimp only [MatrixCounts.realizes]
  refine ⟨rfl,by omega,by omega,rfl,?_,?_,?_⟩
  · omega
  · dsimp [forced] at htp; omega
  · dsimp [forced] at htp; omega

-- A genuine compressed matrix exists in one of the two sectors.
theorem matrix_construct (a b c e p q r : Nat)
    (hd : 6 ≤ a+b+c+e) (hp : p<2) (hq : q<2) (hr : r=(b+e+p+q)%2) :
    (∃ x : MatrixCounts, x.realizes a b c e p q r) ∨
    (∃ x : MatrixCounts, x.realizes c e a b (p+2) q r) := by
  have h := general_matrix a b c e p q r hd hp hq hr
  unfold check at h
  rw [Bool.or_eq_true] at h
  rcases h with h|h
  · exact Or.inl (sector_construct a b c e p q r h hq hr)
  · exact Or.inr (sector_construct c e a b (p+2) q r h hq (by omega))

#print axioms matrix_construct
#print axioms sector_construct
#print axioms twin_matrix
#print axioms general_matrix
#print axioms general6
#print axioms general7
#print axioms general8
#print axioms twin5
#print axioms free2
#print axioms free3
#print axioms free4
#print axioms interior_flexible
#print axioms long_interval

end TwinPalette79
