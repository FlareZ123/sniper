import NearHalf94

/- Genuine finite-group structural steps used in the analytic BGGH proof.
   No addition theorem or inverse theorem is postulated here. -/
namespace GroupBridge94
open Reserve94 NearHalf94

variable {α : Type} [Add α] [Zero α] [Neg α] [BEq α] [LawfulBEq α]
variable (G : FAbelian α)

omit [BEq α] [LawfulBEq α] in
include G in
theorem add_zero (x : α) : x+0=x := by
  rw [G.add_comm, G.zero_add]

omit [BEq α] [LawfulBEq α] in
include G in
theorem add_neg (x : α) : x+(-x)=0 := by
  rw [G.add_comm, G.neg_add]

omit [BEq α] [LawfulBEq α] in
include G in
theorem add_cancel_right (a b c : α) (h : a+c=b+c) : a=b := by
  have hh := congrArg (fun z : α => z+(-c)) h
  simpa only [G.add_assoc, add_neg G, add_zero G] using hh

omit [BEq α] [LawfulBEq α] in
include G in
theorem add_cancel_left (a b c : α) (h : c+a=c+b) : a=b := by
  apply add_cancel_right G a b c
  simpa only [G.add_comm c a, G.add_comm c b] using h

omit [BEq α] [LawfulBEq α] in
include G in
theorem sum_append (S T : List α) : (S++T).sum=S.sum+T.sum := by
  induction S with
  | nil => simp [G.zero_add]
  | cons a S ih => simp only [List.cons_append,List.sum_cons,ih,G.add_assoc]

def same (A B : List α) : Prop := ∀ x : α, x∈A ↔ x∈B

def trans (A : List α) (g : α) : List α := A.map (fun x => x+g)

def period (A : List α) (g : α) : Prop := same (trans A g) A

omit [Zero α] [Neg α] [BEq α] [LawfulBEq α] in
theorem mem_trans (A : List α) (g x : α) : x∈trans A g ↔ ∃ y∈A,y+g=x := by
  simp [trans,List.mem_map]

omit [BEq α] [LawfulBEq α] in
include G in
theorem mem_trans_iff (A : List α) (g x : α) : x∈trans A g ↔ x+(-g)∈A := by
  rw [mem_trans]
  constructor
  · rintro ⟨y,hy,rfl⟩
    simpa only [G.add_assoc,add_neg G,add_zero G] using hy
  · intro h
    refine ⟨x+(-g),h,?_⟩
    simp only [G.add_assoc,G.neg_add,add_zero G]

omit [BEq α] [LawfulBEq α] in
include G in
theorem trans_nodup (A : List α) (g : α) (hA : A.Nodup) : (trans A g).Nodup := by
  change (A.map (fun x => x+g)).Pairwise (· ≠ ·)
  rw [List.pairwise_map]
  exact hA.imp (by intro a b hab he; exact hab (add_cancel_right G a b g he))

omit [Add α] [Zero α] [Neg α] [BEq α] [LawfulBEq α] in
theorem same_length (A B : List α) (hA : A.Nodup) (hB : B.Nodup)
    (h : same A B) : A.length=B.length :=
  Nat.le_antisymm (hA.length_le_of_subset (fun x hx => (h x).1 hx))
    (hB.length_le_of_subset (fun x hx => (h x).2 hx))

include G in
theorem mem_support_append (S T : List α) (x : α) :
    x∈subsetSums (S++T) ↔ ∃ u∈subsetSums S, ∃ v∈subsetSums T, u+v=x := by
  constructor
  · intro hx
    obtain ⟨R,hR,hs⟩ := (mem_subsetSums x _).1 hx
    obtain ⟨U,V,rfl,hU,hV⟩ := List.sublist_append_iff.1 hR
    refine ⟨U.sum,(mem_subsetSums _ _).2 ⟨U,hU,rfl⟩,V.sum,(mem_subsetSums _ _).2 ⟨V,hV,rfl⟩,?_⟩
    rw [← sum_append G, hs]
  · rintro ⟨u,hu,v,hv,he⟩
    obtain ⟨U,hU,hs⟩ := (mem_subsetSums u S).1 hu
    obtain ⟨V,hV,ht⟩ := (mem_subsetSums v T).1 hv
    exact (mem_subsetSums x _).2 ⟨U++V,hU.append hV,by rw [sum_append G,hs,ht,he]⟩

