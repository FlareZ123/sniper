import Std
namespace DigitClusters79

-- All integer vertices in the span remain in the span under a reverse edge.
-- D = (B-1)*L + r, 0 <= r < B-1 is the diameter bound.
theorem confinement (B L D r : Nat) (hB : 2 <= B)
    (hr : r < B-1) (hD : D = (B-1)*L+r)
    (v e d j : Int) (hv : v.natAbs <= L) (hed : (e-d).natAbs <= D)
    (H : (B : Int)*j = v+e-d) : j.natAbs <= L := by
  have ht := Int.natAbs_add_le v (e-d)
  have he : (B : Int)*j = v+(e-d) := by omega
  rw [← he, Int.natAbs_mul] at ht
  simp at ht
  have hBL : B*L = (B-1)*L+L := by
    have hb : B = B-1+1 := by omega
    calc B*L = (B-1+1)*L := by rw [← hb]
      _ = _ := by simp [Nat.add_mul]
  have h1 : B*j.natAbs <= B*L+r := by omega
  by_cases hn : j.natAbs <= L
  · exact hn
  · have h2 : B*(L+1) <= B*j.natAbs := Nat.mul_le_mul_left _ (by omega)
    rw [Nat.mul_add] at h2
    simp at h2
    omega

-- A large inter-cluster transition lands far from zero.
theorem large_step (B G L : Nat) (v e d j : Int)
    (hv : v.natAbs <= L) (hgap : G <= (e-d).natAbs)
    (H : (B : Int)*j = v+e-d) : G <= B*j.natAbs + L := by
  have ht := Int.natAbs_sub_le ((B:Int)*j) v
  have he : (B:Int)*j-v=e-d := by omega
  rw [he, Int.natAbs_mul] at ht
  simp at ht
  omega

-- A small intra-cluster transition can reduce the magnitude by at most B.
theorem small_step (B C : Nat) (v e d j : Int)
    (hed : (e-d).natAbs <= C) (H : (B : Int)*j = v+e-d) :
    v.natAbs <= B*j.natAbs+C := by
  have ht := Int.natAbs_sub_le ((B:Int)*j) (e-d)
  have he : (B:Int)*j-(e-d)=v := by omega
  rw [he, Int.natAbs_mul] at ht
  simp at ht
  omega

-- Geometric backward radius without division: if a magnitude <= C*B^r
-- in the scaled form (B-1)*m+C, then a small predecessor is <= C*B^(r+1).
theorem backward_step (B C u v r : Nat) (hB : 1 <= B)
    (h : u <= B*v+C) (ht : (B-1)*v+C <= C*B^r) :
    (B-1)*u+C <= C*B^(r+1) := by
  have h1 : (B-1)*u <= (B-1)*(B*v+C) := Nat.mul_le_mul_left _ h
  have h2 : (B-1)*(B*v+C)+C = B*((B-1)*v+C) := by
    have hb : (B-1)*C+C=B*C := by
      calc (B-1)*C+C = (B-1+1)*C := by simp [Nat.add_mul]
        _ = B*C := by congr 1; omega
    simp only [Nat.mul_add]
    rw [show (B-1)*(B*v)=B*((B-1)*v) by ac_rfl]
    omega
  have h3 := Nat.mul_le_mul_left B ht
  rw [Nat.pow_succ]
  have h4 : B*(C*B^r)=C*(B^r*B) := by ac_rfl
  omega

-- Exact residue uniqueness of words, with the low-order digit first.
def value (B : Int) : List Int → Int
  | [] => 0
  | d::ds => d+B*value B ds

theorem word_unique (B : Int) (hB : B ≠ 0) (D : Int → Prop)
    (hD : ∀ d e, D d → D e → d%B=e%B → d=e)
    (xs ys : List Int) (hlen : xs.length=ys.length)
    (hx : ∀ d, d∈xs → D d) (hy : ∀ d, d∈ys → D d)
    (hmod : B^xs.length ∣ value B xs-value B ys) : xs=ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons d ds ih =>
    cases ys with
    | nil => simp at hlen
    | cons e es =>
      have ht : ds.length=es.length := by simpa using hlen
      have hd : D d := hx d List.mem_cons_self
      have he : D e := hy e List.mem_cons_self
      have hpow : B ∣ B^(d::ds).length := by
        simp [Int.pow_succ, Int.dvd_mul_left]
      have hsmall := Int.dvd_trans hpow hmod
      have hdiff : B ∣ d-e := by
        have hs : B ∣ B*(value B ds-value B es) := Int.dvd_mul_right ..
        have hsub := Int.dvd_sub hsmall hs
        simp only [value] at hsub
        have eq : d+B*value B ds-(e+B*value B es)-B*(value B ds-value B es)=d-e := by
          grind
        rwa [eq] at hsub
      have hde : d=e := hD d e hd he (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd hdiff))
      subst e
      have hdvd : B*B^ds.length ∣ B*(value B ds-value B es) := by
        simp only [List.length_cons, Int.pow_succ, value] at hmod
        have h1 : B^ds.length*B=B*B^ds.length := Int.mul_comm ..
        have h2 : d+B*value B ds-(d+B*value B es)=B*(value B ds-value B es) := by grind
        rwa [h1,h2] at hmod
      have htail := (Int.mul_dvd_mul_iff_left hB).mp hdvd
      have hh := ih es ht (fun x hx' => hx x (List.mem_cons_of_mem _ hx')) (fun x hy' => hy x (List.mem_cons_of_mem _ hy')) htail
      rw [hh]

