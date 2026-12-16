import Std
set_option maxHeartbeats 1500000
namespace Dissonance76

/-- Pigeonhole on prefix residues: a long list contains a nonempty
    consecutive block whose sum is divisible by a. -/
theorem residue_block (a : Nat) (ha : 0 < a) (l : List Nat) (hl : a ≤ l.length) :
    ∃ i j : Nat, i < j ∧ j ≤ l.length ∧ a ∣ ((l.drop i).take (j-i)).sum := by
  let rs := (List.range (l.length+1)).map (fun i => (l.take i).sum % a)
  have hs : rs ⊆ List.range a := by
    intro x hx
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hx
    rw [← he,List.mem_range]
    exact Nat.mod_lt _ ha
  have hlen : rs.length = l.length+1 := by simp [rs]
  have hn : ¬rs.Nodup := by
    intro h
    have hh := h.length_le_of_subset hs
    simp only [hlen,List.length_range] at hh
    omega
  have dup : ∃ i j : Nat, ∃ hi : i < rs.length, ∃ hj : j < rs.length,
      rs[i] = rs[j] ∧ i ≠ j := by
    classical
    by_cases hdup : ∃ i j : Nat, ∃ hi : i < rs.length, ∃ hj : j < rs.length,
        rs[i] = rs[j] ∧ i ≠ j
    · exact hdup
    · exfalso
      apply hn
      apply List.nodup_iff_eq_of_getElem_eq.mpr
      intro i j hi hj he
      by_cases heq : i=j
      · exact heq
      · exact False.elim (hdup ⟨i,j,hi,hj,he,heq⟩)
  obtain ⟨i,j,hi,hj,he,hne⟩ := dup
  have hi' : i ≤ l.length := by omega
  have hj' : j ≤ l.length := by omega
  have getrs (k : Nat) (hk : k < rs.length) : rs[k] = (l.take k).sum % a := by
    dsimp [rs]
    rw [List.getElem_map,List.getElem_range]
  have eqmod : (l.take i).sum % a = (l.take j).sum % a := by
    rw [← getrs i hi,← getrs j hj,he]
  have block (u v : Nat) (huv : u < v) (hv : v ≤ l.length)
      (eqm : (l.take u).sum % a = (l.take v).sum % a) :
      a ∣ ((l.drop u).take (v-u)).sum := by
    have hsplit : l.take u ++ (l.drop u).take (v-u) = l.take v := by
      rw [List.take_drop,show u+(v-u)=v by omega]
      have hh := List.take_append_drop u (l.take v)
      rwa [List.take_take,Nat.min_eq_left (by omega)] at hh
    have he := congrArg List.sum hsplit
    rw [List.sum_append] at he
    have eq1 : (l.take u).sum % a + ((l.drop u).take (v-u)).sum % a =
        (l.take v).sum % a ∨
        (l.take u).sum % a + ((l.drop u).take (v-u)).sum % a =
        (l.take v).sum % a + a := by
      have hm := congrArg (fun z : Nat => z % a) he
      rw [Nat.add_mod] at hm
      have h1 := Nat.mod_lt (l.take u).sum ha
      have h2 := Nat.mod_lt ((l.drop u).take (v-u)).sum ha
      have h3 := Nat.mod_lt (l.take v).sum ha
      have hd := Nat.mod_add_div ((l.take u).sum % a + ((l.drop u).take (v-u)).sum % a) a
      have hq : ((l.take u).sum % a + ((l.drop u).take (v-u)).sum % a) / a < 2 := by
        apply (Nat.div_lt_iff_lt_mul ha).2
        rw [Nat.two_mul]
        omega
      have hcase : ((l.take u).sum % a + ((l.drop u).take (v-u)).sum % a) / a = 0 ∨
        ((l.take u).sum % a + ((l.drop u).take (v-u)).sum % a) / a = 1 := Nat.le_one_iff_eq_zero_or_eq_one.mp (Nat.le_of_lt_succ hq)
      rcases hcase with h0 | h1'
      · rw [h0,Nat.mul_zero,hm] at hd
        left; omega
      · rw [h1',Nat.mul_one,hm] at hd
        right; omega
    apply Nat.dvd_of_mod_eq_zero
    have hh := Nat.mod_lt ((l.drop u).take (v-u)).sum ha
    rcases eq1 with e | e <;> omega
  by_cases hij : i < j
  · exact ⟨i,j,hij,hj',block i j hij hj' eqmod⟩
  · have hji : j < i := by omega
    exact ⟨j,i,hji,hi',block j i hji hi' eqmod.symm⟩

/-- Any list of entries strictly larger than a has sum strictly larger
    than a times its length, unless it is empty. -/
theorem sum_gt (a : Nat) (l : List Nat) (hne : l ≠ []) (h : ∀ b∈l, a < b) :
    a*l.length < l.sum := by
  induction l with
  | nil => contradiction
  | cons b t ih =>
    have hb := h b (by simp)
    have ht : ∀ c∈t, a<c := fun c hc => h c (by simp [hc])
    cases t with
    | nil => simpa using hb
    | cons c s =>
      have hts := ih (by simp) ht
      simp only [List.length_cons,List.sum_cons,Nat.mul_succ] at *
      omega

/-- Strictly improve a long nonminimum list by replacing a divisible block
    with minimum atoms. -/
theorem compress_once (a : Nat) (ha : 0<a) (l : List Nat) (hl : a≤l.length)
    (h : ∀ b∈l, a<b) :
    ∃ w : List Nat, ∃ c : Nat, (∀ b∈w, b∈l) ∧ w.length < l.length ∧
      w.sum+c*a=l.sum ∧ l.length < w.length+c := by
  obtain ⟨i,j,hij,hj,hdvd⟩ := residue_block a ha l hl
  let t := (l.drop i).take (j-i)
  let w := l.take i ++ l.drop j
  have htlen : t.length=j-i := by
    dsimp [t]; rw [List.length_take,List.length_drop,Nat.min_eq_left (by omega)]
  have hwlen : w.length=i+(l.length-j) := by
    dsimp [w]; simp [List.length_take,Nat.min_eq_left (show i≤l.length by omega)]
  have htmem (b : Nat) (hb : b∈t) : b∈l := List.mem_of_mem_drop (List.mem_of_mem_take hb)
  have hwmem (b : Nat) (hb : b∈w) : b∈l := by
    rcases List.mem_append.mp hb with hh|hh
    · exact List.mem_of_mem_take hh
    · exact List.mem_of_mem_drop hh
  have hs : w.sum+t.sum=l.sum := by
    have hs1 : l.take i ++ t = l.take j := by
      dsimp [t]; rw [List.take_drop,show i+(j-i)=j by omega]
      have hh := List.take_append_drop i (l.take j)
      rwa [List.take_take,Nat.min_eq_left (by omega)] at hh
    have he1 := congrArg List.sum hs1
    have he2 := congrArg List.sum (List.take_append_drop j l)
    simp only [List.sum_append] at he1 he2
    dsimp [w]; rw [List.sum_append]; omega
  obtain ⟨c,hc⟩ := hdvd
  have htne : t≠[] := by
    intro he; simp [he] at htlen; omega
  have hgt := sum_gt a t htne (fun b hb => h b (htmem b hb))
  have hcgt : t.length<c := by
    change t.sum=a*c at hc
    rw [hc] at hgt
    by_cases hc' : t.length<c
    · exact hc'
    · have hh := Nat.mul_le_mul_left a (show c≤t.length by omega)
      omega
  refine ⟨w,c,hwmem,by omega,?_,by omega⟩
  rw [Nat.mul_comm c a,← hc]; exact hs

/-- Full reduction: every list of nonminimum atoms is dominated by a list
    of fewer than a nonminimum atoms plus copies of a, with identical sum. -/
theorem compress (a : Nat) (ha : 0<a) (l : List Nat) (h : ∀ b∈l, a<b) :
    ∃ w : List Nat, ∃ c : Nat, (∀ b∈w, b∈l) ∧ w.length < a ∧
      w.sum+c*a=l.sum ∧ l.length ≤ w.length+c := by
  let motive (m : Nat) := ∀ u : List Nat, u.length=m → (∀ b∈u,a<b) →
    ∃ w : List Nat, ∃ c : Nat, (∀ b∈w,b∈u) ∧ w.length<a ∧
      w.sum+c*a=u.sum ∧ u.length≤w.length+c
  have aux (m : Nat) : motive m := Nat.strongRecOn m (fun m ih => by
    intro u hu hg
    by_cases hshort : u.length<a
    · exact ⟨u,0,fun _ hb=>hb,hshort,by simp,by simp⟩
    · obtain ⟨v,c,hv,hlt,hs,hlen⟩ := compress_once a ha u (by omega) hg
      obtain ⟨w,d,hw,hwlt,hws,hwlen⟩ := ih v.length (by omega) v rfl (fun b hb=>hg b (hv b hb))
      refine ⟨w,d+c,fun b hb=>hv b (hw b hb),hwlt,?_,by omega⟩
      rw [Nat.add_mul]; omega)
  exact aux l.length l rfl h

/-- Partition any list of entries >= a into those strictly bigger than a
    and a count of the minimum entries. -/
theorem split_min (a : Nat) (l : List Nat) (h : ∀ b∈l,a≤b) :
    ∃ w : List Nat, ∃ c : Nat, (∀ b∈w,b∈l ∧ a<b) ∧
      w.sum+c*a=l.sum ∧ w.length+c=l.length := by
  induction l with
  | nil => exact ⟨[],0,by simp,by simp,by simp⟩
  | cons b t ih =>
    have hb := h b (by simp)
    obtain ⟨w,c,hw,hs,hl⟩ := ih (fun z hz=>h z (by simp [hz]))
    by_cases he : b=a
    · subst b
      refine ⟨w,c+1,?_,?_,? _⟩
      · intro z hz; exact ⟨by simp [(hw z hz).1],(hw z hz).2⟩
      · simp only [Nat.add_mul,Nat.one_mul,List.sum_cons]; omega
      · simp; omega
    · refine ⟨b::w,c,?_,?_,?_⟩
      · intro z hz; rcases List.mem_cons.mp hz with rfl|hz
        · exact ⟨by simp,by omega⟩
        · exact ⟨by simp [(hw z hz).1],(hw z hz).2⟩
      · simp only [List.sum_cons]; omega
      · simp; omega

/-- Given any nonempty allowed alphabet with minimum a, the possible
    maximum lengths are attained by reduced rays. -/
theorem reduced_ray (a : Nat) (ha : 0<a) (H l : List Nat)
    (hmin : ∀ b∈H,a≤b) (h : ∀ b∈l,b∈H) :
    ∃ w : List Nat, ∃ c : Nat, (∀ b∈w,b∈H ∧ a<b) ∧ w.length<a ∧
      w.sum+c*a=l.sum ∧ l.length≤w.length+c := by
  obtain ⟨v,d,hv,hs,hlen⟩ := split_min a l (fun b hb=>hmin b (h b hb))
  obtain ⟨w,c,hw,hwlt,hws,hwlen⟩ := compress a ha v (fun b hb=>(hv b hb).2)
  refine ⟨w,c+d,fun b hb=>⟨h b (hv b (hw b hb)).1,(hv b (hw b hb)).2⟩,hwlt,?_,by omega⟩
  rw [Nat.add_mul]; omega

#print axioms residue_block
#print axioms compress
#print axioms reduced_ray

/-- Literal generated additive monoid. -/
def Member (G : List Nat) (x : Nat) : Prop :=
  ∃ l : List Nat, (∀ g∈l,g∈G) ∧ l.sum=x

def Allowed (G : List Nat) (y g : Nat) : Prop :=
  g∈G ∧ ¬∃ z, Member G z ∧ y=g+z

/-- Source bullet: excess in monoid, and deleting any used atom loses membership. -/
def Bullet (G : List Nat) (x : Nat) (l : List Nat) : Prop :=
  ∃ y, Member G y ∧ l.sum=x+y ∧ ∀ g∈l,Allowed G y g

/-- A ray value is encoded by a reduced nonminimum word and copies of a. -/
def RayAt (G : List Nat) (x m : Nat) : Prop :=
  ∃ (y a : Nat) (w : List Nat) (c : Nat), Member G y ∧ Allowed G y a ∧
    (∀ g,Allowed G y g → a≤g) ∧
    (∀ g∈w,Allowed G y g ∧ a<g) ∧ w.length<a ∧
    w.sum+c*a=x+y ∧ m=w.length+c

theorem exists_min_allowed (G : List Nat) (y : Nat) (h : ∃ g,Allowed G y g) :
    ∃ a,Allowed G y a ∧ ∀ g,Allowed G y g → a≤g := by
  classical
  let H := G.filter (fun g => decide (Allowed G y g))
  have he (g : Nat) : g∈H ↔ Allowed G y g := by
    dsimp [H]
    rw [List.mem_filter]
    simp only [decide_eq_true_eq]
    exact ⟨fun h=>h.2,fun h=>⟨h.1,h⟩⟩
  obtain ⟨g,hg⟩ := h
  have hne : H≠[] := by
    intro h0
    have hm := (he g).mpr hg
    rw [h0] at hm
    contradiction
  cases hh : H.min? with
  | none => exact False.elim (hne (List.min?_eq_none_iff.mp hh))
  | some a =>
    obtain ⟨ha,hmin⟩ := List.min?_eq_some_iff.mp hh
    exact ⟨a,(he a).mp ha,fun b hb=>hmin b ((he b).mpr hb)⟩

/-- Every ray really is a bullet, with precisely its stated length. -/
theorem ray_bullet (G : List Nat) (x m : Nat) (h : RayAt G x m) :
    ∃ l, Bullet G x l ∧ l.length=m := by
  obtain ⟨y,a,w,c,hy,ha,hmin,hw,hlen,hs,hm⟩ := h
  let l := w ++ List.replicate c a
  have hsum : (List.replicate c a).sum = c*a := by
    induction c with
    | zero => simp
    | succ k ih => simp [List.replicate_succ,ih,Nat.succ_mul,Nat.add_comm]
  refine ⟨l,⟨y,hy,?_,?_⟩,?_⟩
  · dsimp [l]; rw [List.sum_append,hsum]; exact hs
  · intro g hg
    rcases List.mem_append.mp hg with hg|hg
    · exact (hw g hg).1
    · rw [(List.mem_replicate.mp hg).2]; exact ha
  · simp [l,hm]

/-- Every source bullet is dominated by a ray, including the unit bullet. -/
theorem bullet_dominated (G : List Nat) (hG : ∀ g∈G,0<g)
    (hGn : G≠[]) (x : Nat) (l : List Nat) (hb : Bullet G x l) :
    ∃ m, RayAt G x m ∧ l.length≤m := by
  obtain ⟨y,hy,hs,hl⟩ := hb
  have hex : ∃ g,Allowed G y g := by
    cases l with
    | cons b t => exact ⟨b,hl b (by simp)⟩
    | nil =>
      simp at hs
      have hy0 : y=0 := by omega
      subst y
      cases G with
      | nil => contradiction
      | cons g t =>
        refine ⟨g,by simp,?_⟩
        intro hz
        obtain ⟨z,_,he⟩ := hz
        have hg := hG g (by simp)
        omega
  obtain ⟨a,ha,hmin⟩ := exists_min_allowed G y hex
  have hap := hG a ha.1
  classical
  let H := G.filter (fun g => decide (Allowed G y g))
  have he (g : Nat) : g∈H ↔ Allowed G y g := by
    dsimp [H]; rw [List.mem_filter]; simp only [decide_eq_true_eq]
    exact ⟨fun h=>h.2,fun h=>⟨h.1,h⟩⟩
  obtain ⟨w,c,hw,hwlt,hws,hwlen⟩ := reduced_ray a hap H l
    (fun g hg=>hmin g ((he g).mp hg)) (fun g hg=>(he g).mpr (hl g hg))
  exact ⟨w.length+c,⟨y,a,w,c,hy,ha,hmin,fun g hg=>⟨(he g).mp (hw g hg).1,(hw g hg).2⟩,hwlt,by omega,rfl⟩,hwlen⟩

/-- Exact literal bullet bound iff all reduced ray values satisfy the bound. -/
theorem ray_bound_iff (G : List Nat) (hG : ∀ g∈G,0<g) (hGn : G≠[])
    (x M : Nat) : (∀ l,Bullet G x l → l.length≤M) ↔ ∀ m,RayAt G x m → m≤M := by
  constructor
  · intro h m hm
    obtain ⟨l,hb,hl⟩ := ray_bullet G x m hm
    rw [← hl]; exact h l hb
  · intro h l hb
    obtain ⟨m,hm,hl⟩ := bullet_dominated G hG hGn x l hb
    exact Nat.le_trans hl (h m hm)

/-- Arithmetic sign bridge from a ray's value to the eventual affine value. -/
theorem ray_difference (n a T ell r h c t : Int) (he : T+a*c=r+n*t) :
    n*(ell+c-(t+h))=n*ell-T+r-n*h-(a-n)*c := by
  rw [Int.mul_sub,Int.mul_add,Int.mul_add,Int.sub_mul]
  omega

theorem ray_above_iff (n a T ell r h c t : Int) (hn : 0<n) (he : T+a*c=r+n*t) :
    t+h<ell+c ↔ (a-n)*c<n*ell-T+r-n*h := by
  have hd := ray_difference n a T ell r h c t he
  constructor
  · intro hh
    have hp := Int.mul_pos hn (show 0<ell+c-(t+h) by omega)
    omega
  · intro hh
    by_cases hlt : t+h<ell+c
    · exact hlt
    · have hp := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤n by omega) (show ell+c-(t+h)≤0 by omega)
      omega

