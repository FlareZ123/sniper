import SaturatedGroupAgent14

namespace Sniper.Agent93
open Sniper.Agent14
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

section Counts
variable {X Y : Type}

-- A weighted sum over a filter, including repeated positions of the source list.
theorem ls_filter (xs : List X) (p : X → Bool) (f : X → Int) :
    ls (xs.filter p) f = ls xs (fun x => if p x then f x else 0) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => by_cases hp : p x = true <;> simp [List.filter_cons,hp,ih]

theorem ls_filter_len (xs : List X) (p : X → Bool) :
    ((xs.filter p).length : Int) = ls xs (fun x => if p x then 1 else 0) := by
  have h := ls_filter xs p (fun _ => 1)
  rw [ls_const,Int.mul_one] at h
  exact h

theorem ls_swap (xs : List X) (ys : List Y) (f : X → Y → Int) :
    ls xs (fun x => ls ys (f x)) = ls ys (fun y => ls xs (fun x => f x y)) := by
  induction xs with
  | nil => simpa using (ls_const ys 0).symm
  | cons x xs ih =>
    simp only [ls_cons,ih]
    rw [ls_add]

theorem ls_le (xs : List X) (f g : X → Int) (h : ∀ x, x ∈ xs → f x ≤ g x) :
    ls xs f ≤ ls xs g := by
  have hh := ls_nonneg xs (fun x => g x - f x) (fun x hx => by have := h x hx; omega)
  rw [ls_sub] at hh
  omega

theorem ls_eq_of_pointwise (xs : List X) (f g : X → Int)
    (h : ∀ x, x∈xs → f x ≤ g x) (he : ls xs f = ls xs g) :
    ∀ x, x∈xs → f x=g x := by
  intro x hx
  have hh := ls_zero_forces xs (fun z => g z - f z)
    (fun z hz => by have := h z hz; omega) (by rw [ls_sub,he]; omega) x hx
  omega

variable [DecidableEq X]

def indicator (s : List X) (x : X) : Int := if x∈s then 1 else 0

def deg (F : List (List X)) (x : X) : Int := ((F.filter (fun s => decide (x∈s))).length : Int)

def inter (s t : List X) : Int := ((s.filter (fun x => decide (x∈t))).length : Int)

theorem deg_eq (F : List (List X)) (x : X) : deg F x = ls F (fun s => indicator s x) := by
  rw [deg,ls_filter_len]
  simp [indicator]

theorem inter_eq (s t : List X) : inter s t = ls s (indicator t) := by
  rw [inter,ls_filter_len]
  apply ls_congr; intro x hx
  simp [indicator]

theorem weighted_subset (A s : List X) (hA : A.Nodup) (hs : s.Sublist A) (f : X → Int) :
    ls A (fun x => f x*indicator s x) = ls s f := by
  have h := ls_filter A (fun x => decide (x∈s)) f
  rw [filter_sub_eq hA hs] at h
  rw [h]
  apply ls_congr
  intro x hx
  by_cases hm : x∈s <;> simp [indicator,hm]

-- Main incidence identity; the list of points really contains the block.
theorem weighted_incidence (A : List X) (F : List (List X)) (hA : A.Nodup)
    (hF : ∀ s, s∈F → s.Sublist A) (f : X → Int) :
    ls A (fun x => f x*deg F x) = ls F (fun s => ls s f) := by
  calc
    _ = ls A (fun x => ls F (fun s => f x*indicator s x)) := by
      apply ls_congr; intro x hx
      rw [deg_eq,ls_mul]
    _ = ls F (fun s => ls A (fun x => f x*indicator s x)) := ls_swap _ _ _
    _ = _ := ls_congr _ _ _ (fun s hs => weighted_subset A s hA (hF s hs) f)

theorem deg_total (A : List X) (F : List (List X)) (w : Nat) (hA : A.Nodup)
    (hF : ∀ s, s∈F → s.Sublist A) (hsize : ∀ s, s∈F → s.length=w) :
    ls A (deg F) = (F.length:Int)*(w:Int) := by
  have h := weighted_incidence A F hA hF (fun _ => 1)
  simp only [Int.one_mul,ls_const,Int.mul_one] at h
  rw [h]
  have he : ls F (fun s => (s.length:Int)) = ls F (fun _ => (w:Int)) :=
    ls_congr _ _ _ (fun s hs => by rw [hsize s hs])
  rw [he,ls_const]

