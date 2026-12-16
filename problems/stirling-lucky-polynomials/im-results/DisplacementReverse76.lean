import Std

namespace DisplacementReverse76

/-- Scan occupied slots from left to right with a queue of overflow requests. -/
def scan (q : Nat) : List Nat → List Bool
  | [] => []
  | c :: cs => decide (0 < q+c) :: scan (q+c-1) cs

/-- Greedy parking in the first free eligible slot. -/
def fillFirst : List Bool → List Bool
  | [] => []
  | false :: bs => true :: bs
  | true :: bs => true :: fillFirst bs

def fillAt : Nat → List Bool → List Bool
  | 0, bs => fillFirst bs
  | _+1, [] => []
  | j+1, b::bs => b :: fillAt j bs

def incAt : Nat → List Nat → List Nat
  | _, [] => []
  | 0, c::cs => (c+1)::cs
  | j+1, c::cs => c::incAt j cs

/-- Adding one queued car fills exactly the first previously empty slot,
    including the case where there is no such slot. -/
theorem scan_carry_plus_one (q : Nat) (cs : List Nat) :
    scan (q+1) cs = fillFirst (scan q cs) := by
  induction cs generalizing q with
  | nil => rfl
  | cons c cs ih =>
    by_cases h : q+c=0
    · have h1 : q+1+c-1=q+c-1 := by omega
      simp [scan, h, h1, fillFirst]
      omega
    · have hpos : 0<q+c := by omega
      have hpos' : 0<q+1+c := by omega
      have h1 : q+1+c-1=(q+c-1)+1 := by omega
      simp [scan, hpos, hpos', h1, fillFirst, ih]

/-- Literal greedy parking equals incrementing the multiplicity at a label. -/
theorem scan_incAt (q j : Nat) (cs : List Nat) :
    scan q (incAt j cs) = fillAt j (scan q cs) := by
  induction cs generalizing q j with
  | nil => cases j <;> rfl
  | cons c cs ih =>
    cases j with
    | zero =>
      have h : q+(c+1)-1=q+c := by omega
      by_cases hz : q+c=0
      · have hpos : 0<q+(c+1) := by omega
        simp [incAt, scan, fillAt, fillFirst, hz, hpos, h]
      · have hpos : 0<q+c := by omega
        have hpos' : 0<q+(c+1) := by omega
        have hq : q+c=(q+c-1)+1 := by omega
        simp [incAt, scan, fillAt, fillFirst, hpos, hpos', h]
        exact congrArg (fun x => scan x cs) hq |>.trans (scan_carry_plus_one (q+c-1) cs)
    | succ j => simp [incAt, scan, fillAt, ih]

/-- The scan's terminal overflow. -/
def endCarry (q : Nat) : List Nat → Nat
  | [] => q
  | c::cs => endCarry (q+c-1) cs

def occupied : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0)+occupied bs

theorem conservation (q : Nat) (cs : List Nat) :
    q+cs.sum = occupied (scan q cs) + endCarry q cs := by
  induction cs generalizing q with
  | nil => simp [scan, endCarry, occupied]
  | cons c cs ih =>
    simp only [List.sum_cons, scan, endCarry, occupied]
    have he := ih (q+c-1)
    by_cases h : q+c=0
    · simp [h] at he ⊢
      omega
    · have hpos : 0<q+c := by omega
      simp [hpos] at ⊢
      omega

theorem endCarry_append (q : Nat) (cs ds : List Nat) :
    endCarry q (cs ++ ds) = endCarry (endCarry q cs) ds := by
  induction cs generalizing q with
  | nil => rfl
  | cons c cs ih => simp [endCarry, ih]

theorem endCarry_twos (q n : Nat) :
    endCarry q (List.replicate n 2) = q+n := by
  induction n generalizing q with
  | zero => simp [endCarry]
  | succ n ih => simp [List.replicate_succ, endCarry, ih]; omega

theorem endCarry_zeros (q n : Nat) :
    endCarry q (List.replicate n 0) = q-n := by
  induction n generalizing q with
  | zero => simp [endCarry]
  | succ n ih => simp [List.replicate_succ, endCarry, ih]; omega

theorem full_carry_zero (n : Nat) :
    endCarry 0 (List.replicate n 2 ++ List.replicate n 0) = 0 := by
  rw [endCarry_append, endCarry_twos, endCarry_zeros]
  omega

/-- Pointwise bounded counts never have more terminal overflow. -/
inductive LeCounts : List Nat → List Nat → Prop
  | nil : LeCounts [] []
  | cons : ∀ {a b as bs}, a ≤ b → LeCounts as bs → LeCounts (a::as) (b::bs)

theorem carry_monotone {q q' : Nat} {cs ds : List Nat}
    (hq : q ≤ q') (h : LeCounts cs ds) : endCarry q cs ≤ endCarry q' ds := by
  induction h generalizing q q' with
  | nil => exact hq
  | cons hab hrest ih =>
    simp only [endCarry]
    apply ih
    omega

theorem bounded_carry_zero (n : Nat) (cs : List Nat)
    (h : LeCounts cs (List.replicate n 2 ++ List.replicate n 0)) : endCarry 0 cs = 0 := by
  have hm := carry_monotone (q:=0) (q':=0) (by omega) h
  rw [full_carry_zero] at hm
  omega

/-- Greedy processing of a preference word on a literal initial free-slot vector. -/
def parkWord (bs : List Bool) : List Nat → List Bool
  | [] => bs
  | j::js => parkWord (fillAt j bs) js

def countsWord (cs : List Nat) : List Nat → List Nat
  | [] => cs
  | j::js => countsWord (incAt j cs) js

theorem parkWord_scan (q : Nat) (cs : List Nat) (w : List Nat) :
    parkWord (scan q cs) w = scan q (countsWord cs w) := by
  induction w generalizing cs with
  | nil => rfl
  | cons j js ih =>
    simp only [parkWord, countsWord]
    rw [← scan_incAt, ih]

theorem scan_zeros (n : Nat) : scan 0 (List.replicate n 0) = List.replicate n false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, scan, ih]

/-- All prefix parking occupancies, not merely final counts. -/
theorem literal_parking_counts (N : Nat) (w : List Nat) :
    parkWord (List.replicate N false) w = scan 0 (countsWord (List.replicate N 0) w) := by
  rw [← scan_zeros, parkWord_scan]

/-- The number of initial occupied slots before the first free one.  The
    all-occupied case returns the list length, signifying failure. -/
def firstGap : List Bool → Nat
  | [] => 0
  | false::_ => 0
  | true::bs => 1+firstGap bs

def carryTrace (q : Nat) : List Nat → List Bool
  | [] => []
  | c::cs => decide (0 < q+c-1) :: carryTrace (q+c-1) cs

/-- The post-increment overflow trace is precisely the old occupancy
    trace up to its first false bit; their first false positions agree. -/
theorem firstGap_trace_plus_one (q : Nat) (cs : List Nat) :
    firstGap (carryTrace (q+1) cs) = firstGap (scan q cs) := by
  induction cs generalizing q with
  | nil => rfl
  | cons c cs ih =>
    by_cases h : q+c=0
    · have hq : q+1+c-1=0 := by omega
      simp [carryTrace, scan, firstGap, h, hq]
    · have hq : q+1+c-1=(q+c-1)+1 := by omega
      have hp : 0<q+c := by omega
      have hp' : 0<q+1+c-1 := by omega
      simp [carryTrace, scan, firstGap, hp, hq, ih]

def forwardGap (q j : Nat) (cs : List Nat) : Nat :=
  firstGap ((scan q cs).drop j)

def reverseGap (q j : Nat) (cs : List Nat) : Nat :=
  firstGap ((carryTrace q cs).drop j)

/-- The reverse displacement of the newly incremented label is its
    forward displacement in the old state. -/
theorem reverse_forward (q j : Nat) (cs : List Nat) :
    reverseGap q j (incAt j cs) = forwardGap q j cs := by
  induction cs generalizing q j with
  | nil => cases j <;> rfl
  | cons c cs ih =>
    cases j with
    | zero =>
      have h : q+(c+1)-1=q+1+c-1 := by omega
      have ht : carryTrace q (incAt 0 (c::cs)) = carryTrace (q+1) (c::cs) := by
        simp [incAt, carryTrace, h]
      simp only [reverseGap, forwardGap, List.drop_zero, ht]
      exact firstGap_trace_plus_one q (c::cs)
    | succ j =>
      simp only [reverseGap, forwardGap, incAt, carryTrace, scan, List.drop_succ_cons]
      exact ih (q+c-1) j

theorem scan_length (q : Nat) (cs : List Nat) : (scan q cs).length = cs.length := by
  induction cs generalizing q with
  | nil => rfl
  | cons c cs ih => simp [scan, ih]

theorem firstGap_le_length (bs : List Bool) : firstGap bs ≤ bs.length := by
  induction bs with
  | nil => simp [firstGap]
  | cons b bs ih => cases b <;> simp [firstGap] <;> omega

theorem fillFirst_occupied (bs : List Bool) :
    occupied (fillFirst bs) = occupied bs + (if firstGap bs < bs.length then 1 else 0) := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    cases b with
    | false => simp [fillFirst, occupied, firstGap]; omega
    | true =>
      have h : (1+firstGap bs < bs.length+1) ↔ firstGap bs < bs.length := by omega
      simp [fillFirst, occupied, firstGap, ih, h, Nat.add_assoc]

theorem fillAt_occupied (j : Nat) (bs : List Bool) :
    occupied (fillAt j bs) = occupied bs + (if firstGap (bs.drop j) < (bs.drop j).length then 1 else 0) := by
  induction bs generalizing j with
  | nil => cases j <;> rfl
  | cons b bs ih =>
    cases j with
    | zero => simpa [fillAt] using fillFirst_occupied (b::bs)
    | succ j => simp [fillAt, occupied, ih]; omega

theorem incAt_sum (j : Nat) (cs : List Nat) (hj : j<cs.length) :
    (incAt j cs).sum = cs.sum+1 := by
  induction cs generalizing j with
  | nil => simp at hj
  | cons c cs ih =>
    cases j with
    | zero => simp [incAt]; omega
    | succ j =>
      simp only [List.length_cons, Nat.succ_lt_succ_iff] at hj
      simp [incAt, ih j hj]; omega

/-- With no final overflow in either state, a legal multiplicity
    increment has an actual first free slot. -/
theorem forward_gap_exists (q j : Nat) (cs : List Nat) (hj : j<cs.length)
    (h0 : endCarry q cs=0) (h1 : endCarry q (incAt j cs)=0) :
    forwardGap q j cs < cs.length-j := by
  have ha := conservation q cs
  have hb := conservation q (incAt j cs)
  rw [h0] at ha
  rw [h1, incAt_sum j cs hj, scan_incAt, fillAt_occupied] at hb
  have hl : (List.drop j (scan q cs)).length=cs.length-j := by simp [scan_length]
  simp only [forwardGap]
  by_cases hn : firstGap (List.drop j (scan q cs)) < (List.drop j (scan q cs)).length
  · rwa [hl] at hn
  · rw [if_neg hn] at hb
    omega

/-- Two starts in the same initial run of true bits have the same
    first false endpoint (even if it lies just beyond the list). -/
theorem gap_drop (bs : List Bool) (k : Nat) (h : k≤firstGap bs) :
    firstGap (bs.drop k)+k=firstGap bs := by
  induction bs generalizing k with
  | nil => simp [firstGap] at h; simp [h, firstGap]
  | cons b bs ih =>
    cases k with
    | zero => simp
    | succ k =>
      cases b with
      | false => simp [firstGap] at h
      | true =>
        simp only [firstGap] at h
        have hk : k≤firstGap bs := by omega
        simp only [List.drop_succ_cons, firstGap]
        have e := ih k hk
        omega

/-- Equal first-return displacements at distinct starts necessarily
    use disjoint intervals. -/
theorem equal_gap_separated (bs : List Bool) (j k : Nat) (hj : j<k)
    (he : firstGap (bs.drop j)=firstGap (bs.drop k)) :
    j+firstGap (bs.drop j)<k := by
  by_cases hn : j+firstGap (bs.drop j)<k
  · exact hn
  · have hkj : k-j≤firstGap (bs.drop j) := by omega
    have hd := gap_drop (bs.drop j) (k-j) hkj
    rw [List.drop_drop] at hd
    have hsum : j+(k-j)=k := by omega
    rw [hsum] at hd
    omega

theorem equal_reverse_gap_separated (q : Nat) (cs : List Nat) (j k : Nat)
    (hj : j<k) (he : reverseGap q j cs=reverseGap q k cs) :
    j+reverseGap q j cs<k :=
  equal_gap_separated (carryTrace q cs) j k hj he

/-- The source's between-equal-occurrences condition, stated without
    dependence on a particular indexing convention. -/
def IntervalProperty (w : List Nat) : Prop :=
  ∀ (u v z : List Nat) (a : Nat), w = u ++ a :: (v ++ a :: z) →
    ∀ x ∈ v, a < x

/-- The actual stack test at every prefix: every open label distinct
    from the next label is strictly smaller than it. -/
def PrefixStackProperty (w : List Nat) : Prop :=
  ∀ (u z : List Nat) (x : Nat), w = u ++ x :: z →
    ∀ a, u.count a = 1 → a ≠ x → a < x

def Doubled (w : List Nat) : Prop := ∀ a ∈ w, w.count a=2

/-- Stack transitions are equivalent to the literal Stirling interval
    condition for every complete doubled word. -/
theorem stack_iff_intervals (w : List Nat) (h2 : Doubled w) :
    PrefixStackProperty w ↔ IntervalProperty w := by
  constructor
  · intro hs u v z a hw x hx
    obtain ⟨v0,v1,hv⟩ := List.append_of_mem hx
    have ham : a ∈ w := by rw [hw]; simp
    have hc := h2 a ham
    have hsplit : w = (u ++ a::v0) ++ x :: (v1 ++ a::z) := by
      rw [hw,hv]; simp [List.append_assoc]
    rw [hw,hv] at hc
    simp only [List.count_append,List.count_cons_self] at hc
    have hxa : x≠a := by
      intro h; subst x
      simp only [List.count_cons_self,List.count_append] at hc
      omega
    have hpc : (u ++ a::v0).count a=1 := by
      simp only [List.count_append,List.count_cons_self]
      simp only [List.count_cons_of_ne hxa,List.count_append,List.count_cons_self] at hc
      omega
    exact hs (u++a::v0) (v1++a::z) x hsplit a hpc (Ne.symm hxa)
  · intro hi u z x hw a hu hne
    have ham : a ∈ u := List.count_pos_iff.mp (by omega)
    have hawm : a ∈ w := by rw [hw]; exact List.mem_append_left _ ham
    have hc := h2 a hawm
    rw [hw,List.count_append,List.count_cons_of_ne (Ne.symm hne),hu] at hc
    have haz : a ∈ z := List.count_pos_iff.mp (by omega)
    obtain ⟨u0,u1,hu'⟩ := List.append_of_mem ham
    obtain ⟨z0,z1,hz'⟩ := List.append_of_mem haz
    have hsplit : w = u0 ++ a :: ((u1++x::z0) ++ a::z1) := by
      rw [hw,hu',hz']; simp [List.append_assoc]
    exact hi u0 (u1++x::z0) z1 a hsplit x (by simp)

/-- The prefix count bound needed for the two allowed transitions. -/
theorem next_count_lt_two (w u z : List Nat) (x : Nat) (h2 : Doubled w)
    (hw : w=u++x::z) : u.count x<2 := by
  have hm : x ∈ w := by rw [hw]; simp
  have hc := h2 x hm
  rw [hw,List.count_append,List.count_cons_self] at hc
  omega

theorem occupied_le_length (bs : List Bool) : occupied bs ≤ bs.length := by
  induction bs with
  | nil => simp [occupied]
  | cons b bs ih => cases b <;> simp [occupied] <;> omega

theorem twice_count_two_le_sum (cs : List Nat) : 2*cs.count 2 ≤ cs.sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    by_cases h : c=2
    · subst c
      simp [List.count_cons_self]; omega
    · simp [List.count_cons_of_ne h]; omega

/-- A zero-to-zero carry segment has at most half its labels still closed. -/
theorem zero_carry_half (cs : List Nat) (h : endCarry 0 cs=0) :
    2*cs.count 2 ≤ cs.length := by
  have h1 := conservation 0 cs
  have h2 := occupied_le_length (scan 0 cs)
  have h3 := twice_count_two_le_sum cs
  rw [h] at h1
  rw [scan_length] at h2
  omega

/-- The zero-to-zero bound for arbitrary prefix cutoffs. -/
theorem cutoff_block_half (cs : List Nat) (a b : Nat) (hab : a≤b) (hbl : b≤cs.length)
    (ha : endCarry 0 (cs.take a)=0) (hb : endCarry 0 (cs.take b)=0) :
    2*((cs.drop a).take (b-a)).count 2 ≤ b-a := by
  have hs : a+(b-a)=b := by omega
  have ht : cs.take b = cs.take a ++ (cs.drop a).take (b-a) := by
    exact (congrArg (fun k => cs.take k) hs).symm.trans List.take_add
  rw [ht,endCarry_append,ha] at hb
  have h := zero_carry_half _ hb
  simpa [List.length_take,List.length_drop, Nat.min_eq_left (show b-a≤cs.length-a by omega)] using h

/-- Summing the disjoint cutoff blocks preserves the half-order budget. -/
theorem cutoff_blocks_half (blocks : List (List Nat))
    (h : ∀ b∈blocks, endCarry 0 b=0) :
    2*(blocks.map (fun b => b.count 2)).sum ≤ (blocks.map List.length).sum := by
  induction blocks with
  | nil => simp
  | cons b bs ih =>
    have hb := zero_carry_half b (h b (by simp))
    have hs := ih (fun c hc => h c (by simp [hc]))
    simp; omega

#print axioms scan_carry_plus_one
#print axioms scan_incAt
#print axioms conservation
#print axioms bounded_carry_zero
#print axioms literal_parking_counts
#print axioms reverse_forward
#print axioms forward_gap_exists
#print axioms equal_reverse_gap_separated
#print axioms stack_iff_intervals
#print axioms next_count_lt_two
#print axioms cutoff_block_half
#print axioms cutoff_blocks_half

end DisplacementReverse76
