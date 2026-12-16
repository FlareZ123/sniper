import TangBlocks70
set_option linter.unusedSimpArgs false
namespace Tang70

/-! True tags denote the smaller alphabet. The model enumerates every possible
interleaving by its unique binary placement mask. `render` computes the descent
word by consuming the internal comparison bit of each departing letter. -/

def masks : Nat → Nat → List Bits
| 0, b => [zeros b]
| a+1, 0 => [ones (a+1)]
| a+1, b+1 => (masks a (b+1)).map (true::·) ++ (masks (a+1) b).map (false::·)
termination_by a b => a+b

def render : Bits → Bits → Bits → Bits
| [], _, _ => []
| [_], _, _ => []
| true::true::m, r, s => s.headD false :: render (true::m) r s.tail
| true::false::m, r, s => false :: render (false::m) r s.tail
| false::true::m, r, s => true :: render (true::m) r.tail s
| false::false::m, r, s => r.headD false :: render (false::m) r.tail s

def separated : Bits → Bool
| [] => false
| [_] => false
| true::false::m => m.contains true
| _::b::m => separated (b::m)

theorem masks_counts (a b : Nat) (m : Bits) (hm : m∈masks a b) : m.count true=a ∧ m.count false=b := by
  cases a with
  | zero => simp [masks,zeros] at hm; subst m; simp [List.count_replicate]
  | succ a =>
    cases b with
    | zero => simp [masks,ones] at hm; subst m; simp [List.count_replicate]
    | succ b =>
      rw [masks,List.mem_append,List.mem_map,List.mem_map] at hm
      rcases hm with ⟨l,hl,rfl⟩ | ⟨l,hl,rfl⟩
      · have h := masks_counts a (b+1) l hl
        simp [List.count_cons,h]
      · have h := masks_counts (a+1) b l hl
        simp [List.count_cons,h]
termination_by a+b

theorem all_false_of_not_contains (m : Bits) (h : m.contains true=false) : m=zeros m.length := by
  induction m with
  | nil => rfl
  | cons b m ih =>
    cases b <;> simp [List.contains_cons] at h
    rw [ih (by simpa using h)]; simp [zeros,List.replicate_succ]

theorem count_true_pos_of_contains (m : Bits) (h : m.contains true=true) : 0<m.count true := by
  have he : true∈m := by simpa using h
  have hh : m.count true ≠ 0 := by intro hz; exact (List.count_eq_zero.mp hz) he
  omega

theorem delta_render_split (m r : Bits) (g : Val) (h : separated m=true) :
    delta (m.count true-1) (fun s=>g (render m r s))=0 := by
  cases m with
  | nil => simp [separated] at h
  | cons a m =>
    cases m with
    | nil => cases a <;> simp [separated] at h
    | cons b m =>
      cases a <;> cases b
      · simp only [separated] at h
        simp only [render]
        rw [show (false::false::m).count true=(false::m).count true by simp [List.count_cons]]
        exact delta_render_split (false::m) r.tail (fun x=>g (r.headD false::x)) h
      · simp only [separated] at h
        simp only [render]
        rw [show (false::true::m).count true=(true::m).count true by simp [List.count_cons]]
        exact delta_render_split (true::m) r.tail (fun x=>g (true::x)) h
      · simp only [separated] at h
        have hp := count_true_pos_of_contains m h
        have hn : (true::false::m).count true-1=(m.count true-1)+1 := by simp [List.count_cons]; omega
        rw [hn]; simp [delta,render]
      · simp only [separated] at h
        have hn : (true::true::m).count true-1=((true::m).count true-1)+1 := by simp [List.count_cons]
        rw [hn]; simp only [delta,render,List.headD_cons,List.tail_cons]
        rw [delta_render_split (true::m) r (fun x=>g (false::x)) h,
            delta_render_split (true::m) r (fun x=>g (true::x)) h]
        rfl
termination_by m.length

