import TangEndpoint70
set_option linter.unusedSimpArgs false
namespace Tang70

/-! Literal contiguous small-letter block model. All lengths are arbitrary. -/

def blockDesc (r s : Bits) (j : Nat) : Bits :=
  if j = 0 then s ++ false::r
  else if j = r.length+1 then r ++ true::s
  else r.take (j-1) ++ true::(s ++ false::r.drop j)

def blockMom (f : Val) (r : Bits) (h : Nat) (j : Nat) : Int :=
  delta h (fun s => f (blockDesc r s j))

def blockPair (f : Val) (r : Bits) (h L : Nat) (j : Nat) : Int :=
  delta h (fun s => f ((blockDesc r s j).take L) * f ((blockDesc r s j).drop L))

-- The range is partitioned at the common letter of the two windows. The middle
-- is indexed in reverse placement order to match the endpoint certificate.
def BlockS (f : Val) (N : Nat) : Prop :=
  ∀ t, t < N → ∀ r : Bits, r.length = N-t-1 →
    ((List.range (N-t+1)).map (blockMom f r (t+1))).sum = 0

def BlockC (f : Val) (N : Nat) : Prop :=
  ∀ t, t < N → ∀ p w q : Bits,
    p.length = N-t-1 → q.length = N-t-1 → w.length = t+2 →
    ((List.range (N-t+1)).map (blockPair f (p++w++q) (t+1) (N+1))).sum
      + ((List.range t).map (fun j => blockPair f (p++w++q) (t+1) (N+1) (N-j))).sum
      + ((List.range (N-t+1)).map (fun j => blockPair f (p++w++q) (t+1) (N+1) (N+1+j))).sum = 0

theorem delta_add (n : Nat) (f g : Val) :
    delta n (fun s => f s + g s) = delta n f + delta n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih => simp only [delta]; rw [ih,ih]; omega

theorem delta_mul_const (n : Nat) (f : Val) (c : Int) :
    delta n (fun s => f s * c) = delta n f * c := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [delta]; rw [ih,ih,Int.sub_mul]

theorem delta_const_mul (n : Nat) (f : Val) (c : Int) :
    delta n (fun s => c * f s) = c * delta n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [delta]; rw [ih,ih,Int.mul_sub]

theorem delta_concat_product (a b : Nat) (g h : Val) :
    delta (a+b) (fun s => g (s.take a) * h (s.drop a)) = delta a g * delta b h := by
  induction a generalizing g with
  | zero => simpa [delta] using delta_const_mul b h (g [])
  | succ a ih =>
    rw [show a+1+b=(a+b)+1 by omega]
    simp only [delta,List.take_succ_cons,List.drop_succ_cons]
    rw [ih (fun s=>g (false::s)),ih (fun s=>g (true::s)),Int.sub_mul]

theorem sum_mul_const (l : List Nat) (g : Nat → Int) (c : Int) :
    (l.map (fun j => g j * c)).sum = (l.map g).sum * c := by
  induction l with
  | nil => simp
  | cons j l ih => simp [ih,Int.add_mul]

theorem sum_const_mul (l : List Nat) (g : Nat → Int) (c : Int) :
    (l.map (fun j => c * g j)).sum = c * (l.map g).sum := by
  induction l with
  | nil => simp
  | cons j l ih => simp [ih,Int.mul_add]

theorem sum_map_congr (l : List Nat) (g h : Nat → Int) (he : ∀ i ∈ l, g i = h i) :
    (l.map g).sum = (l.map h).sum := by
  congr 1
  exact List.map_congr_left he

theorem take_exact_append (a b : Bits) (n : Nat) (h : a.length = n) :
    (a++b).take n = a := by rw [← h, List.take_append_of_le_length (Nat.le_refl _),List.take_length]

theorem drop_exact_append (a b : Bits) (n : Nat) (h : a.length = n) :
    (a++b).drop n = b := by rw [← h,List.drop_append_of_le_length (Nat.le_refl _),List.drop_length]; rfl

