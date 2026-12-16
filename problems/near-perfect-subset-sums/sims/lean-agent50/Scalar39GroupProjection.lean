import Scalar39ExactStatement

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The same indexed selections, with their sums in an arbitrary group. -/
def indexedGroupSums {G : Type} (zero : G) (add : G → G → G) : List G → Nat → List G
  | [], k => if k=0 then [zero] else []
  | x::xs, k => if k=0 then indexedGroupSums zero add xs 0 else
      indexedGroupSums zero add xs k ++ (indexedGroupSums zero add xs (k-1)).map (add x)

/-- A homomorphism sends the entire indexed sum list to the corresponding
    residue sum list, preserving multiplicities. -/
theorem project_groupSums {G : Type} (zero : G) (add : G → G → G)
    (q : G → Nat) (hq0:q zero=0) (hqadd:∀ x y,q (add x y)=(q x+q y)%11)
    (xs : List G) (k : Nat) :
    (indexedGroupSums zero add xs k).map q=indexedSums (xs.map q) k := by
  induction xs generalizing k with
  | nil => by_cases hk:k=0 <;> simp [indexedGroupSums,indexedSums,hk,hq0]
  | cons x xs ih =>
    by_cases hk:k=0
    · simp [indexedGroupSums,indexedSums,hk,ih]
    · simp only [indexedGroupSums,indexedSums,List.map_cons,if_neg hk,List.map_append,ih]
      congr 1
      rw [← ih (k-1),List.map_map,List.map_map]
      apply List.map_congr_left
      intro y hy
      exact hqadd x y

theorem count_map_inj {A B : Type} [DecidableEq A] [DecidableEq B]
    (f : A → B) (hf:∀ a b,f a=f b → a=b) (xs : List A) (a : A) :
    (xs.map f).count (f a)=xs.count a := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,List.count_cons,ih]
    by_cases he:x=a
    · subst x; simp
    · have hne:f x≠f a := fun h => he (hf x a h)
      simp [he,hne]

/-- Translation permutes a finite enumeration in which each element appears
    once; no assumption on the structure of the kernel of q is needed. -/
theorem group_translate_perm {G : Type} [DecidableEq G]
    (zero : G) (add : G → G → G) (neg : G → G)
    (ha:∀ x y z,add (add x y) z=add x (add y z))
    (hz:∀ x,add zero x=x)
    (hnl:∀ x,add (neg x) x=zero) (hnr:∀ x,add x (neg x)=zero)
    (univ : List G) (hu:∀ x,univ.count x=1) (g : G) : (univ.map (add g)).Perm univ := by
  have hinv : ∀ x,add (neg g) (add g x)=x := by
    intro x; rw [← ha,hnl,hz]
  have hinj : ∀ x y,add g x=add g y → x=y := by
    intro x y he
    have h := congrArg (add (neg g)) he
    simpa [hinv] using h
  apply List.perm_iff_count.mpr
  intro x
  have he : add g (add (neg g) x)=x := by rw [← ha,hnr,hz]
  rw [← he,count_map_inj (add g) hinj univ (add (neg g) x),hu,hu]

/-- All fibres of a surjective homomorphism from a finite group to C11
    have the same size, via translation by any lift of a residue. -/
theorem quotient_fibres_uniform {G : Type} [DecidableEq G]
    (zero : G) (add : G → G → G) (neg : G → G)
    (ha:∀ x y z,add (add x y) z=add x (add y z)) (hz:∀ x,add zero x=x)
    (hnl:∀ x,add (neg x) x=zero) (hnr:∀ x,add x (neg x)=zero)
    (q : G → Nat) (hqv:∀ x,q x<11) (hqadd:∀ x y,q (add x y)=(q x+q y)%11)
    (hqs:∀ y<11,∃ x,q x=y) (univ : List G) (hu:∀ x,univ.count x=1) :
    ∀ y<11,(univ.map q).count y=(univ.map q).count 0 := by
  intro y hy
  obtain ⟨g,hg⟩ := hqs y hy
  have hp := (group_translate_perm zero add neg ha hz hnl hnr univ hu g).map q
  have he : (univ.map (add g)).map q = (univ.map q).map (fun z => (q g+z)%11) := by
    rw [List.map_map,List.map_map]
    exact List.map_congr_left (fun x hx => hqadd g x)
  rw [he] at hp
  have hc := hp.count_eq y
  have hv : ∀ z∈univ.map q,z<11 := by
    intro z hz'; obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz'; exact hqv x
  rw [count_shift _ _ _ hy hv,hg] at hc
  have h0 : (y+11-y%11)%11=0 := by omega
  rw [h0] at hc
  exact hc.symm

/-- Direct application of the scalar classification to a genuine perfect
    39-subset basis with 78 elements in a finite group admitting C11 as a
    quotient. Perfection is expressed as a permutation of the exact sum
    list and a once-only enumeration of the whole group. -/
theorem perfect39_group_quotient {G : Type} [DecidableEq G]
    (zero : G) (add : G → G → G) (neg : G → G)
    (ha:∀ x y z,add (add x y) z=add x (add y z)) (hz:∀ x,add zero x=x)
    (hnl:∀ x,add (neg x) x=zero) (hnr:∀ x,add x (neg x)=zero)
    (q : G → Nat) (hqv:∀ x,q x<11) (hq0:q zero=0)
    (hqadd:∀ x y,q (add x y)=(q x+q y)%11) (hqs:∀ y<11,∃ x,q x=y)
    (basis univ : List G) (hm:basis.length=78) (hu:∀ x,univ.count x=1)
    (hp:(indexedGroupSums zero add basis 39).Perm univ) :
    ∃ c<11,∀ x<11,(basis.map q).count x=(if x=c then 8 else 7) := by
  have hperm := hp.map q
  rw [project_groupSums zero add q hq0 hqadd basis 39] at hperm
  have hU : Uniform39 (basis.map q) := by
    intro y hy
    unfold countAt
    rw [hperm.count_eq y,hperm.count_eq 0]
    exact quotient_fibres_uniform zero add neg ha hz hnl hnr q hqv hqadd hqs univ hu y hy
  have hv : ∀ y∈basis.map q,y<11 := by
    intro y hy; obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy; exact hqv x
  exact (scalar39_uniform_iff _ (by simpa using hm) hv).mp hU

#print axioms project_groupSums
#print axioms group_translate_perm
#print axioms quotient_fibres_uniform
#print axioms perfect39_group_quotient
end Scalar39Agent50
