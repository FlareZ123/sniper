import Std

/-! Independent exact source-level partition reduction and additive lift algebra.
The original all-orders existence of pair/triple witnesses uses the analytic
Skolem/Langford, Petersen, and finite Abelian group structure arguments.
No external axioms are added. -/
namespace Cichacz85

structure Abelian (G : Type) where
  zero : G
  add : G → G → G
  neg : G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero

namespace Abelian
variable {G : Type} (A : Abelian G)

theorem add_zero (a : G) : A.add a A.zero = a := by rw [A.comm, A.zero_add]
theorem add_neg (a : G) : A.add a (A.neg a) = A.zero := by rw [A.comm, A.neg_add]
theorem cancel_left {a b c : G} (h : A.add a b = A.add a c) : b = c := by
  have h' := congrArg (A.add (A.neg a)) h
  simpa only [← A.assoc, A.neg_add, A.zero_add] using h'
theorem inverse_unique {a b : G} (h : A.add a b = A.zero) : b = A.neg a :=
  A.cancel_left (h.trans (A.add_neg a).symm)
theorem neg_neg (a : G) : A.neg (A.neg a) = a :=
  (A.inverse_unique (A.neg_add a)).symm
theorem neg_zero : A.neg A.zero = A.zero := by
  have h := A.neg_add A.zero
  simpa only [A.add_zero] using h
theorem neg_add_distrib (a b : G) : A.neg (A.add a b) = A.add (A.neg a) (A.neg b) := by
  apply Eq.symm
  apply A.inverse_unique
  calc
    A.add (A.add a b) (A.add (A.neg a) (A.neg b))
        = A.add (A.add a (A.neg a)) (A.add b (A.neg b)) := by
          rw [A.assoc, ← A.assoc b, A.comm b (A.neg a), A.assoc (A.neg a), ← A.assoc]
    _ = A.zero := by simp only [A.add_neg, A.zero_add]

def sum : List G → G
  | [] => A.zero
  | x :: xs => A.add x (sum xs)

theorem sum_append (xs ys : List G) : A.sum (xs ++ ys) = A.add (A.sum xs) (A.sum ys) := by
  induction xs with
  | nil => simp [sum, A.zero_add]
  | cons x xs ih => simp only [List.cons_append, sum, ih, A.assoc]

theorem sum_flatten_zero (blocks : List (List G))
    (h : ∀ b ∈ blocks, A.sum b = A.zero) : A.sum blocks.flatten = A.zero := by
  induction blocks with
  | nil => rfl
  | cons b bs ih =>
    rw [List.flatten_cons, A.sum_append, h b (by simp), A.zero_add]
    exact ih (fun c hc => h c (by simp [hc]))
end Abelian

variable {G : Type} (A : Abelian G)

def ValidBlocks (n : Nat) (bs : List (List G)) : Prop :=
  ∀ b ∈ bs, b.length = n ∧ A.sum b = A.zero

def Partition (R : List G) (sizes : List Nat) : Prop :=
  ∃ bs : List (List G), bs.map List.length = sizes ∧
    (∀ b ∈ bs, A.sum b = A.zero) ∧ bs.flatten.Perm R

def tNeed (r : Nat) : Nat := r % 2

def pNeed (r : Nat) : Nat := (r - 3 * tNeed r) / 2

def nT : List Nat → Nat
  | [] => 0
  | r :: rs => tNeed r + nT rs

def nP : List Nat → Nat
  | [] => 0
  | r :: rs => pNeed r + nP rs

theorem local_counts (r : Nat) (hr : 2 ≤ r) :
    r = 3 * tNeed r + 2 * pNeed r := by
  unfold pNeed tNeed
  omega

theorem global_counts (rs : List Nat) (h : ∀ r ∈ rs, 2 ≤ r) :
    rs.sum = 3 * nT rs + 2 * nP rs := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    have hr := local_counts r (h r (by simp))
    have ht := ih (fun r hr => h r (by simp [hr]))
    simp only [List.sum_cons, nT, nP]
    omega

