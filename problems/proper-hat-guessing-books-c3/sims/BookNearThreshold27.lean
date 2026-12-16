import Std

/-! Literal finite-list combinatorics for near-minimum projection obstructions.
The product helpers follow BookUniformStructure3 (Agent 3). The projection
preservation, exact slice accounting and threshold tail are new. No external
axioms or native_decide. -/
namespace BookNearThreshold27
set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Tuple := List Nat
abbrev Tuples := List Tuple
abbrev Palettes := List (List Nat)

def products : Palettes → Tuples
  | [] => [[]]
  | p :: ps => p.flatMap (fun x => (products ps).map (List.cons x))

def del : Nat → Tuple → Tuple
  | _, [] => []
  | 0, _ :: xs => xs
  | i+1, x :: xs => x :: del i xs

def uniq : Tuples → Tuples
  | [] => []
  | x :: xs => if x∈xs then uniq xs else x::uniq xs

@[simp] theorem mem_uniq (y : Tuple) (xs : Tuples) : y∈uniq xs ↔ y∈xs := by
  induction xs with
  | nil => simp [uniq]
  | cons x xs ih =>
    by_cases h : x∈xs
    · simp [uniq,h,ih]; exact fun he => he ▸ h
    · simp [uniq,h,ih]

theorem uniq_nodup (xs : Tuples) : (uniq xs).Nodup := by
  induction xs with
  | nil => simp [uniq]
  | cons x xs ih =>
    by_cases h : x∈xs <;> simp [uniq,h,ih]

def project (i : Nat) (R : Tuples) : Tuples := uniq (R.map (del i))

def projSum (k : Nat) (R : Tuples) : Nat := ((List.range k).map (fun i => (project i R).length)).sum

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

theorem length_products_uniform (k : Nat) (ps : Palettes)
    (h : ∀ p ∈ ps, p.length=k) : (products ps).length = k^ps.length := by
  induction ps with
  | nil => simp [products]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (by intro q hq; exact h q (by simp [hq]))
    rw [products,length_flat_cons,hp,ht,List.length_cons,Nat.pow_succ,Nat.mul_comm]

@[simp] theorem mem_products_cons {p : List Nat} {ps : Palettes} {t : Tuple} :
    t ∈ products (p::ps) ↔ ∃ x ∈ p, ∃ u ∈ products ps, t=x::u := by
  simp only [products,List.mem_flatMap,List.mem_map]
  constructor
  · rintro ⟨x,hx,u,hu,he⟩; exact ⟨x,hx,u,hu,he.symm⟩
  · rintro ⟨x,hx,u,hu,he⟩; exact ⟨x,hx,u,hu,he.symm⟩

theorem mem_products_append (p q : Palettes) (t : Tuple) :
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

theorem tuple_length_of_product {ps : Palettes} {t : Tuple} (ht : t∈products ps) :
    t.length=ps.length := by
  induction ps generalizing t with
  | nil => simpa [products] using ht
  | cons p ps ih =>
    obtain ⟨x,hx,u,hu,rfl⟩ := mem_products_cons.mp ht
    simp [ih hu]

theorem del_middle (u v : Tuple) (x : Nat) : del u.length (u++x::v) = u++v := by
  induction u with
  | nil => rfl
  | cons a u ih => simp [del,ih]

@[simp] theorem mem_project {i : Nat} {R : Tuples} {y : Tuple} :
    y∈project i R ↔ ∃ x∈R, del i x=y := by
  simp [project]

theorem project_nodup (i : Nat) (R : Tuples) : (project i R).Nodup := by
  exact uniq_nodup _

theorem split_palette (ps : Palettes) (i : Nat) (hi : i<ps.length) :
    ∃ pre a post, ps=pre++a::post ∧ pre.length=i := by
  induction ps generalizing i with
  | nil => simp at hi
  | cons a ps ih =>
    cases i with
    | zero => exact ⟨[],a,ps,rfl,rfl⟩
    | succ i =>
      obtain ⟨pre,b,post,hp,hl⟩ := ih i (by simpa using hi)
      exact ⟨a::pre,b,post,by simp [hp],by simp [hl]⟩

