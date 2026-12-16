import Std
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false
set_option linter.unnecessarySimpa false
set_option linter.unusedSimpArgs false
namespace GeneralOmegaRays90
abbrev len (l : List Int) : Int := (l.length : Int)

def Atom (S : Int → Prop) (a : Int) : Prop :=
  S a ∧ 0 < a ∧ ∀ b c : Int, S b → S c → 0 < b → 0 < c → a ≠ b+c

/-- A numerical monoid with its given finite list of all irreducibles.
The cofinite, nonnegative, zero and addition hypotheses are literal.
Generation by irreducibles is recorded explicitly (automatic for a numerical monoid). -/
structure Numerical (S : Int → Prop) (g : List Int) (F : Int) : Prop where
  zero : S 0
  nonneg : ∀ x, S x → 0 ≤ x
  add : ∀ x y, S x → S y → S (x+y)
  cofinite : ∀ x, F<x → S x
  atoms : ∀ a, a∈g ↔ Atom S a
  generation : ∀ x, S x → ∃ l : List Int, (∀ a∈l, a∈g) ∧ l.sum=x

def Allowed (S : Int → Prop) (g : List Int) (y a : Int) : Prop := a∈g ∧ ¬ S (y-a)

def Bullet (S : Int → Prop) (g : List Int) (x : Int) (l : List Int) : Prop :=
  S (l.sum-x) ∧ ∀ a∈l, Allowed S g (l.sum-x) a

def Maximal (S : Int → Prop) (g : List Int) (x : Int) (l : List Int) : Prop :=
  Bullet S g x l ∧ ∀ u, Bullet S g x u → len u ≤ len l

def LeastAllowed (S : Int → Prop) (g : List Int) (y a : Int) : Prop :=
  Allowed S g y a ∧ ∀ b, Allowed S g y b → a ≤ b

def Template (S : Int → Prop) (g : List Int) (y a : Int) (v : List Int) : Prop :=
  S y ∧ LeastAllowed S g y a ∧ (∀ b∈v, Allowed S g y b ∧ a<b) ∧ len v < a

def rayList (a : Int) (q : Nat) (v : List Int) : List Int := List.replicate q a ++ v

def rayT (y : Int) (v : List Int) : Int := v.sum-y

def rayC (y a : Int) (v : List Int) : Int := y-v.sum+a*len v

def Active (x y a : Int) (v : List Int) (q : Nat) : Prop := x+y=(q:Int)*a+v.sum