theorem ray_equal_iff (n a T ell r h c t : Int) (hn : 0<n) (he : T+a*c=r+n*t) :
    ell+c=t+h ↔ (a-n)*c=n*ell-T+r-n*h := by
  have hd := ray_difference n a T ell r h c t he
  constructor
  · intro hh
    have hz : ell+c-(t+h)=0 := by omega
    rw [hz,Int.mul_zero] at hd
    omega
  · intro hh
    have hz : n*(ell+c-(t+h))=0 := by omega
    rcases Int.mul_eq_zero.mp hz with h0|h0
    · omega
    · omega

#print axioms ray_bound_iff
#print axioms ray_above_iff
#print axioms ray_equal_iff

def Divides (G : List Nat) (x s : Nat) : Prop := ∃ y,Member G y ∧ s=x+y

theorem member_zero (G : List Nat) : Member G 0 := ⟨[],by simp,by simp⟩

theorem member_atom (G : List Nat) (g : Nat) (h : g∈G) : Member G g :=
  ⟨[g],by simpa,by simp⟩

theorem member_add (G : List Nat) (x y : Nat) (hx : Member G x) (hy : Member G y) :
    Member G (x+y) := by
  obtain ⟨l,hl,hs⟩ := hx
  obtain ⟨u,hu,ht⟩ := hy
  refine ⟨l++u,?_,by simp [List.sum_append,hs,ht]⟩
  intro g hg
  rcases List.mem_append.mp hg with hg|hg
  · exact hl g hg
  · exact hu g hg