-- Telescoping carry relation, with labels in reverse traversal order.
-- B*j_n = v_(n-1)+e_n-d_n. Each list pair stores (d,e).
def validCarry (B : Int) : Int → List (Int × Int) → Int → Prop
  | v, [], w => v=w
  | v, (d,e)::rest, w => ∃ j, B*j=v+e-d ∧ validCarry B j rest w

def delta (B : Int) : List (Int × Int) → Int
  | [] => 0
  | (d,e)::rest => e-d+B*delta B rest

theorem carry_telescope (B v w : Int) (p : List (Int × Int))
    (h : validCarry B v p w) : B^p.length*w=v+delta B p := by
  induction p generalizing v with
  | nil => simp [validCarry] at h; simp [delta,h]
  | cons de ps ih =>
    rcases de with ⟨d,e⟩
    rcases h with ⟨j,hj,hrest⟩
    have ht := ih j hrest
    simp only [List.length_cons, Int.pow_succ, delta]
    calc B^ps.length*B*w = B*(B^ps.length*w) := by ac_rfl
      _ = B*(j+delta B ps) := by rw [ht]
      _ = v+(e-d+B*delta B ps) := by grind

-- Residue zero cannot leave zero: uniqueness modulo the base makes the
-- two digits equal. A zero carry can never later take a large edge.
theorem zero_absorbing (B : Int) (hB : B ≠ 0)
    (D : Int → Prop) (hD : ∀ d e, D d → D e → d%B=e%B → d=e)
    (d e j : Int) (hd : D d) (he : D e) (h : B*j=e-d) : j=0 ∧ e=d := by
  have hdvd : B ∣ e-d := ⟨j,h.symm⟩
  have heq := hD e d he hd (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd hdvd))
  subst e
  constructor
  · have hz : B*j=0 := by simpa using h
    exact (Int.mul_eq_zero.mp hz).resolve_left hB
  · rfl


-- A nonempty finite residue set cannot be invariant under a nonzero
-- short translation v when |v|*|S| is strictly smaller than the modulus.
-- This is the orbit-counting obstruction that works for composite bases
-- too, even if the partition of single-digit residues is periodic.
theorem no_small_invariant_set (M v x : Int) (S : List Int)
    (hv : v ≠ 0) (hsize : S.length*v.natAbs < M.natAbs)
    (hx : x ∈ S) (hxmod : x%M=x)
    (H : ∀ y, y∈S → (y+v)%M∈S) : False := by
  let f : Nat → Int := fun i => (x+(i:Int)*v)%M
  have hmem : ∀ i, f i∈S := by
    intro i
    induction i with
    | zero => simpa [f,hxmod] using hx
    | succ i ih =>
      have ht := H (f i) ih
      have he : x+((i+1:Nat):Int)*v = x+(i:Int)*v+v := by
        simp [Int.add_mul, Int.add_assoc]
      simpa only [f, Int.emod_add_emod, he] using ht
  have hdistinct : ∀ i j : Nat, i<j → j<S.length+1 → f i≠f j := by
    intro i j hij hj he
    have hmod : M ∣ (x+(j:Int)*v)-(x+(i:Int)*v) :=
      Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he.symm)
    have heq : (x+(j:Int)*v)-(x+(i:Int)*v)=((j:Int)-(i:Int))*v := by grind
    rw [heq] at hmod
    have hdiff : ((j:Int)-(i:Int)).natAbs <= S.length := by omega
    have hlt : (((j:Int)-(i:Int))*v).natAbs < M.natAbs := by
      rw [Int.natAbs_mul]
      exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ hdiff) hsize
    have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hmod hlt
    have hzero := (Int.mul_eq_zero.mp hz).resolve_right hv
    omega
  let L := (List.range (S.length+1)).map f
  have hn : L.Nodup := by
    show List.Pairwise (· ≠ ·) ((List.range (S.length+1)).map f)
    apply List.pairwise_map.mpr
    apply List.pairwise_lt_range.imp_of_mem
    intro i j hi hj hij
    exact hdistinct i j hij (List.mem_range.mp hj)
  have hs : L ⊆ S := by
    intro y hy
    rcases List.mem_map.mp hy with ⟨i,hi,he⟩
    rw [← he]
    exact hmem i
  have hle := hn.length_le_of_subset hs
  simp [L] at hle
  omega

end DigitClusters79
#print axioms DigitClusters79.confinement
#print axioms DigitClusters79.large_step
#print axioms DigitClusters79.small_step
#print axioms DigitClusters79.backward_step
#print axioms DigitClusters79.word_unique
#print axioms DigitClusters79.carry_telescope
#print axioms DigitClusters79.zero_absorbing

#print axioms DigitClusters79.no_small_invariant_set
