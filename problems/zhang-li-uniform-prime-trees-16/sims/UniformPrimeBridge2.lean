import Std
namespace UniformPrimeBridge2

def period (n : Nat) : Nat :=
  if n ≤ 2 then 1 else if n ≤ 3 then 2 else if n ≤ 5 then 6 else
  if n ≤ 7 then 30 else if n ≤ 11 then 210 else if n ≤ 13 then 2310 else 30030

theorem period_pos (n : Nat) : 0 < period n := by
  unfold period
  split <;> try decide
  split <;> try decide
  split <;> try decide
  split <;> try decide
  split <;> try decide
  split <;> decide

theorem small_divisor_table : ∀ n : Fin 17, ∀ d : Fin 16,
  0 < d.val → d.val < n.val → d.val ∣ (Nat.gcd d.val (period n.val))^3 := by decide
theorem small_divisor (n d : Nat) (hn : n ≤ 16) (hd : 0 < d) (hdn : d < n) :
  d ∣ (Nat.gcd d (period n))^3 :=
  small_divisor_table ⟨n, by omega⟩ ⟨d, by omega⟩ hd hdn

theorem reduced_gcd (n d a : Nat) (hn : n ≤ 16) (hd : 0 < d) (hdn : d < n) :
    Nat.gcd a d = 1 ↔ Nat.gcd a (Nat.gcd d (period n)) = 1 := by
  constructor
  · intro h
    exact Nat.Coprime.coprime_dvd_right (Nat.gcd_dvd_left d (period n)) h
  · intro h
    have hp : Nat.gcd a ((Nat.gcd d (period n))^3) = 1 :=
      Nat.gcd_pow_right_of_gcd_eq_one h
    exact Nat.Coprime.coprime_dvd_right (small_divisor n d hn hd hdn) hp

theorem congruent_gcd (a b p d : Nat) (hd : d ∣ p) (h : a % p = b % p) :
    Nat.gcd a d = Nat.gcd b d := by
  have ha : Nat.gcd a d = Nat.gcd (a % p) d := by
    calc
      Nat.gcd a d = Nat.gcd (a % p + p * (a / p)) d := by rw [Nat.mod_add_div]
      _ = Nat.gcd (a % p) d := Nat.gcd_add_right_left_of_dvd (a % p) (Nat.dvd_trans hd (Nat.dvd_mul_right p (a / p)))
  have hb : Nat.gcd b d = Nat.gcd (b % p) d := by
    calc
      Nat.gcd b d = Nat.gcd (b % p + p * (b / p)) d := by rw [Nat.mod_add_div]
      _ = Nat.gcd (b % p) d := Nat.gcd_add_right_left_of_dvd (b % p) (Nat.dvd_trans hd (Nat.dvd_mul_right p (b / p)))
  rw [ha, hb, h]

theorem ordered_edge_period (n a b i j : Nat) (hn : n ≤ 16) (hij : i < j)
    (hj : j < n) (h : a % period n = b % period n) :
    Nat.gcd (a+i) (a+j) = 1 ↔ Nat.gcd (b+i) (b+j) = 1 := by
  have ha : a+j = (j-i)+(a+i) := by omega
  have hb : b+j = (j-i)+(b+i) := by omega
  have hs : (a+i) % period n = (b+i) % period n := by rw [Nat.add_mod a i, Nat.add_mod b i, h]
  rw [ha, hb, Nat.gcd_add_self_right, Nat.gcd_add_self_right]
  rw [reduced_gcd n (j-i) (a+i) hn (by omega) (by omega),
      reduced_gcd n (j-i) (b+i) hn (by omega) (by omega)]
  rw [congruent_gcd (a+i) (b+i) (period n) (Nat.gcd (j-i) (period n)) (Nat.gcd_dvd_right _ _) hs]

theorem edge_period (n a b : Nat) (i j : Fin n) (hn : n ≤ 16) (hij : i ≠ j)
    (h : a % period n = b % period n) :
    Nat.gcd (a+i.val) (a+j.val) = 1 ↔ Nat.gcd (b+i.val) (b+j.val) = 1 := by
  have hd : i.val ≠ j.val := fun hh => hij (Fin.ext hh)
  rcases Nat.lt_or_gt_of_ne hd with hlt | hgt
  · exact ordered_edge_period n a b i.val j.val hn hlt j.isLt h
  · rw [Nat.gcd_comm (a+i.val), Nat.gcd_comm (b+i.val)]
    exact ordered_edge_period n a b j.val i.val hn hgt i.isLt h