theorem block_flatten_length (bs : List (List G)) (k : Nat)
    (h : ∀ b ∈ bs, b.length = k) : bs.flatten.length = k * bs.length := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatten_cons, List.length_append, hb, ht, List.length_cons,
      Nat.mul_succ]
    omega

theorem valid_take {k : Nat} {bs : List (List G)} (h : ValidBlocks A k bs) (n : Nat) :
    ValidBlocks A k (bs.take n) := fun b hb => h b (List.mem_of_mem_take hb)

theorem valid_drop {k : Nat} {bs : List (List G)} (h : ValidBlocks A k bs) (n : Nat) :
    ValidBlocks A k (bs.drop n) := fun b hb => h b (List.mem_of_mem_drop hb)

-- Group elementary pairs/triples into the prescribed block sizes. The
-- conclusion is a literal list partition, not just an equality of counts.
theorem group_blocks (sizes : List Nat) (ts ps : List (List G))
    (hs : ∀ r ∈ sizes, 2 ≤ r)
    (ht : ts.length = nT sizes) (hp : ps.length = nP sizes)
    (hT : ValidBlocks A 3 ts) (hP : ValidBlocks A 2 ps) :
    Partition A (ts.flatten ++ ps.flatten) sizes := by
  induction sizes generalizing ts ps with
  | nil =>
    simp only [nT, nP, List.length_eq_zero_iff] at ht hp
    subst ts; subst ps
    exact ⟨[], rfl, by simp, by simp⟩
  | cons r rs ih =>
    let t := tNeed r
    let p := pNeed r
    let ts0 := ts.take t
    let ts1 := ts.drop t
    let ps0 := ps.take p
    let ps1 := ps.drop p
    have htl : ts.length = t + nT rs := ht
    have hpl : ps.length = p + nP rs := hp
    have ht0 : ts0.length = t := by simp [ts0, htl]
    have hp0 : ps0.length = p := by simp [ps0, hpl]
    have ht1 : ts1.length = nT rs := by simp [ts1, htl]
    have hp1 : ps1.length = nP rs := by simp [ps1, hpl]
    have vt0 : ValidBlocks A 3 ts0 := valid_take A hT t
    have vp0 : ValidBlocks A 2 ps0 := valid_take A hP p
    have vt1 : ValidBlocks A 3 ts1 := valid_drop A hT t
    have vp1 : ValidBlocks A 2 ps1 := valid_drop A hP p
    obtain ⟨tail, hlen, hz, hperm⟩ :=
      ih ts1 ps1 (fun s h => hs s (by simp [h])) ht1 hp1 vt1 vp1
    let block := ts0.flatten ++ ps0.flatten
    have hblocklen : block.length = r := by
      have hh := local_counts r (hs r (by simp))
      change r = 3*t+2*p at hh
      simp only [block,List.length_append, block_flatten_length ts0 3 (fun b hb => (vt0 b hb).1),
        block_flatten_length ps0 2 (fun b hb => (vp0 b hb).1), ht0, hp0]
      omega
    have hblocksum : A.sum block = A.zero := by
      simp only [block, A.sum_append,
        A.sum_flatten_zero ts0 (fun b hb => (vt0 b hb).2),
        A.sum_flatten_zero ps0 (fun b hb => (vp0 b hb).2), A.zero_add]
    refine ⟨block :: tail, by simp [hblocklen,hlen], ?_, ?_⟩
    · intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl | hh
      · exact hblocksum
      · exact hz b hh
    · rw [List.flatten_cons]
      apply (hperm.append_left block).trans
      have ts_eq : ts0.flatten ++ ts1.flatten = ts.flatten := by
        rw [← List.flatten_append]; exact congrArg List.flatten (List.take_append_drop t ts)
      have ps_eq : ps0.flatten ++ ps1.flatten = ps.flatten := by
        rw [← List.flatten_append]; exact congrArg List.flatten (List.take_append_drop p ps)
      rw [← ts_eq, ← ps_eq]
      unfold block
      simpa only [List.append_assoc] using
        (List.perm_append_comm (l₁ := ps0.flatten) (l₂ := ts1.flatten)).append_left ts0.flatten |>.append_right ps1.flatten

