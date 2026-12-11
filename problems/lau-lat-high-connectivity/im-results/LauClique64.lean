import Std

namespace LauClique64

/- The exact label slots of the paired-column construction. The left summand
   reserves vertex and internal hub-edge labels. The right summand labels the
   two columns of all pair blocks, indexed by a global low-label position. -/
def low (M i : Nat) : Nat := M + 1 + i
def high (M L i : Nat) : Nat := M + 2*L - i
def pairSum (M L : Nat) : Nat := 2*M + 2*L + 1

def firstHigh (i : Nat) : Bool := i % 4 == 1 || i % 4 == 2

def isHigh (i : Nat) (c : Bool) : Bool := firstHigh i ^^ c

def cell (M L i : Nat) (c : Bool) : Nat :=
  if isHigh i c then high M L i else low M i

def Slot (M L : Nat) := Sum (Fin M) (Fin L × Bool)

def label (M L : Nat) : Slot M L → Nat
  | .inl a => a.val + 1
  | .inr (i,c) => cell M L i.val c

theorem cell_bounds (M L i : Nat) (c : Bool) (hi : i < L) :
    M < cell M L i c ∧ cell M L i c ≤ M + 2*L := by
  unfold cell
  split <;> simp only [low, high] <;> omega

theorem cell_injective (M L i j : Nat) (c e : Bool)
    (hi : i < L) (hj : j < L) (he : cell M L i c = cell M L j e) :
    i = j ∧ c = e := by
  unfold cell at he
  split at he <;> split at he <;> simp only [low, high] at he
  · have hij : i = j := by omega
    subst j
    constructor
    · rfl
    · cases c <;> cases e <;> simp_all [isHigh]
  · omega
  · omega
  · have hij : i = j := by omega
    subst j
    constructor
    · rfl
    · cases c <;> cases e <;> simp_all [isHigh]

theorem cell_surjective (M L z : Nat) (hz : M < z) (hN : z ≤ M+2*L) :
    ∃ i : Fin L, ∃ c : Bool, cell M L i.val c = z := by
  by_cases h : z ≤ M+L
  · let i : Fin L := ⟨z-M-1, by omega⟩
    refine ⟨i, firstHigh i.val, ?_⟩
    have hb : isHigh i.val (firstHigh i.val) = false := by
      simp [isHigh]
    simp [cell, hb, low, i]
    omega
  · let i : Fin L := ⟨M+2*L-z, by omega⟩
    refine ⟨i, !(firstHigh i.val), ?_⟩
    have hb : isHigh i.val (!(firstHigh i.val)) = true := by
      cases h' : firstHigh i.val <;> simp [isHigh,h']
    simp [cell, hb, high, i]
    omega

theorem labels_exact (M L : Nat) :
    Function.Injective (label M L) ∧
    (∀ x : Slot M L, 1 ≤ label M L x ∧ label M L x ≤ M+2*L) ∧
    (∀ z : Nat, 1 ≤ z → z ≤ M+2*L → ∃ x : Slot M L, label M L x = z) := by
  constructor
  · intro x y he
    cases x with
    | inl a =>
      cases y with
      | inl b =>
        simp only [label] at he
        apply congrArg Sum.inl
        apply Fin.ext
        omega
      | inr b =>
        rcases b with ⟨j,e⟩
        have h := (cell_bounds M L j.val e j.isLt).1
        simp only [label] at he
        omega
    | inr a =>
      rcases a with ⟨i,c⟩
      cases y with
      | inl b =>
        have h := (cell_bounds M L i.val c i.isLt).1
        simp only [label] at he
        omega
      | inr b =>
        rcases b with ⟨j,e⟩
        simp only [label] at he
        obtain ⟨hij,hce⟩ := cell_injective M L i.val j.val c e i.isLt j.isLt he
        have hfin : i = j := Fin.ext hij
        subst j
        subst e
        rfl
  constructor
  · intro x
    cases x with
    | inl a =>
      simp only [label]
      have h := a.isLt
      omega
    | inr b =>
      rcases b with ⟨i,c⟩
      simp only [label]
      have h := cell_bounds M L i.val c i.isLt
      omega
  · intro z hz hN
    by_cases h : z ≤ M
    · exact ⟨.inl ⟨z-1, by omega⟩, by simp [label]; omega⟩
    · obtain ⟨i,c,he⟩ := cell_surjective M L z (by omega) hN
      exact ⟨.inr (i,c), he⟩