theorem sum_mem (G l : List Nat) (hl : ∀ g∈l,Member G g) : Member G l.sum := by
  induction l with
  | nil => exact member_zero G
  | cons g t ih =>
    exact member_add G g t.sum (hl g (by simp)) (ih (fun h hh=>hl h (by simp [hh])))

theorem sublist_gap (G : List Nat) {s l : List Nat} (hs : s.Sublist l)
    (hl : ∀ g∈l,Member G g) : ∃ d,Member G d ∧ l.sum=s.sum+d := by
  induction hs with
  | slnil => exact ⟨0,member_zero G,by simp⟩
  | cons a hs ih =>
    obtain ⟨d,hd,he⟩ := ih (fun g hg=>hl g (by simp [hg]))
    exact ⟨a+d,member_add G a d (hl a (by simp)) hd,by simp [List.sum_cons,he,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]⟩
  | cons_cons a hs ih =>
    obtain ⟨d,hd,he⟩ := ih (fun g hg=>hl g (by simp [hg]))
    exact ⟨d,hd,by simp [List.sum_cons,he,Nat.add_assoc]⟩

/-- A proper selected sublist leaves at least one original atom in the complement. -/
theorem sublist_proper_gap (G : List Nat) {s l : List Nat} (hs : s.Sublist l)
    (hlen : s.length<l.length) (hl : ∀ g∈l,g∈G) :
    ∃ g d, g∈l ∧ Member G d ∧ l.sum=s.sum+g+d := by
  induction hs with
  | slnil => simp at hlen
  | cons a hs ih =>
    obtain ⟨d,hd,he⟩ := sublist_gap G hs (fun g hg=>member_atom G g (hl g (by simp [hg])))
    exact ⟨a,d,by simp,hd,by simp [List.sum_cons,he,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]⟩
  | cons_cons a hs ih =>
    have hp : _ := ih (by simp at hlen; exact hlen) (fun g hg=>hl g (by simp [hg]))
    obtain ⟨g,d,hg,hd,he⟩ := hp
    exact ⟨g,d,by simp [hg],hd,by simp [List.sum_cons,he,Nat.add_assoc]⟩

