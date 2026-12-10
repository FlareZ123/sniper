import PrimeQuotientAgent14
set_option linter.unusedSectionVars false

/-! Prime quotient and prime torsion for arbitrary prime divisibility of a
finite abelian group. Uses the finite coefficient-tuple counting lemma, not
Cauchy's theorem or the structure theorem. -/
namespace Sniper.Agent14.PrimeQuotient

variable {G : Type} [Add G] [Zero G] [Neg G] [Laws G] [DecidableEq G]
local instance : Std.Associative (fun a b : G => a+b) := ⟨assoc⟩
local instance : Std.Commutative (fun a b : G => a+b) := ⟨comm⟩

-- If p divides |G|, multiplication by p cannot be surjective. A positive
-- annihilator k would have p|k by the counting lemma, and surjectivity would
-- replace k by k/p. Well-founded descent contradicts |G| annihilating G.
theorem prime_mul_not_surjective (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p : Nat) (hp : Prime p) (hN : p∣C.length) : ∃ a : G, ¬∃ b : G, mul p b=a := by
  apply Classical.byContradiction
  intro hn
  have surj : forall a : G, ∃ b : G, mul p b=a := by
    intro a
    apply Classical.byContradiction
    intro h
    exact hn ⟨a,h⟩
  have bad : forall k : Nat, 0<k -> (forall x : G, mul k x=0) -> False := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro hk hkill
      have hd := bounded_exponent_card_divides C nd (all 0) (fun a b _ _ => all (a+b)) k (fun x _ => hkill x)
      have hpk : p∣k := by
        apply Classical.byContradiction
        intro hn
        have hc := (prime_coprime p k hp hn).pow_right C.length
        have he := hc.eq_one_of_dvd (Nat.dvd_trans hN hd)
        have := hp.1; omega
      obtain ⟨d,hd⟩ := hpk
      have hdpos : 0<d := by
        apply Classical.byContradiction
        intro hn
        have he : d=0 := by omega
        simp [he] at hd
        omega
      have hlt : d<k := by
        have hpp := hp.1
        rw [hd]
        have he := Nat.mul_lt_mul_of_pos_right hpp hdpos
        simpa using he
      apply ih d hlt hdpos
      intro x
      obtain ⟨y,hy⟩ := surj x
      rw [← hy,← mul_natmul,Nat.mul_comm d p,← hd]
      exact hkill y
  have hpos : 0<C.length := List.length_pos_of_mem (all 0)
  exact bad C.length hpos (annihilator C nd all)

structure Closed (H : List G) : Prop where
  zero : (0:G)∈H
  add : forall a b, a∈H -> b∈H -> a+b∈H
  neg : forall a, a∈H -> -a∈H

theorem add_closed_mul {H : List G} (h0 : (0:G)∈H) (ha : forall a b, a∈H -> b∈H -> a+b∈H)
    (x : G) (hx : x∈H) (n : Nat) : mul n x∈H := by
  induction n with
  | zero => exact h0
  | succ n ih => exact ha x _ hx ih