theorem block_degree (F : List (List X)) (s : List X) :
    ls s (deg F) = ls F (inter s) := by
  calc
    _ = ls s (fun x => ls F (fun t => indicator t x)) := by
      apply ls_congr; intro x hx; exact deg_eq F x
    _ = ls F (fun t => ls s (indicator t)) := ls_swap _ _ _
    _ = _ := ls_congr _ _ _ (fun t ht => (inter_eq s t).symm)

-- Any two distinct blocks intersect in at most one point.  Diagonal contributes w.
theorem block_bound (F : List (List X)) (w : Nat) (s : List X) (hs : s∈F)
    (hn : F.Nodup) (hsize : s.length=w)
    (hpair : ∀ t, t∈F → t≠s → inter s t ≤ 1) :
    ls s (deg F) ≤ (F.length:Int)+(w:Int)-1 := by
  rw [block_degree]
  have h := ls_le F (inter s) (fun t => if s=t then (w:Int) else 1) (by
    intro t ht; by_cases hst : s=t
    · subst t
      have he : s.filter (fun x => decide (x∈s))=s := by
        apply List.filter_eq_self.mpr; intro x hx; simp [hx]
      simp [inter,he,hsize]
    · simp [hst]; exact hpair t ht (Ne.symm hst))
  have he : ls F (fun t => if s=t then (w:Int) else 1) =
      ls F (fun t => 1+((w:Int)-1)*(if s=t then 1 else 0)) := by
    apply ls_congr; intro t ht; by_cases h : s=t <;> simp [h] <;> omega
  rw [he,ls_add,ls_const,ls_mul,ls_indicator_one F s hn,ite_eq_left hs] at h
  omega

theorem degree_square_bound (A : List X) (F : List (List X)) (w : Nat)
    (hA : A.Nodup) (hF : ∀ s, s∈F → s.Sublist A) (hn : F.Nodup)
    (hsize : ∀ s, s∈F → s.length=w)
    (hpair : ∀ s t, s∈F → t∈F → s≠t → inter s t ≤ 1) :
    ls A (fun x => deg F x*deg F x) ≤ (F.length:Int)*((F.length:Int)+(w:Int)-1) := by
  rw [weighted_incidence A F hA hF (deg F)]
  have h := ls_le F (fun s => ls s (deg F)) (fun _ => (F.length:Int)+(w:Int)-1) (by
    intro s hs
    exact block_bound F w s hs hn (hsize s hs) (fun t ht hne => hpair s t hs ht (Ne.symm hne)))
  rw [ls_const] at h
  exact h

-- Integer, not real, equality in the degree square estimate.
theorem adjacent_product_nonneg (d r : Int) : 0 ≤ (d-r)*(d-r-1) := by
  by_cases hd : d≤r
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  · exact Int.mul_nonneg (by omega) (by omega)