theorem bullet_minimal (G : List Nat) (x : Nat) {l s : List Nat}
    (hb : Bullet G x l) (hs : s.Sublist l) (hd : Divides G x s.sum) : l.length=s.length := by
  obtain ⟨y,hy,he,hl⟩ := hb
  obtain ⟨z,hz,hz'⟩ := hd
  have hle := hs.length_le
  by_cases hlt : s.length<l.length
  · obtain ⟨g,d,hg,hd,hgap⟩ := sublist_proper_gap G hs hlt (fun g hg=>(hl g hg).1)
    have hn := (hl g hg).2
    exfalso
    exact hn ⟨z+d,member_add G z d hz hd,by omega⟩
  · omega

theorem erase_sum (l : List Nat) (g : Nat) (hg : g∈l) : (l.erase g).sum+g=l.sum := by
  induction l with
  | nil => simp at hg
  | cons a t ih =>
    by_cases he : a=g
    · subst a; simp [List.erase_cons_head,Nat.add_comm]
    · have hgt : g∈t := by
        rcases List.mem_cons.mp hg with h|h
        · exact False.elim (he h.symm)
        · exact h
      rw [List.erase_cons_tail (by simpa using he),List.sum_cons,List.sum_cons]
      have ht := ih hgt
      omega

theorem contains_bullet (G : List Nat) (x : Nat) (l : List Nat)
    (hl : ∀ g∈l,g∈G) (hd : Divides G x l.sum) :
    ∃ b,b.Sublist l ∧ Bullet G x b := by
  let motive (m : Nat) := ∀ u : List Nat,u.length=m → (∀ g∈u,g∈G) → Divides G x u.sum →
    ∃ b,b.Sublist u ∧ Bullet G x b
  have aux (m : Nat) : motive m := Nat.strongRecOn m (fun m ih=>by
    intro u hu hg hd
    obtain ⟨y,hy,he⟩ := hd
    classical
    by_cases hmin : ∀ g∈u,Allowed G y g
    · exact ⟨u,List.Sublist.refl u,⟨y,hy,he,hmin⟩⟩
    · have hex : ∃ g,g∈u ∧ ¬Allowed G y g := by
        by_cases hh : ∃ g,g∈u ∧ ¬Allowed G y g
        · exact hh
        · exfalso; apply hmin; intro g hgu
          by_cases hga : Allowed G y g
          · exact hga
          · exact False.elim (hh ⟨g,hgu,hga⟩)
      obtain ⟨g,hgu,hna⟩ := hex
      have hyz : ∃ z,Member G z ∧ y=g+z := by
        by_cases hz : ∃ z,Member G z ∧ y=g+z
        · exact hz
        · exact False.elim (hna ⟨hg g hgu,hz⟩)
      obtain ⟨z,hz,hez⟩ := hyz
      have hs := erase_sum u g hgu
      have hlen := List.length_erase_of_mem hgu
      have hupos : 0<u.length := by
        cases u with
        | nil => simp at hgu
        | cons a t => simp
      have hsub : (u.erase g).Sublist u := List.erase_sublist
      obtain ⟨b,hb,hbul⟩ := ih (u.erase g).length (by omega) (u.erase g) rfl
        (fun a ha=>hg a (List.mem_of_mem_erase ha)) ⟨z,hz,by omega⟩
      exact ⟨b,hb.trans hsub,hbul⟩)
  exact aux l.length l rfl hl hd