theorem complement_sum (M L i : Nat) (h : i < L) :
    cell M L i false + cell M L i true = pairSum M L := by
  cases h' : firstHigh i <;> simp [cell, isHigh, h', low, high, pairSum] <;> omega

theorem quad_sum (M L i : Nat) (c : Bool) (hi : i % 4 = 0) (h : i+3 < L) :
    cell M L i c + cell M L (i+1) c + cell M L (i+2) c +
      cell M L (i+3) c = 2*pairSum M L := by
  have h1 : (i+1)%4 = 1 := by omega
  have h2 : (i+2)%4 = 2 := by omega
  have h3 : (i+3)%4 = 3 := by omega
  cases c <;> simp [cell, isHigh, firstHigh, hi, h1, h2, h3, low, high, pairSum] <;> omega

def column (M L i : Nat) (c : Bool) : Nat → List Nat
  | 0 => []
  | n+1 => cell M L i c :: cell M L (i+1) c :: cell M L (i+2) c ::
      cell M L (i+3) c :: column M L (i+4) c n

theorem column_sum (M L i m : Nat) (c : Bool) (hi : i % 4 = 0)
    (h : i+4*m ≤ L) : (column M L i c m).sum = m * (2*pairSum M L) := by
  induction m generalizing i with
  | zero => simp [column]
  | succ m ih =>
    have ha := quad_sum M L i c hi (by omega)
    have hb := ih (i+4) (by omega) (by omega)
    rw [Nat.succ_mul]
    simp only [column, List.sum_cons]
    rw [hb]
    omega

/- Exact local swap effects. All statements use integer differences, not
   truncated natural subtraction. Vertex/edge position reassignment is a
   permutation of labels, so the peripheral weight is unchanged. -/
theorem unit_and_large (M L i : Nat) (hi : i%4=0) (h : i+3<L) :
    (cell M L (i+1) false : Int) - cell M L (i+2) false = 1 ∧
    (cell M L (i+1) false : Int) - cell M L i false = 2*(L-i)-2 := by
  have h1 : (i+1)%4 = 1 := by omega
  have h2 : (i+2)%4 = 2 := by omega
  simp [cell, isHigh, firstHigh, hi,h1,h2,low,high]
  omega

/- Exact termination of the balancing algorithm on the actual ordered list
   of hub deviations. UnitStep changes two distinct coordinates, of opposite
   sign, and nothing else. No idealized arbitrary redistribution is assumed. -/
def mass (l : List Int) : Nat := (l.map Int.toNat).sum

inductive UnitStep : List Int → List Int → Prop
  | pn (a b c : List Int) (p n : Int) (hp : 0 < p) (hn : n < 0) :
    UnitStep (a ++ [p] ++ b ++ [n] ++ c) (a ++ [p-1] ++ b ++ [n+1] ++ c)
  | np (a b c : List Int) (p n : Int) (hp : 0 < p) (hn : n < 0) :
    UnitStep (a ++ [n] ++ b ++ [p] ++ c) (a ++ [n+1] ++ b ++ [p-1] ++ c)

