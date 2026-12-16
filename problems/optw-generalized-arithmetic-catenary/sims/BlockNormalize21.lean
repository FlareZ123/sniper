import Std

namespace BlockNormalize21

-- A list represents a multiset of arithmetic-block indices, 0,...,K.
-- A permutation changes no factorization; a pair move replaces only two
-- atoms at fixed total count and position sum. A context atom is common.
inductive Chain (K : Nat) : List Nat → List Nat → Prop
  | refl (xs) : Chain K xs xs
  | perm {xs ys} : xs.Perm ys → Chain K xs ys
  | pair (xs : List Nat) (i j u v : Nat) :
      i ≤ K → j ≤ K → u ≤ K → v ≤ K → i+j=u+v →
      Chain K (i::j::xs) (u::v::xs)
  | cons (i) {xs ys} : Chain K xs ys → Chain K (i::xs) (i::ys)
  | trans {xs ys zs} : Chain K xs ys → Chain K ys zs → Chain K xs zs

theorem chainSymm {K : Nat} {xs ys : List Nat} (h : Chain K xs ys) : Chain K ys xs := by
  induction h with
  | refl xs => exact Chain.refl xs
  | perm h => exact Chain.perm h.symm
  | pair xs i j u v hi hj hu hv h => exact Chain.pair xs u v i j hu hv hi hj h.symm
  | cons i _ ih => exact Chain.cons i ih
  | trans _ _ ih1 ih2 => exact Chain.trans ih2 ih1

theorem chainPreserves {K : Nat} {xs ys : List Nat} (h : Chain K xs ys) :
    xs.length = ys.length ∧ xs.sum=ys.sum := by
  induction h with
  | refl xs => simp
  | perm h => exact ⟨h.length_eq,h.sum_nat⟩
  | pair xs i j u v hi hj hu hv h => simp; omega
  | cons i _ ih => simp [ih.1,ih.2]
  | trans _ _ ih1 ih2 => exact ⟨ih1.1.trans ih2.1,ih1.2.trans ih2.2⟩

theorem chainBound {K : Nat} {xs ys : List Nat} (h : Chain K xs ys) :
    (∀ i ∈ xs, i ≤ K) → (∀ i ∈ ys, i ≤ K) := by
  induction h with
  | refl xs => exact fun x => x
  | perm h => exact fun hx i hi => hx i (h.mem_iff.mpr hi)
  | pair xs i j u v hi hj hu hv h =>
    intro hx x hm
    simp only [List.mem_cons] at hm
    rcases hm with rfl | rfl | hm
    · exact hu
    · exact hv
    · exact hx x (by simp [hm])
  | cons i _ ih =>
    intro hx x hm
    rcases List.mem_cons.mp hm with rfl | hm
    · exact hx x (by simp)
    · exact ih (fun j hj => hx j (by simp [hj])) x hm
  | trans _ _ ih1 ih2 => exact fun h => ih2 (ih1 h)

def middle (r : Nat) : List Nat := if r=0 then [] else [r]
def norm (K p q r : Nat) : List Nat := middle r ++ List.replicate p K ++ List.replicate q 0

theorem insertZero (K p q r : Nat) : Chain K (0::norm K p q r) (norm K p (q+1) r) := by
  apply Chain.perm
  unfold norm
  rw [List.replicate_succ]
  exact (List.perm_middle (a:=0) (l₁:=middle r ++ List.replicate p K) (l₂:=List.replicate q 0)).symm

theorem insertK (K p q r : Nat) : Chain K (K::norm K p q r) (norm K (p+1) q r) := by
  apply Chain.perm
  unfold norm
  rw [List.replicate_succ, List.append_assoc, List.append_assoc]
  exact (List.perm_middle (a:=K) (l₁:=middle r) (l₂:=List.replicate p K ++ List.replicate q 0)).symm