def AtomBound (G : List Nat) (x M : Nat) : Prop :=
  ∀ l : List Nat,(∀ g∈l,g∈G) → Divides G x l.sum →
    ∃ b : List Nat,b.Sublist l ∧ b.length≤M ∧ Divides G x b.sum

def ElementBound (G : List Nat) (x M : Nat) : Prop :=
  ∀ l : List Nat,(∀ g∈l,Member G g) → Divides G x l.sum →
    ∃ b : List Nat,b.Sublist l ∧ b.length≤M ∧ Divides G x b.sum

theorem atom_bound_bullets (G : List Nat) (x M : Nat) :
    AtomBound G x M ↔ ∀ l,Bullet G x l → l.length≤M := by
  constructor
  · intro h l hb
    obtain ⟨y,hy,he,hl⟩ := hb
    obtain ⟨b,hsub,hlen,hdiv⟩ := h l (fun g hg=>(hl g hg).1) ⟨y,hy,he⟩
    have hh := bullet_minimal G x (⟨y,hy,he,hl⟩ : Bullet G x l) hsub hdiv
    omega
  · intro h l hl hd
    obtain ⟨b,hsub,hb⟩ := contains_bullet G x l hl hd
    obtain ⟨y,hy,he,ha⟩ := hb
    exact ⟨b,hsub,h b ⟨y,hy,he,ha⟩,⟨y,hy,he⟩⟩

/-- Refinement of a list of arbitrary monoid elements into atom blocks. -/
theorem atom_blocks (G l : List Nat) (hl : ∀ g∈l,Member G g) :
    ∃ B : List (List Nat),B.map List.sum=l ∧ (∀ g∈B.flatten,g∈G) := by
  induction l with
  | nil => exact ⟨[],by simp,by simp⟩
  | cons a t ih =>
    obtain ⟨u,hu,hs⟩ := hl a (by simp)
    obtain ⟨B,hB,hflat⟩ := ih (fun g hg=>hl g (by simp [hg]))
    refine ⟨u::B,by simp [hs,hB],?_⟩
    intro g hg
    rw [List.flatten_cons,List.mem_append] at hg
    rcases hg with hg|hg
    · exact hu g hg
    · exact hflat g hg

theorem sum_blocks (B : List (List Nat)) : (B.map List.sum).sum=B.flatten.sum := by
  induction B with
  | nil => simp
  | cons u B ih => simp [List.flatten_cons,List.sum_append,ih]

/-- Cover a selected atom sublist by the original blocks it intersects.
    Number of blocks is at most number of selected atoms; the added sum
    belongs to the monoid. This is the arbitrary-element source bridge. -/
theorem cover_blocks (G : List Nat) (B : List (List Nat)) (s : List Nat)
    (hs : s.Sublist B.flatten) (hG : ∀ g∈B.flatten,g∈G) :
    ∃ l : List Nat,l.Sublist (B.map List.sum) ∧ l.length≤s.length ∧
      ∃ d,Member G d ∧ l.sum=s.sum+d := by
  induction B generalizing s with
  | nil =>
    have hlen := hs.length_le
    have h0 : s=[] := List.length_eq_zero_iff.mp (by simpa using hlen)
    subst s
    exact ⟨[],by simp,by simp,0,member_zero G,by simp⟩
  | cons u B ih =>
    rw [List.flatten_cons] at hs hG
    obtain ⟨v,w,he,hv,hw⟩ := List.sublist_append_iff.mp hs
    obtain ⟨l,hl,hlen,d,hd,hd'⟩ := ih w hw (fun g hg=>hG g (List.mem_append_right _ hg))
    by_cases hve : v=[]
    · subst v; simp at he; subst s
      exact ⟨l,hl.cons _,hlen,d,hd,hd'⟩
    · obtain ⟨e,heM,heS⟩ := sublist_gap G hv (fun g hg=>member_atom G g (hG g (List.mem_append_left _ hg)))
      have hvp : 0<v.length := by
        cases v with
        | nil => contradiction
        | cons g t => simp
      refine ⟨u.sum::l,hl.cons_cons _,?_,e+d,member_add G e d heM hd,?_⟩
      · rw [he,List.length_append,List.length_cons]; omega
      · rw [he,List.sum_append,List.sum_cons]; omega