omit [Neg α] in
theorem mem_support_cons (a x : α) (S : List α) :
    x∈subsetSums (a::S) ↔ x∈subsetSums S ∨ ∃ y∈subsetSums S, a+y=x := by
  simp only [subsetSums,List.mem_eraseDups,rawSums,List.mem_append,List.mem_map]

include G in
theorem support_perm (S T : List α) (hp : S.Perm T) : same (subsetSums S) (subsetSums T) := by
  induction hp with
  | nil => intro x; rfl
  | cons a _ ih =>
    intro x
    unfold same at ih
    simp only [mem_support_cons, ih]
  | swap a b S =>
    intro x
    simp only [mem_support_cons]
    constructor
    · rintro ((h | ⟨y,hy,rfl⟩) | ⟨y,(hy | ⟨z,hz,rfl⟩),rfl⟩)
      · exact Or.inl (Or.inl h)
      · exact Or.inr ⟨y,Or.inl hy,rfl⟩
      · exact Or.inl (Or.inr ⟨y,hy,rfl⟩)
      · exact Or.inr ⟨b+z,Or.inr ⟨z,hz,rfl⟩,by rw [← G.add_assoc, G.add_comm a b, G.add_assoc]⟩
    · rintro ((h | ⟨y,hy,rfl⟩) | ⟨y,(hy | ⟨z,hz,rfl⟩),rfl⟩)
      · exact Or.inl (Or.inl h)
      · exact Or.inr ⟨y,Or.inl hy,rfl⟩
      · exact Or.inl (Or.inr ⟨y,hy,rfl⟩)
      · exact Or.inr ⟨a+z,Or.inr ⟨z,hz,rfl⟩,by rw [← G.add_assoc,G.add_comm b a,G.add_assoc]⟩
  | trans _ _ ih1 ih2 => intro x; exact (ih1 x).trans (ih2 x)

include G in
theorem period_append (S T : List α) (g : α) (h : period (subsetSums S) g) :
    period (subsetSums (S++T)) g := by
  intro x
  rw [mem_trans]
  constructor
  · rintro ⟨y,hy,rfl⟩
    obtain ⟨u,hu,v,hv,rfl⟩ := (mem_support_append G S T y).1 hy
    have hu' := (h (u+g)).1 ((mem_trans _ _ _).2 ⟨u,hu,rfl⟩)
    exact (mem_support_append G S T _).2 ⟨u+g,hu',v,hv,by rw [G.add_assoc,G.add_comm g v,← G.add_assoc]⟩
  · intro hx
    obtain ⟨u,hu,v,hv,rfl⟩ := (mem_support_append G S T x).1 hx
    obtain ⟨w,hw,hg⟩ := (mem_trans _ _ _).1 ((h u).2 hu)
    refine ⟨w+v,(mem_support_append G S T _).2 ⟨w,hw,v,hv,rfl⟩,?_⟩
    rw [G.add_assoc,G.add_comm v g,← G.add_assoc,hg]

omit [BEq α] [LawfulBEq α] in
include G in
theorem period_same (A B : List α) (g : α) (h : same A B) : period A g ↔ period B g := by
  unfold period same at *
  constructor <;> intro hp x
  · rw [mem_trans_iff G, ← h (x+(-g)), ← mem_trans_iff G, hp x,h x]
  · rw [mem_trans_iff G, h (x+(-g)), ← mem_trans_iff G, hp x,← h x]