theorem projection_of_product_subset (pre post : Palettes) (a : List Nat) :
    project pre.length (products (pre++a::post)) ⊆ products (pre++post) := by
  intro y hy
  obtain ⟨t,ht,he⟩ := mem_project.mp hy
  obtain ⟨u,hu,w,hw,rfl⟩ := (mem_products_append pre (a::post) t).mp ht
  obtain ⟨x,hx,v,hv,rfl⟩ := mem_products_cons.mp hw
  rw [←tuple_length_of_product hu,del_middle] at he
  subst y
  exact (mem_products_append pre post _).mpr ⟨u,hu,v,hv,rfl⟩

/-- Every deletion fiber of a full product has a surviving tuple after fewer
than one palette's worth of deletions. The hypothesis compares actual list
cardinalities, not a surrogate projection variable. -/
theorem projection_survives (pre post : Palettes) (a : List Nat) (R : Tuples)
    (ha : a.Nodup) (hR : R.Nodup) (hsub : R⊆products (pre++a::post))
    (hnear : (products (pre++a::post)).length < R.length + a.length) :
    products (pre++post) ⊆ project pre.length R := by
  intro y hy
  obtain ⟨u,hu,v,hv,rfl⟩ := (mem_products_append pre post y).mp hy
  apply Classical.byContradiction
  intro hn
  let lifts := a.map (fun x => u++x::v)
  have hlifts : lifts.Nodup := nodup_map_inj ha _ (by
    intro x z he
    have he' : x::v = z::v := List.append_cancel_left he
    exact (List.cons.inj he').1)
  have hdis : ∀ r∈R, ∀ l∈lifts, r≠l := by
    intro r hr l hl he
    obtain ⟨x,hx,he'⟩ := List.mem_map.mp hl
    subst l
    subst r
    apply hn
    exact mem_project.mpr ⟨u++x::v,hr,by rw [←tuple_length_of_product hu,del_middle]⟩
  have hls : lifts ⊆ products (pre++a::post) := by
    intro l hl
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hl
    exact (mem_products_append pre (a::post) _).mpr ⟨u,hu,x::v,mem_products_cons.mpr ⟨x,hx,v,hv,rfl⟩,rfl⟩
  have hnd := List.nodup_append.mpr ⟨hR,hlifts,hdis⟩
  have hh : R++lifts ⊆ products (pre++a::post) := by
    intro t ht
    exact (List.mem_append.mp ht).elim (fun h => hsub h) (fun h => hls h)
  have hc := hnd.length_le_of_subset hh
  simp [lifts] at hc
  omega

theorem projection_subset {R S : Tuples} (hs : R⊆S) (i : Nat) : project i R⊆project i S := by
  intro y hy
  obtain ⟨x,hx,he⟩ := mem_project.mp hy
  exact mem_project.mpr ⟨x,hs hx,he⟩

theorem length_equal_of_mutual_subset {α : Type} {a b : List α}
    (ha : a.Nodup) (hb : b.Nodup) (h1 : a⊆b) (h2 : b⊆a) : a.length=b.length :=
  Nat.le_antisymm (ha.length_le_of_subset h1) (hb.length_le_of_subset h2)

/-- Projection cardinality of an arbitrary near-product, with all palettes of
size k and strictly fewer than k holes. -/
theorem near_product_projection (ps : Palettes) (R : Tuples) (k i : Nat)
    (hsize : ∀ a∈ps, a.length=k) (hnd : ∀ a∈ps, a.Nodup)
    (hR : R.Nodup) (hsub : R⊆products ps) (hi : i<ps.length)
    (hnear : k^ps.length < R.length+k) :
    (project i R).length = k^(ps.length-1) := by
  obtain ⟨pre,a,post,rfl,hl⟩ := split_palette ps i hi
  subst i
  have ha := hnd a (by simp)
  have hca := hsize a (by simp)
  have hnear' : (products (pre++a::post)).length < R.length+a.length := by
    rw [length_products_uniform k _ hsize,hca]
    exact hnear
  have hp := projection_survives pre post a R ha hR hsub hnear'
  have hq : project pre.length R ⊆ products (pre++post) := by
    intro y hy
    exact projection_of_product_subset pre post a (projection_subset hsub _ hy)
  have hs : ∀ p∈pre++post, p.length=k := by
    intro p hp
    exact hsize p (by rcases List.mem_append.mp hp with hp|hp <;> simp [hp])
  have hd : ∀ p∈pre++post, p.Nodup := by
    intro p hp
    exact hnd p (by rcases List.mem_append.mp hp with hp|hp <;> simp [hp])
  rw [length_equal_of_mutual_subset (project_nodup _ _) (nodup_products _ hd) hq hp,
      length_products_uniform k _ hs]
  congr 1
  simp

private theorem sum_constant_map (xs : List Nat) (f : Nat → Nat) (c : Nat)
    (hc : ∀ x∈xs,f x=c) : (xs.map f).sum=xs.length*c := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := hc a (by simp)
    have ht := ih (by intro x hx; exact hc x (by simp [hx]))
    simp [ha,ht,Nat.add_mul,Nat.add_comm]

/-- Exact total deletion projection sum for a k^k core minus fewer than k
actual tuples. -/
theorem near_cube_projSum (ps : Palettes) (R : Tuples) (k : Nat)
    (hk : 0<k) (hlen : ps.length=k)
    (hsize : ∀ a∈ps, a.length=k) (hnd : ∀ a∈ps, a.Nodup)
    (hR : R.Nodup) (hsub : R⊆products ps) (hnear : k^k < R.length+k) :
    projSum k R=k^k := by
  unfold projSum
  rw [sum_constant_map _ _ (k^(k-1)) (by
    intro i hi
    have hi' : i<ps.length := by rw [hlen]; exact List.mem_range.mp hi
    have hnear' : k^ps.length < R.length+k := by simpa [hlen] using hnear
    simpa [hlen] using near_product_projection ps R k i hsize hnd hR hsub hi' hnear')]
  rw [List.length_range,Nat.mul_comm,←Nat.pow_succ]
  congr 1
  omega

/-- The extra slice label does not occur on the first coordinate of R. -/
def frontFresh (z : Nat) (R : Tuples) : Prop :=
  ∀ r∈R, ∃ a : Nat, ∃ u : Tuple, r=a::u ∧ a≠z

theorem project_succ_extra_mem (i z : Nat) (R B : Tuples) (y : Tuple) :
    y∈project (i+1) (R++B.map (List.cons z)) ↔
    y∈project (i+1) R ++ (project i B).map (List.cons z) := by
  constructor
  · intro hy
    obtain ⟨x,hx,he⟩ := mem_project.mp hy
    rcases List.mem_append.mp hx with hx|hx
    · exact List.mem_append.mpr (Or.inl (mem_project.mpr ⟨x,hx,he⟩))
    · obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
      exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨del i b,mem_project.mpr ⟨b,hb,rfl⟩,he⟩))
  · intro hy
    rcases List.mem_append.mp hy with hy|hy
    · obtain ⟨x,hx,he⟩ := mem_project.mp hy
      exact mem_project.mpr ⟨x,List.mem_append.mpr (Or.inl hx),he⟩
    · obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hy
      obtain ⟨c,hc,he⟩ := mem_project.mp hb
      exact mem_project.mpr ⟨z::c,List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨c,hc,rfl⟩)),by simp [del,he]⟩