theorem element_atom_bound (G : List Nat) (x M : Nat) : ElementBound G x M ↔ AtomBound G x M := by
  constructor
  · intro h l hl hd
    exact h l (fun g hg=>member_atom G g (hl g hg)) hd
  · intro h l hl hd
    obtain ⟨B,hB,hG⟩ := atom_blocks G l hl
    have hs := sum_blocks B
    rw [hB] at hs
    obtain ⟨s,hsub,hlen,hdiv⟩ := h B.flatten hG (by rw [← hs]; exact hd)
    obtain ⟨v,hv,hvlen,d,hd,hvs⟩ := cover_blocks G B s hsub hG
    rw [hB] at hv
    obtain ⟨y,hy,he⟩ := hdiv
    exact ⟨v,hv,by omega,⟨y+d,member_add G y d hy hd,by omega⟩⟩

/-- Literal arbitrary-element omega-bound predicate is exactly the finite-ray bound. -/
theorem literal_omega_ray (G : List Nat) (hG : ∀ g∈G,0<g) (hGn : G≠[])
    (x M : Nat) : ElementBound G x M ↔ ∀ m,RayAt G x m → m≤M := by
  rw [element_atom_bound,atom_bound_bullets,ray_bound_iff G hG hGn]

#print axioms literal_omega_ray
#print axioms element_atom_bound

theorem perm_sum {u v : List Nat} (h : u.Perm v) : u.sum=v.sum := by
  induction h with
  | nil => rfl
  | cons g h ih => simp [List.sum_cons,ih]
  | swap a b t => simp [List.sum_cons,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem filter_min_perm (a : Nat) (l : List Nat) (h : ∀ g∈l,a≤g) :
    ∃ c : Nat, (l.filter (fun g=> decide (a<g)) ++ List.replicate c a).Perm l := by
  let p := fun g : Nat=>decide (a<g)
  let t := l.filter (fun g=> !p g)
  have he : t=List.replicate t.length a := by
    apply List.eq_replicate_iff.mpr
    refine ⟨rfl,?_⟩
    intro b hb
    obtain ⟨hb,hf⟩ := List.mem_filter.mp hb
    have hbge := h b hb
    have hn : ¬a<b := by simpa [p] using hf
    omega
  refine ⟨t.length,?_⟩
  have hp := List.filter_append_perm p l
  change (l.filter p ++ t).Perm l at hp
  rw [← he]; exact hp

def MaxBullet (G : List Nat) (x : Nat) (l : List Nat) : Prop :=
  Bullet G x l ∧ ∀ u,Bullet G x u → u.length≤l.length

/-- Every maximum bullet itself, not just its length, is represented by a
    bounded residual list and a minimum-atom multiplicity. -/
theorem maximal_template (G : List Nat) (hG : ∀ g∈G,0<g)
    (hGn : G≠[]) (x : Nat) (l : List Nat) (hmax : MaxBullet G x l) :
    ∃ (y a : Nat) (w : List Nat) (c : Nat),
      Member G y ∧ Allowed G y a ∧ (∀ g,Allowed G y g → a≤g) ∧
      (∀ g∈w,Allowed G y g ∧ a<g) ∧ w.length<a ∧
      (w++List.replicate c a).Perm l ∧ w.sum+c*a=x+y := by
  obtain ⟨⟨y,hy,hs,hl⟩,hmax⟩ := hmax
  have hex : ∃ g,Allowed G y g := by
    cases l with
    | cons b t => exact ⟨b,hl b (by simp)⟩
    | nil =>
      simp at hs
      have hy0 : y=0 := by omega
      subst y
      cases G with
      | nil => contradiction
      | cons g t =>
        refine ⟨g,by simp,?_⟩
        intro hz
        obtain ⟨z,_,he⟩ := hz
        have hg := hG g (by simp)
        omega
  obtain ⟨a,ha,hmin⟩ := exists_min_allowed G y hex
  have hap := hG a ha.1
  let w := l.filter (fun g=>decide (a<g))
  obtain ⟨c,hperm⟩ := filter_min_perm a l (fun g hg=>hmin g (hl g hg))
  change (w++List.replicate c a).Perm l at hperm
  have hw (g : Nat) (hg : g∈w) : Allowed G y g ∧ a<g := by
    obtain ⟨hg,hlt⟩ := List.mem_filter.mp hg
    exact ⟨hl g hg,by simpa using hlt⟩
  have hsumRep (c : Nat) : (List.replicate c a).sum=c*a := by
    induction c with
    | zero => simp
    | succ k ih => simp [List.replicate_succ,Nat.succ_mul,Nat.add_comm]
  have he := perm_sum hperm
  rw [List.sum_append,hsumRep,hs] at he
  have hlen := hperm.length_eq
  rw [List.length_append,List.length_replicate] at hlen
  have hshort : w.length<a := by
    by_cases hlt : w.length<a
    · exact hlt
    · obtain ⟨v,d,hv,hvlt,hvs,hvl⟩ := compress_once a hap w (by omega) (fun g hg=>(hw g hg).2)
      let u := v++List.replicate (c+d) a
      have hbul : Bullet G x u := by
        refine ⟨y,hy,?_,?_⟩
        · dsimp [u]; rw [List.sum_append,hsumRep,Nat.add_mul]; omega
        · intro g hg
          rcases List.mem_append.mp hg with hg|hg
          · exact (hw g (hv g hg)).1
          · rw [(List.mem_replicate.mp hg).2]; exact ha
      have hbad := hmax u hbul
      dsimp [u] at hbad
      rw [List.length_append,List.length_replicate] at hbad
      omega
  exact ⟨y,a,w,c,hy,ha,hmin,hw,hshort,hperm,he⟩

/-- Static pairwise dominance criterion for the integer ray values. -/
theorem pairwise_dominates (a b x C D u v : Int)
    (ha : 0<a) (hb : 0<b) (hu : a*u=x+C) (hv : b*v=x+D) :
    u<v ↔ (b-a)*x<a*D-b*C := by
  have hh : a*b*(v-u)=a*D-b*C-(b-a)*x := by
    have h1 := congrArg (fun z : Int=>b*z) hu
    have h2 := congrArg (fun z : Int=>a*z) hv
    rw [Int.mul_add] at h1 h2
    rw [← Int.mul_assoc,Int.mul_comm b a] at h1
    rw [← Int.mul_assoc] at h2
    rw [Int.mul_sub,Int.sub_mul]
    omega
  have hab := Int.mul_pos ha hb
  constructor
  · intro h
    have hp := Int.mul_pos hab (show 0<v-u by omega)
    omega
  · intro h
    by_cases huv : u<v
    · exact huv
    · have hp := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤a*b by omega) (show v-u≤0 by omega)
      omega

