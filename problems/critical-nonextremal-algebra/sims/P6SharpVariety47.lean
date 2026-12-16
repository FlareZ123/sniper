import Std
open Lean.Grind

/-! Symbolic certificates for the odd-prime Mal'tsev variety.
The manuscript supplies the vector-space, polarization and HSP bridges.
This file proves the exact monomial normal form, rank minors, triangular
independence and numerical dimension bounds without native computation. -/
namespace P6SharpVariety47
set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

abbrev Exp := Nat × Nat

def norm (p : Nat) (e : Exp) : Option Exp :=
  if e.2 ≥ 3 then none
  else if e.1 < p then some e
  else if e.1 = p ∧ e.2 = 0 then some (p-1,2)
  else none

def eadd (e f : Exp) : Exp := (e.1+f.1,e.2+f.2)

def valid (p : Nat) (e : Exp) : Prop := e.1<p ∧ e.2<3

theorem norm_valid (p : Nat) (hp : 0<p) (e f : Exp) (h : norm p e = some f) :
    valid p f := by
  rcases e with ⟨i,j⟩
  rcases f with ⟨a,b⟩
  unfold norm at h
  split at h
  · contradiction
  · split at h
    · simp_all [valid] <;> omega
    · split at h
      · simp_all [valid] <;> omega
      · contradiction

theorem norm_fix (p : Nat) (e : Exp) (h : valid p e) : norm p e = some e := by
  have h1 : ¬ e.2 ≥ 3 := by unfold valid at h; omega
  simp [norm,h1,h.1]

theorem norm_add (p : Nat) (hp : 0<p) (e f : Exp) :
    norm p (eadd e f) = (norm p e).bind (fun g => norm p (eadd g f)) := by
  rcases e with ⟨i,j⟩
  rcases f with ⟨k,l⟩
  by_cases hj : 3≤j
  · have h : 3≤j+l := by omega
    simp [norm,eadd,hj,h]
  · by_cases hi : i<p
    · simp [norm,eadd,hj,hi]
    · by_cases h : i=p ∧ j=0
      · rcases h with ⟨he,hz⟩
        subst i; subst j
        simp only [norm,eadd,Option.bind_some,Nat.zero_add]
        by_cases hk : k=0
        · subst k
          by_cases hl : l=0
          · subst l
            have hlt : p-1<p := by omega
            simp [hlt]
          · have hge : 3≤2+l := by omega
            have hn : ¬(p+0=p ∧ l=0) := by omega
            simp [hge,hl]
        · have hlt : ¬p+k<p := by omega
          have hlt' : ¬p-1+k<p := by omega
          have he : ¬(p+k=p ∧ l=0) := by omega
          have he' : ¬(p-1+k=p ∧ 2+l=0) := by omega
          simp [hlt,hlt',he,he'] <;> omega
      · have hlt : ¬i+k<p := by omega
        have he : ¬(i+k=p ∧ j+l=0) := by omega
        simp [norm,eadd,hj,hi,h,hlt,he] <;> omega

-- A monomial product is associative even before linear extension.
def product (p : Nat) (x y : Option Exp) : Option Exp :=
  x.bind (fun e => y.bind (fun f => norm p (eadd e f)))

theorem eadd_comm (x y : Exp) : eadd x y=eadd y x := by
  rcases x with ⟨a,b⟩; rcases y with ⟨c,d⟩; simp [eadd,Nat.add_comm]

theorem eadd_assoc (x y z : Exp) : eadd (eadd x y) z=eadd x (eadd y z) := by
  rcases x with ⟨a,b⟩; rcases y with ⟨c,d⟩; rcases z with ⟨e,f⟩
  simp [eadd,Nat.add_assoc]

theorem product_comm (p : Nat) (x y : Option Exp) : product p x y=product p y x := by
  cases x <;> cases y <;> simp [product,eadd_comm]

theorem product_assoc (p : Nat) (hp : 0<p) (x y z : Option Exp) :
    product p (product p x y) z=product p x (product p y z) := by
  cases x <;> cases y <;> cases z <;> simp [product]
  rename_i a b c
  rw [← norm_add p hp, eadd_assoc, eadd_comm a (eadd b c), norm_add p hp]
  cases norm p (eadd b c) <;> simp [eadd_comm]

-- Monomials beyond degree p+1 vanish; the deformed pth power is the top.
theorem degree_cutoff (p i j : Nat) (h : p+1<i+j) : norm p (i,j)=none := by
  unfold norm
  dsimp
  split <;> try rfl
  split <;> try omega
  split <;> try rfl
  omega

theorem pure_p (p : Nat) : norm p (p,0)=some (p-1,2) := by simp [norm]

theorem pure_p_times_positive (p i j : Nat) (hp : 0<p) (h : 0<i+j) :
    norm p (p+i,j)=none := by
  unfold norm
  dsimp
  split <;> try rfl
  split <;> try omega
  split <;> try rfl
  omega

-- Degree-p+1 pairing coefficients for the corrected Mal'tsev form.
def top (n i j : Nat) : Nat := if 2≤i+j ∧ i+j+2≤n then 1 else 0

def pick5 (k : Nat) (i : Fin 5) : Nat :=
  if i.val≤2 then i.val else if i.val=3 then k-1 else k

def pattern5 (i j : Fin 5) : Nat :=
  if (i.val+j.val<2) ∨ (6<i.val+j.val) then 0 else 1

theorem five_minor (k l : Nat) (hk : 4≤k) (hl : 4≤l) (i j : Fin 5) :
    top (k+l) (pick5 k i) (pick5 l j)=pattern5 i j := by
  unfold top pick5 pattern5
  split <;> split <;> try rfl
  all_goals split <;> try omega
  all_goals split <;> try omega
  all_goals split <;> try omega
  all_goals split <;> omega