-- Exact pair/triple profile, including multiplicity and literal coverage.
def Profile (R : List G) (j : Nat) : Prop :=
  ∃ ts ps : List (List G), ts.length = 2*j ∧ ps.length = (R.length-6*j)/2 ∧
    ValidBlocks A 3 ts ∧ ValidBlocks A 2 ps ∧ (ts.flatten ++ ps.flatten).Perm R

def AllSizes (R : List G) : Prop :=
  ∀ sizes : List Nat, (∀ r ∈ sizes, 2 ≤ r) → sizes.sum = R.length → Partition A R sizes

-- The profile existence hypothesis has exactly the source's capacity.
theorem profile_implies_all_sizes (R : List G) (he : R.length % 2 = 0)
    (h : ∀ j ≤ R.length / 6, Profile A R j) : AllSizes A R := by
  intro sizes hs hsum
  have hc := global_counts sizes hs
  rw [hsum] at hc
  have htEven : nT sizes % 2 = 0 := by omega
  let j := nT sizes / 2
  have ht : nT sizes = 2*j := by dsimp [j]; omega
  have hj : j ≤ R.length / 6 := by omega
  obtain ⟨ts, ps, ht', hp, vt, vp, hperm⟩ := h j hj
  have hpl : ps.length = nP sizes := by omega
  obtain ⟨bs, hl, hz, hp'⟩ := group_blocks A sizes ts ps hs (ht'.trans ht.symm) hpl vt vp
  exact ⟨bs, hl, hz, hp'.trans hperm⟩

-- Source partition witnesses contain no duplicate labels when R is a
-- nodup enumeration of the punctured group (the usual subset meaning).
theorem literal_disjointness (R : List G) (sizes : List Nat)
    (hn : R.Nodup) (h : Partition A R sizes) :
    ∃ bs : List (List G), bs.map List.length = sizes ∧
      (∀ b ∈ bs, A.sum b = A.zero) ∧ bs.flatten.Nodup ∧ bs.flatten.Perm R := by
  obtain ⟨bs, hl, hz, hp⟩ := h
  exact ⟨bs, hl, hz, hp.symm.nodup hn, hp⟩

-- Converse: recover the literal triple/pair partition from the requested
-- profile of sizes. Hence the source reduction is an equivalence.
theorem all_sizes_implies_profile (R : List G) (he : R.length % 2 = 0)
    (h : AllSizes A R) (j : Nat) (hj : j ≤ R.length / 6) : Profile A R j := by
  let k := (R.length-6*j)/2
  let sizes := List.replicate (2*j) 3 ++ List.replicate k 2
  have hsum : sizes.sum = R.length := by
    simp only [sizes, List.sum_append, List.sum_replicate_nat]
    dsimp [k]; omega
  have hs : ∀ r ∈ sizes, 2 ≤ r := by
    intro r hr
    simp only [sizes,List.mem_append,List.mem_replicate] at hr
    rcases hr with ⟨_,rfl⟩ | ⟨_,rfl⟩ <;> omega
  obtain ⟨bs, hl, hz, hp⟩ := h sizes hs hsum
  let ts := bs.take (2*j)
  let ps := bs.drop (2*j)
  have tsmap : ts.map List.length = List.replicate (2*j) 3 := by
    dsimp [ts]
    rw [List.map_take, hl]
    simp [sizes]
  have psmap : ps.map List.length = List.replicate k 2 := by
    dsimp [ps]
    rw [List.map_drop, hl]
    simp [sizes]
  have ht : ts.length = 2*j := by
    simpa only [List.length_map,List.length_replicate] using congrArg List.length tsmap
  have hP : ps.length = k := by
    simpa only [List.length_map,List.length_replicate] using congrArg List.length psmap
  refine ⟨ts,ps,ht,hP,?_,?_,?_⟩
  · intro b hb
    have hlb : b.length = 3 := by
      have hm : b.length ∈ ts.map List.length := List.mem_map.mpr ⟨b,hb,rfl⟩
      rw [tsmap] at hm
      exact (List.mem_replicate.mp hm).2
    exact ⟨hlb,hz b (List.mem_of_mem_take hb)⟩
  · intro b hb
    have hlb : b.length = 2 := by
      have hm : b.length ∈ ps.map List.length := List.mem_map.mpr ⟨b,hb,rfl⟩
      rw [psmap] at hm
      exact (List.mem_replicate.mp hm).2
    exact ⟨hlb,hz b (List.mem_of_mem_drop hb)⟩
  · rw [← List.flatten_append]
    change ((bs.take (2*j) ++ bs.drop (2*j)).flatten).Perm R
    rw [List.take_append_drop]
    exact hp

