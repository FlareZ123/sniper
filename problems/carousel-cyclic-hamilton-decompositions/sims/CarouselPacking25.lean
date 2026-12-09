import CarouselAllocation25
import CarouselReplication25

namespace CarouselPacking25
open CarouselAllocation25 CarouselReplication25 CarouselStarter33

/-- The arithmetic criterion for a starter in one nonzero prime residue class. -/
theorem constant_class_starter (p q e a : Nat) (xs : List Nat)
    (hp : Prime p) (hq : Prime q) (ha : a%p≠0)
    (hlen : xs.length=p) (hn : xs.Nodup)
    (hrange : ∀ x∈xs,1≤x ∧ x≤(p*q^e-1)/2)
    (hclass : ∀ x∈xs,x%p=a%p) (hs : xs.sum%q≠0) :
    Starter (p*q^e) xs := by
  have hpos : 0<p := by have := hp.1; omega
  have hcop := (prime_nonzero_coprime hq hs).pow_right e
  have hap := (prime_nonzero_coprime hp ha).symm
  refine ⟨by omega,hn,hrange,?_,?_⟩
  · rw [Nat.gcd_mul_left_right_of_gcd_eq_one hcop,hlen]
    have he := constant_residue_sum p (a%p) xs hclass
    rw [hlen,Nat.mul_mod_right] at he
    exact Nat.gcd_eq_right_iff_dvd.mpr (Nat.dvd_iff_mod_eq_zero.mpr he)
  · intro i j hi hj he
    rw [hlen] at hi hj he
    have hi' : (xs.take i).sum%p=(i*a)%p := by
      have hh := constant_residue_sum p (a%p) (xs.take i)
        (fun x hx => hclass x (List.mem_of_mem_take hx))
      rw [List.length_take,hlen,Nat.min_eq_left (by omega : i≤p)] at hh
      rw [hh,Nat.mul_mod_mod]
    have hj' : (xs.take j).sum%p=(j*a)%p := by
      have hh := constant_residue_sum p (a%p) (xs.take j)
        (fun x hx => hclass x (List.mem_of_mem_take hx))
      rw [List.length_take,hlen,Nat.min_eq_left (by omega : j≤p)] at hh
      rw [hh,Nat.mul_mod_mod]
    rw [hi',hj',Nat.mul_comm i a,Nat.mul_comm j a] at he
    have hh := cancel_coprime_mod hap he
    simpa [Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] using hh

/-- Cover all mandatory q-multiples by p-element lists with nonzero sum
 modulo q. The number of groups is at most k; excess entries are returned.
 This proves the full-group + one-spare last-group construction on lists. -/