-- The three central row types are constants: all other rows are the
-- two left edge and two right edge rows. Thus rank <= 5, uniformly.
theorem middle_rows (k l i j : Nat) (hi : 2≤i) (hi' : i+2≤k) (hj : j≤l) :
    top (k+l) i j=1 := by
  unfold top; split <;> omega

theorem rank_five_row_rep (k l i : Nat) (hk : 4≤k) (hl : 4≤l) (hi : i≤k) :
    ∃ r : Fin 5, ∀ j, j≤l → top (k+l) i j=top (k+l) (pick5 k r) j := by
  by_cases h0 : i=0
  · exact ⟨0, by subst i; intro j hj; rfl⟩
  by_cases h1 : i=1
  · exact ⟨1, by subst i; intro j hj; rfl⟩
  by_cases h2 : i=k
  · refine ⟨4,?_⟩; subst i; intro j hj; rfl
  by_cases h3 : i+1=k
  · refine ⟨3,?_⟩; intro j hj
    have he : i=k-1 := by omega
    rw [he]; rfl
  · refine ⟨2,?_⟩; intro j hj
    change top (k+l) i j=top (k+l) 2 j
    rw [middle_rows k l i j (by omega) (by omega) hj,
      middle_rows k l 2 j (by omega) (by omega) hj]

variable {F : Type} [Field F]

-- Left inverse for the fixed 5x5 corner minor; works over every field.
theorem five_minor_injective (a b c d e : F)
    (h0 : c+d+e=0) (h1 : b+c+d+e=0) (h2 : a+b+c+d+e=0)
    (h3 : a+b+c+d=0) (h4 : a+b+c=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 := by grind

-- Analogous 1,2,3,4 minors when min(k,l)<4; their explicit row patterns.
def pickSmall (k l : Nat) (j : Nat) : Nat :=
  if k=0 then 2 else if k=1 then j+1
  else if k=2 then (if j=2 then l else j)
  else if j<2 then j else l-3+j

def smallPattern (k i j : Nat) : Nat :=
  if k=0 then 1 else if k=1 then (if i+j=0 then 0 else 1)
  else if k=2 then (if (i=0 ∧ j=2) ∨ (i=1 ∧ j=1) ∨ (i=2 ∧ j≤1) then 1 else 0)
  else if 2≤i+j ∧ i+j≤4 then 1 else 0

theorem small_minor (k l i j : Nat) (hk : k≤3) (hl : k≤l) (hn : 6≤k+l)
    (hi : i≤k) (hj : j≤k) :
    top (k+l) i (pickSmall k l j)=smallPattern k i j := by
  have hkcases : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases hkcases with h|h|h|h <;> subst k
  all_goals unfold pickSmall smallPattern top
  all_goals try simp only [ite_true, ite_false]
  all_goals repeat first | rfl | omega | split

theorem four_minor_injective (a b c d : F) (h0 : c+d=0)
    (h1 : b+c+d=0) (h2 : a+b+c=0) (h3 : a+b=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by grind

theorem three_minor_injective (a b c : F) (h0 : c=0)
    (h1 : b=0) (h2 : a+b=0) : a=0 ∧ b=0 ∧ c=0 := by grind

theorem two_minor_injective (a b : F) (h0 : b=0) (h1 : a+b=0) : a=0 ∧ b=0 := by grind

-- Sharp lower bound: multiply degree-k monomials with b-exponents j=0,1,2
-- by degree-(p+1-k) monomials with b-exponents 2-i. Every below-diagonal
-- product has an exponent >=p and the diagonal is (p-1,2).
theorem lower_pair_exponents (p k i j : Nat) (hp : 3≤p)
    (hk : 2≤k) (hk' : k≤p-1) (hi : i≤2) (hj : j≤2) :
    (k-j)+(p-1-k+i)+(j+(2-i))=p+1 ∧
    (i=j → (k-j)+(p-1-k+i)=p-1 ∧ j+(2-i)=2) ∧
    (j<i → p≤(k-j)+(p-1-k+i)) := by omega

theorem triangular3 (a b c t u v w : F) (ht : t≠0)
    (h2 : t*c=0) (h1 : t*b+u*c=0) (h0 : t*a+v*b+w*c=0) :
    a=0 ∧ b=0 ∧ c=0 := by grind

theorem triangular2 (a b t u : F) (ht : t≠0)
    (h1 : t*b=0) (h0 : t*a+u*b=0) : a=0 ∧ b=0 := by grind

-- Dimensions after counting the homogeneous basis and the two halves of
-- the annihilator-pairing upper bound (p=2m-1).
theorem dimension_gap (m : Nat) (hm : 2≤m) :
    (m+1)*(m+1)-1 = (3*(2*m-1)-1) + (m-2)*(m-2) := by
  have h : (m+1)*(m+1) = 3*(2*m-1)+(m-2)*(m-2) := by
    obtain ⟨k,rfl⟩ : ∃ k,m=k+2 := ⟨m-2,by omega⟩
    simp only [Nat.add_sub_cancel, Nat.add_mul,Nat.mul_add]
    omega
  omega

#print axioms norm_add
#print axioms product_assoc
#print axioms degree_cutoff
#print axioms pure_p_times_positive
#print axioms five_minor
#print axioms rank_five_row_rep
#print axioms five_minor_injective
#print axioms small_minor
#print axioms four_minor_injective
#print axioms lower_pair_exponents
#print axioms triangular3
#print axioms dimension_gap
end P6SharpVariety47
