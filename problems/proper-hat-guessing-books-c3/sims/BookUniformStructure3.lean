import Std

/-! Finite combinatorial palette rigidity, independent of any projection theorem.
Tuples and palettes are literal lists; proper tuples are precisely Nodup lists. -/
namespace BookUniformStructure3
set_option maxHeartbeats 1000000

abbrev Palettes := List (List Nat)
abbrev Tuples := List (List Nat)

def products : Palettes → Tuples
  | [] => [[]]
  | p :: ps => p.flatMap (fun x => (products ps).map (List.cons x))

def DisjointPalette (p q : List Nat) : Prop := ∀ c ∈ p, c ∉ q

theorem nodup_map_inj {α β : Type} {xs : List α} (h : xs.Nodup)
    (f : α → β) (hf : ∀ a b, f a = f b → a = b) : (xs.map f).Nodup := by
  rw [List.Nodup, List.pairwise_map]
  exact h.imp (fun hn he => hn (hf _ _ he))

theorem nodup_flat_cons (p : List Nat) (q : Tuples)
    (hp : p.Nodup) (hq : q.Nodup) :
    (p.flatMap (fun x => q.map (List.cons x))).Nodup := by
  induction p with
  | nil => simp
  | cons a p ih =>
    obtain ⟨ha,hp⟩ := List.nodup_cons.mp hp
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨nodup_map_inj hq _ (by intro x y he; exact (List.cons.inj he).2), ih hp, ?_⟩
    intro u hu v hv he
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hu
    obtain ⟨b,hb,hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hv
    exact ha ((List.cons.inj he).1 ▸ hb)

theorem nodup_products (ps : Palettes) (h : ∀ p ∈ ps, p.Nodup) : (products ps).Nodup := by
  induction ps with
  | nil => simp [products]
  | cons p ps ih =>
    exact nodup_flat_cons p (products ps) (h p (by simp))
      (ih (by intro q hq; exact h q (by simp [hq])))

theorem length_flat_cons (p : List Nat) (q : Tuples) :
    (p.flatMap (fun x => q.map (List.cons x))).length = p.length * q.length := by
  induction p with
  | nil => simp
  | cons a p ih => simp [List.flatMap_cons, ih, Nat.add_mul, Nat.add_comm]

theorem length_products (ps : Palettes) :
    (products ps).length = (ps.map List.length).prod := by
  induction ps with
  | nil => simp [products]
  | cons p ps ih =>
    rw [products,length_flat_cons,ih]
    rfl

theorem length_products_append (p q : Palettes) :
    (products (p++q)).length = (products p).length * (products q).length := by
  rw [length_products,List.map_append,List.prod_append,←length_products,←length_products]

theorem length_products_uniform (k : Nat) (ps : Palettes)
    (h : ∀ p ∈ ps, p.length=k) : (products ps).length = k^ps.length := by
  induction ps with
  | nil => simp [products]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (by intro q hq; exact h q (by simp [hq]))
    rw [products,length_flat_cons,hp,ht,List.length_cons,Nat.pow_succ,Nat.mul_comm]

@[simp] theorem mem_products_cons {p : List Nat} {ps : Palettes} {t : List Nat} :
    t ∈ products (p::ps) ↔ ∃ x ∈ p, ∃ u ∈ products ps, t=x::u := by
  simp only [products,List.mem_flatMap,List.mem_map]
  constructor
  · rintro ⟨x,hx,u,hu,he⟩; exact ⟨x,hx,u,hu,he.symm⟩
  · rintro ⟨x,hx,u,hu,he⟩; exact ⟨x,hx,u,hu,he.symm⟩

theorem mem_products_append (p q : Palettes) (t : List Nat) :
    t ∈ products (p++q) ↔ ∃ u ∈ products p, ∃ v ∈ products q, t=u++v := by
  induction p generalizing t with
  | nil => simp [products]
  | cons a p ih =>
    simp only [List.cons_append,mem_products_cons]
    constructor
    · rintro ⟨x,hx,w,hw,rfl⟩
      obtain ⟨u,hu,v,hv,rfl⟩ := (ih _).mp hw
      exact ⟨x::u,⟨x,hx,u,hu,rfl⟩,v,hv,rfl⟩
    · rintro ⟨u,⟨x,hx,w,hw,rfl⟩,v,hv,rfl⟩
      exact ⟨x,hx,w++v,(ih _).mpr ⟨w,hw,v,hv,rfl⟩,rfl⟩

theorem products_append_subset {a b c d : Palettes}
    (h1 : products a ⊆ products c) (h2 : products b ⊆ products d) :
    products (a++b) ⊆ products (c++d) := by
  intro t ht
  obtain ⟨u,hu,v,hv,rfl⟩ := (mem_products_append a b t).mp ht
  exact (mem_products_append c d _).mpr ⟨u,h1 hu,v,h2 hv,rfl⟩