theorem shape_start_true (m : Bits) (h : separated (true::m)=false) :
    ∃ a b, true::m = ones (a+1) ++ zeros b := by
  cases m with
  | nil => exact ⟨0,0,rfl⟩
  | cons b m =>
    cases b
    · have h' : m.contains true=false := by simpa [separated] using h
      have he := all_false_of_not_contains m h'
      refine ⟨0,m.length+1,?_⟩
      conv => lhs; rw [he]
      simp [ones,zeros,List.replicate_succ]
    · have h' : separated (true::m)=false := by simpa [separated] using h
      obtain ⟨a,b,ha⟩ := shape_start_true m h'
      refine ⟨a+1,b,?_⟩
      conv => lhs; arg 2; rw [ha]
      rfl
termination_by m.length

theorem first_good_mask (a b : Nat) (m : Bits) (hm : m∈masks a b)
    (hs : separated (true::m)=false) : m=ones a++zeros b := by
  obtain ⟨i,j,h⟩ := shape_start_true m hs
  have h' : m=ones i++zeros j := by simpa [ones,List.replicate_succ] using h
  have hc := masks_counts a b m hm
  rw [h'] at hc
  simp [ones,zeros,List.count_append,List.count_replicate] at hc
  rw [← hc.1,← hc.2]; exact h'

theorem sum_zero_on_masks (a b : Nat) (g : Bits → Int)
    (h : ∀ m∈masks a b,g m=0) : ((masks a b).map g).sum=0 := by
  generalize masks a b = l at *
  induction l with
  | nil => rfl
  | cons m l ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [h m (by simp),ih (fun m hm=>h m (by simp [hm]))]
    rfl

theorem canonical_mem (a b : Nat) : ones a++zeros b ∈ masks a b := by
  cases a with
  | zero => simp [masks,ones]
  | succ a =>
    cases b with
    | zero => simp [masks,zeros]
    | succ b =>
      rw [masks,List.mem_append]
      left
      rw [List.mem_map]
      refine ⟨ones a++zeros (b+1),canonical_mem a (b+1),?_⟩
      simp [ones,List.replicate_succ]
termination_by a+b

theorem sum_one_canonical (a b : Nat) (g : Bits→Int)
    (h : ∀ m∈masks a b,m≠ones a++zeros b → g m=0) :
    ((masks a b).map g).sum=g (ones a++zeros b) := by
  cases a with
  | zero => simp [masks,ones]
  | succ a =>
    cases b with
    | zero => simp [masks,zeros]
    | succ b =>
      rw [masks,List.map_append,List.sum_append,List.map_map,List.map_map]
      have hfirst : ((masks a (b+1)).map (g∘(true::·))).sum=g (ones (a+1)++zeros (b+1)) := by
        rw [sum_one_canonical a (b+1) (g∘(true::·))]
        · rfl
        · intro m hm hn
          apply h (true::m)
          · rw [masks,List.mem_append]; exact Or.inl (List.mem_map.mpr ⟨m,hm,rfl⟩)
          · simpa [ones,List.replicate_succ] using hn
      have hlast : ((masks (a+1) b).map (g∘(false::·))).sum=0 := by
        apply sum_zero_on_masks
        intro m hm
        apply h (false::m)
        · rw [masks,List.mem_append]; exact Or.inr (List.mem_map.mpr ⟨m,hm,rfl⟩)
        · simp [ones,List.replicate_succ]
      rw [hfirst,hlast]; simp
termination_by a+b

-- The exact collapse to contiguous blocks; no reliance on a finite census.
theorem sum_contiguous (a b : Nat) (ha : 0<a) (g : Bits→Int)
    (hz : ∀ m∈masks a b,separated m=true → g m=0) :
    ((masks a b).map g).sum =
      ((List.range (b+1)).map (fun j=>g (zeros j++ones a++zeros (b-j)))).sum := by
  cases a with
  | zero => omega
  | succ a =>
    induction b generalizing g with
    | zero => simp [masks,zeros]
    | succ b ih =>
      rw [masks,List.map_append,List.sum_append,List.map_map,List.map_map]
      have hfirst : ((masks a (b+1)).map (g∘(true::·))).sum=g (ones (a+1)++zeros (b+1)) := by
        rw [sum_one_canonical a (b+1) (g∘(true::·))]
        · rfl
        · intro m hm hn
          apply hz (true::m)
          · rw [masks,List.mem_append]; exact Or.inl (List.mem_map.mpr ⟨m,hm,rfl⟩)
          · cases he : separated (true::m)
            · exact False.elim (hn (first_good_mask a (b+1) m hm he))
            · rfl
      have hlast : ((masks (a+1) b).map (g∘(false::·))).sum =
          ((List.range (b+1)).map (fun j=>g (zeros (j+1)++ones (a+1)++zeros (b-j)))).sum := by
        rw [ih (g∘(false::·))]
        · apply sum_map_congr; intro j hj; rfl
        · intro m hm hs
          apply hz (false::m)
          · rw [masks,List.mem_append]; exact Or.inr (List.mem_map.mpr ⟨m,hm,rfl⟩)
          · cases m with
            | nil => simp [separated] at hs
            | cons c m => cases c <;> simpa [separated] using hs
      rw [hfirst,hlast]
      conv => rhs; rw [show b+1+1=(b+1)+1 by omega,List.range_succ_eq_map,List.map_cons,List.sum_cons,List.map_map]
      simp only [Nat.sub_zero,zeros,List.replicate_zero,List.nil_append]
      congr 1
      apply sum_map_congr; intro j hj
      simp [Function.comp_def,Nat.succ_eq_add_one]

-- A monochromatic mask preserves precisely the corresponding internal word.
theorem render_zeros (n : Nat) (r s : Bits) (hr : r.length=n) :
    render (zeros (n+1)) r s = r := by
  induction n generalizing r with
  | zero => have he : r=[] := List.eq_nil_of_length_eq_zero hr; subst r; rfl
  | succ n ih =>
    cases r with
    | nil => simp at hr
    | cons b r =>
      have hr' : r.length=n := by simpa using hr
      change b::render (zeros (n+1)) r s=b::r
      rw [ih r hr']

theorem render_ones (n : Nat) (r s : Bits) (hs : s.length=n) :
    render (ones (n+1)) r s = s := by
  induction n generalizing s with
  | zero => have he : s=[] := List.eq_nil_of_length_eq_zero hs; subst s; rfl
  | succ n ih =>
    cases s with
    | nil => simp at hs
    | cons b s =>
      have hs' : s.length=n := by simpa using hs
      change b::render (ones (n+1)) r s=b::s
      rw [ih s hs']

theorem render_false_front (j : Nat) (m r s : Bits) (hr : j≤r.length) :
    render (zeros (j+1)++true::m) r s = r.take j ++ true::render (true::m) (r.drop (j+1)) s := by
  induction j generalizing r with
  | zero => cases r <;> rfl
  | succ j ih =>
    cases r with
    | nil => simp at hr
    | cons b r =>
      change b::render (zeros (j+1)++true::m) r s = b::(r.take j++true::render (true::m) (r.drop (j+1)) s)
      rw [ih r (by simp at hr; omega)]

theorem render_true_front (j : Nat) (m r s : Bits) (hs : j≤s.length) :
    render (ones (j+1)++false::m) r s = s.take j ++ false::render (false::m) r (s.drop (j+1)) := by
  induction j generalizing s with
  | zero => cases s <;> rfl
  | succ j ih =>
    cases s with
    | nil => simp at hs
    | cons b s =>
      change b::render (ones (j+1)++false::m) r s = b::(s.take j++false::render (false::m) r (s.drop (j+1)))
      rw [ih s (by simp at hs; omega)]

theorem render_front_block (a b : Nat) (r s : Bits) (hr : r.length=b) (hs : s.length=a) :
    render (ones (a+1)++zeros (b+1)) r s = s++false::r := by
  change render (ones (a+1)++false::zeros b) r s = _
  rw [render_true_front _ _ _ _ (by omega),List.take_of_length_le (by omega)]
  change s++false::render (zeros (b+1)) r (s.drop (a+1)) = _
  rw [render_zeros _ _ _ hr]

-- Literal mask/render agreement with the contiguous block expression.
theorem render_block (a b j : Nat) (r s : Bits) (hr : r.length=b) (hs : s.length=a) (hj : j≤b+1) :
    render (zeros j++ones (a+1)++zeros (b+1-j)) r s = blockDesc r s j := by
  cases j with
  | zero => simpa [zeros,blockDesc] using render_front_block a b r s hr hs
  | succ j =>
    have hj' : j≤b := by omega
    change render (zeros (j+1)++(true::ones a)++zeros (b+1-(j+1))) r s = _
    rw [List.append_assoc]
    simp only [List.cons_append,Nat.add_sub_add_right]
    change render (zeros (j+1)++true::(ones a++zeros (b-j))) r s = _
    rw [render_false_front _ _ _ _ (by omega)]
    by_cases h : j=b
    · subst j
      rw [Nat.sub_self]
      simp only [zeros,List.replicate_zero,List.append_nil]
      change r.take b++true::render (ones (a+1)) (r.drop (b+1)) s = blockDesc r s (b+1)
      rw [render_ones _ _ _ hs,List.take_of_length_le (by omega)]
      simp [blockDesc,hr]
    · have he : b-j=(b-j-1)+1 := by omega
      rw [he]
      change r.take j++true::render (ones (a+1)++zeros ((b-j-1)+1)) (r.drop (j+1)) s = _
      rw [render_front_block _ _ _ _ (by simp [hr]; omega) hs]
      simp [blockDesc,hr,h]

-- Alternating difference distributes over a finite mask sum.
theorem delta_sum_masks (n : Nat) (l : List Bits) (g : Bits → Val) :
    delta n (fun s => (l.map (fun m=>g m s)).sum) = (l.map (fun m=>delta n (g m))).sum := by
  induction l with
  | nil => simp [delta_zero]
  | cons m l ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [delta_add,ih]

theorem delta_constant (n : Nat) (hn : 0<n) (c : Int) : delta n (fun _=>c)=0 := by
  cases n with
  | zero => omega
  | succ n => simp [delta]

-- Universal mask moment reduction: when every small internal word yields the
-- same shuffle sum, the alternating differences of the contiguous insertions
-- sum to zero. This applies to f and to the endpoint product.
theorem mask_to_block (a b : Nat) (ha : 0<a) (r : Bits) (hr : r.length=b)
    (g : Val) (hc : ∃ c : Int, ∀ s : Bits, s.length=a →
      ((masks (a+1) (b+1)).map (fun m=>g (render m r s))).sum=c) :
    ((List.range (b+2)).map (fun j=>delta a (fun s=>g (blockDesc r s j)))).sum=0 := by
  obtain ⟨c,hc⟩ := hc
  have hzero : delta a (fun s=>((masks (a+1) (b+1)).map (fun m=>g (render m r s))).sum)=0 := by
    rw [delta_congr _ _ (fun _=>c) hc,delta_constant _ ha]
  rw [delta_sum_masks] at hzero
  rw [sum_contiguous (a+1) (b+1) (by omega)] at hzero
  · rw [sum_map_congr _ _ (fun j=>delta a (fun s=>g (blockDesc r s j))) (by
        intro j hj
        have hj' : j≤b+1 := by have := List.mem_range.mp hj; omega
        apply delta_congr
        intro s hs
        rw [render_block _ _ _ r s hr hs hj'])] at hzero
    exact hzero
  · intro m hm hsep
    have hcount := (masks_counts (a+1) (b+1) m hm).1
    have h := delta_render_split m r g hsep
    rwa [hcount,Nat.add_sub_cancel] at h

-- These are exactly the separated-alphabet scalar moments, with every mask
-- included, not merely the contiguous placements.
def MaskS (f : Val) (N : Nat) : Prop :=
  ∀ t, t<N → ∀ r : Bits, r.length=N-t-1 →
    ∃ c : Int, ∀ s : Bits, s.length=t+1 →
      ((masks (t+2) (N-t)).map (fun m=>f (render m r s))).sum=c

def MaskC (f : Val) (N : Nat) : Prop :=
  ∀ t, t<N → ∀ p w q : Bits,
    p.length=N-t-1 → q.length=N-t-1 → w.length=t+2 →
    ∃ c : Int, ∀ s : Bits, s.length=t+1 →
      ((masks (t+2) (2*N-t+1)).map (fun m=>
        f ((render m (p++w++q) s).take (N+1)) * f ((render m (p++w++q) s).drop (N+1)))).sum=c

theorem masks_to_blocks_S {f : Val} {N : Nat} (h : MaskS f N) : BlockS f N := by
  intro t ht r hr
  have h' := h t ht r hr
  have he : N-t-1+1=N-t := by omega
  have h'' := mask_to_block (t+1) (N-t-1) (by omega) r hr f (by simpa [he] using h')
  change ((List.range (N-t+1)).map (fun j=>delta (t+1) (fun s=>f (blockDesc r s j)))).sum=0
  simpa [show N-t-1+2=N-t+1 by omega] using h''

theorem sum_partition (N t : Nat) (ht : t<N) (g : Nat→Int) :
    ((List.range (2*N-t+2)).map g).sum =
      ((List.range (N-t+1)).map g).sum +
      ((List.range t).map (fun j=>g (N-j))).sum +
      ((List.range (N-t+1)).map (fun j=>g (N+1+j))).sum := by
  have he : 2*N-t+2=(N-t+1+t)+(N-t+1) := by omega
  rw [he,List.range_add,List.map_append,List.sum_append,List.map_map]
  rw [List.range_add (n:=N-t+1) (m:=t),List.map_append,List.sum_append,List.map_map]
  have he' : ((List.range t).map (g∘(N-t+1+·))).sum=((List.range t).map (fun j=>g (N-j))).sum := by
    rw [← List.map_map,← List.range'_eq_map_range (s:=N-t+1) (n:=t)] -- follows by reversing the middle interval
    rw [← List.sum_reverse_int,← List.map_reverse,List.reverse_range']
    simp only [List.map_map]
    apply sum_map_congr; intro j hj
    simp only [Function.comp_apply]
    congr 1; omega
  rw [he']
  congr 1
  apply sum_map_congr; intro j hj
  simp only [Function.comp_apply]; congr 1; omega

theorem masks_to_blocks_C {f : Val} {N : Nat} (h : MaskC f N) : BlockC f N := by
  intro t ht p w q hp hq hw
  have hl : (p++w++q).length=2*N-t := by simp [hp,hq,hw]; omega
  have h' := mask_to_block (t+1) (2*N-t) (by omega) (p++w++q) hl
      (fun z=>f (z.take (N+1))*f (z.drop (N+1))) (h t ht p w q hp hq hw)
  change ((List.range (2*N-t+2)).map (blockPair f (p++w++q) (t+1) (N+1))).sum=0 at h'
  rwa [sum_partition N t ht] at h'

-- Fully kernel-checked separated-alphabet descent-word obstruction.
theorem mask_endpoint_obstruction {f : Val} {N : Nat} (hN : 2≤N)
    (hs : MaskS f N) (hc : MaskC f N)
    (hs' : MaskS (complement f) N) (hc' : MaskC (complement f) N)
    (ha : ∃ u : Bits, u.length=N ∧ A f u≠0)
    (hb : ∃ v : Bits, v.length=N ∧ B f v≠0) : False := by
  exact endpoint_obstruction hN (block_moments_overlap (masks_to_blocks_S hs) (masks_to_blocks_C hc))
    (block_moments_overlap (masks_to_blocks_S hs') (masks_to_blocks_C hc')) ⟨ha,hb⟩

#print axioms mask_endpoint_obstruction
#print axioms mask_to_block
#print axioms delta_render_split
#print axioms sum_contiguous
end Tang70