theorem highLow (A : List X) (F : List (List X)) (r : Nat)
    (hA : A.Nodup) (hF : ∀ s, s∈F → s.Sublist A) (hn : F.Nodup)
    (hsize : ∀ s, s∈F → s.length=r+2)
    (hpair : ∀ s t, s∈F → t∈F → s≠t → inter s t ≤ 1)
    (hm : A.length=(r+1)*(r+2)-1) (hK : F.length=r*(r+1)) :
    ∀ x, x∈A → deg F x=(r:Int) ∨ deg F x=(r:Int)+1 := by
  have h1 := deg_total A F (r+2) hA hF hsize
  have h2 := degree_square_bound A F (r+2) hA hF hn hsize hpair
  have h3 : ls A (fun x => (deg F x-(r:Int))*(deg F x-(r:Int)-1)) =
      ls A (fun x => deg F x*deg F x) - (2*(r:Int)+1)*ls A (deg F) + (A.length:Int)*((r:Int)*((r:Int)+1)) := by
    have he : ls A (fun x => (deg F x-(r:Int))*(deg F x-(r:Int)-1)) =
      ls A (fun x => deg F x*deg F x-(2*(r:Int)+1)*deg F x+(r:Int)*((r:Int)+1)) := by
      apply ls_congr; intro x hx; grind
    rw [he,ls_add,ls_sub,ls_mul,ls_const]
  have hnon := ls_nonneg A (fun x => (deg F x-(r:Int))*(deg F x-(r:Int)-1)) (fun x hx => adjacent_product_nonneg _ _)
  have hm' : (A.length:Int)=((r:Int)+1)*((r:Int)+2)-1 := by
    have hpos : 1 ≤ (r+1)*(r+2) := by
      exact Nat.mul_pos (by omega) (by omega)
    rw [hm,Int.ofNat_sub hpos]
    simp [Int.natCast_mul,Int.natCast_add]
  have hK' : (F.length:Int)=(r:Int)*((r:Int)+1) := by
    rw [hK]; simp [Int.natCast_mul,Int.natCast_add]
  simp [Int.natCast_add] at h1 h2
  rw [hm'] at h3
  rw [hK'] at h1 h2
  have hpoly : ∀ u : Int, u*(u+1)*(u*(u+1)+(u+2)-1) -
      (2*u+1)*(u*(u+1)*(u+2)) + ((u+1)*(u+2)-1)*(u*(u+1)) = 0 := by
    intro u; grind
  rw [h1] at h3
  have hz : ls A (fun x => (deg F x-(r:Int))*(deg F x-(r:Int)-1))=0 := by
    have hp := hpoly (r:Int)
    omega
  intro x hx
  have hh := ls_zero_forces A _ (fun x hx => adjacent_product_nonneg _ _) hz x hx
  rcases Int.mul_eq_zero.mp hh with h | h <;> omega


def high (A : List X) (F : List (List X)) (r : Nat) : List X :=
  A.filter (fun x => decide (deg F x=(r:Int)+1))
def low (A : List X) (F : List (List X)) (r : Nat) : List X :=
  A.filter (fun x => decide (deg F x=(r:Int)))

theorem high_count (A : List X) (F : List (List X)) (r : Nat)
    (hm : A.length=(r+1)*(r+2)-1) (hK : F.length=r*(r+1))
    (hdeg : ∀ x, x∈A → deg F x=(r:Int) ∨ deg F x=(r:Int)+1)
    (htotal : ls A (deg F) = (F.length:Int)*((r:Int)+2)) :
    (high A F r).length=r := by
  have hsum : ls A (deg F) = ls A (fun x => (r:Int)+if deg F x=(r:Int)+1 then 1 else 0) := by
    apply ls_congr; intro x hx
    rcases hdeg x hx with h | h <;> simp [h] <;> omega
  rw [ls_add,ls_const] at hsum
  have hlen := ls_filter_len A (fun x => decide (deg F x=(r:Int)+1))
  simp only [decide_eq_true_eq] at hlen
  change ((high A F r).length:Int) = _ at hlen
  rw [← hlen] at hsum
  have hpos : 1 ≤ (r+1)*(r+2) := Nat.mul_pos (by omega) (by omega)
  rw [hm,Int.ofNat_sub hpos] at hsum
  rw [hK] at htotal
  simp [Int.natCast_mul,Int.natCast_add] at hsum htotal
  have hpoly : ∀ u : Int, u*(u+1)*(u+2)-((u+1)*(u+2)-1)*u=u := by intro u; grind
  have h := hpoly (r:Int)
  omega

theorem low_count (A : List X) (F : List (List X)) (r : Nat)
    (hm : A.length=(r+1)*(r+2)-1) (hhigh : (high A F r).length=r)
    (hdeg : ∀ x, x∈A → deg F x=(r:Int) ∨ deg F x=(r:Int)+1) :
    (low A F r).length=(r+1)*(r+1) := by
  have h := filter_length_partition A (fun x => decide (deg F x=(r:Int)+1))
  have he : A.filter (fun x => !decide (deg F x=(r:Int)+1)) = low A F r := by
    apply List.filter_congr; intro x hx
    rcases hdeg x hx with hd | hd <;> simp [low,hd] <;> omega
  rw [he] at h
  change A.length=(high A F r).length+(low A F r).length at h
  rw [hm,hhigh] at h
  have hpoly : (r+1)*(r+2)=(r+1)*(r+1)+r+1 := by grind
  omega

theorem block_high_bound (A : List X) (F : List (List X)) (r : Nat) (s : List X)
    (hsub : s.Sublist A) (hsize : s.length=r+2) (hK : F.length=r*(r+1))
    (hdeg : ∀ x, x∈A → deg F x=(r:Int) ∨ deg F x=(r:Int)+1)
    (hb : ls s (deg F) ≤ (F.length:Int)+((r:Int)+2)-1) :
    (high s F r).length≤1 := by
  have hsum : ls s (deg F) = ls s (fun x => (r:Int)+if deg F x=(r:Int)+1 then 1 else 0) := by
    apply ls_congr; intro x hx
    rcases hdeg x (hsub.subset hx) with h | h <;> simp [h] <;> omega
  rw [ls_add,ls_const] at hsum
  have hlen := ls_filter_len s (fun x => decide (deg F x=(r:Int)+1))
  simp only [decide_eq_true_eq] at hlen
  change ((high s F r).length:Int) = _ at hlen
  rw [← hlen,hsize] at hsum
  rw [hK] at hb
  simp [Int.natCast_mul,Int.natCast_add] at hsum hb
  have hpoly : ∀ u : Int, u*(u+1)+(u+2)-1-(u+2)*u=1 := by intro u; grind
  have h := hpoly (r:Int)
  omega

-- A nodup list with length ≤ 1 cannot contain two distinct members.
theorem unique_of_short {s : List X} {a b : X} (ha : a∈s) (hb : b∈s) (h : s.length≤1) : a=b := by
  cases s with
  | nil => simp at ha
  | cons x xs =>
    simp only [List.length_cons] at h
    have he : xs=[] := List.length_eq_zero_iff.mp (by omega)
    subst xs
    simp at ha hb
    exact ha.trans hb.symm

theorem high_only (A : List X) (F : List (List X)) (r : Nat) (s : List X) (a x : X)
    (hsub : s.Sublist A) (ha : a∈s) (hx : x∈s) (hne : x≠a)
    (hha : deg F a=(r:Int)+1)
    (hdeg : ∀ x, x∈A → deg F x=(r:Int) ∨ deg F x=(r:Int)+1)
    (hb : (high s F r).length≤1) : deg F x=(r:Int) := by
  rcases hdeg x (hsub.subset hx) with he | he
  · exact he
  · have hh1 : a∈high s F r := by simp [high,ha,hha]
    have hh2 : x∈high s F r := by simp [high,hx,he]
    exact False.elim (hne (unique_of_short hh2 hh1 hb))

-- If two common points are distinct, their intersection length is at least two.
theorem inter_unique {s t : List X} {a b : X} (ha : a∈s) (ha' : a∈t)
    (hb : b∈s) (hb' : b∈t) (h : inter s t≤1) : a=b := by
  have h1 : a∈s.filter (fun x => decide (x∈t)) := by simp [ha,ha']
  have h2 : b∈s.filter (fun x => decide (x∈t)) := by simp [hb,hb']
  exact unique_of_short h1 h2 (by unfold inter at h; omega)

end Counts

section Group
variable {G : Type} [AddAb G] [DecidableEq G]

-- All blocks containing a high point, with that point removed.
def spokes (F : List (List G)) (a : G) : List (List G) :=
  (F.filter (fun s => decide (a∈s))).map (fun s => s.erase a)

theorem spokes_len (F : List (List G)) (a : G) (r : Nat)
    (ha : deg F a=(r:Int)+1) : (spokes F a).length=r+1 := by
  unfold spokes
  rw [List.length_map]
  unfold deg at ha
  omega

theorem spoke_mem {F : List (List G)} {a : G} {s : List G} :
    s∈spokes F a ↔ ∃ t, t∈F ∧ a∈t ∧ s=t.erase a := by
  simp only [spokes,List.mem_map,List.mem_filter,decide_eq_true_eq]
  constructor
  · rintro ⟨t,⟨ht,ha⟩,he⟩
    exact ⟨t,ht,ha,he.symm⟩
  · rintro ⟨t,ht,ha,he⟩
    exact ⟨t,⟨ht,ha⟩,he.symm⟩

theorem spokes_nodup (A : List G) (F : List (List G)) (a : G)
    (hA : A.Nodup) (hF : ∀ s, s∈F → s.Sublist A) (hn : F.Nodup) :
    (spokes F a).Nodup := by
  unfold spokes
  apply nodup_map_on
  · exact List.filter_sublist.nodup hn
  · intro s t hs ht he
    obtain ⟨hs,ha⟩ := List.mem_filter.mp hs
    obtain ⟨ht,ha'⟩ := List.mem_filter.mp ht
    have ha : a∈s := of_decide_eq_true ha
    have ha' : a∈t := of_decide_eq_true ha'
    apply sub_ext hA (hF s hs) (hF t ht)
    intro x
    by_cases h : x=a
    · subst x; simp [ha,ha']
    · rw [← List.mem_erase_of_ne h,he,List.mem_erase_of_ne h]

theorem spokes_flat_nodup (A : List G) (F : List (List G)) (a : G)
    (hA : A.Nodup) (hF : ∀ s, s∈F → s.Sublist A) (hn : F.Nodup)
    (hpair : ∀ s t, s∈F → t∈F → s≠t → inter s t≤1) :
    (spokes F a).flatten.Nodup := by
  apply flatten_nodup
  · intro s hs
    obtain ⟨t,ht,_,rfl⟩ := spoke_mem.mp hs
    exact List.erase_sublist.nodup ((hF t ht).nodup hA)
  · intro s t hs ht hne x hx hxt
    obtain ⟨u,hu,ha,rfl⟩ := spoke_mem.mp hs
    obtain ⟨v,hv,ha',rfl⟩ := spoke_mem.mp ht
    have huv : u≠v := fun h => hne (by rw [h])
    have hx' := (erase_mem ((hF u hu).nodup hA)).mp hx
    have hxt' := (erase_mem ((hF v hv).nodup hA)).mp hxt
    exact hx'.2 (inter_unique hx'.1 hxt'.1 ha ha' (hpair u v hu hv huv))
  · exact spokes_nodup A F a hA hF hn

theorem spokes_flat_perm_low (A : List G) (F : List (List G)) (r : Nat) (a : G)
    (hA : A.Nodup) (hF : ∀ s, s∈F → s.Sublist A) (hn : F.Nodup)
    (hsize : ∀ s, s∈F → s.length=r+2)
    (hpair : ∀ s t, s∈F → t∈F → s≠t → inter s t≤1)
    (hdeg : ∀ x, x∈A → deg F x=(r:Int) ∨ deg F x=(r:Int)+1)
    (hK : F.length=r*(r+1)) (hL : (low A F r).length=(r+1)*(r+1))
    (ha : deg F a=(r:Int)+1) :
    (spokes F a).flatten.Perm (low A F r) := by
  apply subset_perm_len (List.filter_sublist.nodup hA) (spokes_flat_nodup A F a hA hF hn hpair)
  · intro x hx
    obtain ⟨s,hs,hxs⟩ := List.mem_flatten.mp hx
    obtain ⟨t,ht,hat,rfl⟩ := spoke_mem.mp hs
    have hsub := hF t ht
    have hx' := (erase_mem (hsub.nodup hA)).mp hxs
    have hb := block_bound F (r+2) t ht hn (hsize t ht) (fun u hu hne => hpair t u ht hu (Ne.symm hne))
    simp [Int.natCast_add] at hb
    have hh := block_high_bound A F r t hsub (hsize t ht) hK hdeg hb
    have hl := high_only A F r t a x hsub hat hx'.1 hx'.2 ha hdeg hh
    simp [low,hsub.subset hx'.1,hl]
  · change (spokes F a).flatten.length=(low A F r).length
    rw [flat_len_const (spokes F a) (r+1) (by
      intro s hs
      obtain ⟨t,ht,hat,rfl⟩ := spoke_mem.mp hs
      rw [List.length_erase_of_mem hat,hsize t ht]; omega),spokes_len F a r ha,hL]

theorem spoke_sum (A : List G) (F : List (List G)) (r : Nat) (a y : G)
    (hA : A.Nodup) (hF : ∀ s, s∈F → s.Sublist A) (hn : F.Nodup)
    (hsize : ∀ s, s∈F → s.length=r+2)
    (hpair : ∀ s t, s∈F → t∈F → s≠t → inter s t≤1)
    (hdeg : ∀ x, x∈A → deg F x=(r:Int) ∨ deg F x=(r:Int)+1)
    (hK : F.length=r*(r+1)) (hL : (low A F r).length=(r+1)*(r+1))
    (ha : deg F a=(r:Int)+1) (hsum : ∀ s, s∈F → gs s=y) :
    gs (low A F r)=smul (r+1) (y+ -a) := by
  have h := gs_perm (spokes_flat_perm_low A F r a hA hF hn hsize hpair hdeg hK hL ha)
  rw [gs_flat_const (spokes F a) (y+ -a) (by
    intro s hs; obtain ⟨t,ht,hat,rfl⟩ := spoke_mem.mp hs
    rw [gs_erase t a hat,hsum t ht]),spokes_len F a r ha] at h
  exact h.symm

-- A family with the boundary incidence parameters cannot have a common sum
-- when multiplication by r+1 on the ambient group is injective.
theorem net_obstruction (A : List G) (F : List (List G)) (r : Nat) (y : G)
    (hr : 2≤r) (hA : A.Nodup) (hF : ∀ s, s∈F → s.Sublist A) (hn : F.Nodup)
    (hsize : ∀ s, s∈F → s.length=r+2)
    (hpair : ∀ s t, s∈F → t∈F → s≠t → inter s t≤1)
    (hm : A.length=(r+1)*(r+2)-1) (hK : F.length=r*(r+1))
    (hinj : Function.Injective (fun a : G => smul (r+1) a))
    (hsum : ∀ s, s∈F → gs s=y) : False := by
  have hd := highLow A F r hA hF hn hsize hpair hm hK
  have ht := deg_total A F (r+2) hA hF hsize
  simp [Int.natCast_add] at ht
  have hH := high_count A F r hm hK hd ht
  have hL := low_count A F r hm hH hd
  have hnH : (high A F r).Nodup := List.filter_sublist.nodup hA
  obtain ⟨a,b,ha,hb,hne⟩ : ∃ a b, a∈high A F r ∧ b∈high A F r ∧ a≠b := by
    cases he : high A F r with
    | nil => rw [he] at hH; simp at hH; omega
    | cons a xs =>
      cases xs with
      | nil => rw [he] at hH; simp at hH; omega
      | cons b ys =>
        rw [he] at hnH
        refine ⟨a,b,by simp [he],by simp [he],?_⟩
        intro hab; subst b
        exact (List.nodup_cons.mp hnH).1 (by simp)
  have hda : deg F a=(r:Int)+1 := by simpa [high] using (List.mem_filter.mp ha).2
  have hdb : deg F b=(r:Int)+1 := by simpa [high] using (List.mem_filter.mp hb).2
  have hsa := spoke_sum A F r a y hA hF hn hsize hpair hd hK hL hda hsum
  have hsb := spoke_sum A F r b y hA hF hn hsize hpair hd hK hL hdb hsum
  have he := hinj (hsa.symm.trans hsb)
  have hneg := g_cancel_left y (-a) (-b) he
  have hneg' := congrArg (fun x : G => -x) hneg
  exact hne (by simpa using hneg')


-- Cancel two distinct common elements from actual r+2-subsets.
theorem two_cancel {A : List G} {r : Nat} (h : PerfectExact A r) (s t : List G)
    (hs : s∈choices A (r+2)) (ht : t∈choices A (r+2)) (hgs : gs s=gs t)
    (a b : G) (has : a∈s) (hat : a∈t) (hbs : b∈s) (hbt : b∈t) (hab : b≠a) : s=t := by
  have hss := choice_sub _ _ _ hs
  have htt := choice_sub _ _ _ ht
  have hsn := hss.nodup h.basis_nodup
  have htn := htt.nodup h.basis_nodup
  have hse : b∈s.erase a := (erase_mem hsn).mpr ⟨hbs,hab⟩
  have hte : b∈t.erase a := (erase_mem htn).mpr ⟨hbt,hab⟩
  have hsl := choice_len _ _ _ hs
  have htl := choice_len _ _ _ ht
  have hsr : (s.erase a).erase b∈choices A r := by
    apply choice_of_sub (List.erase_sublist.trans (List.erase_sublist.trans hss))
    rw [List.length_erase_of_mem hse,List.length_erase_of_mem has,hsl]; omega
  have htr : (t.erase a).erase b∈choices A r := by
    apply choice_of_sub (List.erase_sublist.trans (List.erase_sublist.trans htt))
    rw [List.length_erase_of_mem hte,List.length_erase_of_mem hat,htl]; omega
  have he := h.sum_inj _ _ hsr htr (by rw [gs_erase _ b hse,gs_erase _ b hte,gs_erase _ a has,gs_erase _ a hat,hgs])
  apply sub_ext h.basis_nodup hss htt
  intro x
  by_cases hxa : x=a
  · subst x; simp [has,hat]
  · by_cases hxb : x=b
    · subst x; simp [hbs,hbt]
    · rw [← List.mem_erase_of_ne hxa,← List.mem_erase_of_ne hxb,he,List.mem_erase_of_ne hxb,List.mem_erase_of_ne hxa]

def secondFiber (A : List G) (r : Nat) (y : G) : List (List G) :=
  (choices A (r+2)).filter (fun s => decide (gs s=y))

theorem second_mem {A : List G} {r : Nat} {s : List G} {y : G} :
    s∈secondFiber A r y ↔ s∈choices A (r+2) ∧ gs s=y := by simp [secondFiber,List.mem_filter]

theorem second_pair {A : List G} {r : Nat} (h : PerfectExact A r) (y : G) (s t : List G)
    (hs : s∈secondFiber A r y) (ht : t∈secondFiber A r y) (hne : s≠t) : inter s t≤1 := by
  obtain ⟨hs',hys⟩ := second_mem.mp hs
  obtain ⟨ht',hyt⟩ := second_mem.mp ht
  have hn := (choice_sub _ _ _ hs').nodup h.basis_nodup
  let I := s.filter (fun x => decide (x∈t))
  have hI : I.Nodup := List.filter_sublist.nodup hn
  change (I.length:Int)≤1
  cases he : I with
  | nil => simp
  | cons a xs =>
    cases xs with
    | nil => simp
    | cons b ys =>
      have ha : a∈I := by simp [he]
      have hb : b∈I := by simp [he]
      have hab : b≠a := by
        intro hab; subst b
        rw [he] at hI
        exact (List.nodup_cons.mp hI).1 (by simp)
      obtain ⟨has,hat⟩ := List.mem_filter.mp ha
      obtain ⟨hbs,hbt⟩ := List.mem_filter.mp hb
      exact False.elim (hne (two_cancel h s t hs' ht' (hys.trans hyt.symm) a b has (of_decide_eq_true hat) hbs (of_decide_eq_true hbt) hab))

-- Total second-fibre size at the boundary, derived from Pascal coefficients.
theorem second_total_boundary {A : List G} {r : Nat} (h : PerfectExact A r)
    (hm : A.length=(r+1)*(r+2)-1) :
    ls h.carrier (fun y => ((secondFiber A r y).length:Int)) = (r:Int)*((r:Int)+1)*(h.carrier.length:Int) := by
  have hm1 : A.length=(r+1)*(r+1)+r := by
    have he : (r+1)*(r+2)=(r+1)*(r+1)+r+1 := by grind
    omega
  have hf := fibre_count (choices A (r+2)) h.carrier gs h.carrier_nodup (fun s hs => h.carrier_all (gs s))
  change ls h.carrier (fun y => ((secondFiber A r y).length:Int)) = _ at hf
  rw [hf,choice_count]
  have h1 := super_total h hm1
  have h2 := fibre_count (choices A (r+1)) h.carrier gs h.carrier_nodup (fun s hs => h.carrier_all (gs s))
  change ls h.carrier (fun y => ((superFiber A r y).length:Int)) = _ at h2
  rw [choice_count,h1] at h2
  have hstep := choose_step A.length (r+1) (by
    rw [hm1]
    have hp : 0 < (r+1)*(r+1) := Nat.mul_pos (by omega) (by omega)
    omega)
  have hd : A.length-(r+1)=r*(r+2) := by
    have he : (r+1)*(r+1)+r = r*(r+2)+(r+1) := by grind
    omega
  rw [hd,← h2] at hstep
  simp [Int.natCast_add,Int.natCast_mul] at hstep
  have he : ((r:Int)+2)*(choose A.length (r+2)-(r:Int)*((r:Int)+1)*(h.carrier.length:Int))=0 := by
    have hpoly : ∀ a b c : Int, (a+2)*b=a*(a+2)*((a+1)*c) → (a+2)*(b-a*(a+1)*c)=0 := by intro a b c hh; grind
    exact hpoly (r:Int) _ _ hstep
  have hz : (r:Int)+2≠0 := by omega
  have hh := (Int.mul_eq_zero.mp he).resolve_left hz
  omega

theorem second_large_boundary {A : List G} {r : Nat} (h : PerfectExact A r)
    (hm : A.length=(r+1)*(r+2)-1) : ∃ y : G, r*(r+1)≤(secondFiber A r y).length := by
  by_cases hn : ∃ y : G, r*(r+1)≤(secondFiber A r y).length
  · exact hn
  · exfalso
    have hbound : ∀ y : G, (secondFiber A r y).length<r*(r+1) := by
      intro y; exact Nat.lt_of_not_ge (fun hh => hn ⟨y,hh⟩)
    have he := ls_le h.carrier (fun y => ((secondFiber A r y).length:Int)) (fun _ => (r:Int)*((r:Int)+1)-1) (by
      intro y hy
      have h' := hbound y
      have he : ((secondFiber A r y).length:Int) < ((r*(r+1):Nat):Int) := by omega
      simp [Int.natCast_mul,Int.natCast_add] at he
      omega)
    rw [second_total_boundary h hm,ls_const] at he
    have hnpos : 0<(h.carrier.length:Int) := by
      have := List.length_pos_of_mem (h.carrier_all 0); omega
    have hpoly : ∀ a b : Int, a*b - b = b*(a-1) := by intro a b; grind
    rw [← hpoly] at he
    omega

-- Main theorem: no torsion or incidence premise is assumed. The literal
-- finite abelian group and bijective exact-subset-sum model is Agent14's.
theorem perfect_boundary_impossible {A : List G} {r : Nat} (h : PerfectExact A r)
    (hr : 2≤r) (hm : A.length=(r+1)*(r+2)-1) : False := by
  obtain ⟨y,hy⟩ := second_large_boundary h hm
  let F := (secondFiber A r y).take (r*(r+1))
  have hsub : F.Sublist (secondFiber A r y) := List.take_sublist _ _
  have hFn : F.Nodup := hsub.nodup (List.filter_sublist.nodup (choice_nodup A (r+2) h.basis_nodup))
  have hK : F.length=r*(r+1) := by simp [F,List.length_take,Nat.min_eq_left hy]
  have hm1 : A.length=(r+1)*(r+1)+r := by
    have he : (r+1)*(r+2)=(r+1)*(r+1)+r+1 := by grind
    omega
  exact net_obstruction A F r y hr h.basis_nodup
    (fun s hs => choice_sub _ _ _ (second_mem.mp (hsub.subset hs)).1) hFn
    (fun s hs => choice_len _ _ _ (second_mem.mp (hsub.subset hs)).1)
    (fun s t hs ht hne => second_pair h y s t (hsub.subset hs) (hsub.subset ht) hne)
    hm hK (smul_inj_saturated h hm1)
    (fun s hs => (second_mem.mp (hsub.subset hs)).2)

#print axioms highLow
#print axioms spokes_flat_perm_low
#print axioms net_obstruction
#print axioms second_pair
#print axioms second_total_boundary
#print axioms perfect_boundary_impossible

end Group
end Sniper.Agent93