theorem profile_iff_all_sizes (R : List G) (he : R.length % 2 = 0) :
    (∀ j ≤ R.length/6, Profile A R j) ↔ AllSizes A R :=
  ⟨profile_implies_all_sizes A R he, fun h j hj => all_sizes_implies_profile A R he h j hj⟩

-- A nodup enumeration of a punctured finite group. This definition states
-- the literal source subset rather than merely an abstract cardinality.
def SourceR (t : G) (R : List G) : Prop :=
  R.Nodup ∧ ∀ x : G, x ∈ R ↔ x ≠ A.zero ∧ x ≠ t

def UniqueInvolution (t : G) : Prop :=
  t ≠ A.zero ∧ ∀ x : G, A.add x x = A.zero ↔ x = A.zero ∨ x = t

def SourceConclusion (t : G) (R : List G) : Prop :=
  ∀ sizes : List Nat, sizes ≠ [] → (∀ r ∈ sizes, 2 ≤ r) →
    sizes.sum = R.length → ∃ bs : List (List G), bs.map List.length = sizes ∧
      (∀ b ∈ bs, A.sum b = A.zero) ∧ bs.flatten.Nodup ∧
      (∀ x : G, x ∈ bs.flatten ↔ x ≠ A.zero ∧ x ≠ t)

