import PrimeQuotientAgent14

namespace Sniper.Agent14.PrimeQuotient
variable {G : Type} [Add G] [Zero G] [Neg G] [Laws G] [DecidableEq G]

def kernel (C : List G) (q : Nat) : List G := C.filter (fun x => decide (mul q x=0))

theorem kernel_mem (C : List G) (all : forall x : G, x∈C) (q : Nat) (x : G) :
    x∈kernel C q ↔ mul q x=0 := by simp [kernel,all]

theorem kernel_nodup (C : List G) (nd : C.Nodup) (q : Nat) : (kernel C q).Nodup :=
  List.filter_sublist.nodup nd

theorem kernel_pow_dvd (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C) (q : Nat) :
    (kernel C q).length ∣ q^(kernel C q).length := by
  apply bounded_exponent_card_divides _ (kernel_nodup C nd q)
  · exact (kernel_mem C all q 0).mpr (mul_zero_arg q)
  · intro a b ha hb
    apply (kernel_mem C all q _).mpr
    rw [mul_add,(kernel_mem C all q a).mp ha,(kernel_mem C all q b).mp hb,zero_add]
  · intro x hx; exact (kernel_mem C all q x).mp hx

theorem fibre_len_count (C : List G) (q : Nat) (b : G) :
    (C.filter (fun x => decide (mul q x=b))).length=(C.map (mul q)).count b := by
  rw [List.count_eq_countP,List.countP_map,List.countP_eq_length_filter]
  congr 1

theorem image_fibre_equal (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C) (q : Nat) (b : G)
    (hb : b∈image C q) : (C.map (mul q)).count b=(kernel C q).length := by
  obtain ⟨a,rfl⟩ := (image_mem C all q b).mp hb
  have hp := (carrier_shift C nd all a).map (mul q)
  have he : (shift a C).map (mul q)=shift (mul q a) (C.map (mul q)) := by
    simp [shift,List.map_map,Function.comp_def,mul_add]
  rw [he] at hp
  exact ((hp.count_eq _).symm.trans (count_shift _ _)).trans (fibre_len_count C q 0).symm

theorem kernel_card_dvd (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C) (q : Nat) :
    (kernel C q).length ∣ C.length := by
  have he := uniform_length (C.map (mul q)) (image C q) (image_nodup C nd q) (fun x hx => by
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    exact (image_mem C all q _).mpr ⟨a,rfl⟩) _ (image_fibre_equal C nd all q)
  rw [List.length_map] at he
  exact ⟨_,he.trans (Nat.mul_comm _ _)⟩

-- A fibre outside the image is empty; every other fibre has kernel size.
theorem fibre_le_kernel (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C) (q : Nat) (b : G) :
    (C.filter (fun x => decide (mul q x=b))).length<=(kernel C q).length := by
  rw [fibre_len_count]
  by_cases hb : b∈image C q
  · rw [image_fibre_equal C nd all q b hb]; exact Nat.le_refl _
  · have hn : b∉C.map (mul q) := by
      intro hm
      obtain ⟨a,ha,he⟩ := List.mem_map.mp hm
      exact hb ((image_mem C all q b).mpr ⟨a,he⟩)
    simp [List.count_eq_zero.mpr hn]

end Sniper.Agent14.PrimeQuotient

namespace Sniper.Agent14.TorsionBound

-- No prime factorization is needed to bound q-torsion. Repeated gcd
-- multiplication gives a finite exact upper bound once it stabilizes.
def primary (N q : Nat) : Nat -> Nat
  | 0 => 1
  | k+1 => Nat.gcd N (q*primary N q k)

theorem gcd_mul_inner (N q x : Nat) : Nat.gcd N (q*x)=Nat.gcd N (q*Nat.gcd N x) := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
    have h1 : Nat.gcd N (q*x)∣q*N := Nat.dvd_trans (Nat.gcd_dvd_left _ _) (Nat.dvd_mul_left _ _)
    have h2 := Nat.gcd_dvd_right N (q*x)
    have h := Nat.dvd_gcd h1 h2
    rw [Nat.gcd_mul_left] at h
    exact h
  · exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _) (Nat.dvd_trans (Nat.gcd_dvd_right _ _) (Nat.mul_dvd_mul_left q (Nat.gcd_dvd_right _ _)))

theorem primary_eq_gcd (N q k : Nat) : primary N q k=Nat.gcd N (q^k) := by
  induction k with
  | zero => simp [primary]
  | succ k ih => rw [primary,ih,← gcd_mul_inner,Nat.pow_succ,Nat.mul_comm (q^k) q]

theorem primary_mono (N q a b : Nat) (h : a<=b) : primary N q a∣primary N q b := by
  rw [primary_eq_gcd,primary_eq_gcd]
  apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
  apply Nat.dvd_trans (Nat.gcd_dvd_right _ _)
  exact Nat.pow_dvd_pow q h

theorem primary_stable (N q k : Nat) (h : primary N q (k+1)=primary N q k) (t : Nat) :
    primary N q (k+t)=primary N q k := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Nat.add_succ,primary,ih]
    exact h

theorem stabilized_dvd (N q k d e : Nat) (h : primary N q (k+1)=primary N q k)
    (hN : d∣N) (hq : d∣q^e) : d∣primary N q k := by
  have hd : d∣primary N q e := by rw [primary_eq_gcd]; exact Nat.dvd_gcd hN hq
  by_cases he : e<=k
  · exact Nat.dvd_trans hd (primary_mono N q e k he)
  · have hk : e=k+(e-k) := by omega
    rw [hk,primary_stable N q k h] at hd
    exact hd

variable {G : Type} [Add G] [Zero G] [Neg G] [PrimeQuotient.Laws G] [DecidableEq G]

theorem kernel_le_primary (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C) (q k : Nat)
    (h : primary C.length q (k+1)=primary C.length q k) :
    (PrimeQuotient.kernel C q).length<=primary C.length q k := by
  have hd := stabilized_dvd C.length q k _ _ h (PrimeQuotient.kernel_card_dvd C nd all q)
    (PrimeQuotient.kernel_pow_dvd C nd all q)
  have hn : 0<C.length := List.length_pos_of_mem (all 0)
  exact Nat.le_of_dvd (by rw [primary_eq_gcd]; exact Nat.gcd_pos_of_pos_left _ hn) hd

#print axioms PrimeQuotient.kernel_pow_dvd
#print axioms PrimeQuotient.kernel_card_dvd
#print axioms PrimeQuotient.fibre_le_kernel
#print axioms stabilized_dvd
#print axioms kernel_le_primary
end Sniper.Agent14.TorsionBound