include G in
theorem hereditary_aperiodicity (S T : List α) (hsub : T.Sublist S)
    (ha : Aperiodic (subsetSums S)) : Aperiodic (subsetSums T) := by
  intro g h
  obtain ⟨R,hp⟩ := hsub.exists_perm_append
  have he : same (subsetSums S) (subsetSums (T++R)) := support_perm G _ _ hp
  apply ha g
  exact (period_same G _ _ g he).2 (period_append G T R g h)

include G in
theorem sign_flip_translate (a : α) (S : List α) :
    same (subsetSums ((-a)::S)) (trans (subsetSums (a::S)) (-a)) := by
  intro x
  rw [mem_support_cons,mem_trans]
  constructor
  · rintro (hx | ⟨y,hy,rfl⟩)
    · exact ⟨a+x,(mem_support_cons a _ _).2 (Or.inr ⟨x,hx,rfl⟩),by rw [G.add_comm a x,G.add_assoc,add_neg G,add_zero G]⟩
    · exact ⟨y,(mem_support_cons a _ _).2 (Or.inl hy),G.add_comm y (-a)⟩
  · rintro ⟨y,hy,rfl⟩
    rcases (mem_support_cons a y S).1 hy with hy | ⟨z,hz,rfl⟩
    · exact Or.inr ⟨y,hy,G.add_comm (-a) y⟩
    · left
      rw [G.add_comm a z,G.add_assoc,add_neg G,add_zero G]
      exact hz

include G in
theorem sign_flip_cardinality (a : α) (S : List α) :
    (subsetSums ((-a)::S)).length=(subsetSums (a::S)).length := by
  have hh := same_length _ _ (subsetSums_nodup _) (trans_nodup G _ _ (subsetSums_nodup _)) (sign_flip_translate G a S)
  simpa only [trans,List.length_map] using hh

def outside (C : List α) (g : α) : List α :=
  (trans C g).filter (fun x => !(C.contains x))

def boundary (C : List α) (g : α) : Nat := (outside C g).length

omit [Zero α] [Neg α] in
theorem mem_outside (C : List α) (g x : α) : x∈outside C g ↔ x∈trans C g ∧ x∉C := by
  simp [outside,List.mem_filter]

include G in
theorem removal_inequality (a : α) (S : List α) :
    (subsetSums S).length+boundary (subsetSums (a::S)) a ≤ (subsetSums (a::S)).length := by
  let C := subsetSums (a::S)
  let U := trans (subsetSums S) a
  let V := outside C a
  have hU : U ⊆ C := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := (mem_trans _ _ _).1 hx
    exact (mem_support_cons a _ S).2 (Or.inr ⟨y,hy,G.add_comm a y⟩)
  have hU' : U ⊆ trans C a := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := (mem_trans _ _ _).1 hx
    exact (mem_trans _ _ _).2 ⟨y,(mem_support_cons a _ S).2 (Or.inl hy),rfl⟩
  have hUV : (U++V).Nodup := by
    rw [List.nodup_append]
    refine ⟨trans_nodup G _ _ (subsetSums_nodup _), ?_, ?_⟩
    · exact List.Pairwise.sublist List.filter_sublist (trans_nodup G _ _ (subsetSums_nodup _))
    · intro x hx y hy he
      exact ((mem_outside C a y).1 hy).2 (he ▸ hU hx)
  have hsub : U++V ⊆ trans C a := by
    intro x hx
    rcases List.mem_append.1 hx with hx | hx
    · exact hU' hx
    · exact ((mem_outside C a x).1 hx).1
  have hh := hUV.length_le_of_subset hsub
  simpa only [U,V,C,List.length_append,trans,List.length_map,boundary] using hh

#print axioms add_cancel_right
#print axioms add_cancel_left
#print axioms sum_append
#print axioms mem_trans_iff
#print axioms trans_nodup
#print axioms same_length
#print axioms mem_support_append
#print axioms mem_support_cons
#print axioms support_perm
#print axioms period_append
#print axioms period_same
#print axioms hereditary_aperiodicity
#print axioms sign_flip_translate
#print axioms sign_flip_cardinality
#print axioms mem_outside
#print axioms removal_inequality
end GroupBridge94