theorem perm_sum {u v : List Int} (h : u.Perm v) : u.sum=v.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b t => simp only [List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem bullet_perm {S : Int → Prop} {g : List Int} {x : Int} {u v : List Int}
    (h : u.Perm v) : Bullet S g x u ↔ Bullet S g x v := by
  have hs := perm_sum h
  constructor
  · intro hu
    refine ⟨by rw [←hs]; exact hu.1, ?_⟩
    intro b hb
    rw [←hs]
    exact hu.2 b (h.mem_iff.mpr hb)
  · intro hv
    refine ⟨by rw [hs]; exact hv.1, ?_⟩
    intro b hb
    rw [hs]
    exact hv.2 b (h.mem_iff.mp hb)

theorem minimum_allowed {S : Int → Prop} {g : List Int} {y : Int}
    (h : ∃ a, Allowed S g y a) : ∃ a, LeastAllowed S g y a := by
  classical
  induction g with
  | nil => obtain ⟨a,ha⟩ := h; exact False.elim (by simpa [Allowed] using ha)
  | cons b g ih =>
    by_cases ht : ∃ a, Allowed S g y a
    · obtain ⟨a,ha⟩ := ih ht
      by_cases hb : S (y-b)
      · refine ⟨a,⟨⟨by simp [ha.1.1],ha.1.2⟩,?_⟩⟩
        intro c hc
        rcases List.mem_cons.mp hc.1 with hcb | hcg
        · subst c; exact False.elim (hc.2 hb)
        · exact ha.2 c ⟨hcg,hc.2⟩
      · by_cases hba : b≤a
        · refine ⟨b,⟨⟨by simp,hb⟩,?_⟩⟩
          intro c hc
          rcases List.mem_cons.mp hc.1 with hcb | hcg
          · omega
          · exact Int.le_trans hba (ha.2 c ⟨hcg,hc.2⟩)
        · refine ⟨a,⟨⟨by simp [ha.1.1],ha.1.2⟩,?_⟩⟩
          intro c hc
          rcases List.mem_cons.mp hc.1 with hcb | hcg
          · omega
          · exact ha.2 c ⟨hcg,hc.2⟩
    · obtain ⟨a,ha⟩ := h
      have hab : a=b := by
        rcases List.mem_cons.mp ha.1 with he | hm
        · exact he
        · exact False.elim (ht ⟨a,hm,ha.2⟩)
      subst a
      refine ⟨b,ha,?_⟩
      intro c hc
      rcases List.mem_cons.mp hc.1 with he | hm
      · omega
      · exact False.elim (ht ⟨c,hm,hc.2⟩)

theorem sum_ge_len_mul {l : List Int} {a : Int} (h : ∀ b∈l, a≤b) : len l*a≤l.sum := by
  induction l with
  | nil => simp [len]
  | cons b t ih =>
    have hb := h b (by simp)
    have ht := ih (fun c hc => h c (by simp [hc]))
    simp only [len,List.length_cons,Int.natCast_succ,Int.add_mul,Int.one_mul,List.sum_cons] at *
    omega

theorem sum_le_len_mul {l : List Int} {a : Int} (h : ∀ b∈l, b≤a) : l.sum≤len l*a := by
  induction l with
  | nil => simp [len]
  | cons b t ih =>
    have hb := h b (by simp)
    have ht := ih (fun c hc => h c (by simp [hc]))
    simp only [len,List.length_cons,Int.natCast_succ,Int.add_mul,Int.one_mul,List.sum_cons] at *
    omega

theorem sum_gt_len_mul {l : List Int} {a : Int} (hne : l≠[]) (h : ∀ b∈l, a<b) : len l*a<l.sum := by
  cases l with
  | nil => contradiction
  | cons b t =>
    have hb := h b (by simp)
    have ht := sum_ge_len_mul (l:=t) (a:=a) (fun c hc => by have := h c (by simp [hc]); omega)
    simp only [len,List.length_cons,Int.natCast_succ,Int.add_mul,Int.one_mul,List.sum_cons] at *
    omega

/-- Actual pigeonhole on all prefix residues, not an assumed zero-sum lemma. -/
theorem residue_block (a : Int) (l : List Int) (ha : 0<a) (hlen : a≤len l) :
    ∃ p b s : List Int, l=p++b++s ∧ b≠[] ∧ a∣b.sum := by
  classical
  let rs := (List.range (l.length+1)).map (fun i => ((l.take i).sum%a).toNat)
  have hlenrs : rs.length=l.length+1 := by simp [rs]
  have hsub : rs ⊆ List.range a.toNat := by
    intro r hr
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hr
    rw [←he,List.mem_range]
    have h0 := Int.emod_nonneg (l.take i).sum (show a≠0 by omega)
    have h1 := Int.emod_lt_of_pos (l.take i).sum ha
    omega
  have hn : ¬rs.Nodup := by
    intro hh
    have hb := hh.length_le_of_subset hsub
    rw [hlenrs,List.length_range] at hb
    dsimp [len] at hlen
    omega
  have hex : ∃ i j : Nat, i<j ∧ j≤l.length ∧ (l.take i).sum%a=(l.take j).sum%a := by
    apply Classical.byContradiction
    intro hno
    apply hn
    rw [List.nodup_iff_pairwise_ne,List.pairwise_iff_getElem]
    intro i j hi hj hij he
    apply hno
    have hjl : j≤l.length := by rw [hlenrs] at hj; omega
    have h0 := Int.emod_nonneg (l.take i).sum (show a≠0 by omega)
    have h1 := Int.emod_nonneg (l.take j).sum (show a≠0 by omega)
    change ((List.range (l.length+1)).map (fun k => ((l.take k).sum%a).toNat))[i] =
      ((List.range (l.length+1)).map (fun k => ((l.take k).sum%a).toNat))[j] at he
    simp only [List.getElem_map,List.getElem_range] at he
    exact ⟨i,j,hij,hjl,by omega⟩
  obtain ⟨i,j,hij,hj,he⟩ := hex
  let p:=l.take i
  let b:=(l.take j).drop i
  let s:=l.drop j
  have hpb : p++b=l.take j := by
    have hh := List.take_append_drop i (l.take j)
    rw [List.take_take, Nat.min_eq_left (show i≤j by omega)] at hh
    exact hh
  have hlenb : b.length=j-i := by
    simp [b,List.length_drop,List.length_take,Nat.min_eq_left hj]
  have hsum : p.sum+b.sum=(l.take j).sum := by rw [←hpb,List.sum_append]
  refine ⟨p,b,s,?_,?_,?_⟩
  · rw [hpb]; exact (List.take_append_drop j l).symm
  · apply List.ne_nil_of_length_pos; omega
  · have hh := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he.symm
    have hdiff : (l.take j).sum-(l.take i).sum=b.sum := by dsimp [p] at hsum; omega
    rw [hdiff] at hh
    exact Int.dvd_iff_emod_eq_zero.mpr hh

theorem replicate_move (a b : Int) (q : Nat) (v : List Int) :
    (rayList a q (b::v)).Perm (b::rayList a q v) := by
  induction q with
  | zero => simp [rayList]
  | succ q ihq =>
    simp only [rayList,List.replicate_succ,List.cons_append] at *
    exact (List.Perm.cons a ihq).trans (List.Perm.swap b a (List.replicate q a ++ v))

/-- Separate exactly the occurrences of a, preserving the multiset. -/
theorem split_atom (a : Int) (l : List Int) :
    ∃ q : Nat, ∃ v : List Int, (rayList a q v).Perm l ∧ ∀ b∈v, b≠a := by
  induction l with
  | nil => exact ⟨0,[],by simp [rayList],by simp⟩
  | cons b t ih =>
    obtain ⟨q,v,hp,hv⟩ := ih
    by_cases he : b=a
    · subst b
      exact ⟨q+1,v,by simpa [rayList,List.replicate_succ] using List.Perm.cons a hp,hv⟩
    · have hmove := replicate_move a b q v
      refine ⟨q,b::v,hmove.trans (List.Perm.cons b hp),?_⟩
      intro c hc
      rcases List.mem_cons.mp hc with heq | hm
      · rwa [heq]
      · exact hv c hm

/-- Given a permitted smaller atom a, any list of at least a larger
permitted atoms admits a strictly longer factorization of the same weight. -/
theorem improve_large_tail {S : Int → Prop} {g : List Int} {y a : Int} {v : List Int}
    (ha : 0<a) (hallow : Allowed S g y a) (hv : ∀ b∈v, Allowed S g y b ∧ a<b)
    (hl : a≤len v) : ∃ u : List Int, (∀ b∈u, Allowed S g y b) ∧ u.sum=v.sum ∧ len v<len u := by
  obtain ⟨p,b,s,he,hne,hdvd⟩ := residue_block a v ha hl
  have hb : ∀ z∈b, a<z := by
    intro z hz
    exact (hv z (by rw [he]; simp [hz])).2
  have hgt := sum_gt_len_mul hne hb
  let k:=b.sum/a
  have hka : k*a=b.sum := Int.ediv_mul_cancel hdvd
  have hk : len b<k := by
    apply Classical.byContradiction
    intro hno
    have hh := Int.mul_le_mul_of_nonneg_right (show k≤len b by omega) (show 0≤a by omega)
    omega
  have hkn : 0≤k := by dsimp [len] at hk; omega
  let u:=p++List.replicate k.toNat a++s
  refine ⟨u,?_,?_,?_⟩
  · intro z hz
    simp only [u,List.mem_append] at hz
    rcases hz with (hz | hz) | hz
    · exact (hv z (by rw [he]; simp [hz])).1
    · have heq := (List.mem_replicate.mp hz).2
      rwa [heq]
    · exact (hv z (by rw [he]; simp [hz])).1
  · rw [he]
    simp only [u,List.sum_append,List.sum_replicate_int,Int.toNat_of_nonneg hkn]
    omega
  · rw [he]
    simp only [u,len,List.length_append,Int.natCast_add,List.length_replicate,Int.toNat_of_nonneg hkn]
    dsimp [len] at hk
    omega

/-- Every active finite-template ray is a literal bullet. -/
theorem template_bullet {S : Int → Prop} {g : List Int} {x y a : Int} {v : List Int} {q : Nat}
    (ht : Template S g y a v) (hx : Active x y a v q) : Bullet S g x (rayList a q v) := by
  have he : (rayList a q v).sum-x=y := by
    simp only [rayList,List.sum_append,List.sum_replicate_int]; dsimp [Active] at hx; omega
  refine ⟨by rw [he]; exact ht.1,?_⟩
  intro b hb
  rw [he]
  rcases List.mem_append.mp hb with hm | hm
  · rw [(List.mem_replicate.mp hm).2]; exact ht.2.1.1
  · exact (ht.2.2.1 b hm).1

/-- Every globally maximal literal bullet comes from a finite template.
No assumption that the least permitted atom is in the original support. -/
theorem maximal_template {S : Int → Prop} {g : List Int} {F x : Int} {l : List Int}
    (hN : Numerical S g F) (hx : 0<x) (hm : Maximal S g x l) :
    ∃ y a : Int, ∃ q : Nat, ∃ v : List Int,
      Template S g y a v ∧ Active x y a v q ∧ (rayList a q v).Perm l := by
  let y:=l.sum-x
  have hne : l≠[] := by
    intro he
    have h0 := hN.nonneg _ hm.1.1
    simp [he] at h0
    omega
  have hnonempty : ∃ a, Allowed S g y a := by
    cases l with
    | nil => contradiction
    | cons b t => exact ⟨b,hm.1.2 b (by simp)⟩
  obtain ⟨a,ha⟩ := minimum_allowed hnonempty
  have hapos : 0<a := ((hN.atoms a).mp ha.1.1).2.1
  obtain ⟨q,v,hp,hv⟩ := split_atom a l
  have hvall : ∀ b∈v, Allowed S g y b ∧ a<b := by
    intro b hb
    have hbl : b∈l := hp.mem_iff.mp (by simp [rayList,hb])
    have hallow := hm.1.2 b hbl
    exact ⟨hallow,by have := ha.2 b hallow; have := hv b hb; omega⟩
  have hsum := perm_sum hp
  have hactive : Active x y a v q := by
    simp only [Active,y,rayList,List.sum_append,List.sum_replicate_int] at *
    omega
  have hshort : len v<a := by
    apply Classical.byContradiction
    intro hno
    obtain ⟨u,hu,husum,hulong⟩ := improve_large_tail hapos ha.1 hvall (by omega)
    let l' := rayList a q u
    have hse : l'.sum-x=y := by
      simp only [l',rayList,List.sum_append,List.sum_replicate_int]
      dsimp [Active] at hactive
      omega
    have hb : Bullet S g x l' := by
      refine ⟨by rw [hse]; exact hm.1.1,?_⟩
      intro b hb
      rw [hse]
      rcases List.mem_append.mp hb with h | h
      · rw [(List.mem_replicate.mp h).2]; exact ha.1
      · exact hu b h
    have hle := hm.2 l' hb
    have hlen := hp.length_eq
    simp only [l',rayList,len,List.length_append,List.length_replicate,Int.natCast_add] at *
    omega
  exact ⟨y,a,q,v,⟨hm.1.1,ha,hvall,hshort⟩,hactive,hp⟩


/-- Existence of a maximum from an explicit natural-number bound. -/
theorem bounded_max {P : Nat → Prop} (N : Nat) (hne : ∃ n, P n) (hb : ∀ n, P n → n≤N) :
    ∃ n, P n ∧ ∀ m, P m → m≤n := by
  classical
  induction N with
  | zero =>
    obtain ⟨n,hn⟩ := hne
    exact ⟨n,hn,fun m hm => by have := hb m hm; omega⟩
  | succ N ih =>
    by_cases h : P (N+1)
    · exact ⟨N+1,h,hb⟩
    · exact ih (fun m hm => by have := hb m hm; have hne : m≠N+1 := fun he => h (he ▸ hm); omega)

theorem generator_bound (g : List Int) : ∃ M : Int, 1≤M ∧ ∀ a∈g, a≤M := by
  induction g with
  | nil => exact ⟨1,by omega,by simp⟩
  | cons a t ih =>
    obtain ⟨M,hM,ht⟩ := ih
    refine ⟨max a M,by omega,?_⟩
    intro b hb
    rcases List.mem_cons.mp hb with he | hm
    · omega
    · have := ht b hm; omega

theorem bullet_bound {S : Int → Prop} {g : List Int} {F x M : Int}
    (hN : Numerical S g F) (hx : 0<x) (hM : ∀ a∈g, a≤M) {l : List Int}
    (h : Bullet S g x l) : len l≤x+F+M := by
  have hne : l≠[] := by
    intro he
    have := hN.nonneg _ h.1
    simp [he] at this
    omega
  have hlen := sum_ge_len_mul (l:=l) (a:=1) (fun a ha => by
    have hh := ((hN.atoms a).mp (h.2 a ha).1).2.1; omega)
  simp only [Int.mul_one] at hlen
  cases l with
  | nil => contradiction
  | cons a t =>
    have hb := h.2 a (by simp)
    have hg := hM a hb.1
    have hgap : (a::t).sum-x-a≤F := by
      by_cases hh : (a::t).sum-x-a≤F
      · exact hh
      · exact False.elim (hb.2 (hN.cofinite _ (by omega)))
    omega

theorem maximal_exists {S : Int → Prop} {g : List Int} {F x : Int}
    (hN : Numerical S g F) (hx : 0<x) (hmem : S x) : ∃ l, Maximal S g x l := by
  obtain ⟨l,hl,hs⟩ := hN.generation x hmem
  have hb : Bullet S g x l := by
    have he : l.sum-x=0 := by omega
    refine ⟨by rw [he]; exact hN.zero,?_⟩
    intro a ha
    refine ⟨hl a ha,?_⟩
    intro hno
    have hpos := ((hN.atoms a).mp (hl a ha)).2.1
    have hnon := hN.nonneg _ hno
    rw [he] at hnon
    omega
  obtain ⟨M,hM,hMb⟩ := generator_bound g
  let P := fun n : Nat => ∃ l : List Int, l.length=n ∧ Bullet S g x l
  have hn : ∃ n, P n := ⟨l.length,l,rfl,hb⟩
  have hbound : ∀ n, P n → n≤(x+F+M).toNat := by
    intro n h
    obtain ⟨v,hv,hvb⟩ := h
    have hh := bullet_bound hN hx hMb hvb
    dsimp [len] at hh
    omega
  obtain ⟨n,hn,hmax⟩ := bounded_max _ hn hbound
  obtain ⟨v,hv,hvb⟩ := hn
  refine ⟨v,hvb,?_⟩
  intro u hu
  have hh := hmax u.length ⟨u,rfl,hu⟩
  dsimp [len]; omega

/-- Exact, two-way classification of all maximum bullets by the
finite template ray family, with comparison to other rays only. -/
theorem maximal_iff_ray_max {S : Int → Prop} {g : List Int} {F x : Int} {l : List Int}
    (hN : Numerical S g F) (hx : 0<x) (hmem : S x) :
    Maximal S g x l ↔ ∃ y a : Int, ∃ q : Nat, ∃ v : List Int,
      Template S g y a v ∧ Active x y a v q ∧ (rayList a q v).Perm l ∧
      ∀ y' a' : Int, ∀ q' : Nat, ∀ v' : List Int,
        Template S g y' a' v' → Active x y' a' v' q' → (q':Int)+len v'≤(q:Int)+len v := by
  constructor
  · intro hm
    obtain ⟨y,a,q,v,ht,ha,hp⟩ := maximal_template hN hx hm
    refine ⟨y,a,q,v,ht,ha,hp,?_⟩
    intro y' a' q' v' ht' ha'
    have hh := hm.2 _ (template_bullet ht' ha')
    have hl := hp.length_eq
    simp only [rayList,len,List.length_append,List.length_replicate,Int.natCast_add] at *
    omega
  · rintro ⟨y,a,q,v,ht,ha,hp,hmax⟩
    have hb := (bullet_perm hp).mp (template_bullet ht ha)
    refine ⟨hb,?_⟩
    intro u hu
    obtain ⟨w,hw⟩ := maximal_exists hN hx hmem
    obtain ⟨y',a',q',v',ht',ha',hp'⟩ := maximal_template hN hx hw
    have hle := hw.2 u hu
    have hh := hmax y' a' q' v' ht' ha'
    have hl := hp.length_eq
    have hl' := hp'.length_eq
    simp only [rayList,len,List.length_append,List.length_replicate,Int.natCast_add] at *
    omega

/-- Uniform finite bounds on the data in any template, independent of x. -/
theorem template_bounds {S : Int → Prop} {g : List Int} {F M y a : Int} {v : List Int}
    (hN : Numerical S g F) (hM : ∀ b∈g, b≤M) (ht : Template S g y a v) :
    0≤y ∧ y≤F+M ∧ 0<a ∧ a≤M ∧ len v<M ∧ (∀ b∈v, 0<b ∧ b≤M) := by
  have hya := ht.2.1.1.2
  have ham := hM a ht.2.1.1.1
  have hap := ((hN.atoms a).mp ht.2.1.1.1).2.1
  have hy : y-a≤F := by
    by_cases h : y-a≤F
    · exact h
    · exact False.elim (hya (hN.cofinite _ (by omega)))
  refine ⟨hN.nonneg _ ht.1,by omega,hap,ham,by have := ht.2.2.2; omega,?_⟩
  intro b hb
  have hall := ht.2.2.1 b hb
  exact ⟨by have := hall.2; omega,hM b hall.1.1⟩

/-- The arithmetic ray form is equivalent to its literal list activation. -/
theorem active_iff_divisible {x y a : Int} {v : List Int} (ha : 0<a) :
    (∃ q : Nat, Active x y a v q) ↔ rayT y v≤x ∧ a∣(x-rayT y v) := by
  constructor
  · rintro ⟨q,hq⟩
    dsimp [Active,rayT] at *
    have hh := Int.mul_nonneg (show 0≤(q:Int) by omega) (show 0≤a by omega)
    refine ⟨by omega,?_⟩
    exact ⟨(q:Int),by rw [Int.mul_comm a]; omega⟩
  · rintro ⟨h,d,hd⟩
    have hd0 : 0≤d := by
      by_cases hh : 0≤d
      · exact hh
      · have hm := Int.mul_neg_of_pos_of_neg ha (show d<0 by omega)
        dsimp [rayT] at *; omega
    refine ⟨d.toNat,?_⟩
    dsimp [Active,rayT] at *
    rw [Int.toNat_of_nonneg hd0,Int.mul_comm d a]
    omega

theorem ray_value {x y a : Int} {v : List Int} {q : Nat} (ha : 0<a)
    (hx : Active x y a v q) : a*((q:Int)+len v)=x+rayC y a v ∧
    (x+rayC y a v)/a=(q:Int)+len v := by
  have he : a*((q:Int)+len v)=x+rayC y a v := by
    dsimp [Active,rayC] at *
    rw [Int.mul_add,Int.mul_comm a (q:Int)]
    omega
  exact ⟨he,by rw [←he,Int.mul_ediv_cancel_left _ (by omega)]⟩


/-- Integer extrema with explicit witnesses and one-sided finite bounds. -/
theorem int_max {P : Int → Prop} (U : Int) (hne : ∃ z, P z) (hb : ∀ z, P z → z≤U) :
    ∃ z, P z ∧ ∀ t, P t → t≤z := by
  obtain ⟨z,hz⟩ := hne
  let Q : Nat → Prop := fun n => P (z+(n:Int))
  have hq : Q 0 := by simpa [Q] using hz
  have hbound : ∀ n, Q n → n≤(U-z).toNat := by
    intro n hn
    have hh := hb (z+(n:Int)) hn
    omega
  obtain ⟨n,hn,hnmax⟩ := bounded_max _ ⟨0,hq⟩ hbound
  refine ⟨z+(n:Int),hn,?_⟩
  intro t ht
  by_cases h : t<z
  · omega
  · have hh : Q (t-z).toNat := by
      dsimp [Q]; rw [Int.toNat_of_nonneg (by omega)]
      have he : z+(t-z)=t := by omega
      rwa [he]
    have hle := hnmax (t-z).toNat hh
    omega

theorem int_min {P : Int → Prop} (L : Int) (hne : ∃ z, P z) (hb : ∀ z, P z → L≤z) :
    ∃ z, P z ∧ ∀ t, P t → z≤t := by
  let Q : Int → Prop := fun z => P (-z)
  obtain ⟨w,hw⟩ := hne
  have hne' : ∃ z, Q z := ⟨-w,by simpa [Q] using hw⟩
  have hb' : ∀ z, Q z → z≤-L := by
    intro z hz
    have := hb (-z) hz; omega
  obtain ⟨z,hz,hm⟩ := int_max _ hne' hb'
  refine ⟨-z,hz,?_⟩
  intro t ht
  have hh : Q (-t) := by simpa [Q] using ht
  have hle := hm (-t) hh
  omega

def LeastAtom (g : List Int) (m : Int) : Prop := m∈g ∧ ∀ a∈g, m≤a

theorem least_atom_exists {S : Int → Prop} {g : List Int} {F : Int} (hN : Numerical S g F) :
    ∃ m, LeastAtom g m := by
  let x := max (F+1) 1
  have hx : 0<x ∧ F<x := by dsimp [x]; omega
  obtain ⟨l,hl,hs⟩ := hN.generation x (hN.cofinite _ hx.2)
  have hne : l≠[] := by intro h; simp [h] at hs; omega
  have hex : ∃ a, Allowed S g 0 a := by
    cases l with
    | nil => contradiction
    | cons a t =>
      have ha := hl a (by simp)
      have hpos := ((hN.atoms a).mp ha).2.1
      refine ⟨a,ha,?_⟩
      intro h; have := hN.nonneg _ h; omega
  obtain ⟨m,hm⟩ := minimum_allowed hex
  refine ⟨m,hm.1.1,?_⟩
  intro a ha
  have hpos := ((hN.atoms a).mp ha).2.1
  apply hm.2 a
  refine ⟨ha,?_⟩
  intro h; have := hN.nonneg _ h; omega

def ResidueTemplate (S : Int → Prop) (g : List Int) (m r y : Int) (v : List Int) : Prop :=
  Template S g y m v ∧ m∣(r-rayT y v)

/-- Every residue has a pure least-atom template, obtained by minimal
membership in the opposite residue class (an Apéry representative). -/
theorem pure_residue_template {S : Int → Prop} {g : List Int} {F m r : Int}
    (hN : Numerical S g F) (hm : LeastAtom g m) :
    ∃ y, 0≤y ∧ ResidueTemplate S g m r y [] := by
  have hmp := ((hN.atoms m).mp hm.1).2.1
  let P := fun y : Int => S y ∧ m∣(r+y)
  let z:=(-r)%m + (max F 0+1)*m
  have hz0 := Int.emod_nonneg (-r) (show m≠0 by omega)
  have hmul := Int.mul_le_mul_of_nonneg_left (show 1≤m by omega) (show 0≤max F 0+1 by omega)
  rw [Int.mul_one] at hmul
  have hzF : F<z := by dsimp [z]; omega
  have hzd : m∣(r+z) := by
    refine ⟨max F 0+1-((-r)/m),?_⟩
    have he := Int.ediv_mul_add_emod (-r) m
    dsimp [z]; rw [Int.mul_sub,Int.mul_comm m (max F 0+1),Int.mul_comm m ((-r)/m)]
    omega
  have hne : ∃ y, P y := ⟨z,hN.cofinite z hzF,hzd⟩
  obtain ⟨y,hy,hmin⟩ := int_min 0 hne (fun t ht => hN.nonneg t ht.1)
  have hyallow : ¬S (y-m) := by
    intro hno
    have hd : m∣(r+(y-m)) := by
      have hh := Int.dvd_sub hy.2 (Int.dvd_refl m)
      have he : r+(y-m)=r+y-m := by omega
      rwa [he]
    have hle := hmin (y-m) ⟨hno,hd⟩
    omega
  refine ⟨y,hN.nonneg y hy.1,⟨⟨hy.1,⟨⟨hm.1,hyallow⟩,fun a ha => hm.2 a ha.1⟩,by simp,by simpa [len] using hmp⟩,?_⟩⟩
  simpa [rayT] using hy.2

def BestC (S : Int → Prop) (g : List Int) (m r C : Int) : Prop :=
  (∃ y v, ResidueTemplate S g m r y v ∧ rayC y m v=C) ∧
  ∀ y v, ResidueTemplate S g m r y v → rayC y m v≤C

def BestT (S : Int → Prop) (g : List Int) (m r C T : Int) : Prop :=
  (∃ y v, ResidueTemplate S g m r y v ∧ rayC y m v=C ∧ rayT y v=T) ∧
  ∀ y v, ResidueTemplate S g m r y v → rayC y m v=C → T≤rayT y v

theorem intercept_bounds {S : Int → Prop} {g : List Int} {F M y a : Int} {v : List Int}
    (hN : Numerical S g F) (hM : ∀ b∈g,b≤M) (ht : Template S g y a v) :
    rayC y a v≤F+M ∧ -(F+M)≤rayT y v ∧ rayT y v≤len v*M := by
  have hb := template_bounds hN hM ht
  have hlow := sum_ge_len_mul (l:=v) (a:=a) (fun b hb => by have := (ht.2.2.1 b hb).2; omega)
  have hnon := sum_ge_len_mul (l:=v) (a:=0) (fun b h => by have := hb.2.2.2.2.2 b h; omega)
  have hhigh := sum_le_len_mul (l:=v) (a:=M) (fun b h => (hb.2.2.2.2.2 b h).2)
  simp only [Int.mul_zero] at hnon
  rw [Int.mul_comm] at hlow
  dsimp [rayC,rayT]
  omega

theorem best_constants_exist {S : Int → Prop} {g : List Int} {F m r : Int}
    (hN : Numerical S g F) (hm : LeastAtom g m) :
    ∃ C T, BestC S g m r C ∧ BestT S g m r C T ∧ 0≤C := by
  obtain ⟨M,hM,hMb⟩ := generator_bound g
  obtain ⟨y,hy,hres⟩ := pure_residue_template (r:=r) hN hm
  let P := fun c : Int => ∃ y v, ResidueTemplate S g m r y v ∧ rayC y m v=c
  have hne : ∃ c, P c := ⟨rayC y m [],y,[],hres,rfl⟩
  have hb : ∀ c, P c → c≤F+M := by
    intro c hc
    obtain ⟨z,v,hr,he⟩ := hc
    rw [←he]; exact (intercept_bounds hN hMb hr.1).1
  obtain ⟨C,hC,hmax⟩ := int_max _ hne hb
  have hbest : BestC S g m r C := ⟨hC,fun z v hv => hmax _ ⟨z,v,hv,rfl⟩⟩
  let Q := fun t : Int => ∃ y v, ResidueTemplate S g m r y v ∧ rayC y m v=C ∧ rayT y v=t
  obtain ⟨z,v,hz,hzc⟩ := hC
  have hq : ∃ t, Q t := ⟨rayT z v,z,v,hz,hzc,rfl⟩
  have hqb : ∀ t, Q t → -(F+M)≤t := by
    intro t ht
    obtain ⟨z,v,hz,hzc,hzt⟩ := ht
    rw [←hzt]; exact (intercept_bounds hN hMb hz.1).2.1
  obtain ⟨T,hT,hmin⟩ := int_min _ hq hqb
  refine ⟨C,T,hbest,⟨hT,fun z v hr hc => hmin _ ⟨z,v,hr,hc,rfl⟩⟩,?_⟩
  have hle := hbest.2 y [] hres
  simp [rayC,len] at hle
  omega

/-- The residue constants really depend only on the residue class. -/
theorem residue_invariant {S : Int → Prop} {g : List Int} {m r r' y : Int} {v : List Int}
    (h : m∣(r-r')) : ResidueTemplate S g m r y v ↔ ResidueTemplate S g m r' y v := by
  constructor
  · intro hr; refine ⟨hr.1,?_⟩
    have hh := Int.dvd_sub hr.2 h
    have he : r-rayT y v-(r-r')=r'-rayT y v := by omega
    rwa [he] at hh
  · intro hr; refine ⟨hr.1,?_⟩
    have hh := Int.dvd_add h hr.2
    have he : r-r'+(r'-rayT y v)=r-rayT y v := by omega
    rwa [he] at hh

theorem best_constants_unique {S : Int → Prop} {g : List Int} {m r C D T U : Int}
    (hc : BestC S g m r C) (hd : BestC S g m r D)
    (ht : BestT S g m r C T) (hu : BestT S g m r D U) : C=D ∧ T=U := by
  obtain ⟨y,v,hy,hyc⟩ := hc.1
  obtain ⟨z,w,hz,hzd⟩ := hd.1
  have hle := hc.2 z w hz
  have hge := hd.2 y v hy
  have he : C=D := by omega
  rw [←he] at hu
  obtain ⟨y',v',hy',hyc',hyt⟩ := ht.1
  obtain ⟨z',w',hz',hzc',hzu⟩ := hu.1
  have h1 := ht.2 z' w' hz' hzc'
  have h2 := hu.2 y' v' hy' hyc'
  exact ⟨he,by omega⟩


def RayAt (S : Int → Prop) (g : List Int) (x a L : Int) : Prop :=
  ∃ y : Int, ∃ v : List Int, ∃ q : Nat, Template S g y a v ∧ Active x y a v q ∧ L=(q:Int)+len v

def RayMaximum (S : Int → Prop) (g : List Int) (x w : Int) : Prop :=
  (∃ a, RayAt S g x a w) ∧ ∀ a L, RayAt S g x a L → L≤w

theorem maximal_ray_value {S : Int → Prop} {g : List Int} {F x : Int} {l : List Int}
    (hN : Numerical S g F) (hx : 0<x) (hm : Maximal S g x l) : RayMaximum S g x (len l) := by
  obtain ⟨y,a,q,v,ht,ha,hp⟩ := maximal_template hN hx hm
  have hlen := hp.length_eq
  refine ⟨⟨a,y,v,q,ht,ha,?_⟩,?_⟩
  · simp only [rayList,List.length_append,List.length_replicate] at hlen
    dsimp [len]; omega
  · intro a' L hL
    obtain ⟨y',v',q',ht',ha',he⟩ := hL
    have hh := hm.2 _ (template_bullet ht' ha')
    simp only [rayList,len,List.length_append,List.length_replicate,Int.natCast_add] at *
    omega

theorem ray_maximum_exists {S : Int → Prop} {g : List Int} {F x : Int}
    (hN : Numerical S g F) (hx : 0<x) (hmem : S x) : ∃ w, RayMaximum S g x w := by
  obtain ⟨l,hl⟩ := maximal_exists hN hx hmem
  exact ⟨len l,maximal_ray_value hN hx hl⟩

theorem best_integral {S : Int → Prop} {g : List Int} {m x C : Int} (hm : 0<m)
    (hC : BestC S g m x C) : m∣(x+C) ∧ m*((x+C)/m)=x+C := by
  obtain ⟨y,v,ht,hc⟩ := hC.1
  have he : x+C=(x-rayT y v)+m*len v := by rw [←hc]; dsimp [rayT,rayC]; omega
  have hd : m∣(x+C) := by rw [he]; exact Int.dvd_add ht.2 (Int.dvd_mul_right m (len v))
  exact ⟨hd,by rw [Int.mul_comm,Int.ediv_mul_cancel hd]⟩

theorem least_ray_bound {S : Int → Prop} {g : List Int} {m x C L : Int} (hm : 0<m)
    (hC : BestC S g m x C) (hL : RayAt S g x m L) : L≤(x+C)/m := by
  obtain ⟨y,v,q,ht,ha,hL⟩ := hL
  have hres : ResidueTemplate S g m x y v := ⟨ht,((active_iff_divisible hm).mp ⟨q,ha⟩).2⟩
  have hle := hC.2 y v hres
  have hv := (ray_value hm ha).1
  have hf := (best_integral hm hC).2
  apply (Int.mul_le_mul_left hm).mp
  rw [hL,hv,hf]; omega

theorem least_ray_attains_iff {S : Int → Prop} {g : List Int} {m x C T : Int} (hm : 0<m)
    (hC : BestC S g m x C) (hT : BestT S g m x C T) :
    RayAt S g x m ((x+C)/m) ↔ T≤x := by
  constructor
  · rintro ⟨y,v,q,ht,ha,he⟩
    have hact := (active_iff_divisible hm).mp ⟨q,ha⟩
    have hres : ResidueTemplate S g m x y v := ⟨ht,hact.2⟩
    have hv := (ray_value hm ha).1
    have hf := (best_integral hm hC).2
    rw [he] at hf
    have hc : rayC y m v=C := by omega
    have ht' := hT.2 y v hres hc
    omega
  · intro hx
    obtain ⟨y,v,ht,hc,hT'⟩ := hT.1
    obtain ⟨q,hq⟩ := (active_iff_divisible hm).mpr ⟨by omega,ht.2⟩
    refine ⟨y,v,q,ht.1,hq,?_⟩
    rw [←hc]
    exact (ray_value hm hq).2

/-- Cross multiplication for the exact comparison of an active ray
with the eventual least-atom affine value. -/
theorem compare_ray {m a x C c L f : Int} (hm : 0<m) (ha : 0<a)
    (hL : a*L=x+c) (hf : m*f=x+C) :
    (f<L ↔ (a-m)*x<m*c-a*C) ∧ (L=f ↔ (a-m)*x=m*c-a*C) := by
  have he : (m*a)*(L-f)=m*c-a*C-(a-m)*x := by
    rw [Int.mul_sub,Int.mul_assoc m a L,Int.mul_comm m a,Int.mul_assoc a m f,hL,hf,
      Int.mul_add,Int.mul_add,Int.sub_mul]
    omega
  have hp := Int.mul_pos hm ha
  have hpos : 0<(m*a)*(L-f) ↔ 0<L-f := by
    have h := Int.mul_lt_mul_left (a:=m*a) (b:=0) (c:=L-f) hp
    simpa using h
  have hz : (m*a)*(L-f)=0 ↔ L-f=0 := by
    rw [Int.mul_eq_zero]; omega
  constructor
  · rw [he] at hpos; omega
  · rw [he] at hz; omega

def AboveEventual (S : Int → Prop) (g : List Int) (m x C : Int) : Prop :=
  ∃ y a : Int, ∃ v : List Int, ∃ q : Nat,
    Template S g y a v ∧ m<a ∧ Active x y a v q ∧ (a-m)*x<m*rayC y a v-a*C

def TiesEventual (S : Int → Prop) (g : List Int) (m x C : Int) : Prop :=
  ∃ y a : Int, ∃ v : List Int, ∃ q : Nat,
    Template S g y a v ∧ m<a ∧ Active x y a v q ∧ (a-m)*x=m*rayC y a v-a*C

/-- Exact pointwise dissonance characterization. The two sets here have
explicit endpoints: a>m rays can exceed or tie f only below or at their
arithmetic intersection; the optimal m-ray starts at T. -/
theorem dissonance_iff {S : Int → Prop} {g : List Int} {F m x C T w : Int}
    (hN : Numerical S g F) (hm : LeastAtom g m)
    (hC : BestC S g m x C) (hT : BestT S g m x C T) (hW : RayMaximum S g x w) :
    w≠(x+C)/m ↔ AboveEventual S g m x C ∨ (x<T ∧ ¬TiesEventual S g m x C) := by
  have hmp := ((hN.atoms m).mp hm.1).2.1
  let f := (x+C)/m
  have hf : m*f=x+C := (best_integral hmp hC).2
  have habove : AboveEventual S g m x C ↔ f<w := by
    constructor
    · rintro ⟨y,a,v,q,ht,ha,hact,hcross⟩
      have hap : 0<a := by omega
      have hv := (ray_value hap hact).1
      have hgt := (compare_ray hmp hap hv hf).1.mpr hcross
      have hle := hW.2 a ((q:Int)+len v) ⟨y,v,q,ht,hact,rfl⟩
      omega
    · intro hgt
      obtain ⟨a,hra⟩ := hW.1
      have hnot : a≠m := by
        intro he; subst a
        have hh := least_ray_bound hmp hC hra
        change w≤f at hh; omega
      obtain ⟨y,v,q,ht,hact,hw⟩ := hra
      have hma := hm.2 a ht.2.1.1.1
      have hap := ((hN.atoms a).mp ht.2.1.1.1).2.1
      have hv := (ray_value hap hact).1
      refine ⟨y,a,v,q,ht,by omega,hact,?_⟩
      exact (compare_ray hmp hap hv hf).1.mp (by omega)
  have hties : TiesEventual S g m x C ↔ ∃ a, m<a ∧ RayAt S g x a f := by
    constructor
    · rintro ⟨y,a,v,q,ht,ha,hact,hcross⟩
      have hap : 0<a := by omega
      have hv := (ray_value hap hact).1
      have he := (compare_ray hmp hap hv hf).2.mpr hcross
      exact ⟨a,ha,y,v,q,ht,hact,he.symm⟩
    · rintro ⟨a,ha,y,v,q,ht,hact,he⟩
      have hap : 0<a := by omega
      have hv := (ray_value hap hact).1
      exact ⟨y,a,v,q,ht,ha,hact,(compare_ray hmp hap hv hf).2.mp he.symm⟩
  have hleast : RayAt S g x m f ↔ T≤x := least_ray_attains_iff hmp hC hT
  change w≠f ↔ _
  rw [habove,hties]
  constructor
  · intro hne
    by_cases h : f<w
    · exact Or.inl h
    · right
      constructor
      · by_cases hx : T≤x
        · have hh := hW.2 m f (hleast.mpr hx); omega
        · omega
      · rintro ⟨a,ha,hr⟩
        have hh := hW.2 a f hr
        omega
  · rintro (h | ⟨hx,hn⟩)
    · omega
    · intro he
      obtain ⟨a,hr⟩ := hW.1
      rw [he] at hr
      by_cases ha : a=m
      · subst a; have hh := hleast.mp hr; omega
      · obtain ⟨y,v,q,ht,hact,hw⟩ := hr
        have hle := hm.2 a ht.2.1.1.1
        exact hn ⟨a,by omega,y,v,q,ht,hact,hw⟩

/-- Removing an atom from a literal factorization list subtracts its value. -/
theorem erase_sum {l : List Int} {a : Int} (ha : a∈l) : (l.erase a).sum=l.sum-a := by
  induction l with
  | nil => simp at ha
  | cons b t ih =>
    by_cases he : b=a
    · subst b; rw [List.erase_cons_head,List.sum_cons]; omega
    · have hat : a∈t := by rcases List.mem_cons.mp ha with h | h <;> first | exact h | exact False.elim (he h.symm)
      rw [List.erase_cons_tail (by simpa using he),List.sum_cons,List.sum_cons,ih hat]
      omega

theorem difference_mem {S : Int → Prop} {g : List Int} {F : Int} {s l : List Int}
    (hN : Numerical S g F) (hs : s.Sublist l) (ha : ∀ a∈l, S a) : S (l.sum-s.sum) := by
  induction hs with
  | slnil => simpa using hN.zero
  | @cons s t a h ih =>
    have ht := ih (fun b hb => ha b (by simp [hb]))
    have ha' := ha a (by simp)
    have he : (a::t).sum-s.sum=a+(t.sum-s.sum) := by simp [List.sum_cons]; omega
    rw [he]; exact hN.add _ _ ha' ht
  | @cons_cons s t a h ih =>
    have ht := ih (fun b hb => ha b (by simp [hb]))
    have he : (a::t).sum-(a::s).sum=t.sum-s.sum := by simp [List.sum_cons]; omega
    rwa [he]

theorem proper_sublist_gap {S : Int → Prop} {g : List Int} {F : Int} {s l : List Int}
    (hN : Numerical S g F) (hs : s.Sublist l) (hlt : s.length<l.length)
    (ha : ∀ a∈l, S a) : ∃ a∈l, S (l.sum-s.sum-a) := by
  induction hs with
  | slnil => simp at hlt
  | @cons s t a h ih =>
    refine ⟨a,by simp,?_⟩
    have he : (a::t).sum-s.sum-a=t.sum-s.sum := by simp [List.sum_cons]; omega
    rw [he]
    exact difference_mem hN h (fun b hb => ha b (by simp [hb]))
  | @cons_cons s t a h ih =>
    have hl : s.length<t.length := by simpa using hlt
    obtain ⟨b,hb,hm⟩ := ih hl (fun z hz => ha z (by simp [hz]))
    refine ⟨b,by simp [hb],?_⟩
    have he : (a::t).sum-(a::s).sum-b=t.sum-s.sum-b := by simp [List.sum_cons]; omega
    rwa [he]

theorem bullet_minimal {S : Int → Prop} {g : List Int} {F x : Int} {l s : List Int}
    (hN : Numerical S g F) (hb : Bullet S g x l)
    (hs : s.Sublist l) (hlt : s.length<l.length) : ¬S (s.sum-x) := by
  intro hm
  obtain ⟨a,ha,hd⟩ := proper_sublist_gap hN hs hlt (fun b hb' => ((hN.atoms b).mp (hb.2 b hb').1).1)
  have hsum := hN.add _ _ hm hd
  have he : s.sum-x+(l.sum-s.sum-a)=l.sum-x-a := by omega
  rw [he] at hsum
  exact (hb.2 a ha).2 hsum

theorem contains_bullet {S : Int → Prop} {g : List Int} {F x : Int}
    (hN : Numerical S g F) (l : List Int) (ha : ∀ a∈l, Atom S a)
    (hm : S (l.sum-x)) : ∃ s, s.Sublist l ∧ Bullet S g x s := by
  classical
  by_cases hb : Bullet S g x l
  · exact ⟨l,List.Sublist.refl l,hb⟩
  · have hbad : ∃ a∈l, S (l.sum-x-a) := by
      by_cases hh : ∃ a∈l, S (l.sum-x-a)
      · exact hh
      · exfalso; apply hb
        exact ⟨hm,fun a ha' => ⟨(hN.atoms a).mpr (ha a ha'),fun hm' => hh ⟨a,ha',hm'⟩⟩⟩
    obtain ⟨a,ha',hm'⟩ := hbad
    let t := l.erase a
    have ht : t.Sublist l := List.erase_sublist
    have hlen : t.length<l.length := by
      have hh := List.length_erase_of_mem ha'
      have hn : l.length≠0 := by intro hz; have he := List.length_eq_zero_iff.mp hz; rw [he] at ha'; simp at ha'
      dsimp [t]; omega
    have hA : ∀ b∈t, Atom S b := fun b hb' => ha b (ht.mem hb')
    have hM : S (t.sum-x) := by dsimp [t]; rw [erase_sum ha',show l.sum-a-x=l.sum-x-a by omega]; exact hm'
    obtain ⟨s,hs,hb'⟩ := contains_bullet hN t hA hM
    exact ⟨s,hs.trans ht,hb'⟩
termination_by l.length

/-- The original least-bound definition, with no numerical proxy. -/
def OmegaBound (S : Int → Prop) (x M : Int) : Prop := ∀ l : List Int,
  (∀ a∈l, Atom S a) → S (l.sum-x) → ∃ s, s.Sublist l ∧ len s≤M ∧ S (s.sum-x)

theorem bound_iff_bullets {S : Int → Prop} {g : List Int} {F x M : Int}
    (hN : Numerical S g F) : OmegaBound S x M ↔ ∀ l, Bullet S g x l → len l≤M := by
  constructor
  · intro hb l hl
    obtain ⟨s,hs,hm,hmem⟩ := hb l (fun a ha => (hN.atoms a).mp (hl.2 a ha).1) hl.1
    have hle := hs.length_le
    by_cases he : s.length=l.length
    · have eq := hs.eq_of_length he
      rwa [eq] at hm
    · exact False.elim (bullet_minimal hN hl hs (by omega) hmem)
  · intro hb l ha hm
    obtain ⟨s,hs,hb'⟩ := contains_bullet hN l ha hm
    exact ⟨s,hs,hb s hb',hb'.1⟩

/-- Exact all-target evaluation, directly for the least-bound property. -/
theorem omega_ray_exact {S : Int → Prop} {g : List Int} {F x w : Int}
    (hN : Numerical S g F) (hx : 0<x) (hmem : S x) (hW : RayMaximum S g x w) :
    ∀ M : Int, OmegaBound S x M ↔ w≤M := by
  intro M
  rw [bound_iff_bullets hN]
  obtain ⟨l,hl⟩ := maximal_exists hN hx hmem
  have hr := maximal_ray_value hN hx hl
  obtain ⟨a,ha⟩ := hr.1
  obtain ⟨b,hb⟩ := hW.1
  have h1 := hW.2 a (len l) ha
  have h2 := hr.2 b w hb
  constructor
  · intro h; have := h l hl.1; omega
  · intro h u hu; have := hl.2 u hu; omega

/-- An explicit finite threshold for the affine envelope. -/
theorem eventual_above_bound {S : Int → Prop} {g : List Int} {F m x C T w M : Int}
    (hN : Numerical S g F) (hm : LeastAtom g m) (hM : ∀ b∈g,b≤M) (hM0 : 0≤M)
    (hC : BestC S g m x C) (hC0 : 0≤C) (hT : BestT S g m x C T)
    (hW : RayMaximum S g x w) (hx : 0<x) (hx1 : (m-1)*M≤x)
    (hx2 : m*(F+M)≤x) : w=(x+C)/m := by
  have hmp := ((hN.atoms m).mp hm.1).2.1
  have hTx : T≤x := by
    obtain ⟨y,v,ht,hc,hT⟩ := hT.1
    have h := (intercept_bounds hN hM ht.1).2.2
    have hv : len v≤m-1 := by have := ht.1.2.2.2; omega
    have hmul := Int.mul_le_mul_of_nonneg_right hv hM0
    omega
  apply Classical.byContradiction; intro hn
  rcases (dissonance_iff hN hm hC hT hW).mp hn with hab | ⟨hxt,_⟩
  · obtain ⟨y,a,v,q,ht,ha,hact,hcross⟩ := hab
    have hbound := (intercept_bounds hN hM ht).1
    have h1 := Int.mul_le_mul_of_nonneg_left hbound (show 0≤m by omega)
    have h2 := Int.mul_nonneg (show 0≤a by omega) hC0
    have h3 := Int.mul_le_mul_of_nonneg_right (show 1≤a-m by omega) (show 0≤x by omega)
    rw [Int.one_mul] at h3
    omega
  · omega

/-- Strict crossing becomes an exact integral upper endpoint. -/
theorem strict_cross_iff {a m x H : Int} (ha : m<a) :
    (a-m)*x<H ↔ x≤(H-1)/(a-m) := by
  rw [Int.le_ediv_iff_mul_le (show 0<a-m by omega),Int.mul_comm x]
  omega

theorem weak_cross_iff {a m x H : Int} (ha : m<a) :
    (a-m)*x≤H ↔ x≤H/(a-m) := by
  rw [Int.le_ediv_iff_mul_le (show 0<a-m by omega),Int.mul_comm x]

/-- Greatest integer <= U in a fixed arithmetic progression, with
explicit lower-bound feasibility (no enumeration of the interval). -/
theorem last_in_progression (L U z p : Int) (hp : 0<p) :
    let t:=U-(U-z)%p
    t≤U ∧ p∣(t-z) ∧ (∀ x, x≤U → p∣(x-z) → x≤t) ∧
      ((∃ x, L≤x ∧ x≤U ∧ p∣(x-z)) ↔ L≤t) := by
  dsimp
  have hr0 := Int.emod_nonneg (U-z) (show p≠0 by omega)
  have hrp := Int.emod_lt_of_pos (U-z) hp
  have hdiv := Int.ediv_mul_add_emod (U-z) p
  let t:=U-(U-z)%p
  have hd : p∣(t-z) := ⟨(U-z)/p,by dsimp [t]; rw [Int.mul_comm p]; omega⟩
  have htU : t≤U := by dsimp [t]; omega
  have hmax : ∀ x, x≤U → p∣(x-z) → x≤t := by
    intro x hx hxd
    have hh := Int.dvd_sub hxd hd
    have he : x-z-(t-z)=x-t := by omega
    rw [he] at hh
    obtain ⟨q,hq⟩ := hh
    apply Classical.byContradiction; intro hn
    have hqpos : 0<q := by
      apply Classical.byContradiction; intro hh
      have hm := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤p by omega) (show q≤0 by omega)
      omega
    have hmul := Int.mul_le_mul_of_nonneg_left (show 1≤q by omega) (show 0≤p by omega)
    rw [Int.mul_one] at hmul
    dsimp [t] at hq; omega
  exact ⟨htU,hd,hmax,⟨fun ⟨x,h1,h2,h3⟩ => Int.le_trans h1 (hmax x h2 h3),fun h => ⟨t,h,htU,hd⟩⟩⟩

/-- Nonnegative multiples of a monoid element are monoid elements. -/
theorem multiples_mem {S : Int → Prop} {g : List Int} {F a : Int}
    (hN : Numerical S g F) (ha : S a) (q : Nat) : S ((q:Int)*a) := by
  induction q with
  | zero => simpa using hN.zero
  | succ q ih =>
    rw [Int.natCast_succ,Int.add_mul,Int.one_mul]
    exact hN.add _ _ ih ha

/-- The Apéry representative is precisely the lower endpoint of the
monoid in its residue class, including the class of zero. -/
theorem apery_lower_endpoint {S : Int → Prop} {g : List Int} {F m r : Int}
    (hN : Numerical S g F) (hm : LeastAtom g m) :
    ∃ b, 0≤b ∧ S b ∧ m∣(b-r) ∧ ∀ x, m∣(x-r) → (S x ↔ b≤x) := by
  have hmp := ((hN.atoms m).mp hm.1).2.1
  let P := fun y : Int => S y ∧ m∣(y-r)
  let z:=r+(max (F-r) 0+1)*m
  have hh := Int.mul_le_mul_of_nonneg_left (show 1≤m by omega) (show 0≤max (F-r) 0+1 by omega)
  rw [Int.mul_one] at hh
  have hzF : F<z := by dsimp [z]; omega
  have hzdiv : m∣(z-r) := by
    refine ⟨max (F-r) 0+1,?_⟩
    dsimp [z]; rw [Int.mul_comm m]; omega
  obtain ⟨b,hb,hmin⟩ := int_min 0 (P:=P) ⟨z,hN.cofinite _ hzF,hzdiv⟩ (fun t ht => hN.nonneg _ ht.1)
  refine ⟨b,hN.nonneg _ hb.1,hb.1,hb.2,?_⟩
  intro x hx
  constructor
  · intro hxmem; exact hmin x ⟨hxmem,hx⟩
  · intro hbx
    have hd := Int.dvd_sub hx hb.2
    have he : x-r-(b-r)=x-b := by omega
    rw [he] at hd
    obtain ⟨q,hq⟩ := hd
    have hq0 : 0≤q := by
      by_cases h : 0≤q
      · exact h
      · have hh := Int.mul_neg_of_pos_of_neg hmp (show q<0 by omega); omega
    have hmul := multiples_mem hN ((hN.atoms m).mp hm.1).1 q.toNat
    rw [Int.toNat_of_nonneg hq0,Int.mul_comm] at hmul
    have hsum := hN.add _ _ hb.1 hmul
    have he : b+m*q=x := by omega
    rwa [he] at hsum

/-- A common congruence, when it exists, is exactly one class modulo lcm. -/
theorem crt_class {m a r t z x : Int}
    (hz1 : m∣(z-r)) (hz2 : a∣(z-t)) :
    ((m∣(x-r)) ∧ (a∣(x-t))) ↔ (Int.lcm m a : Int)∣(x-z) := by
  constructor
  · rintro ⟨hm,ha⟩
    apply Int.coe_lcm_dvd
    · have h := Int.dvd_sub hm hz1
      have he : x-r-(z-r)=x-z := by omega
      rwa [he] at h
    · have h := Int.dvd_sub ha hz2
      have he : x-t-(z-t)=x-z := by omega
      rwa [he] at h
  · intro h
    have hm := Int.dvd_trans (Int.dvd_lcm_left m a) h
    have ha := Int.dvd_trans (Int.dvd_lcm_right m a) h
    constructor
    · have hh := Int.dvd_add hm hz1
      have he : x-z+(z-r)=x-r := by omega
      rwa [he] at hh
    · have hh := Int.dvd_add ha hz2
      have he : x-z+(z-t)=x-t := by omega
      rwa [he] at hh

/-- If the simultaneous congruences are solvable, a witness is found in
[0,lcm). This proves the completeness of even a bounded residue search. -/
theorem crt_bounded_witness {m a r t : Int} (hm : 0<m) (ha : 0<a) :
    (∃ z, m∣(z-r) ∧ a∣(z-t)) ↔
    (∃ z, 0≤z ∧ z<(Int.lcm m a:Int) ∧ m∣(z-r) ∧ a∣(z-t)) := by
  constructor
  · rintro ⟨z,h1,h2⟩
    let p : Int := Int.lcm m a
    have hp : 0<p := by have h := Int.lcm_pos (m:=m) (n:=a) (by omega) (by omega); dsimp [p]; omega
    let w := z%p
    have h0 := Int.emod_nonneg z (show p≠0 by omega)
    have hlt := Int.emod_lt_of_pos z hp
    have hdiv : p∣(w-z) := by
      refine ⟨-(z/p),?_⟩
      have he := Int.ediv_mul_add_emod z p
      rw [Int.mul_neg,Int.mul_comm p]
      dsimp [w]; omega
    obtain ⟨hm',ha'⟩ := (crt_class (x:=w) h1 h2).mpr hdiv
    exact ⟨w,h0,hlt,hm',ha'⟩
  · rintro ⟨z,_,_,hm,ha⟩; exact ⟨z,hm,ha⟩

/-- Skip only the forbidden finite equality points.  This termination
measure is the number of equality points, not the size of the interval. -/
def lastAvoid (p t : Int) (E : List Int) : Int :=
  if t∈E then lastAvoid p (t-p) (E.erase t) else t
termination_by E.length
decreasing_by
  have h := List.length_erase_of_mem ‹t∈E›
  have hn : E.length≠0 := by
    intro hz
    have he := List.length_eq_zero_iff.mp hz
    have hmem : t∈E := ‹t∈E›
    rw [he] at hmem
    simp at hmem
  omega

theorem lastAvoid_exact (p t : Int) (E : List Int) (hp : 0<p) :
    let z := lastAvoid p t E
    z≤t ∧ p∣(z-t) ∧ z∉E ∧ ∀ x, x≤t → p∣(x-t) → x∉E → x≤z := by
  rw [lastAvoid]
  split
  next ht =>
    have ih := lastAvoid_exact p (t-p) (E.erase t) hp
    dsimp at ih ⊢
    let z:=lastAvoid p (t-p) (E.erase t)
    change z≤t-p ∧ p∣(z-(t-p)) ∧ z∉E.erase t ∧ _ at ih
    have hne : z≠t := by have := ih.1; omega
    have hdiv : p∣(z-t) := by
      have h := Int.dvd_sub ih.2.1 (Int.dvd_refl p)
      have he : z-(t-p)-p=z-t := by omega
      rwa [he] at h
    refine ⟨by have := ih.1; omega,hdiv,fun he => ih.2.2.1 (List.mem_erase_of_ne hne |>.mpr he),?_⟩
    intro x hxt hd hxE
    have hneq : x≠t := by intro he; subst x; exact hxE ht
    obtain ⟨q,hq⟩ := hd
    have hqneg : q<0 := by
      by_cases h : q<0
      · exact h
      · have hmul := Int.mul_nonneg (show 0≤p by omega) (show 0≤q by omega)
        omega
    have hmul := Int.mul_le_mul_of_nonneg_right (a:=q) (b:=(-1:Int)) (show q≤-1 by omega) (show 0≤p by omega)
    rw [Int.neg_one_mul,Int.mul_comm q p] at hmul
    have hxd : p∣(x-(t-p)) := by
      refine ⟨q+1,?_⟩
      rw [Int.mul_add,Int.mul_one]; omega
    exact ih.2.2.2 x (by omega) hxd (fun hx => hxE (List.mem_of_mem_erase hx))
  next ht =>
    exact ⟨Int.le_refl _,by simp,ht,fun x hx _ _ => hx⟩
termination_by E.length
decreasing_by
  have h := List.length_erase_of_mem ‹t∈E›
  have hn : E.length≠0 := by
    intro hz
    have he := List.length_eq_zero_iff.mp hz
    have hmem : t∈E := ‹t∈E›
    rw [he] at hmem
    simp at hmem
  omega

/-- Source's unit discrepancy is confined to the choice of whether the
least bound is required positive: the least nonnegative bound is zero. -/
theorem omega_unit_exact {S : Int → Prop} {g : List Int} {F M : Int}
    (hN : Numerical S g F) : OmegaBound S 0 M ↔ 0≤M := by
  constructor
  · intro h
    obtain ⟨s,hs,hm,_⟩ := h [] (by simp) (by simpa using hN.zero)
    have hlen := hs.length_le
    dsimp [len] at hm; omega
  · intro h l ha hl
    exact ⟨[],List.nil_sublist _,by simpa [len] using h,by simpa using hN.zero⟩

/-- A concrete finite superlist of all bounded words, including empty. -/
def wordsAtMost (g : List Int) : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => [] :: g.flatMap (fun a => (wordsAtMost g n).map (fun v => a::v))

theorem wordsAtMost_complete (g v : List Int) (n : Nat)
    (hl : v.length≤n) (hg : ∀ a∈v,a∈g) : v∈wordsAtMost g n := by
  induction n generalizing v with
  | zero => have he : v=[] := List.length_eq_zero_iff.mp (by omega); subst v; simp [wordsAtMost]
  | succ n ih =>
    cases v with
    | nil => simp [wordsAtMost]
    | cons a t =>
      have ha := hg a (by simp)
      have ht := ih t (by simp at hl; omega) (fun b hb => hg b (by simp [hb]))
      simp only [wordsAtMost,List.mem_cons,List.mem_flatMap,List.mem_map]
      exact Or.inr ⟨a,ha,t,ht,rfl⟩

/-- Actual finite enumeration: every template appears in a list that is
independent of the target x. It can be filtered by the monoid tests. -/
def templateSuperlist (g : List Int) (F M : Int) : List (Int × Int × List Int) :=
  (List.range (F+M+1).toNat).flatMap (fun (y : Nat) => g.flatMap (fun a =>
    (wordsAtMost g M.toNat).map (fun v => ((y:Int),a,v))))

theorem templateSuperlist_complete {S : Int → Prop} {g : List Int} {F M y a : Int} {v : List Int}
    (hN : Numerical S g F) (hM : ∀ b∈g,b≤M) (ht : Template S g y a v) :
    (y,a,v)∈templateSuperlist g F M := by
  have hb := template_bounds hN hM ht
  have hy : y.toNat<(F+M+1).toNat := by omega
  have hl : v.length≤M.toNat := by have := hb.2.2.2.2.1; dsimp [len] at this; omega
  have hg : ∀ b∈v,b∈g := fun b h => (ht.2.2.1 b h).1.1
  simp only [templateSuperlist,List.mem_flatMap,List.mem_range,List.mem_map]
  exact ⟨y.toNat,hy,a,ht.2.1.1.1,v,wordsAtMost_complete g v _ hl hg,by rw [Int.toNat_of_nonneg hb.1]⟩

/-- The activation threshold is much smaller than the crude (m-1)M bound:
for any optimal m-template, T=m*|v|-C <= m*(m-1)-C. -/
theorem best_start_bound {S : Int → Prop} {g : List Int} {m r C y : Int} {v : List Int}
    (hm : 0<m) (ht : ResidueTemplate S g m r y v) (hc : rayC y m v=C) :
    rayT y v≤m*(m-1)-C := by
  have hlen : len v≤m-1 := by have := ht.1.2.2.2; omega
  have hmul := Int.mul_le_mul_of_nonneg_left hlen (show 0≤m by omega)
  dsimp [rayC,rayT] at *
  omega

/-- Two optimal least-atom constants for congruent inputs coincide. -/
theorem best_residue_period {S : Int → Prop} {g : List Int} {m r r' C D T U : Int}
    (hd : m∣(r-r')) (hc : BestC S g m r C) (ht : BestT S g m r C T)
    (hd' : BestC S g m r' D) (hu : BestT S g m r' D U) : C=D ∧ T=U := by
  have hC : BestC S g m r' C := by
    obtain ⟨y,v,hv,he⟩ := hc.1
    exact ⟨⟨y,v,(residue_invariant hd).mp hv,he⟩,fun y v h => hc.2 y v ((residue_invariant hd).mpr h)⟩
  have hT : BestT S g m r' C T := by
    obtain ⟨y,v,hv,hc,he⟩ := ht.1
    exact ⟨⟨y,v,(residue_invariant hd).mp hv,hc,he⟩,fun y v h e => ht.2 y v ((residue_invariant hd).mpr h) e⟩
  exact best_constants_unique hC hd' hT hu

#print axioms residue_block
#print axioms maximal_iff_ray_max
#print axioms template_bounds
#print axioms omega_ray_exact
#print axioms best_constants_exist
#print axioms dissonance_iff
#print axioms eventual_above_bound
#print axioms strict_cross_iff
#print axioms last_in_progression
#print axioms apery_lower_endpoint
#print axioms crt_class
#print axioms crt_bounded_witness
#print axioms lastAvoid_exact
#print axioms omega_unit_exact
#print axioms templateSuperlist_complete
#print axioms best_start_bound
#print axioms best_residue_period
end GeneralOmegaRays90