#print axioms maximal_template
#print axioms pairwise_dominates

/-- Finite templates: the unbounded parameter is the count of minimum atoms. -/
structure Template where
  y : Nat
  a : Nat
  w : List Nat
  deriving DecidableEq, Repr

def Valid (G : List Nat) (T : Template) : Prop :=
  Member G T.y ∧ Allowed G T.y T.a ∧ (∀ g,Allowed G T.y g → T.a≤g) ∧
  (∀ g∈T.w,Allowed G T.y g ∧ T.a<g) ∧ T.w.length<T.a

def words (G : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => [] :: G.flatMap (fun g => (words G k).map (fun w=>g::w))

theorem words_spec (G : List Nat) (k : Nat) (w : List Nat) :
    w∈words G k ↔ w.length≤k ∧ ∀ g∈w,g∈G := by
  induction k generalizing w with
  | zero =>
    cases w <;> simp [words]
  | succ k ih =>
    cases w with
    | nil => simp [words]
    | cons a t =>
      simp only [words,List.mem_cons,List.cons_ne_nil,false_or,List.mem_flatMap,List.mem_map]
      constructor
      · rintro ⟨g,hg,u,hu,he⟩
        injection he with ha ht
        subst g; subst u
        obtain ⟨hlen,hall⟩ := (ih t).mp hu
        refine ⟨by simp; omega,?_⟩
        intro b hb
        rcases hb with rfl|hb
        · exact hg
        · exact hall b hb
      · rintro ⟨hlen,hall⟩
        refine ⟨a,hall a (by simp),t,(ih t).mpr ⟨?_,fun g hg=>hall g (by simp [hg])⟩,rfl⟩
        simp at hlen; exact hlen

/-- The cofinite bound C and a bound B on generators give a finite list
    containing every valid template. No dissonance bound is assumed. -/
def allTemplates (G : List Nat) (C B : Nat) : List Template :=
  (List.range (C+B)).flatMap (fun y=>G.flatMap (fun a=>
    (words G (a-1)).map (fun w=>⟨y,a,w⟩)))

theorem valid_in_allTemplates (G : List Nat) (C B : Nat)
    (hcof : ∀ x,C≤x → Member G x) (hB : ∀ g∈G,g≤B)
    (T : Template) (hv : Valid G T) : T∈allTemplates G C B := by
  obtain ⟨hy,ha,hmin,hw,hlen⟩ := hv
  have haB := hB T.a ha.1
  have hyB : T.y<C+B := by
    by_cases hlt : T.y<C+B
    · exact hlt
    · exfalso
      exact ha.2 ⟨T.y-T.a,hcof _ (by omega),by omega⟩
  unfold allTemplates
  apply List.mem_flatMap.mpr
  refine ⟨T.y,List.mem_range.mpr hyB,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨T.a,ha.1,?_⟩
  apply List.mem_map.mpr
  refine ⟨T.w,(words_spec G (T.a-1) T.w).mpr ⟨by omega,fun g hg=>(hw g hg).1.1⟩,?_⟩
  cases T; rfl

noncomputable def finiteTemplates (G : List Nat) (C B : Nat) : List Template :=
  (allTemplates G C B).filter (fun T => @decide (Valid G T) (Classical.propDecidable _))

theorem finiteTemplates_spec (G : List Nat) (C B : Nat)
    (hcof : ∀ x,C≤x → Member G x) (hB : ∀ g∈G,g≤B) (T : Template) :
    T∈finiteTemplates G C B ↔ Valid G T := by
  unfold finiteTemplates
  rw [List.mem_filter]
  simp only [decide_eq_true_eq]
  exact ⟨fun h=>h.2,fun h=>⟨valid_in_allTemplates G C B hcof hB T h,h⟩⟩

theorem ray_finite_iff (G : List Nat) (C B : Nat)
    (hcof : ∀ x,C≤x → Member G x) (hB : ∀ g∈G,g≤B) (x m : Nat) :
    RayAt G x m ↔ ∃ T∈finiteTemplates G C B, ∃ c : Nat,
      T.w.sum+c*T.a=x+T.y ∧ m=T.w.length+c := by
  constructor
  · rintro ⟨y,a,w,c,hy,ha,hmin,hw,hlen,hs,hm⟩
    exact ⟨⟨y,a,w⟩,(finiteTemplates_spec G C B hcof hB _).mpr ⟨hy,ha,hmin,hw,hlen⟩,c,hs,hm⟩
  · rintro ⟨T,hT,c,hs,hm⟩
    obtain ⟨hy,ha,hmin,hw,hlen⟩ := (finiteTemplates_spec G C B hcof hB T).mp hT
    exact ⟨T.y,T.a,T.w,c,hy,ha,hmin,hw,hlen,hs,hm⟩

/-- Main finite-source theorem: every bound in the literal definition is
    equivalent to a bound on a finite, target-independent list of templates. -/
theorem literal_omega_finite (G : List Nat) (hG : ∀ g∈G,0<g) (hGn : G≠[])
    (C B : Nat) (hcof : ∀ x,C≤x → Member G x) (hB : ∀ g∈G,g≤B) (x M : Nat) :
    ElementBound G x M ↔ ∀ T∈finiteTemplates G C B, ∀ c : Nat,
      T.w.sum+c*T.a=x+T.y → T.w.length+c≤M := by
  rw [literal_omega_ray G hG hGn]
  constructor
  · intro h T hT c he
    exact h _ ((ray_finite_iff G C B hcof hB x _).mpr ⟨T,hT,c,he,rfl⟩)
  · intro h m hm
    obtain ⟨T,hT,c,he,hm⟩ := (ray_finite_iff G C B hcof hB x m).mp hm
    rw [hm]; exact h T hT c he

#print axioms finiteTemplates_spec
#print axioms literal_omega_finite

/-- The arithmetic-ray endpoint formula is exact even with negative starts
    and negative quotient bounds. -/
theorem floor_strict_iff (d C c : Int) (hd : 0<d) :
    d*c<C ↔ c≤(C-1)/d := by
  rw [Int.le_ediv_iff_mul_le hd,Int.mul_comm c d]
  omega

theorem progression_endpoint (p c0 U : Int) (hp : 0<p) :
    let cStar := c0+p*((U-c0)/p)
    cStar≤U ∧ (∃ q : Int,cStar=c0+p*q) ∧
      ∀ c : Int,(∃ q : Int,c=c0+p*q) → c≤U → c≤cStar := by
  dsimp
  have he := Int.emod_add_mul_ediv (U-c0) p
  have hr := Int.emod_nonneg (U-c0) (show p≠0 by omega)
  refine ⟨by omega,⟨(U-c0)/p,rfl⟩,?_⟩
  rintro c ⟨q,hq⟩ hU
  have hqp : q*p≤U-c0 := by rw [Int.mul_comm q p]; omega
  have hqd := (Int.le_ediv_iff_mul_le hp).mpr hqp
  have hmul := Int.mul_le_mul_of_nonneg_left hqd (show 0≤p by omega)
  omega

theorem progression_interval (p c0 L U : Int) (hp : 0<p) :
    let cStar := c0+p*((U-c0)/p)
    (∃ c : Int,L≤c ∧ c≤U ∧ ∃ q : Int,c=c0+p*q) ↔ L≤cStar := by
  dsimp
  obtain ⟨hU,hcon,hmax⟩ := progression_endpoint p c0 U hp
  constructor
  · rintro ⟨c,hL,hU',hc⟩; exact Int.le_trans hL (hmax c hc hU')
  · intro hL; exact ⟨_,hL,hU,hcon⟩

