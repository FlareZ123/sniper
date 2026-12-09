import ParkingFinite67

namespace Parking67
set_option maxHeartbeats 3000000

/-- Enumerate every word of the given length over the finite alphabet 1,...,m. -/
def allWords (m : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (spaces m).flatMap (fun x => (allWords m n).map (fun xs => x::xs))

theorem mem_allWords {m n : Nat} {ps : List Nat} :
    ps∈allWords m n ↔ ps.length=n ∧ ∀ p∈ps, 1≤p ∧ p≤m := by
  induction n generalizing ps with
  | zero => cases ps <;> simp [allWords]
  | succ n ih =>
    constructor
    · intro h
      obtain ⟨x,hx,hs⟩ := List.mem_flatMap.mp h
      obtain ⟨xs,hxs,rfl⟩ := List.mem_map.mp hs
      have hx' := mem_spaces.mp hx
      have hh := ih.mp hxs
      refine ⟨by simp [hh.1],?_⟩
      intro p hp
      rcases List.mem_cons.mp hp with rfl | hp
      · exact hx'
      · exact hh.2 p hp
    · intro h
      cases ps with
      | nil => simp at h
      | cons p ps =>
        apply List.mem_flatMap.mpr
        refine ⟨p,mem_spaces.mpr (h.2 p (by simp)),List.mem_map.mpr ⟨ps,?_,rfl⟩⟩
        exact ih.mpr ⟨by simpa using h.1,fun x hx => h.2 x (by simp [hx])⟩

theorem nodup_map_inj {A B : Type} {xs : List A} {f : A → B} (h : xs.Nodup) (hi : Function.Injective f) :
    (xs.map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  exact (List.nodup_iff_pairwise_ne.mp h).imp (fun hn he => hn (hi he))

theorem nodup_cons_blocks {xs : List Nat} {ys : List (List Nat)} (hx : xs.Nodup) (hy : ys.Nodup) :
    (xs.flatMap (fun x => ys.map (fun zs => x::zs))).Nodup := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have hh := List.nodup_cons.mp hx
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨nodup_map_inj hy (by intro a b h; exact (List.cons.inj h).2),ih hh.2,?_⟩
    intro u hu v hv he
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hu
    obtain ⟨b,hb,hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨t,_,rfl⟩ := List.mem_map.mp hv
    exact hh.1 ((List.cons.inj he).1.symm ▸ hb)

theorem allWords_nodup (m n : Nat) : (allWords m n).Nodup := by
  induction n with
  | zero => simp [allWords]
  | succ n ih =>
    apply nodup_cons_blocks _ ih
    exact (List.nodup_iff_pairwise_ne.mpr ((spaces_sorted m).imp (fun h => Nat.ne_of_lt h)))

/-- A direct list-cardinality lemma: a bijection of two enumerated subtypes preserves their counts. -/
theorem nodup_attachWith {A : Type} {xs : List A} {P : A → Prop} (hp : ∀ a∈xs,P a) (hn : xs.Nodup) :
    (xs.attachWith P hp).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_iff_getElem]
  intro i j hi hj hij he
  have h₁ : i<xs.length := by simpa using hi
  have h₂ : j<xs.length := by simpa using hj
  have hne := (List.pairwise_iff_getElem.mp (List.nodup_iff_pairwise_ne.mp hn)) i j h₁ h₂ hij
  apply hne
  have hv := congrArg Subtype.val he
  rw [List.getElem_attachWith hi,List.getElem_attachWith hj] at hv
  exact hv

theorem enum_card_iso {A B : Type} {P : A → Prop} {Q : B → Prop}
    (xs : List A) (ys : List B) (hx : xs.Nodup) (hy : ys.Nodup)
    (hxp : ∀ a, a∈xs ↔ P a) (hyp : ∀ b, b∈ys ↔ Q b) (e : Iso {a // P a} {b // Q b}) :
    xs.length=ys.length := by
  let xp := xs.attachWith P (fun a h => (hxp a).mp h)
  let yp := ys.attachWith Q (fun b h => (hyp b).mp h)
  have he : Function.Injective e.to := by intro a b h; have h' := congrArg e.inv h; simpa [e.left] using h'
  have hi : Function.Injective e.inv := by intro a b h; have h' := congrArg e.to h; simpa [e.right] using h'
  have hxn : xp.Nodup := nodup_attachWith _ hx
  have hyn : yp.Nodup := nodup_attachWith _ hy
  have hsub : xp.map e.to ⊆ yp := by
    intro b hb
    apply (List.mem_attachWith _ b).mpr
    exact (hyp b.val).mpr b.property
  have hsub' : yp.map e.inv ⊆ xp := by
    intro a ha
    apply (List.mem_attachWith _ a).mpr
    exact (hxp a.val).mpr a.property
  have hle := (nodup_map_inj hxn he).length_le_of_subset hsub
  have hge := (nodup_map_inj hyn hi).length_le_of_subset hsub'
  simp [xp,yp] at hle hge
  omega

/-- Full finite domain, filtered by the exact source prefix-count condition. -/
noncomputable def yWords (u : Nat → Nat) (n : Nat) : List (List Nat) := by
  classical
  exact (allWords (u n) n).filter (fun w => decide (YPF u n w))

theorem mem_yWords {u : Nat → Nat} {n : Nat} {ps : List Nat} : ps∈yWords u n ↔ YPF u n ps := by
  classical
  simp only [yWords,List.mem_filter,decide_eq_true_eq,mem_allWords]
  constructor
  · exact fun h => h.2
  · exact fun h => ⟨⟨h.1,ypf_bounded h⟩,h⟩

theorem yWords_nodup (u : Nat → Nat) (n : Nat) : (yWords u n).Nodup := by
  classical
  unfold yWords
  exact List.Nodup.sublist List.filter_sublist (allWords_nodup _ _)

/-- The mask of lucky cars in actual FHMS chronological order. -/
def fhmsMask (fs : List Nat) : List Nat → List Bool
  | [] => []
  | p::ps => fs.contains p :: fhmsMask (step p fs) ps

/-- The mask of UNLUCKY cars in actual finite AFM reverse-chronological order. -/
def afmReverseUnlucky (m : Nat) : List Nat → List Bool
  | [] => []
  | p::ps => (!(run (realSpaces m) ps.reverse).contains p) :: afmReverseUnlucky m ps

def contained : List Bool → List Bool → Bool
  | [],[] => true
  | b::bs,c::cs => (!b || c) && contained bs cs
  | _,_ => false

theorem fhmsMask_len (fs ps : List Nat) : (fhmsMask fs ps).length=ps.length := by
  induction ps generalizing fs with
  | nil => rfl
  | cons p ps ih => simp [fhmsMask,ih]

theorem afmMask_len (m : Nat) (ps : List Nat) : (afmReverseUnlucky m ps).length=ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [afmReverseUnlucky,ih]

theorem fhms_contained {fs : List Nat} {bs : List Bool} {ps : List Nat} :
    contained bs (fhmsMask fs ps)=true ↔ FHMSRequired fs bs ps := by
  induction bs generalizing fs ps with
  | nil => cases ps <;> simp [contained,fhmsMask,FHMSRequired]
  | cons b bs ih =>
    cases ps with
    | nil => simp [contained,fhmsMask,FHMSRequired]
    | cons p ps => cases b <;> simp [contained,fhmsMask,FHMSRequired,ih]

theorem afm_contained {m : Nat} {bs : List Bool} {ps : List Nat} :
    contained bs (afmReverseUnlucky m ps)=true ↔ FiniteAFMRequired m bs ps := by
  induction bs generalizing ps with
  | nil => cases ps <;> simp [contained,afmReverseUnlucky,FiniteAFMRequired]
  | cons b bs ih =>
    cases ps with
    | nil => simp [contained,afmReverseUnlucky,FiniteAFMRequired]
    | cons p ps => cases b <;> simp [contained,afmReverseUnlucky,FiniteAFMRequired,ih]

/-- Counts of parking words with any specified subset lucky/unlucky. -/
theorem containment_counts {u : Nat → Nat} (hu : Grows u) (n : Nat) (bs : List Bool) :
    (yWords u n).countP (fun ps => contained bs (fhmsMask ((spaces n).map u) ps)) =
    (yWords u n).countP (fun ps => contained bs (afmReverseUnlucky (u n) ps)) := by
  rw [List.countP_eq_length_filter,List.countP_eq_length_filter]
  apply enum_card_iso (P:=fun a => YPF u n a ∧ FHMSRequired ((spaces n).map u) bs a) (Q:=fun b => YPF u n b ∧ FiniteAFMRequired (u n) bs b) _ _ (List.Nodup.sublist List.filter_sublist (yWords_nodup u n)) (List.Nodup.sublist List.filter_sublist (yWords_nodup u n))
  · intro a; simp [List.mem_filter,mem_yWords,fhms_contained]
  · intro b; simp [List.mem_filter,mem_yWords,afm_contained]
  · exact literal_subset_bijection hu n bs

#print axioms containment_counts
end Parking67