theorem closed_of_add (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (H : List G) (h0 : (0:G)∈H) (ha : forall a b, a∈H -> b∈H -> a+b∈H) : Closed H := by
  refine ⟨h0,ha,?_⟩
  intro x hx
  have hn : C.length-1+1=C.length := by have := List.length_pos_of_mem (all 0); omega
  have hsum : x+mul (C.length-1) x=0 := by rw [← mul_succ,hn]; exact annihilator C nd all x
  have he : mul (C.length-1) x= -x := cancel_left (hsum.trans (add_neg x).symm)
  rw [← he]
  exact add_closed_mul h0 ha x hx _

theorem Closed.mul_mem {H : List G} (h : Closed H) {x : G} (hx : x∈H) (n : Nat) : mul n x∈H :=
  add_closed_mul h.zero h.add x hx n

theorem Closed.sub_mem {H : List G} (h : Closed H) {x y : G} (hx : x∈H) (hy : y∈H) : x+ -y∈H :=
  h.add x _ hx (h.neg y hy)

theorem mul_split (p n : Nat) (z : G) : mul n z=mul (n%p) z+mul (n/p) (mul p z) := by
  have he := congrArg (fun n => mul n z) (Nat.mod_add_div n p)
  rw [mul_natadd,Nat.mul_comm p (n/p),mul_natmul] at he
  exact he.symm

-- The Euclidean algorithm also works modulo an arbitrary additive subgroup.
theorem Closed.mul_gcd_mem {H : List G} (h : Closed H) (a b : Nat) (z : G)
    (ha : mul a z∈H) (hb : mul b z∈H) : mul (Nat.gcd a b) z∈H := by
  by_cases haz : a=0
  · subst a; simpa using hb
  · rw [Nat.gcd_rec]
    have he : mul (b%a) z∈H := by
      have hk := h.mul_mem ha (b/a)
      have hs := mul_split a b z
      have he : mul (b%a) z=mul b z+ -(mul (b/a) (mul a z)) := by
        rw [hs,assoc,add_neg,add_zero]
      rw [he]
      exact h.sub_mem hb hk
    exact h.mul_gcd_mem (b%a) a z he ha
termination_by a
decreasing_by exact Nat.mod_lt _ (by omega)

-- A bounded family of lists has a maximum cardinality member, constructively
-- as an existence theorem (no choice of a particular ambient finite type).
theorem exists_max_length (P : List G -> Prop) (n : Nat)
    (bound : forall L, P L -> L.length<=n) (hex : ∃ L, P L) :
    ∃ H, P H ∧ forall L, P L -> L.length<=H.length := by
  induction n with
  | zero =>
    obtain ⟨H,hH⟩ := hex
    exact ⟨H,hH,fun L hL => by have := bound L hL; omega⟩
  | succ n ih =>
    by_cases h : ∃ L, P L ∧ L.length=n+1
    · obtain ⟨H,hH,hlen⟩ := h
      exact ⟨H,hH,fun L hL => by rw [hlen]; exact bound L hL⟩
    · apply ih
      intro L hL
      have hl := bound L hL
      apply Classical.byContradiction
      intro hn
      exact h ⟨L,hL,by omega⟩

-- Proper, duplicate-free additive subgroups that contain pG.
def Admissible (p : Nat) (H : List G) : Prop :=
  H.Nodup ∧ Closed H ∧ (forall x : G, mul p x∈H) ∧ ∃ x : G, x∉H

theorem image_admissible (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p : Nat) (hp : Prime p) (hN : p∣C.length) : Admissible p (image C p) := by
  obtain ⟨z,hz⟩ := prime_mul_not_surjective C nd all p hp hN
  refine ⟨image_nodup C nd p,closed_of_add C nd all _ (image_zero C all p) (image_add C all p),?_,?_⟩
  · intro x; exact (image_mem C all p _).mpr ⟨x,rfl⟩
  · exact ⟨z,fun h => hz ((image_mem C all p z).mp h)⟩

-- The extension H+<z> is enumerated without duplicates as a filter of C.
def extension (C H : List G) (p : Nat) (z : G) : List G :=
  C.filter (fun x => decide (x∈combine (orbit p z) H))

theorem extension_mem (C H : List G) (all : forall x : G, x∈C) (p : Nat) (z x : G) :
    x∈extension C H p z ↔ ∃ i : Nat, i<p ∧ ∃ h : G, h∈H ∧ x=mul i z+h := by
  constructor
  · intro hx
    have hb := (List.mem_filter.mp hx).2
    have hm : x∈combine (orbit p z) H := of_decide_eq_true hb
    obtain ⟨y,hy,hxy⟩ := List.mem_flatMap.mp hm
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hy
    obtain ⟨u,hu,hu'⟩ := List.mem_map.mp hxy
    exact ⟨i,List.mem_range.mp hi,u,hu,by rw [← hu',← he]⟩
  · rintro ⟨i,hi,u,hu,he⟩
    apply List.mem_filter.mpr
    refine ⟨all x,decide_eq_true ?_⟩
    exact List.mem_flatMap.mpr ⟨mul i z,List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩,List.mem_map.mpr ⟨u,hu,he.symm⟩⟩

theorem extension_contains (C H : List G) (all : forall x : G, x∈C) (p : Nat) (hp : 0<p) (z x : G)
    (hx : x∈H) : x∈extension C H p z := by
  exact (extension_mem C H all p z x).mpr ⟨0,hp,x,hx,by simp⟩

theorem extension_closed (C H : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p : Nat) (hp : 0<p) (z : G) (h : Closed H) (hpz : mul p z∈H) : Closed (extension C H p z) := by
  apply closed_of_add C nd all
  · exact extension_contains C H all p hp z 0 h.zero
  · intro a b ha hb
    obtain ⟨i,hi,u,hu,rfl⟩ := (extension_mem C H all p z a).mp ha
    obtain ⟨j,hj,v,hv,rfl⟩ := (extension_mem C H all p z b).mp hb
    apply (extension_mem C H all p z _).mpr
    refine ⟨(i+j)%p,Nat.mod_lt _ hp,mul ((i+j)/p) (mul p z)+(u+v),h.add _ _ (h.mul_mem hpz _) (h.add u v hu hv),?_⟩
    calc
      (mul i z+u)+(mul j z+v) = mul i z+mul j z+(u+v) := by ac_rfl
      _ = mul (i+j) z+(u+v) := by rw [mul_natadd]
      _ = mul ((i+j)%p) z+(mul ((i+j)/p) (mul p z)+(u+v)) := by rw [mul_split p (i+j) z,assoc]

-- Strict containment of duplicate-free lists forces a strict size increase.
theorem subset_strict_len (H E : List G) (ndH : H.Nodup) (ndE : E.Nodup)
    (sub : forall x, x∈H -> x∈E) (z : G) (hzE : z∈E) (hzH : z∉H) : H.length<E.length := by
  have hn : (z::H).Nodup := List.nodup_cons.mpr ⟨hzH,ndH⟩
  have hs : forall x, x∈z::H -> x∈E := by
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · rw [he]; exact hzE
    · exact sub x hm
  have hl := subset_len E (z::H) ndE hn hs
  simp at hl
  omega

theorem maximal_extension_all (C H : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p : Nat) (hp : Prime p) (hH : Admissible p H)
    (max : forall E : List G, Admissible p E -> E.length<=H.length) (z : G) (hz : z∉H) :
    forall x : G, x∈extension C H p z := by
  intro x
  apply Classical.byContradiction
  intro hx
  let E := extension C H p z
  have hpp : 0<p := by have := hp.1; omega
  have hsub : forall a, a∈H -> a∈E := fun a ha => extension_contains C H all p hpp z a ha
  have hnd : E.Nodup := List.filter_sublist.nodup nd
  have hcl := extension_closed C H nd all p hpp z hH.2.1 (hH.2.2.1 z)
  have hzE : z∈E := (extension_mem C H all p z z).mpr ⟨1,hp.1,0,hH.2.1.zero,by simp⟩
  have hAdm : Admissible p E := ⟨hnd,hcl,fun a => hsub _ (hH.2.2.1 a),⟨x,hx⟩⟩
  have hlt := subset_strict_len H E hH.1 hnd hsub z hzE hz
  have hle := max E hAdm
  omega

-- Coefficient uniqueness modulo H: a nonzero difference smaller than p is
-- a unit in the quotient, by the subgroup version of the Euclidean algorithm.
theorem extension_coefficient_unique (H : List G) (p : Nat) (hp : Prime p) (h : Closed H)
    (z : G) (hz : z∉H) (hpz : mul p z∈H) (i j : Nat) (hi : i<p) (hj : j<p)
    (u v : G) (hu : u∈H) (hv : v∈H) (he : mul i z+u=mul j z+v) : i=j := by
  have bad : forall (a b : Nat) (s t : G), a<b -> b<p -> s∈H -> t∈H ->
      mul a z+s=mul b z+t -> False := by
    intro a b s t hab hbp hs ht he
    have hb : a+(b-a)=b := by omega
    have hh : mul b z=mul a z+mul (b-a) z := by rw [← mul_natadd,hb]
    rw [hh,assoc] at he
    have hc := cancel_left he
    have hm : mul (b-a) z=s+ -t := by rw [hc,assoc,add_neg,add_zero]
    have hd : mul (b-a) z∈H := hm ▸ h.sub_mem hs ht
    have hnd : ¬p∣b-a := by
      intro hdiv
      have := Nat.le_of_dvd (show 0<b-a by omega) hdiv
      omega
    have hg := h.mul_gcd_mem p (b-a) z hpz hd
    rw [(prime_coprime p (b-a) hp hnd).gcd_eq_one,mul_one] at hg
    exact hz hg
  by_cases hlt : i<j
  · exact False.elim (bad i j u v hlt hj hu hv he)
  by_cases hgt : j<i
  · exact False.elim (bad j i v u hgt hi hv hu he.symm)
  omega

theorem prime_quotient (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p : Nat) (hp : Prime p) (hN : p∣C.length) : ∃ pi : G -> Nat, Projection p pi := by
  obtain ⟨H,hH,hmax⟩ := exists_max_length (Admissible (G:=G) p) C.length
    (fun L hL => subset_len C L nd hL.1 (fun x _ => all x)) ⟨image C p,image_admissible C nd all p hp hN⟩
  obtain ⟨z,hz⟩ := hH.2.2.2
  have h := hH.2.1
  have hpz := hH.2.2.1 z
  have hrep : forall x : G, ∃ i : Nat, i<p ∧ ∃ u : G, u∈H ∧ x=mul i z+u := by
    intro x
    exact (extension_mem C H all p z x).mp (maximal_extension_all C H nd all p hp hH hmax z hz x)
  let pi : G -> Nat := fun x => Classical.choose (hrep x)
  have hpi : forall x, pi x<p ∧ ∃ u : G, u∈H ∧ x=mul (pi x) z+u := fun x => Classical.choose_spec (hrep x)
  have huniq : forall x i, i<p -> (∃ u : G, u∈H ∧ x=mul i z+u) -> pi x=i := by
    intro x i hi hrep
    obtain ⟨u,hu,he⟩ := (hpi x).2
    obtain ⟨v,hv,he'⟩ := hrep
    exact extension_coefficient_unique H p hp h z hz hpz _ _ (hpi x).1 hi u v hu hv (he.symm.trans he')
  have hpp : 0<p := by have := hp.1; omega
  refine ⟨pi,⟨fun x => (hpi x).1,?_,?_,?_⟩⟩
  · apply huniq 0 0 hpp
    exact ⟨0,h.zero,by simp⟩
  · intro x y
    apply huniq (x+y) ((pi x+pi y)%p) (Nat.mod_lt _ hpp)
    obtain ⟨u,hu,hx⟩ := (hpi x).2
    obtain ⟨v,hv,hy⟩ := (hpi y).2
    refine ⟨mul ((pi x+pi y)/p) (mul p z)+(u+v),h.add _ _ (h.mul_mem hpz _) (h.add u v hu hv),?_⟩
    calc
      x+y = (mul (pi x) z+u)+(mul (pi y) z+v) := (congrArg (fun a => a+y) hx).trans (congrArg (fun b => (mul (pi x) z+u)+b) hy)
      _ = mul (pi x) z+mul (pi y) z+(u+v) := by ac_rfl
      _ = mul (pi x+pi y) z+(u+v) := by rw [mul_natadd]
      _ = mul ((pi x+pi y)%p) z+(mul ((pi x+pi y)/p) (mul p z)+(u+v)) := by rw [mul_split p (pi x+pi y) z,assoc]
  · intro i hi
    exact ⟨mul i z,huniq _ i hi ⟨0,h.zero,by simp⟩⟩

-- A nonzero p-torsion element, from the same elementary nonsurjectivity.
theorem prime_torsion (C : List G) (nd : C.Nodup) (all : forall x : G, x∈C)
    (p : Nat) (hp : Prime p) (hN : p∣C.length) : ∃ h : G, h≠0 ∧ mul p h=0 := by
  obtain ⟨z,hz⟩ := prime_mul_not_surjective C nd all p hp hN
  have hnoninj : ∃ a b : G, a≠b ∧ mul p a=mul p b := by
    apply Classical.byContradiction
    intro h
    have hinj : forall a b : G, mul p a=mul p b -> a=b := by
      intro a b he
      apply Classical.byContradiction
      intro hne
      exact h ⟨a,b,hne,he⟩
    have hnd : (C.map (mul p)).Nodup := by
      rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      apply (List.nodup_iff_pairwise_ne.mp nd).imp
      intro a b hne he
      exact hne (hinj a b he)
    have hperm := subset_perm C (C.map (mul p)) nd hnd (fun x _ => all x) (List.length_map _)
    have hm := hperm.symm.subset (all z)
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hm
    exact hz ⟨a,he⟩
  obtain ⟨a,b,hne,he⟩ := hnoninj
  have hneg : mul p (-b)= -(mul p b) := by
    have hh := mul_add p (-b) b
    rw [neg_add,mul_zero_arg] at hh
    exact cancel_right (hh.symm.trans (neg_add (mul p b)).symm)
  refine ⟨a+ -b,?_,?_⟩
  · intro hh
    have hc : a+ -b=b+ -b := hh.trans (add_neg b).symm
    exact hne (cancel_right hc)
  · rw [mul_add,hneg,he,add_neg]

#print axioms prime_mul_not_surjective
#print axioms Closed.mul_gcd_mem
#print axioms prime_quotient
#print axioms prime_torsion
end Sniper.Agent14.PrimeQuotient