/-- Pure envelope logic: exact pointwise discrepancy decomposition.
    low is the family of minimum-step rays; high the other rays. -/
theorem discrepancy_iff (Vlow Vhigh : Int → Prop) (omegaValue f x tau : Int)
    (hattain : Vlow omegaValue ∨ Vhigh omegaValue)
    (hub : ∀ v,Vlow v ∨ Vhigh v → v≤omegaValue)
    (hlow : ∀ v,Vlow v → v≤f)
    (heq : Vlow f ↔ tau≤x) :
    omegaValue≠f ↔ (∃ v,Vhigh v ∧ f<v) ∨ (x<tau ∧ ¬Vhigh f) := by
  classical
  constructor
  · intro hne
    by_cases hlt : f<omegaValue
    · left
      rcases hattain with h|h
      · have hb := hlow omegaValue h; omega
      · exact ⟨omegaValue,h,hlt⟩
    · right
      have hw : omegaValue<f := by omega
      constructor
      · by_cases ht : tau≤x
        · have hb := hub f (Or.inl (heq.mpr ht)); omega
        · omega
      · intro hh
        have hb := hub f (Or.inr hh); omega
  · rintro (⟨v,hv,hlt⟩|⟨ht,hn⟩) he
    · have h := hub v (Or.inr hv); omega
    · rw [he] at hattain
      rcases hattain with h|h
      · have h' := heq.mp h; omega
      · exact hn h

/-- At most one equality with the eventual function for a higher-step ray. -/
theorem equality_unique (a n C c d : Int) (h : n<a)
    (hc : (a-n)*c=C) (hd : (a-n)*d=C) : c=d := by
  have hne : a-n≠0 := by omega
  apply (Int.mul_eq_mul_left_iff hne).mp
  exact hc.trans hd.symm

#print axioms floor_strict_iff
#print axioms progression_endpoint
#print axioms progression_interval
#print axioms discrepancy_iff
#print axioms equality_unique
end Dissonance76