theorem products_singleton_subset {c : Nat} {p : List Nat} (h : c∈p) :
    products [[c]] ⊆ products [p] := by
  intro t ht
  obtain ⟨x,hx,u,hu,rfl⟩ := mem_products_cons.mp ht
  have he : x=c := by simpa using hx
  subst x
  exact mem_products_cons.mpr ⟨c,h,u,hu,rfl⟩

theorem singleton_product_mem {c : Nat} {t : List Nat} :
    t∈products [[c]] → t=[c] := by
  intro ht
  obtain ⟨x,hx,u,hu,rfl⟩ := mem_products_cons.mp ht
  have he : x=c := by simpa using hx
  have hu' : u=[] := by simpa [products] using hu
  simp [he,hu']

theorem mem_split3 {α : Type} (a : α) (l : List α) (h : a ∈ l) :
    ∃ p q, l=p++a::q := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    rcases List.mem_cons.mp h with he|hl
    · subst b; exact ⟨[],l,rfl⟩
    · obtain ⟨p,q,hpq⟩ := ih hl
      exact ⟨b::p,q,by simp [hpq]⟩

theorem bad_palette_decomp (ps : Palettes) (h : ¬ ps.Pairwise DisjointPalette) :
    ∃ pre a mid b post c, ps=pre++a::mid++b::post ∧ c∈a ∧ c∈b := by
  classical
  induction ps with
  | nil => simp at h
  | cons p ps ih =>
    by_cases htail : ps.Pairwise DisjointPalette
    · have hnot : ¬ ∀ b∈ps, DisjointPalette p b := by
        intro hh; exact h (List.pairwise_cons.mpr ⟨hh,htail⟩)
      obtain ⟨b,hbnot⟩ := Classical.not_forall.mp hnot
      have hb : b ∈ ps := Classical.byContradiction (by intro hnb; exact hbnot (by intro hh; contradiction))
      have hdb : ¬ DisjointPalette p b := fun hdb => hbnot (fun _ => hdb)
      unfold DisjointPalette at hdb
      obtain ⟨c,hcnot⟩ := Classical.not_forall.mp hdb
      have hc : c ∈ p := Classical.byContradiction (by intro hnc; exact hcnot (by intro hh; contradiction))
      have hcb : c ∈ b := Classical.byContradiction (by intro hncb; exact hcnot (fun _ => hncb))
      obtain ⟨mid,post,he⟩ := mem_split3 b ps hb
      exact ⟨[],p,mid,b,post,c,by simp [he],hc,hcb⟩
    · obtain ⟨pre,a,mid,b,post,c,he,ha,hb⟩ := ih htail
      exact ⟨p::pre,a,mid,b,post,c,by simp [he],ha,hb⟩

theorem bad_tuple_two_singletons (pre mid post : Palettes) (c : Nat) (t : List Nat)
    (ht : t∈products (pre++[[c]]++mid++[[c]]++post)) : ¬ t.Nodup := by
  obtain ⟨u,hu,w,hw,rfl⟩ := (mem_products_append (pre++[[c]]++mid++[[c]]) post t).mp ht
  obtain ⟨v,hv,z,hz,rfl⟩ := (mem_products_append (pre++[[c]]++mid) [[c]] u).mp hu
  have hz' := singleton_product_mem hz
  subst z
  obtain ⟨r,hr,s,hs,rfl⟩ := (mem_products_append (pre++[[c]]) mid v).mp hv
  obtain ⟨i,hi,j,hj,rfl⟩ := (mem_products_append pre [[c]] r).mp hr
  have hj' := singleton_product_mem hj
  subst j
  intro hnd
  have hdis := (List.nodup_append.mp (List.nodup_append.mp hnd).1).2.2
  exact hdis c (by simp) c (by simp) rfl

/-- If a proper near-product exceeds the maximum permitted by one shared
color, every pair of coordinate palettes is disjoint. The hypothesis is
written without natural-number subtraction. -/
theorem palette_collision_bound (k : Nat) (ps : Palettes) (R : Tuples)
    (hlen : ps.length=k) (hsize : ∀ p∈ps, p.length=k)
    (hnd : ∀ p∈ps, p.Nodup) (hR : R.Nodup)
    (hproper : ∀ t∈R, t.Nodup) (hsub : R⊆products ps)
    (hnear : k^k < R.length + k^(k-2)) : ps.Pairwise DisjointPalette := by
  classical
  apply Classical.byContradiction
  intro hbad
  obtain ⟨pre,a,mid,b,post,c,he,ha,hb⟩ := bad_palette_decomp ps hbad
  subst ps
  let bad : Palettes := pre++[[c]]++mid++[[c]]++post
  have hnpre : ∀ p∈pre, p.Nodup := by intro p hp; exact hnd p (by simp [hp])
  have hnmid : ∀ p∈mid, p.Nodup := by intro p hp; exact hnd p (by simp [hp])
  have hnpost : ∀ p∈post, p.Nodup := by intro p hp; exact hnd p (by simp [hp])
  have hbadnd : (products bad).Nodup := nodup_products bad (by
    intro p hp
    simp only [bad,List.mem_append,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with ((((hp|hp)|hp)|hp)|hp)
    · exact hnpre p hp
    · subst p; simp
    · exact hnmid p hp
    · subst p; simp
    · exact hnpost p hp)
  have hbadsub : products bad ⊆ products (pre++a::mid++b::post) := by
    change products (pre++[[c]]++mid++[[c]]++post) ⊆ _
    rw [show pre++a::mid++b::post = pre++[a]++mid++[b]++post by simp [List.append_assoc]]
    exact products_append_subset (products_append_subset (products_append_subset
      (products_append_subset (List.Subset.refl _) (products_singleton_subset ha))
      (List.Subset.refl _)) (products_singleton_subset hb)) (List.Subset.refl _)
  have hdis : ∀ u∈R, ∀ v∈products bad, u≠v := by
    intro u hu v hv heq
    subst v
    exact bad_tuple_two_singletons pre mid post c u hv (hproper u hu)
  have hallnd := List.nodup_append.mpr ⟨hR,hbadnd,hdis⟩
  have hallsub : R++products bad ⊆ products (pre++a::mid++b::post) := by
    intro t ht; exact (List.mem_append.mp ht).elim (fun ht=>hsub ht) (fun ht=>hbadsub ht)
  have hcard := hallnd.length_le_of_subset hallsub
  have hpre : (products pre).length=k^pre.length := length_products_uniform k pre (by intro p hp; exact hsize p (by simp [hp]))
  have hmid : (products mid).length=k^mid.length := length_products_uniform k mid (by intro p hp; exact hsize p (by simp [hp]))
  have hpost : (products post).length=k^post.length := length_products_uniform k post (by intro p hp; exact hsize p (by simp [hp]))
  have hbcard : (products bad).length=k^(k-2) := by
    change (products (pre++[[c]]++mid++[[c]]++post)).length = _
    simp only [length_products_append,hpre,hmid,hpost]
    have hs : (products [[c]]).length=1 := by simp [products]
    simp only [hs,Nat.mul_one,←Nat.pow_add]
    congr 1
    simp at hlen
    omega
  have hfull : (products (pre++a::mid++b::post)).length=k^k := by
    rw [length_products_uniform k _ hsize,hlen]
  simp only [List.length_append,hbcard,hfull] at hcard
  omega

theorem flatten_nodup_of_disjoint (ps : Palettes)
    (hnd : ∀ p∈ps, p.Nodup) (hdis : ps.Pairwise DisjointPalette) : ps.flatten.Nodup := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨hh,ht⟩ := List.pairwise_cons.mp hdis
    simp only [List.flatten_cons,List.nodup_append]
    refine ⟨hnd p (by simp),ih (by intro q hq; exact hnd q (by simp [hq])) ht,?_⟩
    intro a ha b hb he
    subst b
    obtain ⟨q,hq,haq⟩ := List.mem_flatten.mp hb
    exact hh q hq a ha haq

theorem flatten_length_uniform (ps : Palettes) (k : Nat)
    (hsize : ∀ p∈ps,p.length=k) : ps.flatten.length = ps.length*k := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := hsize p (by simp)
    have ht := ih (by intro q hq; exact hsize q (by simp [hq]))
    simp [List.flatten_cons,hp,ht,Nat.add_mul,Nat.add_comm]

/-- The selected disjoint k palettes certify at least k² global colors. -/
theorem support_lower_bound (k : Nat) (ps : Palettes) (support : List Nat)
    (hlen : ps.length=k) (hsize : ∀ p∈ps,p.length=k)
    (hnd : ∀ p∈ps,p.Nodup) (hdis : ps.Pairwise DisjointPalette)
    (hsub : ps.flatten⊆support) : k*k ≤ support.length := by
  have h := (flatten_nodup_of_disjoint ps hnd hdis).length_le_of_subset hsub
  rw [flatten_length_uniform ps k hsize,hlen] at h
  exact h

#print axioms palette_collision_bound
#print axioms support_lower_bound
end BookUniformStructure3