theorem project_succ_extra_length (i z : Nat) (R B : Tuples) (hf : frontFresh z R) :
    (project (i+1) (R++B.map (List.cons z))).length =
      (project (i+1) R).length+(project i B).length := by
  let P := project (i+1) R
  let Q := (project i B).map (List.cons z)
  have hP : P.Nodup := project_nodup _ _
  have hQ : Q.Nodup := nodup_map_inj (project_nodup i B) _ (by intro a b he; exact (List.cons.inj he).2)
  have hdis : ∀ u∈P, ∀ v∈Q, u≠v := by
    intro u hu v hv he
    obtain ⟨r,hr,her⟩ := mem_project.mp hu
    obtain ⟨a,w,rfl,haz⟩ := hf r hr
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hv
    have he' : a::del i w=z::b := by simpa [del] using her.trans he
    exact haz (List.cons.inj he').1
  have hnd := List.nodup_append.mpr ⟨hP,hQ,hdis⟩
  have hcard := length_equal_of_mutual_subset (project_nodup _ _) hnd
    (fun {_} h => (project_succ_extra_mem i z R B _).mp h)
    (fun {_} h => (project_succ_extra_mem i z R B _).mpr h)
  simpa [P,Q] using hcard

theorem project_zero_extra_length (z : Nat) (R B : Tuples) (hb : B⊆project 0 R) :
    (project 0 (R++B.map (List.cons z))).length=(project 0 R).length := by
  apply length_equal_of_mutual_subset (project_nodup _ _) (project_nodup _ _)
  · intro y hy
    obtain ⟨x,hx,he⟩ := mem_project.mp hy
    rcases List.mem_append.mp hx with hx|hx
    · exact mem_project.mpr ⟨x,hx,he⟩
    · obtain ⟨b,hb',rfl⟩ := List.mem_map.mp hx
      have hyb : b=y := by simpa [del] using he
      subst y
      exact hb hb'
  · exact projection_subset (by intro x hx; exact List.mem_append.mpr (Or.inl hx)) _

private theorem sum_map_pair_add (xs : List Nat) (f g h : Nat → Nat)
    (hc : ∀ x∈xs,f x=g x+h x) : (xs.map f).sum=(xs.map g).sum+(xs.map h).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := hc a (by simp)
    have ht := ih (by intro x hx; exact hc x (by simp [hx]))
    simp [ha,ht]
    omega

/-- Exact projection accounting when a new label carries a face already
contained in the opposite projection. The tuples, deletion maps, distinct
projection slots and fresh-label condition are literal. -/
theorem append_face_projSum (d z : Nat) (R B : Tuples)
    (hf : frontFresh z R) (hb : B⊆project 0 R) :
    projSum (d+1) (R++B.map (List.cons z)) = projSum (d+1) R+projSum d B := by
  unfold projSum
  rw [List.range_succ_eq_map]
  simp only [List.map_cons,List.sum_cons,List.map_map,Function.comp_def]
  rw [project_zero_extra_length z R B hb]
  have he := sum_map_pair_add (List.range d)
    (fun i => (project (i+1) (R++B.map (List.cons z))).length)
    (fun i => (project (i+1) R).length)
    (fun i => (project i B).length)
    (by intro i hi; exact project_succ_extra_length i z R B hf)
  rw [he]
  simp [Nat.succ_eq_add_one,Nat.add_assoc]

/-- Integer conclusion of the strengthened large-dimension section cut. -/
theorem threshold_tail (k t q : Nat) (hk : 37≤k) (ht : 1≤t ∧ t≤3)
    (h : k*t+(k-6)*q≤3*k) : t+q≤3 := by
  apply Classical.byContradiction
  intro hn
  have hq : 4-t ≤ q := by omega
  have hmul := Nat.mul_le_mul_left (k-6) hq
  have htCases : t=1 ∨ t=2 ∨ t=3 := by omega
  rcases htCases with rfl|rfl|rfl <;> omega

#print axioms projection_survives
#print axioms near_product_projection
#print axioms near_cube_projSum
#print axioms append_face_projSum
#print axioms threshold_tail
end BookNearThreshold27
