import Std

namespace StrictThreshold91

def low (t : Rat) (l : List Rat) : List Rat := l.filter (fun a => decide (a < t))
def high (t : Rat) (l : List Rat) : List Rat := l.filter (fun a => decide (t <= a))
def tailMass (t : Rat) (l : List Rat) (R : Rat) : Rat := (low t l).sum + R

def sums : List Rat -> List Rat
  | [] => [0]
  | a :: l => sums l ++ (sums l).map (fun x => a + x)

def hull (l : List Rat) (R z : Rat) : Prop :=
  Exists (fun x => x ∈ sums l /\ 0 <= z - x /\ z - x <= R)

def descending (l : List Rat) : Prop := List.Pairwise (fun a b => b <= a) l

def nonneg (l : List Rat) : Prop := forall x, x ∈ l -> 0 <= x

def slow (l : List Rat) (R : Rat) : Prop :=
  match l with
  | [] => True
  | a :: l => a <= l.sum + R /\ slow l R

theorem mass_partition (t : Rat) (l : List Rat) :
    (low t l).sum + (high t l).sum = l.sum := by
  induction l with
  | nil => simp [low, high]; grind
  | cons a l ih =>
    by_cases h : a < t
    . have h' : Not (t <= a) := by grind
      simp [low, high, h, h'] at *
      grind
    . have h' : t <= a := by grind
      simp [low, high, h, h'] at *
      grind

theorem low_append (t : Rat) (l m : List Rat) :
    low t (l ++ m) = low t l ++ low t m := by
  simp [low, List.filter_append]

theorem tail_merge (t R S : Rat) (l m : List Rat) :
    tailMass t (l ++ m) (R+S) = tailMass t l R + tailMass t m S := by
  simp [tailMass, low_append, List.sum_append]
  grind

theorem low_mem (t x : Rat) (l : List Rat) :
    x ∈ low t l <-> x ∈ l /\ x < t := by
  simp [low, List.mem_filter]

theorem high_mem (t x : Rat) (l : List Rat) :
    x ∈ high t l <-> x ∈ l /\ t <= x := by
  simp [high, List.mem_filter]

theorem sum_nonneg (l : List Rat) (h : nonneg l) : 0 <= l.sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp [List.sum_cons]
    grind

theorem sum_lower (l : List Rat) (t : Rat) (h : forall x, x ∈ l -> t <= x) :
    (l.length : Rat) * t <= l.sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp [List.sum_cons, Rat.natCast_add]
    grind

theorem threshold_count (t : Rat) (l : List Rat) (hn : nonneg l) :
    ((high t l).length : Rat) * t <= l.sum := by
  have h := sum_lower (high t l) t (fun x hx => ((high_mem t x l).mp hx).2)
  have h0 := sum_nonneg (low t l) (fun x hx => hn x ((low_mem t x l).mp hx).1)
  have hm := mass_partition t l
  grind

theorem low_sum_le (t : Rat) (l : List Rat) (hn : nonneg l) : (low t l).sum <= l.sum := by
  have h0 := sum_nonneg (high t l) (fun x hx => hn x ((high_mem t x l).mp hx).1)
  have hm := mass_partition t l
  grind

theorem low_of_all_lt (t : Rat) (l : List Rat) (h : forall x, x ∈ l -> x < t) :
    low t l = l := by
  apply List.filter_eq_self.mpr
  intro x hx
  simp [h x hx]

theorem low_cons_ge (t a : Rat) (l : List Rat) (h : t <= a) : low t (a :: l) = low t l := by
  simp [low, show Not (a < t) by grind]

theorem strict_tail_equiv_slow (l : List Rat) (R : Rat) (hn : nonneg l) (hd : descending l) :
    slow l R <-> (forall t, t ∈ l -> t <= tailMass t l R) := by
  induction l with
  | nil => simp [slow]
  | cons a l ih =>
    have hn' : nonneg l := fun x hx => hn x (by simp [hx])
    have hd' := List.pairwise_cons.mp hd
    constructor
    . intro hs t ht
      rcases List.mem_cons.mp ht with hta | htl
      . subst t
        by_cases hm : a ∈ l
        . have h := (ih hn' hd'.2).mp hs.2 a hm
          simpa [tailMass, low_cons_ge a a l (by grind)] using h
        . have hall : forall x, x ∈ l -> x < a := by
            intro x hx
            have h := hd'.1 x hx
            have hh : Not (x = a) := by intro he; exact hm (he ▸ hx)
            grind
          simpa [tailMass, low_cons_ge a a l (by grind), low_of_all_lt a l hall] using hs.1
      . have h := (ih hn' hd'.2).mp hs.2 t htl
        simpa [tailMass, low_cons_ge t a l (hd'.1 t htl)] using h
    . intro h
      have ha := h a (by simp)
      have hb := low_sum_le a l hn'
      rw [tailMass, low_cons_ge a a l (by grind)] at ha
      constructor
      . grind
      . apply (ih hn' hd'.2).mpr
        intro t ht
        have hh := h t (by simp [ht])
        simpa [tailMass, low_cons_ge t a l (hd'.1 t ht)] using hh

theorem sum_range (l : List Rat) (hn : nonneg l) (s : Rat) (hs : s ∈ sums l) :
    0 <= s /\ s <= l.sum := by
  induction l generalizing s with
  | nil => simp [sums] at hs; subst s; decide
  | cons a l ih =>
    have ha := hn a (by simp)
    have hn' : nonneg l := fun x hx => hn x (by simp [hx])
    simp only [sums, List.mem_append, List.mem_map] at hs
    rcases hs with hs | ⟨x, hx, rfl⟩
    . have h := ih hn' s hs
      simp [List.sum_cons]
      grind
    . have h := ih hn' x hx
      simp [List.sum_cons]
      grind

theorem hull_full_of_slow (l : List Rat) (R : Rat) (hn : nonneg l) (_hR : 0 <= R) (hs : slow l R)
    (z : Rat) (hz0 : 0 <= z) (hz1 : z <= l.sum+R) : hull l R z := by
  induction l generalizing z with
  | nil => refine ⟨0, by simp [sums], ?_, ?_⟩ <;> simp [List.sum_nil] at hz1 <;> grind
  | cons a l ih =>
    have ha := hn a (by simp)
    have hn' : nonneg l := fun x hx => hn x (by simp [hx])
    by_cases h : z <= l.sum+R
    . obtain ⟨x,hx,h0,h1⟩ := ih hn' hs.2 z hz0 h
      exact ⟨x, by simp [sums,hx],h0,h1⟩
    . have hza : 0 <= z-a := by have := hs.1; grind
      have hzb : z-a <= l.sum+R := by simp [List.sum_cons] at hz1; grind
      obtain ⟨x,hx,h0,h1⟩ := ih hn' hs.2 (z-a) hza hzb
      refine ⟨a+x, ?_, ?_, ?_⟩
      . simp [sums, List.mem_map]; exact Or.inr ⟨x,hx,rfl⟩
      . grind
      . grind

-- A threshold gap in any positive list excludes every point in the gap,
-- not merely a selected prefix hull. Multiplicities are retained.
theorem sum_threshold_dichotomy (l : List Rat) (t : Rat) (hn : nonneg l) (s : Rat)
    (hs : s ∈ sums l) : t <= s \/ s <= (low t l).sum := by
  induction l generalizing s with
  | nil => simp [sums] at hs; subst s; exact Or.inr (by simp [low])
  | cons a l ih =>
    have ha := hn a (by simp)
    have hn' : nonneg l := fun x hx => hn x (by simp [hx])
    simp only [sums, List.mem_append, List.mem_map] at hs
    rcases hs with hs | ⟨x, hx, rfl⟩
    . rcases ih hn' s hs with h | h
      . exact Or.inl h
      . apply Or.inr
        by_cases ht : a < t
        <;> simp [low, ht] at *
        <;> grind
    . by_cases ht : t <= a
      . have h := (sum_range l hn' x hx).1
        exact Or.inl (by grind)
      . rcases ih hn' x hx with h | h
        . exact Or.inl (by grind)
        . have ht' : a < t := by grind
          apply Or.inr
          simp [low, ht'] at *
          grind

theorem threshold_hole (l : List Rat) (R t z : Rat) (hn : nonneg l)
    (hz : tailMass t l R < z) (hzt : z < t) : Not (hull l R z) := by
  intro h
  obtain ⟨x,hx,h0,h1⟩ := h
  rcases sum_threshold_dichotomy l t hn x hx with hh | hh
  . grind
  . unfold tailMass at hz
    grind

theorem atom_le_total (l : List Rat) (hn : nonneg l) (t : Rat) (ht : t ∈ l) :
    t <= l.sum := by
  induction l with
  | nil => simp at ht
  | cons a l ih =>
    have hnn : nonneg l := fun x hx => hn x (by simp [hx])
    have hsum := sum_nonneg l hnn
    have hna := hn a (by simp)
    rcases List.mem_cons.mp ht with rfl | htl
    . simp [List.sum_cons]; grind
    . have h' := ih hnn htl
      simp [List.sum_cons]; grind

-- Exact finite equivalence (not just sufficiency) for a list plus [0,R].
theorem full_iff_threshold (l : List Rat) (R : Rat) (hn : nonneg l)
    (hd : descending l) (hR : 0 <= R) :
    (forall z, 0 <= z -> z <= l.sum+R -> hull l R z) <->
    (forall t, t ∈ l -> t <= tailMass t l R) := by
  constructor
  . intro hf t ht
    by_cases h : t <= tailMass t l R
    . exact h
    . exfalso
      have ht' : tailMass t l R < t := by grind
      have h0 := sum_nonneg (low t l) (fun x hx => hn x ((low_mem t x l).mp hx).1)
      have ha := hn t ht
      have htotal := atom_le_total l hn t ht
      let z := (tailMass t l R+t)/2
      have hz0 : 0 <= z := by unfold z tailMass; grind
      have hz1 : z <= l.sum+R := by unfold z; grind
      have hzl : tailMass t l R < z := by unfold z; grind
      have hzt : z < t := by unfold z; grind
      exact threshold_hole l R t z hn hzl hzt (hf z hz0 hz1)
  . intro h z hz0 hz1
    exact hull_full_of_slow l R hn hR ((strict_tail_equiv_slow l R hn hd).mpr h) z hz0 hz1

-- Every binary subsum has a large-atom part in a list of exactly 2^N
-- choices and a small-atom part bounded by the strict tail mass.
theorem sums_length (l : List Rat) : (sums l).length = 2^l.length := by
  induction l with
  | nil => decide
  | cons a l ih => simp [sums, ih, Nat.pow_succ]; omega

theorem sums_partition (t : Rat) (l : List Rat) (s : Rat) (hs : s ∈ sums l) :
    Exists (fun x => x ∈ sums (high t l) /\ Exists (fun y => y ∈ sums (low t l) /\ s = x+y)) := by
  induction l generalizing s with
  | nil => simp [sums] at hs; subst s; exact ⟨0, by simp [high,sums], 0, by simp [low,sums], by grind⟩
  | cons a l ih =>
    simp only [sums, List.mem_append, List.mem_map] at hs
    by_cases h : a < t
    . have h' : Not (t <= a) := by grind
      have hl : low t (a::l) = a::low t l := by simp [low,h]
      have hh : high t (a::l) = high t l := by simp [high,h']
      rw [hl,hh]
      rcases hs with hs | ⟨w,hw,rfl⟩
      . obtain ⟨x,hx,y,hy,he⟩ := ih s hs
        exact ⟨x,hx,y,by simp [sums,hy],he⟩
      . obtain ⟨x,hx,y,hy,he⟩ := ih w hw
        refine ⟨x,hx,a+y,?_,?_⟩
        . simp [sums,List.mem_map]; exact Or.inr ⟨y,hy,rfl⟩
        . grind
    . have h' : t <= a := by grind
      have hl : low t (a::l) = low t l := by simp [low,h]
      have hh : high t (a::l) = a::high t l := by simp [high,h']
      rw [hl,hh]
      rcases hs with hs | ⟨w,hw,rfl⟩
      . obtain ⟨x,hx,y,hy,he⟩ := ih s hs
        exact ⟨x,by simp [sums,hx],y,hy,he⟩
      . obtain ⟨x,hx,y,hy,he⟩ := ih w hw
        refine ⟨a+x,?_,y,hy,?_⟩
        . simp [sums,List.mem_map]; exact Or.inr ⟨x,hx,rfl⟩
        . grind

theorem threshold_cover (l : List Rat) (t R z : Rat) (hn : nonneg l) (hz : hull l R z) :
    Exists (fun x => x ∈ sums (high t l) /\ 0 <= z-x /\ z-x <= tailMass t l R) := by
  obtain ⟨s,hs,h0,h1⟩ := hz
  obtain ⟨x,hx,y,hy,he⟩ := sums_partition t l s hs
  have hy' := sum_range (low t l) (fun v hv => hn v ((low_mem t v l).mp hv).1) y hy
  refine ⟨x,hx,?_,?_⟩
  . grind
  . unfold tailMass; grind

end StrictThreshold91

#print axioms StrictThreshold91.mass_partition
#print axioms StrictThreshold91.tail_merge
#print axioms StrictThreshold91.threshold_count
#print axioms StrictThreshold91.strict_tail_equiv_slow
#print axioms StrictThreshold91.sum_threshold_dichotomy
#print axioms StrictThreshold91.full_iff_threshold
#print axioms StrictThreshold91.sums_length
#print axioms StrictThreshold91.sums_partition
#print axioms StrictThreshold91.threshold_cover