theorem unitStep_preserves {l l' : List Int} (h : UnitStep l l') :
    l'.sum = l.sum ∧ l'.length = l.length ∧ mass l' + 1 = mass l := by
  cases h with
  | pn a b c p n hp hn =>
    have hp' : (p-1).toNat + 1 = p.toNat := by omega
    have hn' : n.toNat = 0 := by omega
    have hn'' : (n+1).toNat = 0 := by omega
    simp [mass,List.sum_append,List.map_append,hn',hn''] <;> omega
  | np a b c p n hp hn =>
    have hp' : (p-1).toNat + 1 = p.toNat := by omega
    have hn' : n.toNat = 0 := by omega
    have hn'' : (n+1).toNat = 0 := by omega
    simp [mass,List.sum_append,List.map_append,hn',hn''] <;> omega

theorem mem_split64 {α : Type} (x : α) (l : List α) (h : x ∈ l) :
    ∃ a b, l = a ++ [x] ++ b := by
  induction l with
  | nil => simp at h
  | cons y ys ih =>
    rw [List.mem_cons] at h
    rcases h with h | h
    · subst y
      exact ⟨[],ys,rfl⟩
    · obtain ⟨a,b,he⟩ := ih h
      exact ⟨y::a,b,by simp [he]⟩

theorem unitStep_exists (l : List Int) (p n : Int) (hp : 0<p) (hn : n<0)
    (hpm : p∈l) (hnm : n∈l) : ∃ l', UnitStep l l' := by
  obtain ⟨a,b,he⟩ := mem_split64 p l hpm
  subst l
  have hne : n ≠ p := by omega
  have hmem : n∈a ∨ n∈b := by simpa [List.mem_append,hne,or_assoc] using hnm
  rcases hmem with hmem | hmem
  · obtain ⟨a1,a2,ha⟩ := mem_split64 n a hmem
    subst a
    refine ⟨a1++[n+1]++a2++[p-1]++b, ?_⟩
    simpa [List.append_assoc] using UnitStep.np a1 a2 b p n hp hn
  · obtain ⟨b1,b2,hb⟩ := mem_split64 n b hmem
    subst b
    refine ⟨a++[p-1]++b1++[n+1]++b2, ?_⟩
    simpa [List.append_assoc] using UnitStep.pn a b1 b2 p n hp hn

theorem sum_nonneg64 (l : List Int) (h : ∀ x∈l, 0≤x) : 0≤l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    omega

theorem sum_nonpos64 (l : List Int) (h : ∀ x∈l, x≤0) : l.sum≤0 := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    omega

theorem mass_zero (l : List Int) : mass l = 0 ↔ ∀ x∈l, x≤0 := by
  induction l with
  | nil => simp [mass]
  | cons x xs ih =>
    change x.toNat + mass xs = 0 ↔ ∀ y∈x::xs, y≤0
    constructor
    · intro h y hy
      rw [List.mem_cons] at hy
      rcases hy with he | hm
      · subst y; omega
      · exact (ih.mp (by omega)) y hm
    · intro h
      have hx := h x (by simp)
      have hm := ih.mpr (fun y hy => h y (by simp [hy]))
      omega

theorem zero_sum_mass_zero (l : List Int) (hs : l.sum=0) (hm : mass l=0) :
    ∀ x∈l, x=0 := by
  intro x hx
  have hnon := (mass_zero l).mp hm
  have hxx := hnon x hx
  obtain ⟨a,b,he⟩ := mem_split64 x l hx
  subst l
  have ha := sum_nonpos64 a (fun y hy => hnon y (by simp [List.mem_append,hy]))
  have hb := sum_nonpos64 b (fun y hy => hnon y (by simp [List.mem_append,hy]))
  simp [List.sum_append] at hs
  omega

theorem positive_negative (l : List Int) (hs : l.sum=0) (hm : 0<mass l) :
    ∃ p n : Int, 0<p ∧ n<0 ∧ p∈l ∧ n∈l := by
  have hp : ∃ p∈l, 0<p := by
    apply Classical.byContradiction
    intro hn
    have hnon : ∀ x∈l, x≤0 := by
      intro x hx
      apply Classical.byContradiction
      intro hneg
      exact hn ⟨x,hx,by omega⟩
    have hz := (mass_zero l).mpr hnon
    omega
  obtain ⟨p,hpm,hp⟩ := hp
  have hn : ∃ n∈l, n<0 := by
    apply Classical.byContradiction
    intro hno
    have hnon : ∀ x∈l, 0≤x := by
      intro x hx
      apply Classical.byContradiction
      intro hneg
      exact hno ⟨x,hx,by omega⟩
    obtain ⟨a,b,he⟩ := mem_split64 p l hpm
    subst l
    have ha := sum_nonneg64 a (fun y hy => hnon y (by simp [List.mem_append,hy]))
    have hb := sum_nonneg64 b (fun y hy => hnon y (by simp [List.mem_append,hy]))
    simp [List.sum_append] at hs
    omega
  obtain ⟨n,hnm,hn⟩ := hn
  exact ⟨p,n,hp,hn,hpm,hnm⟩

inductive UnitSteps : Nat → List Int → List Int → Prop
  | zero (l : List Int) : UnitSteps 0 l l
  | succ {k : Nat} {l l' l'' : List Int} :
      UnitStep l l' → UnitSteps k l' l'' → UnitSteps (k+1) l l''

theorem balancing_exact (l : List Int) (hs : l.sum=0) :
    ∃ l', UnitSteps (mass l) l l' ∧ (∀ x∈l', x=0) := by
  generalize he : mass l = m
  induction m using Nat.strongRecOn generalizing l with
  | ind m ih =>
    by_cases hzero : m=0
    · have hm : mass l = 0 := by omega
      refine ⟨l,?_,zero_sum_mass_zero l hs hm⟩
      rw [hzero]
      exact UnitSteps.zero l
    · have hpos : 0<mass l := by omega
      obtain ⟨p,n,hp,hn,hpm,hnm⟩ := positive_negative l hs hpos
      obtain ⟨l',hstep⟩ := unitStep_exists l p n hp hn hpm hnm
      obtain ⟨hs',_,hm'⟩ := unitStep_preserves hstep
      obtain ⟨l'',hsteps,hz⟩ := ih (mass l') (by omega) l' (hs'.trans hs) rfl
      refine ⟨l'',?_,hz⟩
      have hh := UnitSteps.succ hstep hsteps
      rwa [show mass l'+1=m by omega] at hh

#print axioms labels_exact
#print axioms complement_sum
#print axioms column_sum
#print axioms unit_and_large
#print axioms balancing_exact


/- The monotone improvement uses single-hub adjustments (vertex-edge swaps)
   rather than conserved group-total transfers. The block mode specifies the
   exact placement of each label, including the first-column swap. Item 0 is
   the peripheral vertex, item p+1 the edge to neighbor p. -/
inductive Mode where
  | normal | unit | large
  deriving DecidableEq

def pos (m : Mode) (c : Bool) (x : Nat) : Nat :=
  match m,c,x with
  | .large,false,x => x
  | .large,true,0 => 1
  | .large,true,1 => 0
  | .unit,false,0 => 2
  | .unit,false,1 => 1
  | .unit,false,2 => 0
  | .normal,_,0 | .unit,true,0 => 1
  | .normal,_,1 | .unit,true,1 => 2
  | .normal,_,2 | .unit,true,2 => 0
  | _,_,x => x

def invPos (m : Mode) (c : Bool) (x : Nat) : Nat :=
  match m,c,x with
  | .large,false,x => x
  | .large,true,0 => 1
  | .large,true,1 => 0
  | .unit,false,0 => 2
  | .unit,false,1 => 1
  | .unit,false,2 => 0
  | .normal,_,0 | .unit,true,0 => 2
  | .normal,_,1 | .unit,true,1 => 0
  | .normal,_,2 | .unit,true,2 => 1
  | _,_,x => x

theorem pos_inverse (m : Mode) (c : Bool) (x : Nat) :
    invPos m c (pos m c x)=x ∧ pos m c (invPos m c x)=x := by
  by_cases h0 : x=0
  · subst x; cases m <;> cases c <;> decide
  by_cases h1 : x=1
  · subst x; cases m <;> cases c <;> decide
  by_cases h2 : x=2
  · subst x; cases m <;> cases c <;> decide
  obtain ⟨z,hz⟩ : ∃ z : Nat, x=z+3 := ⟨x-3,by omega⟩
  subst x
  cases m <;> cases c <;> simp [pos,invPos]

theorem pos_bounds (q x : Nat) (hq : 3≤q) (hx : x<q) (m : Mode) (c : Bool) :
    pos m c x<q ∧ invPos m c x<q := by
  by_cases h0 : x=0
  · subst x; cases m <;> cases c <;> simp [pos,invPos] <;> omega
  by_cases h1 : x=1
  · subst x; cases m <;> cases c <;> simp [pos,invPos] <;> omega
  by_cases h2 : x=2
  · subst x; cases m <;> cases c <;> simp [pos,invPos] <;> omega
  obtain ⟨z,hz⟩ : ∃ z : Nat, x=z+3 := ⟨x-3,by omega⟩
  subst x
  cases m <;> cases c <;> simp [pos,invPos] <;> omega

def BlockItem (q Q : Nat) := Fin Q × Bool × Fin q

def Item (M q Q : Nat) := Sum (Fin M) (BlockItem q Q)

def placedLabel (M q Q : Nat) (mode : Fin Q → Mode) : Item M q Q → Nat
  | .inl a => a.val+1
  | .inr (b,c,x) => cell M (q*Q) (q*b.val+pos (mode b) c x.val) c

theorem block_index_bound (q Q b x : Nat) (hb : b<Q) (hx : x<q) :
    q*b+x<q*Q := by
  have h := Nat.mul_le_mul_left q (show b+1≤Q by omega)
  rw [Nat.mul_add] at h
  simp at h
  omega

theorem block_index_decode (q b x : Nat) (hq : 0<q) (hx : x<q) :
    (q*b+x)/q=b ∧ (q*b+x)%q=x := by
  rw [Nat.mul_add_div hq,Nat.mul_add_mod,Nat.div_eq_of_lt hx,Nat.mod_eq_of_lt hx]
  simp

theorem placed_labels_exact (M q Q : Nat) (hq : 3≤q) (mode : Fin Q → Mode) :
    Function.Injective (placedLabel M q Q mode) ∧
    (∀ x : Item M q Q, 1 ≤ placedLabel M q Q mode x ∧
       placedLabel M q Q mode x ≤ M+2*(q*Q)) ∧
    (∀ z : Nat, 1≤z → z≤M+2*(q*Q) → ∃ x, placedLabel M q Q mode x=z) := by
  have hb (b : Fin Q) (c : Bool) (x : Fin q) :=
    block_index_bound q Q b.val (pos (mode b) c x.val) b.isLt
      (pos_bounds q x.val hq x.isLt (mode b) c).1
  constructor
  · intro a b he
    cases a with
    | inl a =>
      cases b with
      | inl b =>
        simp only [placedLabel] at he
        apply congrArg Sum.inl
        apply Fin.ext
        omega
      | inr b =>
        rcases b with ⟨j,c,x⟩
        have h := (cell_bounds M (q*Q) _ c (hb j c x)).1
        simp only [placedLabel] at he
        omega
    | inr a =>
      rcases a with ⟨i,c,x⟩
      cases b with
      | inl b =>
        have h := (cell_bounds M (q*Q) _ c (hb i c x)).1
        simp only [placedLabel] at he
        omega
      | inr b =>
        rcases b with ⟨j,e,y⟩
        simp only [placedLabel] at he
        obtain ⟨hindex,hce⟩ := cell_injective M (q*Q) _ _ c e (hb i c x) (hb j e y) he
        subst e
        have di := block_index_decode q i.val (pos (mode i) c x.val) (by omega)
          (pos_bounds q x.val hq x.isLt (mode i) c).1
        have dj := block_index_decode q j.val (pos (mode j) c y.val) (by omega)
          (pos_bounds q y.val hq y.isLt (mode j) c).1
        have hij : i = j := by
          apply Fin.ext
          rw [←di.1,←dj.1,hindex]
        subst j
        have hp : pos (mode i) c x.val=pos (mode i) c y.val := by
          rw [←di.2,←dj.2,hindex]
        have hxy : x=y := by
          apply Fin.ext
          rw [←(pos_inverse (mode i) c x.val).1,←(pos_inverse (mode i) c y.val).1,hp]
        subst y
        rfl
  constructor
  · intro x
    cases x with
    | inl a =>
      simp only [placedLabel]
      have h := a.isLt
      omega
    | inr b =>
      rcases b with ⟨i,c,x⟩
      simp only [placedLabel]
      have h := cell_bounds M (q*Q) _ c (hb i c x)
      omega
  · intro z hz hN
    by_cases h : z≤M
    · exact ⟨.inl ⟨z-1,by omega⟩,by simp [placedLabel]; omega⟩
    · obtain ⟨i,c,he⟩ := cell_surjective M (q*Q) z (by omega) hN
      have hq' : 0<q := by omega
      let b : Fin Q := ⟨i.val/q,(Nat.div_lt_iff_lt_mul hq').2 (by simp [Nat.mul_comm])⟩
      let p := i.val%q
      have hp : p<q := Nat.mod_lt _ hq'
      let x : Fin q := ⟨invPos (mode b) c p,(pos_bounds q p hq hp (mode b) c).2⟩
      refine ⟨.inr (b,c,x),?_⟩
      simp only [placedLabel,x,(pos_inverse (mode b) c p).2]
      have hindex : q*b.val+p=i.val := Nat.div_add_mod _ _
      rw [hindex,he]

def literalColumn (M L i q : Nat) (m : Mode) (c : Bool) : List Nat :=
  (List.range' 0 q).map (fun x => cell M L (i+pos m c x) c)

theorem column_eq_range (M L i n : Nat) (c : Bool) :
    column M L i c n = (List.range' i (4*n)).map (fun x => cell M L x c) := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    rw [show 4*(n+1)=4+4*n by omega,←List.range'_append (s:=i) (m:=4) (n:=4*n) (step:=1)]
    simp [column,ih,List.range'_succ,Nat.add_assoc]

theorem literalColumn_sum (M L i n : Nat) (m : Mode) (c : Bool)
    (hn : 0<n) (hi : i%4=0) (h : i+4*n≤L) :
    (literalColumn M L i (4*n) m c).sum = n*(2*pairSum M L) := by
  have hbase := column_sum M L i n c hi h
  rw [column_eq_range] at hbase
  have hn' : 4*n=3+(4*n-3) := by omega
  rw [hn',←List.range'_append (s:=i) (m:=3) (n:=4*n-3) (step:=1)] at hbase
  unfold literalColumn
  rw [hn',←List.range'_append (s:=0) (m:=3) (n:=4*n-3) (step:=1)]
  simp only [List.map_append,List.sum_append,Nat.one_mul,Nat.zero_add]
    at hbase ⊢
  have he : (List.range' 3 (4*n-3)).map (fun x => cell M L (i+pos m c x) c) =
      (List.range' (i+3) (4*n-3)).map (fun x => cell M L x c) := by
    apply List.ext_getElem
    · simp
    · intro j h1 h2
      simp only [List.getElem_map,List.getElem_range',Nat.one_mul]
      have hp : pos m c (3+j)=3+j := by
        cases m <;> cases c <;> simp [pos,Nat.add_comm 3 j]
      rw [hp,Nat.add_assoc]
  rw [he]
  cases m <;> cases c <;> simp [List.range'_succ,pos,Nat.add_assoc] at hbase ⊢ <;> omega

theorem edge_pair_exact (M L i x : Nat) (m : Mode) (hx : 1≤x)
    (h : i+x<L) (h4 : i+3<L) (hi : i%4=0) :
    cell M L (i+pos m false x) false + cell M L (i+pos m true x) true =
    pairSum M L + (if x=1 then match m with
      | .normal => 0 | .unit => 1 | .large => 2*(L-i)-2 else 0) := by
  have h1 : (i+1)%4=1 := by omega
  have h2 : (i+2)%4=2 := by omega
  rcases Nat.eq_or_lt_of_le hx with hx | hx
  · subst x
    cases m <;> simp [pos,cell,isHigh,firstHigh,hi,h1,h2,low,high,pairSum] <;> omega
  · by_cases hx2 : x=2
    · subst x
      cases m <;> simp [pos] <;> exact complement_sum M L _ (by omega)
    · have hp (c : Bool) : pos m c x=x := by
        have hx3 : x=3+(x-3) := by omega
        rw [hx3]
        cases m <;> cases c <;> simp [pos,Nat.add_comm 3 (x-3)]
      simp [hp,show x≠1 by omega,complement_sum M L _ h]

theorem adjustment_budget (M L i B base q H b : Nat) (hb : b<H)
    (hbase : base≤B) (hi : i=q*b) (hL : i+3<L) :
    ∃ u : Nat, u≤2*M+3+2*q*(H-1)+B ∧
      base+(2*(L-i)-2)+u=pairSum M L+B := by
  refine ⟨2*M+3+2*i+B-base,?_ ,?_⟩
  · have hh := Nat.mul_le_mul_left q (show b≤H-1 by omega)
    rw [Nat.mul_assoc]
    omega
  · unfold pairSum
    omega

#print axioms placed_labels_exact
#print axioms literalColumn_sum
#print axioms edge_pair_exact
#print axioms adjustment_budget

end LauClique64