theorem pack_nonunits (p q k : Nat) (hp : 2≤p) (hq : Prime q) (hpq : p<q)
    (ms us : List Nat) (hm : ∀ x∈ms,x%q=0) (hu : ∀ x∈us,x%q≠0)
    (hmc : ms.length≤(p-1)*k) (htot : p*k+1≤ms.length+us.length) :
    ∃ (blocks : List (List Nat)) (rest : List Nat), (ms++us).Perm (blocks.flatten++rest) ∧
      blocks.length≤k ∧ (∀ b∈blocks,b.length=p ∧ b.sum%q≠0) ∧
      (∀ x∈rest,x%q≠0) := by
  induction k generalizing ms us with
  | zero =>
    have he : ms=[] := List.eq_nil_of_length_eq_zero (by simpa using hmc)
    subst ms
    exact ⟨[],us,by simp,by simp,by simp,hu⟩
  | succ k ih =>
    by_cases hnil : ms=[]
    · subst ms
      exact ⟨[],us,by simp,by simp,by simp,hu⟩
    · have hpos : 0<ms.length := by simpa [List.length_pos_iff] using hnil
      have hmcb : ms.length≤(p-1)*k+(p-1) := by simpa [Nat.mul_succ] using hmc
      have htb : p*k+p+1≤ms.length+us.length := by simpa [Nat.mul_succ,Nat.add_assoc] using htot
      have hmul : (p-1)*k≤p*k := Nat.mul_le_mul_right k (by omega)
      have hup : 0<us.length := by omega
      by_cases hfull : p-1≤ms.length
      · let takeM := ms.take (p-1)
        let tailM := ms.drop (p-1)
        obtain ⟨u,tailU,he⟩ := List.exists_cons_of_ne_nil (by intro h; simp [h] at hup : us≠[])
        subst us
        have ht : takeM.length=p-1 := by simp [takeM,List.length_take,Nat.min_eq_left hfull]
        have hd : tailM.length=ms.length-(p-1) := by simp [tailM,List.length_drop]
        have htailm : ∀ x∈tailM,x%q=0 := fun x hx => hm x (List.mem_of_mem_drop hx)
        have htailu : ∀ x∈tailU,x%q≠0 := fun x hx => hu x (by simp [hx])
        simp only [List.length_cons] at htb
        obtain ⟨bs,rest,hp',hbl,hgood,hrest⟩ := ih tailM tailU htailm htailu (by omega) (by omega)
        let b := u::takeM
        have hbs : b.sum%q≠0 := by
          have hzero := constant_residue_sum q 0 takeM
            (fun x hx => hm x (List.mem_of_mem_take hx))
          simp only [Nat.mul_zero,Nat.zero_mod] at hzero
          dsimp [b]
          rw [Nat.add_mod,hzero,Nat.add_zero,Nat.mod_mod]
          exact hu u (by simp)
        have hlen : b.length=p := by simp [b,ht]; omega
        have hperm : (ms++u::tailU).Perm (b++(tailM++tailU)) := by
          rw [←List.take_append_drop (p-1) ms]
          have hsplit : takeM++tailM=ms := List.take_append_drop _ _
          change ((takeM++tailM)++u::tailU).Perm ((u::takeM)++(tailM++tailU))
          simpa [List.append_assoc] using (List.perm_append_comm : ((takeM++tailM)++[u]).Perm ([u]++(takeM++tailM))).append_right tailU
        refine ⟨b::bs,rest,?_,by simp;omega,?_,hrest⟩
        · exact hperm.trans (by simpa [List.flatten_cons,List.append_assoc] using hp'.append_left b)
        · intro z hz
          rcases List.mem_cons.mp hz with he|hm
          · subst z; exact ⟨hlen,hbs⟩
          · exact hgood z hm
      · -- the final partial group has j mandatory members, 1<=j<p-1
        let l := p-ms.length
        have hl : 0<l := by omega
        have hlq : l<q := by omega
        have hspace : l+1≤us.length := by omega
        let cand := us.take (l+1)
        let tail := us.drop (l+1)
        have hc : cand.length=l+1 := by simp [cand,List.length_take,Nat.min_eq_left hspace]
        obtain ⟨selected,unused,hperm,hsl,hss⟩ := one_spare_units q l hq hl hlq cand hc
          (fun x hx => hu x (List.mem_of_mem_take hx))
        let b := ms++selected
        have hb : b.length=p := by simp [b,hsl];omega
        have hsum : b.sum%q≠0 := by
          have hzero := constant_residue_sum q 0 ms hm
          simp only [Nat.mul_zero,Nat.zero_mod] at hzero
          dsimp [b]
          rw [List.sum_append,Nat.add_mod,hzero,Nat.zero_add,Nat.mod_mod]
          exact hss
        have hpt : us.Perm ((unused::selected)++tail) := by
          have hsplit : cand++tail=us := List.take_append_drop _ _
          rw [←hsplit]
          exact hperm.append_right tail
        have hpu : us.Perm (selected++unused::tail) := by
          exact hpt.trans (by simpa [List.append_assoc] using (List.perm_append_comm : ([unused]++selected).Perm (selected++[unused])).append_right tail)
        refine ⟨[b],unused::tail,?_,by simp,?_,?_⟩
        · simpa [b,List.append_assoc] using hpu.append_left ms
        · intro z hz
          have he : z=b := by simpa using hz
          subst z
          exact ⟨hb,hsum⟩
        · intro x hx
          exact hu x (hpu.mem_iff.mpr (List.mem_append_right _ hx))

/-- In a single nonzero mod-p class with enough entries, construct actual
 length-p starters at n=p*q^e covering every q-multiple. -/
theorem pack_class (p q e a k : Nat) (hp : Prime p) (hq : Prime q) (hpq : p<q)
    (ha : a%p≠0) (xs : List Nat) (hn : xs.Nodup)
    (hrange : ∀ x∈xs,1≤x ∧ x≤(p*q^e-1)/2)
    (hclass : ∀ x∈xs,x%p=a%p)
    (hmc : (xs.filter (fun x => x%q==0)).length≤(p-1)*k)
    (htot : p*k+1≤xs.length) :
    ∃ (blocks : List (List Nat)) (rest : List Nat), xs.Perm (blocks.flatten++rest) ∧ blocks.length≤k ∧
      (∀ b∈blocks,Starter (p*q^e) b ∧ b.length=p) ∧
      (∀ x∈rest,x%q≠0) := by
  let ms := xs.filter (fun x => x%q==0)
  let us := xs.filter (fun x => !(x%q==0))
  have hs : xs.Perm (ms++us) := filter_split _ _
  have hl := hs.length_eq
  rw [List.length_append] at hl
  obtain ⟨bs,rest,hperm,hbl,hgood,hrest⟩ := pack_nonunits p q k (by have := hp.1;omega) hq hpq ms us
    (fun x hx => by simpa using (List.mem_filter.mp hx).2)
    (fun x hx => by simpa using (List.mem_filter.mp hx).2) hmc (by omega)
  have hperm' := hs.trans hperm
  have hnd := hperm'.nodup_iff.mp hn
  refine ⟨bs,rest,hperm',hbl,?_,hrest⟩
  intro b hb
  have hsub : b.Sublist bs.flatten := by
    clear hperm hperm' hnd hbl hgood
    induction bs with
    | nil => simp at hb
    | cons c cs ih =>
      rcases List.mem_cons.mp hb with rfl|hm
      · exact List.sublist_append_left _ _
      · exact (ih hm).trans (List.sublist_append_right _ _)
  have hnb := hsub.nodup (List.nodup_append.mp hnd).1
  have hx : ∀ x∈b,x∈xs := fun x hx => hperm'.mem_iff.mpr (List.mem_append_left _ (hsub.subset hx))
  have hg := hgood b hb
  exact ⟨constant_class_starter p q e a b hp hq ha hg.1 hnb (fun x hx' => hrange x (hx x hx'))
    (fun x hx' => hclass x (hx x hx')) hg.2,hg.1⟩

#print axioms constant_class_starter
#print axioms pack_nonunits
#print axioms pack_class
end CarouselPacking25
