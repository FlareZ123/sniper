import TangMasks70
set_option linter.unusedSimpArgs false
namespace Tang70

/-! Prefix sensitivity using only the sum over insertions of a new minimum.
Reversal of binary words corresponds to reversing and complementing the actual
permutation. Thus both singleton hypotheses below follow from the same scalar
shuffle condition on the original permutation function. -/

def SingletonS (f : Val) (L : Nat) : Prop :=
  ∃ c : Int, ∀ r : Bits, r.length=L-1 →
    ((List.range (L+1)).map (fun j=>f (blockDesc r [] j))).sum=c

def PrefixDep (f : Val) (L m : Nat) : Prop :=
  ∀ u v : Bits, u.length=L → v.length=L → u.take m=v.take m → f u=f v

def ConstantAt (f : Val) (L : Nat) : Prop :=
  ∀ u v : Bits, u.length=L → v.length=L → f u=f v

def reverseVal (f : Val) : Val := fun s=>f s.reverse

-- The earlier block lemma does not need the free small bits to be nonempty.
theorem singleton_first_interior (p z : Bits) (j : Nat) (hj : j<p.length+1) :
    blockDesc (p++z) [] j = blockDesc p [] j++z := by
  unfold blockDesc
  by_cases hj0 : j=0
  · simp [hj0,List.append_assoc,List.cons_append]
  · have hnot : j≠p.length+1 := by omega
    have hnot' : j≠(p++z).length+1 := by simp; omega
    simp only [hj0,ite_false,hnot,hnot']
    rw [List.take_append_of_le_length (by omega : j-1≤p.length),List.drop_append_of_le_length (by omega : j≤p.length)]
    simp [List.append_assoc,List.cons_append]

-- If the insertion occurs in the first m letters, their first m comparisons
-- depend only on the first m-1 old comparisons, not on the m-th one.
theorem singleton_prefix_early (L m j : Nat) (r : Bits) (hr : r.length=L-1)
    (hm : 0<m) (hmL : m<L) (hj : j≤m) :
    (blockDesc r [] j).take m =
      if j=m then r.take (m-1)++[true] else blockDesc (r.take (m-1)) [] j := by
  let p:=r.take (m-1)
  let z:=r.drop (m-1)
  have he : p++z=r := List.take_append_drop _ _
  have hp : p.length=m-1 := by simp [p,hr]; omega
  have hz : z≠[] := by intro h; have hl := congrArg List.length h; simp [z,hr] at hl; omega
  by_cases h : j=m
  · rw [ite_eq_left h,h,← he,show m=p.length+1 by omega,block_first_boundary p z [] hz]
    have h' : (p++true::([] : Bits)).length=p.length+1 := by simp
    rw [take_exact_append _ _ _ h']; simp [he,p,hp]
  · rw [ite_eq_right h]
    conv => lhs; arg 2; arg 1; rw [← he]
    rw [singleton_first_interior p z j (by omega)]
    have hh : (blockDesc p [] j).length=m := by rw [block_length _ _ _ (by omega)]; simp; omega
    rw [take_exact_append _ _ _ hh]

-- A later insertion leaves the first m comparisons unaltered.
theorem singleton_prefix_late (L m j : Nat) (r : Bits) (hr : r.length=L-1)
    (hmL : m<L) (hj : m<j) (hjL : j≤L) :
    (blockDesc r [] j).take m=r.take m := by
  unfold blockDesc
  have hj0 : j≠0 := by omega
  simp only [hj0,ite_false]
  by_cases h : j=r.length+1
  · rw [ite_eq_left h,List.take_append_of_le_length (by omega)]
  · rw [ite_eq_right h,List.take_append_of_le_length (by simp [hr]; omega),List.take_take,Nat.min_eq_left (by omega)]

theorem sum_constant_range (n : Nat) (c : Int) :
    ((List.range n).map (fun _=>c)).sum=(n:Int)*c := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ,List.map_append,List.sum_append,ih]
    simp [Int.add_mul]

-- Singleton shuffle sum equality lowers prefix dependence by one comparison.
theorem prefix_step {f : Val} {L m : Nat} (hs : SingletonS f L)
    (hd : PrefixDep f L m) (hm : 0<m) (hmL : m<L) : PrefixDep f L (m-1) := by
  intro u v hu hv huv
  let r:=u.take (L-1)
  let s:=v.take (L-1)
  have hr : r.length=L-1 := by simp [r,hu]
  have hsl : s.length=L-1 := by simp [s,hv]
  have hrp : r.take (m-1)=s.take (m-1) := by simp [r,s,List.take_take,Nat.min_eq_left (by omega : m-1≤L-1),huv]
  have hru : r.take m=u.take m := by simp [r,List.take_take,Nat.min_eq_left (by omega : m≤L-1)]
  have hsv : s.take m=v.take m := by simp [s,List.take_take,Nat.min_eq_left (by omega : m≤L-1)]
  have hlr : ∀ j, j≤L → (blockDesc r [] j).length=L := by
    intro j hj; rw [block_length _ _ _ (by omega)]; simp; omega
  have hls : ∀ j, j≤L → (blockDesc s [] j).length=L := by
    intro j hj; rw [block_length _ _ _ (by omega)]; simp; omega
  have he : ((List.range (m+1)).map (fun j=>f (blockDesc r [] j))).sum=
      ((List.range (m+1)).map (fun j=>f (blockDesc s [] j))).sum := by
    apply sum_map_congr; intro j hj
    have hj' : j≤m := by have := List.mem_range.mp hj; omega
    apply hd _ _ (hlr j (by omega)) (hls j (by omega))
    rw [singleton_prefix_early L m j r hr hm hmL hj',singleton_prefix_early L m j s hsl hm hmL hj',hrp]
  have hul : ((List.range (L-m)).map (fun j=>f (blockDesc r [] (m+1+j)))).sum=(L-m : Nat)* (f u) := by
    rw [sum_map_congr _ _ (fun _=>f u) (by
      intro j hj
      have hj' := List.mem_range.mp hj
      apply hd _ _ (hlr _ (by omega)) hu
      rw [singleton_prefix_late L m (m+1+j) r hr hmL (by omega) (by omega),hru])]
    exact sum_constant_range _ _
  have hvl : ((List.range (L-m)).map (fun j=>f (blockDesc s [] (m+1+j)))).sum=(L-m : Nat)* (f v) := by
    rw [sum_map_congr _ _ (fun _=>f v) (by
      intro j hj
      have hj' := List.mem_range.mp hj
      apply hd _ _ (hls _ (by omega)) hv
      rw [singleton_prefix_late L m (m+1+j) s hsl hmL (by omega) (by omega),hsv])]
    exact sum_constant_range _ _
  obtain ⟨c,hc⟩ := hs
  have h := hc r hr
  have h' := hc s hsl
  have hsize : L+1=m+1+(L-m) := by omega
  rw [hsize,List.range_add,List.map_append,List.sum_append,List.map_map,he] at h
  rw [hsize,List.range_add,List.map_append,List.sum_append,List.map_map] at h'
  change _ + ((List.range (L-m)).map (fun j=>f (blockDesc r [] (m+1+j)))).sum=c at h
  change _ + ((List.range (L-m)).map (fun j=>f (blockDesc s [] (m+1+j)))).sum=c at h'
  rw [hul] at h; rw [hvl] at h'
  have hmul : ((L-m:Nat):Int)*(f u-f v)=0 := by rw [Int.mul_sub]; omega
  have hpos : ((L-m:Nat):Int)≠0 := by omega
  have hz := (Int.mul_eq_zero.mp hmul).resolve_left hpos
  omega

theorem prefix_reduce {f : Val} {L m : Nat} (hs : SingletonS f L)
    (hd : PrefixDep f L m) (hmL : m<L) : ConstantAt f L := by
  induction m with
  | zero => intro u v hu hv; exact hd u v hu hv rfl
  | succ m ih =>
    have he := prefix_step hs hd (by omega : 0<m+1) hmL
    exact ih he (by omega)

theorem endpoint_zero_prefix {f : Val} {N : Nat}
    (h : ∀ u : Bits, u.length=N → A f u=0) : PrefixDep f (N+1) N := by
  intro u v hu hv huv
  have hlen : (u.take N).length=N := by simp [hu]
  have hdu : (u.drop N).length=1 := by simp [hu]
  have hdv : (v.drop N).length=1 := by simp [hv]
  obtain ⟨b,hb⟩ : ∃ b, u.drop N=[b] := by
    cases he : u.drop N with
    | nil => simp [he] at hdu
    | cons b l =>
      have hl : l=[] := by simpa [he] using hdu
      exact ⟨b,by simp [hl]⟩
  obtain ⟨d,hd⟩ : ∃ d, v.drop N=[d] := by
    cases he : v.drop N with
    | nil => simp [he] at hdv
    | cons d l =>
      have hl : l=[] := by simpa [he] using hdv
      exact ⟨d,by simp [hl]⟩
  have heu : u.take N++[b]=u := by rw [← hb,List.take_append_drop]
  have hev : u.take N++[d]=v := by rw [huv,← hd,List.take_append_drop]
  have hz := h (u.take N) hlen
  rw [← heu,← hev]
  unfold A at hz
  cases b <;> cases d <;> omega

theorem B_zero_reverse_A_zero {f : Val} {N : Nat}
    (h : ∀ v : Bits, v.length=N → B f v=0) :
    ∀ u : Bits, u.length=N → A (reverseVal f) u=0 := by
  intro u hu
  have h' := h u.reverse (by simpa using hu)
  simpa [A,B,reverseVal,List.reverse_append] using h'

theorem reverse_constant {f : Val} {L : Nat} (h : ConstantAt (reverseVal f) L) : ConstantAt f L := by
  intro u v hu hv
  have h' := h u.reverse v.reverse (by simpa using hu) (by simpa using hv)
  simpa [reverseVal] using h'

-- Final descent-word rigidity: all finite lengths, literal masks, no nonzero
-- endpoint hypothesis. The only premises are scalar shuffle moment invariance.
theorem descent_moment_rigidity {f : Val} {N : Nat} (hN : 2≤N)
    (hs : MaskS f N) (hc : MaskC f N)
    (hs' : MaskS (complement f) N) (hc' : MaskC (complement f) N)
    (h1 : SingletonS f (N+1)) (h1r : SingletonS (reverseVal f) (N+1)) :
    ConstantAt f (N+1) := by
  by_cases ha : ∃ u : Bits,u.length=N ∧ A f u≠0
  · by_cases hb : ∃ v : Bits,v.length=N ∧ B f v≠0
    · exact False.elim (mask_endpoint_obstruction hN hs hc hs' hc' ha hb)
    · have hB : ∀ v : Bits,v.length=N → B f v=0 := by
        intro v hv; by_cases hz : B f v=0; exact hz; exact False.elim (hb ⟨v,hv,hz⟩)
      exact reverse_constant (prefix_reduce h1r (endpoint_zero_prefix (B_zero_reverse_A_zero hB)) (by omega))
  · have hA : ∀ u : Bits,u.length=N → A f u=0 := by
      intro u hu; by_cases hz : A f u=0; exact hz; exact False.elim (ha ⟨u,hu,hz⟩)
    exact prefix_reduce h1 (endpoint_zero_prefix hA) (by omega)

#print axioms descent_moment_rigidity
end Tang70