-- A block ending before the shared letter: the split is exactly local first-window
-- insertion followed by the unmodified suffix of the large word.
theorem block_first_interior (p z s : Bits) (j : Nat) (hj : j < p.length+1)
    (_hs : 0 < s.length) :
    blockDesc (p++z) s j = blockDesc p s j ++ z := by
  unfold blockDesc
  by_cases hj0 : j=0
  · simp [hj0,List.append_assoc,List.cons_append]
  · have hnot : j ≠ p.length+1 := by omega
    have hnot' : j ≠ (p++z).length+1 := by simp <;> omega
    simp only [hj0,ite_false,hnot,hnot']
    rw [List.take_append_of_le_length (by omega : j-1 ≤ p.length),List.drop_append_of_le_length (by omega : j ≤ p.length)]
    simp [List.append_assoc,List.cons_append]

-- A block ending exactly at the shared letter; the former joining bit is
-- replaced by the small-to-large ascent.
theorem block_first_boundary (p z s : Bits) (hz : z ≠ []) :
    blockDesc (p++z) s (p.length+1) = (p++true::s) ++ false::z.tail := by
  cases z with
  | nil => contradiction
  | cons b z =>
    unfold blockDesc
    have hnot : p.length+1 ≠ (p++b::z).length+1 := by simp <;> omega
    simp only [Nat.succ_ne_zero,ite_false,hnot, Nat.add_sub_cancel]
    rw [List.take_append_of_le_length (Nat.le_refl _), List.take_length]
    have hd : (p++b::z).drop (p.length+1)=z := by rw [List.drop_append]; simp
    rw [hd]; simp [List.append_assoc,List.cons_append]

-- A block starting after the shared letter: keep the full prefix, then perform
-- the corresponding local last-window insertion.
theorem block_last_interior (z q s : Bits) (j : Nat) (hj : 0 < j) (_hj' : j ≤ q.length+1) :
    blockDesc (z++q) s (z.length+j) = z ++ blockDesc q s j := by
  unfold blockDesc
  have hnot : z.length+j ≠ 0 := by omega
  have he : z.length+j=(z++q).length+1 ↔ j=q.length+1 := by simp <;> omega
  simp only [hnot,show j ≠ 0 by omega,ite_false,he]
  by_cases h : j=q.length+1
  · simp [h,List.append_assoc]
  · simp only [h,ite_false]
    have ht : (z++q).take (z.length+j-1) = z ++ q.take (j-1) := by
      rw [List.take_append]
      rw [List.take_of_length_le (by omega),show z.length+j-1-z.length=j-1 by omega]
    have hd : (z++q).drop (z.length+j)=q.drop j := by
      rw [List.drop_append,List.drop_of_length_le (by omega),show z.length+j-z.length=j by omega]
      rfl
    rw [ht,hd]
    simp [List.append_assoc]

-- Starting exactly at the shared letter replaces the joining bit by a descent.
theorem block_last_boundary (z q s : Bits) (hz : z ≠ []) :
    blockDesc (z++q) s z.length = (z.take (z.length-1)++[true]) ++ (s++false::q) := by
  unfold blockDesc
  have hp : 0<z.length := by cases z <;> simp_all
  have hnot : z.length ≠ (z++q).length+1 := by simp <;> omega
  simp only [show z.length ≠ 0 by omega,ite_false,hnot]
  rw [List.take_append_of_le_length (by omega : z.length-1≤z.length)]
  rw [List.drop_append_of_le_length (Nat.le_refl _),List.drop_length]
  simp [List.append_assoc]

theorem block_length (r s : Bits) (j : Nat) (hj : j≤r.length+1) :
    (blockDesc r s j).length = r.length+s.length+1 := by
  unfold blockDesc
  split
  · simp; omega
  · split
    · simp; omega
    · simp; omega

theorem block_first_sum {f : Val} {N t : Nat} (hs : BlockS f N)
    (ht : t<N) (p w q : Bits) (hp : p.length=N-t-1) (hw : w.length=t+2) :
    ((List.range (N-t+1)).map (blockPair f (p++w++q) (t+1) (N+1))).sum =
      (if w[0]?=some true then B f (w.drop 1++q) * delta (t+1) (fun s=>f (p++true::s)) else 0) := by
  let z := w++q
  have hz : z ≠ [] := by intro hh; have := congrArg List.length hh; simp [z,hw] at this
  have hpl : p.length+1=N-t := by omega
  have hl : ∀ j, j<N-t → blockPair f (p++w++q) (t+1) (N+1) j =
      blockMom f p (t+1) j * f z := by
    intro j hj
    unfold blockPair blockMom
    rw [← delta_mul_const]
    apply delta_congr
    intro s hsl
    rw [List.append_assoc,block_first_interior p z s j (by omega) (by omega)]
    have he : (blockDesc p s j).length=N+1 := by rw [block_length _ _ _ (by omega)]; omega
    rw [take_exact_append _ _ _ he,drop_exact_append _ _ _ he]
  have he : blockPair f (p++w++q) (t+1) (N+1) (N-t) =
      blockMom f p (t+1) (N-t) * f (false::z.tail) := by
    unfold blockPair blockMom
    rw [← delta_mul_const]
    apply delta_congr
    intro s hsl
    rw [List.append_assoc,← hpl,block_first_boundary p z s hz]
    have hlen : (p++true::s).length=N+1 := by simp; omega
    rw [take_exact_append _ _ _ hlen,drop_exact_append _ _ _ hlen]
    simp [blockDesc]
  rw [List.range_succ,List.map_append,List.sum_append]
  simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Int.add_zero]
  rw [sum_map_congr _ _ _ (fun j hj => hl j (List.mem_range.mp hj)),sum_mul_const,he]
  have hh := hs t ht p hp
  rw [List.range_succ,List.map_append,List.sum_append] at hh
  simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Int.add_zero] at hh
  have hh' : ((List.range (N-t)).map (blockMom f p (t+1))).sum = -blockMom f p (t+1) (N-t) := by omega
  rw [hh']
  have heq : -(blockMom f p (t+1) (N-t) * f z) + blockMom f p (t+1) (N-t) * f (false::z.tail) = blockMom f p (t+1) (N-t) * (f (false::z.tail) - f z) := by rw [Int.mul_sub]; omega
  rw [Int.neg_mul,heq]
  have hm : blockMom f p (t+1) (N-t)=delta (t+1) (fun s=>f (p++true::s)) := by
    unfold blockMom blockDesc
    simp [← hpl]
  rw [hm]
  cases w with
  | nil => simp at hw
  | cons b w =>
    cases b <;> simp [z,B,List.cons_append,Int.mul_comm]

theorem block_last_sum {f : Val} {N t : Nat} (hs : BlockS f N)
    (ht : t<N) (p w q : Bits) (hp : p.length=N-t-1) (hq : q.length=N-t-1) (hw : w.length=t+2) :
    ((List.range (N-t+1)).map (fun j=>blockPair f (p++w++q) (t+1) (N+1) (N+1+j))).sum =
      -(if w[t+1]?=some false then A f (p++w.take (t+1)) * delta (t+1) (fun s=>f (s++false::q)) else 0) := by
  let z := p++w
  have hz : z.length=N+1 := by simp [z,hp,hw]; omega
  have hzn : z ≠ [] := by intro h; simp [h] at hz
  have hql : q.length+1=N-t := by omega
  have hnon : ∀ j, 0<j → j≤N-t → blockPair f (p++w++q) (t+1) (N+1) (N+1+j) =
      f z * blockMom f q (t+1) j := by
    intro j hj hj'
    unfold blockPair blockMom
    rw [← delta_const_mul]
    apply delta_congr
    intro s hsl
    change f ((blockDesc (z++q) s (N+1+j)).take (N+1)) * f ((blockDesc (z++q) s (N+1+j)).drop (N+1)) = f z * f (blockDesc q s j)
    rw [← hz,block_last_interior z q s j hj (by omega),List.take_append_of_le_length (Nat.le_refl _),List.take_length,List.drop_append_of_le_length (Nat.le_refl _),List.drop_length]
    simp
  have hb : blockPair f (p++w++q) (t+1) (N+1) (N+1+0)=
      f (z.take N++[true])*blockMom f q (t+1) 0 := by
    unfold blockPair blockMom
    rw [← delta_const_mul]
    apply delta_congr
    intro s hsl
    simp only [Nat.add_zero]
    change f ((blockDesc (z++q) s (N+1)).take (N+1)) * f ((blockDesc (z++q) s (N+1)).drop (N+1)) = f (z.take N++[true])* f (blockDesc q s 0)
    have h := block_last_boundary z q s hzn
    rw [hz,show N+1-1=N by omega] at h
    rw [h]
    have hlen : (z.take N++[true]).length=N+1 := by simp [hz]
    rw [take_exact_append _ _ _ hlen,drop_exact_append _ _ _ hlen]
    simp [blockDesc]
  rw [List.range_succ_eq_map,List.map_cons,List.sum_cons,List.map_map,hb]
  have he : ((List.range (N-t)).map ((fun j=>blockPair f (p++w++q) (t+1) (N+1) (N+1+j))∘Nat.succ)).sum =
      f z * ((List.range (N-t)).map (blockMom f q (t+1) ∘ Nat.succ)).sum := by
    rw [← sum_const_mul]
    apply sum_map_congr
    intro i hi
    have hi' := List.mem_range.mp hi
    exact hnon (i+1) (by omega) (by omega)
  rw [he]
  have hh := hs t ht q hq
  rw [List.range_succ_eq_map,List.map_cons,List.sum_cons,List.map_map] at hh
  have hh' : ((List.range (N-t)).map (blockMom f q (t+1) ∘ Nat.succ)).sum = -blockMom f q (t+1) 0 := by omega
  rw [hh']
  have heq : f (z.take N++[true])*blockMom f q (t+1) 0 + -(f z * blockMom f q (t+1) 0) = (f (z.take N++[true])-f z)*blockMom f q (t+1) 0 := by rw [Int.sub_mul]; omega
  rw [Int.mul_neg,heq]
  have hm : blockMom f q (t+1) 0 = delta (t+1) (fun s=>f (s++false::q)) := by simp [blockMom,blockDesc]
  rw [hm]
  have htake : z.take N=p++w.take (t+1) := by
    unfold z
    rw [List.take_append,List.take_of_length_le (by omega),show N-p.length=t+1 by omega]
  rw [htake]
  have hsplit : w = w.take (t+1) ++ w.drop (t+1) := (List.take_append_drop _ _).symm
  have hd : (w.drop (t+1)).length=1 := by simp [hw]
  obtain ⟨b,hb'⟩ : ∃ b, w.drop (t+1)=[b] := by
    cases h : w.drop (t+1) with
    | nil => simp [h] at hd
    | cons b l =>
      have hn : l=[] := by simpa [h] using hd
      exact ⟨b,by simp [hn]⟩
  have hbit : w[t+1]? = some b := by
    have h' := congrArg (fun l : Bits => l[0]?) hb'
    rw [List.getElem?_drop, Nat.add_zero] at h'
    exact h'
  rw [hbit]
  have hZ : z=(p++w.take (t+1))++[b] := by
    unfold z
    rw [List.append_assoc,← hb',(List.take_append_drop _ _)]
  rw [hZ]
  cases b <;> simp [A,Int.sub_mul] <;> omega

-- A block crossing the shared letter: exact split of its free internal bits.
theorem block_middle_eval {f : Val} {N t : Nat} (p w q : Bits)
    (hp : p.length=N-t-1) (hq : q.length=N-t-1) (hw : w.length=t+2)
    (ht : t<N) (j : Nat) (hj : j<t) :
    blockPair f (p++w++q) (t+1) (N+1) (N-j) = middleTerm f t p w q j := by
  unfold blockPair middleTerm
  rw [← delta_concat_product]
  rw [show j+1+(t-j)=t+1 by omega]
  apply delta_congr
  intro s hsl
  have he : blockDesc (p++w++q) s (N-j) =
      (((p++w.take (t-j))++true::s.take (j+1)) ++
      (s.drop (j+1)++false::(w.drop (t-j+1)++q))) := by
    unfold blockDesc
    have hzero : N-j≠0 := by omega
    have hn : N-j≠(p++w++q).length+1 := by simp [hp,hw,hq]; omega
    simp only [hzero,ite_false,hn]
    have htake : (p++w++q).take (N-j-1) = p++w.take (t-j) := by
      rw [List.append_assoc,List.take_append,List.take_of_length_le (by omega),show N-j-1-p.length=t-j by omega]
      rw [List.take_append_of_le_length (by omega : t-j≤w.length)]
    have hdrop : (p++w++q).drop (N-j)=w.drop (t-j+1)++q := by
      rw [List.append_assoc,List.drop_append,List.drop_of_length_le (by omega),show N-j-p.length=t-j+1 by omega]
      simp only [List.nil_append]
      rw [List.drop_append_of_le_length (by omega : t-j+1≤w.length)]
    rw [htake,hdrop]
    simp only [List.append_assoc,← List.cons_append]
    simp only [List.cons_append]
    rw [← List.append_assoc (s.take (j+1)) (s.drop (j+1)),List.take_append_drop]
  rw [he]
  have hlen : ((p++w.take (t-j))++true::s.take (j+1)).length=N+1 := by
    simp [hp,hw,hsl]; omega
  rw [take_exact_append _ _ _ hlen,drop_exact_append _ _ _ hlen]

theorem block_moments_overlap {f : Val} {N : Nat} (hs : BlockS f N) (hc : BlockC f N) : Overlap f N := by
  intro t ht p w q hp hq hw
  have h := hc t ht p w q hp hq hw
  rw [block_first_sum hs ht p w q hp hw,block_last_sum hs ht p w q hp hq hw] at h
  rw [sum_map_congr _ _ _ (fun j hj=>block_middle_eval p w q hp hq hw ht j (List.mem_range.mp hj))] at h
  unfold overlapExpr
  change _ + ((List.range t).map (fun j => middleTerm f t p w q j)).sum + _ = 0
  split <;> split <;> simp_all <;> omega

#print axioms block_moments_overlap

end Tang70