-- Literal all-order normalization by processing one index at a time.
-- Combining two interior positions makes at least one an endpoint.
theorem normalize (K : Nat) (hK : 0 < K) (xs : List Nat)
    (hx : ∀ i ∈ xs, i ≤ K) : ∃ p q r, r<K ∧ Chain K xs (norm K p q r) := by
  induction xs with
  | nil => exact ⟨0,0,0,hK,by simpa [norm,middle] using Chain.refl (K:=K) []⟩
  | cons i xs ih =>
    have hi := hx i (by simp)
    obtain ⟨p,q,r,hr,hc⟩ := ih (fun j hj => hx j (by simp [hj]))
    have H := Chain.cons i hc
    by_cases h0 : i=0
    · subst i
      exact ⟨p,q+1,r,hr,Chain.trans H (insertZero K p q r)⟩
    by_cases hk : i=K
    · subst i
      exact ⟨p+1,q,r,hr,Chain.trans H (insertK K p q r)⟩
    have hit : i<K := by omega
    by_cases hr0 : r=0
    · subst r
      exact ⟨p,q,i,hit,by simpa [norm,middle,h0] using H⟩
    let L := List.replicate p K ++ List.replicate q 0
    have H' : Chain K (i::xs) (i::r::L) := by simpa [norm,middle,hr0,L] using H
    by_cases hlt : i+r<K
    · have H1 := Chain.pair L i r (i+r) 0 hi (by omega) (by omega) (by omega) (by omega)
      have H2 : Chain K ((i+r)::0::L) (norm K p (q+1) (i+r)) := by
        have H2 := Chain.cons (i+r) (insertZero K p q 0)
        simpa [norm,middle,h0,hr0,L] using H2
      exact ⟨p,q+1,i+r,hlt,Chain.trans (Chain.trans H' H1) H2⟩
    by_cases heq : i+r=K
    · have H1 := Chain.pair L i r K 0 hi (by omega) (by omega) (by omega) (by omega)
      have H2 : Chain K (K::0::L) (norm K (p+1) (q+1) 0) := by
        have H2 := Chain.cons K (insertZero K p q 0)
        simpa [norm,middle,L,List.replicate_succ] using H2
      exact ⟨p+1,q+1,0,hK,Chain.trans (Chain.trans H' H1) H2⟩
    have hpos : i+r-K≠0 := by omega
    have hbound : i+r-K<K := by omega
    have H1 := Chain.pair L i r (i+r-K) K hi (by omega) (by omega) (by omega) (by omega)
    have H2 : Chain K ((i+r-K)::K::L) (norm K (p+1) q (i+r-K)) := by
      simpa [norm,middle,hpos,L,List.replicate_succ] using Chain.refl (K:=K) ((i+r-K)::K::L)
    exact ⟨p+1,q,i+r-K,hbound,Chain.trans (Chain.trans H' H1) H2⟩

theorem normCount (K p q r : Nat) : (norm K p q r).length = p+q+(if r=0 then 0 else 1) := by
  by_cases h : r=0 <;> simp [norm,middle,h] <;> omega

theorem normSum (K p q r : Nat) : (norm K p q r).sum = K*p+r := by
  by_cases h : r=0 <;> simp [norm,middle,h,List.sum_append,Nat.mul_comm] <;> omega

theorem normUnique (K p q r P Q R : Nat) (hK : 0<K) (hr : r<K) (hR : R<K)
    (hl : (norm K p q r).length=(norm K P Q R).length)
    (hs : (norm K p q r).sum=(norm K P Q R).sum) : p=P ∧ q=Q ∧ r=R := by
  rw [normSum,normSum] at hs
  have H := (Nat.div_mod_unique (a:=K*p+r) (b:=K) (d:=p) (c:=r) hK).mpr ⟨by omega,hr⟩
  have H' := (Nat.div_mod_unique (a:=K*p+r) (b:=K) (d:=P) (c:=R) hK).mpr ⟨by omega,hR⟩
  have hp : p=P := H.1.symm.trans H'.1
  have hrr : r=R := H.2.symm.trans H'.2
  subst P
  subst R
  rw [normCount,normCount] at hl
  exact ⟨rfl,by omega,rfl⟩

-- Every pair with equal count and position sum is joined by at-most-two-atom
-- replacements (with arbitrary shared context), for every block length.
theorem sameStateConnected (K : Nat) (hK : 0<K) (xs ys : List Nat)
    (hx : ∀ i ∈ xs, i ≤ K) (hy : ∀ i ∈ ys, i ≤ K)
    (hl : xs.length=ys.length) (hs : xs.sum=ys.sum) : Chain K xs ys := by
  obtain ⟨p,q,r,hr,H⟩ := normalize K hK xs hx
  obtain ⟨P,Q,R,hR,H'⟩ := normalize K hK ys hy
  have h1 := chainPreserves H
  have h2 := chainPreserves H'
  obtain ⟨rfl,rfl,rfl⟩ := normUnique K p q r P Q R hK hr hR (by omega) (by omega)
  exact Chain.trans H (chainSymm H')

#print axioms chainSymm
#print axioms chainPreserves
#print axioms chainBound
#print axioms normalize
#print axioms normUnique
#print axioms sameStateConnected

end BlockNormalize21