abbrev Edges (n : Nat) := List (Fin n × Fin n)
abbrev Interval (a n : Nat) := {x : Nat // a ≤ x ∧ x < a+n}

def loopless {n : Nat} (E : Edges n) : Prop := ∀ e ∈ E, e.1 ≠ e.2

def offsets {n : Nat} (a : Nat) (E : Edges n) (f : Fin n → Fin n) : Prop :=
  Function.Injective f ∧ Function.Surjective f ∧
  ∀ e ∈ E, Nat.gcd (a+(f e.1).val) (a+(f e.2).val) = 1

def actual {n : Nat} (a : Nat) (E : Edges n) (f : Fin n → Interval a n) : Prop :=
  Function.Injective f ∧ Function.Surjective f ∧
  ∀ e ∈ E, Nat.gcd (f e.1).val (f e.2).val = 1

def uniform {n : Nat} (E : Edges n) : Prop :=
  ∀ a : Nat, 0 < a → ∃ f : Fin n → Interval a n, actual a E f

def finite {n : Nat} (E : Edges n) : Prop :=
  ∀ a : Nat, a < period n → ∃ f : Fin n → Fin n, offsets a E f

theorem offsets_to_actual {n a : Nat} (E : Edges n) (f : Fin n → Fin n)
    (hf : offsets a E f) : ∃ g : Fin n → Interval a n, actual a E g := by
  let g : Fin n → Interval a n := fun i => ⟨a+(f i).val, by have := (f i).isLt; omega⟩
  refine ⟨g, ?_, ?_, ?_⟩
  · intro u v huv
    apply hf.1
    apply Fin.ext
    have h := congrArg Subtype.val huv
    change a+(f u).val = a+(f v).val at h
    omega
  · intro x
    let y : Fin n := ⟨x.val-a, by have := x.property; omega⟩
    obtain ⟨i,hi⟩ := hf.2.1 y
    refine ⟨i, Subtype.ext ?_⟩
    change a+(f i).val = x.val
    rw [hi]
    have := x.property
    change a+(x.val-a)=x.val
    omega
  · exact hf.2.2

theorem actual_to_offsets {n a : Nat} (E : Edges n) (f : Fin n → Interval a n)
    (hf : actual a E f) : ∃ g : Fin n → Fin n, offsets a E g := by
  let g : Fin n → Fin n := fun i => ⟨(f i).val-a, by have := (f i).property; omega⟩
  have hlabel (i : Fin n) : a+(g i).val = (f i).val := by
    have := (f i).property
    change a+((f i).val-a)=(f i).val
    omega
  refine ⟨g, ?_, ?_, ?_⟩
  · intro u v huv
    apply hf.1
    apply Subtype.ext
    rw [← hlabel u, ← hlabel v, huv]
  · intro j
    let x : Interval a n := ⟨a+j.val, by have := j.isLt; omega⟩
    obtain ⟨i,hi⟩ := hf.2.1 x
    refine ⟨i,Fin.ext ?_⟩
    change (f i).val-a=j.val
    rw [hi]
    change a+j.val-a=j.val
    omega
  · intro e he
    rw [hlabel, hlabel]
    exact hf.2.2 e he

theorem transfer_offsets {n a b : Nat} (E : Edges n) (hn : n ≤ 16) (hE : loopless E)
    (h : a % period n = b % period n) (f : Fin n → Fin n) (hf : offsets a E f) :
    offsets b E f := by
  refine ⟨hf.1, hf.2.1, ?_⟩
  intro e he
  exact (edge_period n a b (f e.1) (f e.2) hn (fun h => hE e he (hf.1 h)) h).mp (hf.2.2 e he)

theorem finite_iff_uniform {n : Nat} (E : Edges n) (hn : n ≤ 16) (hE : loopless E) :
    finite E ↔ uniform E := by
  constructor
  · intro h a _
    let r := a % period n
    obtain ⟨f,hf⟩ := h r (Nat.mod_lt _ (period_pos n))
    have hr : r % period n = a % period n := Nat.mod_mod _ _
    exact offsets_to_actual E f (transfer_offsets E hn hE hr f hf)
  · intro h r hr
    let a := r+period n
    obtain ⟨f,hf⟩ := h a (by have := period_pos n; dsimp [a]; omega)
    obtain ⟨g,hg⟩ := actual_to_offsets E f hf
    have ha : a % period n = r % period n := by simp [a]
    exact ⟨g, transfer_offsets E hn hE ha g hg⟩

def validB {n : Nat} (a : Nat) (E : Edges n) (f : List Nat) : Bool :=
  decide (f.length = n) && (decide f.Nodup &&
  (f.all (fun x => decide (x < n)) &&
  ((List.range n).all (fun x => f.contains x) &&
  E.all (fun e => decide (Nat.gcd (a+(f[e.1.val]?).getD 0) (a+(f[e.2.val]?).getD 0) = 1)))))

theorem validB_sound {n a : Nat} (E : Edges n) (f : List Nat) (h : validB a E f = true) :
    ∃ g : Fin n → Fin n, offsets a E g := by
  simp only [validB, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.contains_iff_mem] at h
  obtain ⟨hlen, hnd, hlt, hmem, hedge⟩ := h
  have hi (i : Fin n) : i.val < f.length := by have := i.isLt; omega
  let g : Fin n → Fin n := fun i => ⟨f[i.val]'(hi i), hlt _ (List.getElem_mem _)⟩
  refine ⟨g, ?_, ?_, ?_⟩
  · intro i j h
    apply Fin.ext
    apply hnd.eq_of_getElem_eq (hi i) (hi j)
    exact congrArg Fin.val h
  · intro j
    have hj : j.val ∈ f := hmem _ (List.mem_range.mpr j.isLt)
    obtain ⟨k,hk,hval⟩ := List.mem_iff_getElem.mp hj
    exact ⟨⟨k,by omega⟩, Fin.ext hval⟩
  · intro e he
    have hh := hedge e he
    rw [List.getElem?_eq_getElem (hi e.1), List.getElem?_eq_getElem (hi e.2)] at hh
    exact hh

def certB {n : Nat} (E : Edges n) (w : List (List Nat)) : Bool :=
  (List.range (period n)).all (fun r => w.any (validB r E))

theorem certB_sound {n : Nat} (E : Edges n) (w : List (List Nat)) (hn : n ≤ 16)
    (hE : loopless E) (hw : certB E w = true) : uniform E := by
  apply (finite_iff_uniform E hn hE).mp
  intro r hr
  have h := List.all_eq_true.mp hw r (List.mem_range.mpr hr)
  obtain ⟨f,_,hf⟩ := List.any_eq_true.mp h
  exact validB_sound E f hf

theorem uniform_transfer {n : Nat} (E F : Edges n) (g : Fin n → Fin n)
    (hinj : Function.Injective g) (hsurj : Function.Surjective g)
    (hedge : ∀ e ∈ E, (g e.1,g e.2) ∈ F) (hF : uniform F) : uniform E := by
  intro a ha
  obtain ⟨f,hf⟩ := hF a ha
  refine ⟨fun i => f (g i), ?_, ?_, ?_⟩
  · intro u v h
    exact hinj (hf.1 h)
  · intro x
    obtain ⟨j,hj⟩ := hf.2.1 x
    obtain ⟨i,hi⟩ := hsurj j
    exact ⟨i, by simp [hi,hj]⟩
  · intro e he
    exact hf.2.2 _ (hedge e he)

#print axioms period_pos
#print axioms small_divisor_table
#print axioms small_divisor
#print axioms reduced_gcd
#print axioms congruent_gcd
#print axioms ordered_edge_period
#print axioms edge_period
#print axioms offsets_to_actual
#print axioms actual_to_offsets
#print axioms transfer_offsets
#print axioms finite_iff_uniform
#print axioms validB_sound
#print axioms certB_sound
#print axioms uniform_transfer
end UniformPrimeBridge2