-- Every nodup inverse-stable set without self-inverse elements has a
-- literal partition into inverse pairs, not just even cardinality.
theorem inverse_pair_partition [DecidableEq G] (R : List G) (hn : R.Nodup)
    (hc : ∀ x ∈ R, A.neg x ∈ R) (hf : ∀ x ∈ R, A.neg x ≠ x) :
    ∃ ps : List (List G), ValidBlocks A 2 ps ∧ ps.flatten.Perm R := by
  cases R with
  | nil => exact ⟨[], by simp [ValidBlocks], by simp⟩
  | cons a xs =>
    obtain ⟨hna,hnx⟩ := List.nodup_cons.mp hn
    have hna' : A.neg a ≠ a := hf a (by simp)
    have hmem : A.neg a ∈ xs := by
      have hm := hc a (by simp)
      simp only [List.mem_cons] at hm
      exact hm.resolve_left hna'
    let L := xs.erase (A.neg a)
    have hL : L.Nodup := hnx.erase _
    have hLc : ∀ x ∈ L, A.neg x ∈ L := by
      intro x hx
      have hx' := hnx.mem_erase_iff.mp hx
      apply hnx.mem_erase_iff.mpr
      constructor
      · intro hh
        have eq := congrArg A.neg hh
        rw [A.neg_neg,A.neg_neg] at eq
        exact hna (eq ▸ hx'.2)
      · have hm := hc x (List.mem_cons_of_mem _ hx'.2)
        rcases List.mem_cons.mp hm with hh | hh
        · have eq := congrArg A.neg hh
          rw [A.neg_neg] at eq
          exact False.elim (hx'.1 eq)
        · exact hh
    have hLf : ∀ x ∈ L, A.neg x ≠ x := fun x hx =>
      hf x (List.mem_cons_of_mem _ (List.mem_of_mem_erase hx))
    obtain ⟨ps,hps,hperm⟩ := inverse_pair_partition L hL hLc hLf
    refine ⟨[a,A.neg a] :: ps,?_,?_⟩
    · intro b hb
      rcases List.mem_cons.mp hb with rfl | hh
      · simp [Abelian.sum,A.add_zero,A.add_neg]
      · exact hps b hh
    · rw [List.flatten_cons]
      apply (hperm.append_left [a,A.neg a]).trans
      have hh := (List.perm_cons_erase hmem).symm.cons a
      simpa only [List.cons_append,List.nil_append,L] using hh
termination_by R.length
decreasing_by
  simp [List.length_erase_of_mem hmem]
  subst R
  simp
  omega

theorem source_inverse_closed (t : G) (R : List G) (hu : UniqueInvolution A t)
    (hR : SourceR A t R) : ∀ x ∈ R, A.neg x ∈ R ∧ A.neg x ≠ x := by
  intro x hx
  obtain ⟨hx0,hxt⟩ := (hR.2 x).mp hx
  have ht2 : A.add t t = A.zero := (hu.2 t).mpr (Or.inr rfl)
  have htn : A.neg t = t := (A.inverse_unique ht2).symm
  refine ⟨(hR.2 (A.neg x)).mpr ⟨?_,?_⟩,?_⟩
  · intro hn
    have eq := congrArg A.neg hn
    rw [A.neg_neg,A.neg_zero] at eq
    exact hx0 eq
  · intro hn
    have eq := congrArg A.neg hn
    rw [A.neg_neg,htn] at eq
    exact hxt eq
  · intro hn
    have h2 : A.add x x = A.zero := by simpa only [hn] using A.neg_add x
    exact ((hu.2 x).mp h2).elim hx0 hxt

theorem source_even (t : G) (R : List G) (hu : UniqueInvolution A t)
    (hR : SourceR A t R) : R.length % 2 = 0 := by
  classical
  have hc := source_inverse_closed A t R hu hR
  obtain ⟨ps,hps,hperm⟩ := inverse_pair_partition A R hR.1
    (fun x hx => (hc x hx).1) (fun x hx => (hc x hx).2)
  have hlen := hperm.length_eq
  rw [block_flatten_length ps 2 (fun b hb => (hps b hb).1)] at hlen
  omega

-- Exact formulation bridge, explicitly retaining the unique involution
-- premise and arbitrary sizes. The unbounded existence of profiles is the
-- analytic theorem's input, not a hidden axiom or a claim of full Lean proof.
theorem source_bridge (t : G) (R : List G) (hu : UniqueInvolution A t)
    (hR : SourceR A t R)
    (h : ∀ j ≤ R.length/6, Profile A R j) : SourceConclusion A t R := by
  intro sizes _ hs hsum
  have hp := profile_implies_all_sizes A R (source_even A t R hu hR) h sizes hs hsum
  obtain ⟨bs,hl,hz,hn,hperm⟩ := literal_disjointness A R sizes hR.1 hp
  exact ⟨bs,hl,hz,hn,fun x => hperm.mem_iff.trans (hR.2 x)⟩

-- Literal quotient lift. We prove the group algebra and exact fiber
-- bijection after a perfect matching and corrected lifts have been chosen.
section Lift
variable {B : Type} (Q : Abelian B)

structure Hom where
  f : G → B
  zero : f A.zero = Q.zero
  add : ∀ a b, f (A.add a b) = Q.add (f a) (f b)

variable (pi : Hom A Q)

theorem Hom.neg (a : G) : pi.f (A.neg a) = Q.neg (pi.f a) := by
  have h := calc
    Q.add (pi.f a) (pi.f (A.neg a)) = pi.f (A.add a (A.neg a)) := (pi.add a _).symm
    _ = Q.zero := by rw [A.add_neg,pi.zero]
  exact Q.inverse_unique h

def coefficient (m : Bool) (u : G) : G :=
  if m then A.neg (A.add u u) else u

theorem coefficient_neg (m : Bool) (u : G) :
    A.neg (coefficient A m u) = coefficient A m (A.neg u) := by
  cases m <;> simp [coefficient,A.neg_add_distrib,A.neg_neg]

theorem coefficient_kernel (m : Bool) (u : G) (hu : pi.f u = Q.zero) :
    pi.f (coefficient A m u) = Q.zero := by
  cases m <;> simp [coefficient,hu,Hom.neg A Q pi,pi.add,Q.zero_add,Q.neg_zero]

theorem coefficient_injective (m : Bool) (u v : G)
    (hu : pi.f u = Q.zero) (hv : pi.f v = Q.zero)
    (hd : ∀ x y, pi.f x = Q.zero → pi.f y = Q.zero → A.add x x = A.add y y → x=y)
    (h : coefficient A m u = coefficient A m v) : u=v := by
  cases m
  · exact h
  · apply hd u v hu hv
    have hh := congrArg A.neg h
    simpa [coefficient,A.neg_neg] using hh

theorem coefficient_surjective (m : Bool) (w : G) (hw : pi.f w = Q.zero)
    (hd : ∀ x, pi.f x = Q.zero → ∃ u, pi.f u = Q.zero ∧ A.add u u=x) :
    ∃ u, pi.f u = Q.zero ∧ coefficient A m u = w := by
  cases m
  · exact ⟨w,hw,rfl⟩
  · have hn : pi.f (A.neg w) = Q.zero := by rw [Hom.neg A Q pi,hw,Q.neg_zero]
    obtain ⟨u,hu,he⟩ := hd _ hn
    exact ⟨u,hu,by simp [coefficient,he,A.neg_neg]⟩

def lifted (s : B → G) (m : B → Bool) (b : B) (u : G) : G :=
  A.add (s b) (coefficient A (m b) u)

theorem lifted_projection (s : B → G) (m : B → Bool) (b : B) (u : G)
    (hs : pi.f (s b)=b) (hu : pi.f u=Q.zero) : pi.f (lifted A s m b u)=b := by
  rw [lifted,pi.add,hs,coefficient_kernel A Q pi _ _ hu,Q.add_zero]

theorem lifted_injective (s : B → G) (m : B → Bool) (b c : B) (u v : G)
    (hsb : pi.f (s b)=b) (hsc : pi.f (s c)=c)
    (hu : pi.f u=Q.zero) (hv : pi.f v=Q.zero)
    (hd : ∀ x y, pi.f x=Q.zero → pi.f y=Q.zero → A.add x x=A.add y y → x=y)
    (h : lifted A s m b u=lifted A s m c v) : b=c ∧ u=v := by
  have hh := congrArg pi.f h
  rw [lifted_projection A Q pi s m b u hsb hu,
      lifted_projection A Q pi s m c v hsc hv] at hh
  subst c
  exact ⟨rfl,coefficient_injective A Q pi _ u v hu hv hd (A.cancel_left h)⟩

theorem lifted_surjective (s : B → G) (m : B → Bool) (x : G)
    (hs : pi.f (s (pi.f x))=pi.f x)
    (hd : ∀ w, pi.f w=Q.zero → ∃ u, pi.f u=Q.zero ∧ A.add u u=w) :
    ∃ u, pi.f u=Q.zero ∧ lifted A s m (pi.f x) u=x := by
  let w := A.add (A.neg (s (pi.f x))) x
  have hw : pi.f w=Q.zero := by
    rw [show w = A.add (A.neg (s (pi.f x))) x from rfl, pi.add, Hom.neg A Q pi, hs, Q.neg_add]
  obtain ⟨u,hu,he⟩ := coefficient_surjective A Q pi (m (pi.f x)) w hw hd
  exact ⟨u,hu,by rw [lifted,he]; simp [w,← A.assoc,A.add_neg,A.zero_add]⟩

theorem lifted_neg (s : B → G) (m : B → Bool) (b : B) (u : G)
    (hs : s (Q.neg b) = A.neg (s b)) (hm : m (Q.neg b) = m b) :
    A.neg (lifted A s m b u) = lifted A s m (Q.neg b) (A.neg u) := by
  simp only [lifted,A.neg_add_distrib,coefficient_neg,hs,hm]

def tripleSum (a b c : G) : G := A.add a (A.add b c)

theorem coefficient_triple_zero (u : G) (a b c : Bool)
    (h : (if a then 1 else 0)+(if b then 1 else 0)+(if c then 1 else 0)=1) :
    tripleSum A (coefficient A a u) (coefficient A b u) (coefficient A c u) = A.zero := by
  cases a <;> cases b <;> cases c <;> simp [coefficient,tripleSum] at h ⊢
  · rw [← A.assoc,A.add_neg]
  · rw [A.comm (A.neg (A.add u u)) u,← A.assoc,A.add_neg]
  · exact A.neg_add _

theorem shuffle4 (a b c d : G) :
    A.add (A.add a b) (A.add c d) = A.add (A.add a c) (A.add b d) := by
  rw [A.assoc, ← A.assoc b,A.comm b c,A.assoc c,← A.assoc]

theorem lifted_triple_zero (s : B → G) (m : B → Bool) (b c d : B) (u : G)
    (hs : tripleSum A (s b) (s c) (s d) = A.zero)
    (hm : (if m b then 1 else 0)+(if m c then 1 else 0)+(if m d then 1 else 0)=1) :
    tripleSum A (lifted A s m b u) (lifted A s m c u) (lifted A s m d u)=A.zero := by
  unfold tripleSum lifted at *
  rw [shuffle4 A (s c),shuffle4 A (s b),hs]
  have he := coefficient_triple_zero A u (m b) (m c) (m d) hm
  exact (A.zero_add _).trans he

-- All doubling algebra is derived from group axioms; odd-kernel
-- bijectivity itself is the elementary finite-group theorem.
theorem doubling_injective (u v : G)
    (hu : pi.f u=Q.zero) (hv : pi.f v=Q.zero)
    (hodd : ∀ w, pi.f w=Q.zero → A.add w w=A.zero → w=A.zero)
    (h : A.add u u=A.add v v) : u=v := by
  let w := A.add u (A.neg v)
  have hw : pi.f w=Q.zero := by simp [w,pi.add,Hom.neg A Q pi,hu,hv,Q.neg_zero,Q.zero_add]
  have hw2 : A.add w w=A.zero := by
    dsimp [w]
    rw [shuffle4 A, h, ← A.neg_add_distrib, A.add_neg]
  have hh := hodd w hw hw2
  have eq := congrArg (fun x => A.add x v) hh
  simpa [w,A.assoc,A.neg_add,A.add_zero,A.zero_add] using eq

end Lift

#print axioms Cichacz85.Abelian.cancel_left
#print axioms Cichacz85.Abelian.neg_add_distrib
#print axioms Cichacz85.Abelian.sum_append
#print axioms Cichacz85.Abelian.sum_flatten_zero
#print axioms Cichacz85.local_counts
#print axioms Cichacz85.global_counts
#print axioms Cichacz85.block_flatten_length
#print axioms Cichacz85.group_blocks
#print axioms Cichacz85.profile_implies_all_sizes
#print axioms Cichacz85.literal_disjointness
#print axioms Cichacz85.all_sizes_implies_profile
#print axioms Cichacz85.profile_iff_all_sizes
#print axioms Cichacz85.inverse_pair_partition
#print axioms Cichacz85.source_inverse_closed
#print axioms Cichacz85.source_even
#print axioms Cichacz85.source_bridge
#print axioms Cichacz85.Hom.neg
#print axioms Cichacz85.coefficient_neg
#print axioms Cichacz85.coefficient_injective
#print axioms Cichacz85.coefficient_surjective
#print axioms Cichacz85.lifted_injective
#print axioms Cichacz85.lifted_surjective
#print axioms Cichacz85.lifted_neg
#print axioms Cichacz85.lifted_triple_zero
#print axioms Cichacz85.doubling_injective
end Cichacz85
