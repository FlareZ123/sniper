import Std

namespace MatchingDecrements24

/-- An injective image of a duplicate-free list is duplicate-free. -/
theorem nodup_map_inj {α β : Type} (f : α -> β)
    (hinj : forall x y, f x=f y -> x=y) (l : List α) (hn : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons, List.map_cons] at hn ⊢
    constructor
    · intro h
      obtain ⟨y,hy,he⟩ := List.mem_map.mp h
      have hxy := hinj y x he
      subst y
      exact hn.1 hy
    · exact ih hn.2

theorem filter_complement {α : Type} (l : List α) (p : α -> Bool) :
    (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases h : p a <;> simp [h] <;> omega

def count {w : Nat} (A : Fin w -> Bool) : Nat := ((List.finRange w).filter A).length

/-- Exact matching decrement bound for active subsets of consecutive layers.
    The matching is represented by distinct input and output positions. -/
theorem matching_decrement {w v m : Nat} (A : Fin w -> Bool) (B : Fin v -> Bool)
    (input : Fin m -> Fin w) (output : Fin m -> Fin v)
    (hi : forall x y, input x=input y -> x=y)
    (ho : forall x y, output x=output y -> x=y)
    (hactive : forall k, A (input k)=true -> B (output k)=true) :
    count A + m <= w + count B := by
  let yes := (List.finRange m).filter (fun k => A (input k))
  let no := (List.finRange m).filter (fun k => !A (input k))
  have hyn : yes.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange m)
  have hnn : no.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange m)
  have hout : (yes.map output) ⊆ (List.finRange v).filter B := by
    intro j hj
    obtain ⟨k,hk,hkj⟩ := List.mem_map.mp hj
    have ha := (List.mem_filter.mp hk).2
    exact List.mem_filter.mpr ⟨List.mem_finRange j, hkj ▸ hactive k ha⟩
  have hin : (no.map input) ⊆ (List.finRange w).filter (fun i => !A i) := by
    intro i hi'
    obtain ⟨k,hk,hki⟩ := List.mem_map.mp hi'
    have ha := (List.mem_filter.mp hk).2
    exact List.mem_filter.mpr ⟨List.mem_finRange i, hki ▸ ha⟩
  have h1 := List.Nodup.length_le_of_subset (nodup_map_inj output ho yes hyn) hout
  have h2 := List.Nodup.length_le_of_subset (nodup_map_inj input hi no hnn) hin
  simp only [List.length_map] at h1 h2
  have hm := filter_complement (List.finRange m) (fun k => A (input k))
  have hw := filter_complement (List.finRange w) A
  change yes.length + no.length = (List.finRange m).length at hm
  simp only [List.length_finRange] at hm hw
  unfold count
  omega

/-- Given any vertex cover of the bipartite layer graph, the successor mask
    is determined by the active bits on the cover's input vertices and the
    successor bits on the cover's output vertices. This is the exact OR-map
    image-size mechanism in the matching-capacity lemma. -/
theorem cover_output_eq {w v a b : Nat} (edge : Fin w -> Fin v -> Prop)
    (cin : Fin a -> Fin w) (cout : Fin b -> Fin v)
    (cover : forall i j, edge i j -> (Exists fun k => cin k=i) \/ (Exists fun k => cout k=j))
    (A A' : Fin w -> Bool) (B B' : Fin v -> Bool)
    (hs : forall j, B j=true <-> Exists fun i => A i=true /\ edge i j)
    (hs' : forall j, B' j=true <-> Exists fun i => A' i=true /\ edge i j)
    (hcin : forall k, A (cin k)=A' (cin k)) (hcout : forall k, B (cout k)=B' (cout k)) :
    B=B' := by
  funext j
  by_cases hj : Exists fun k => cout k=j
  · obtain ⟨k,hk⟩ := hj
    simpa [hk] using hcout k
  · have hiff : B j=true <-> B' j=true := by
      rw [hs,hs']
      constructor
      · intro h
        obtain ⟨i,ha,he⟩ := h
        rcases cover i j he with hci | hco
        · obtain ⟨k,hk⟩ := hci
          have hh := hcin k
          rw [hk] at hh
          exact ⟨i,hh ▸ ha,he⟩
        · exact False.elim (hj hco)
      · intro h
        obtain ⟨i,ha,he⟩ := h
        rcases cover i j he with hci | hco
        · obtain ⟨k,hk⟩ := hci
          have hh := hcin k
          rw [hk] at hh
          exact ⟨i,hh.symm ▸ ha,he⟩
        · exact False.elim (hj hco)
    cases hB : B j <;> cases hB' : B' j <;> simp_all

/-- Finite binary code in ordinary positional notation. -/
def bitCode (f : Nat -> Bool) : Nat -> Nat
  | 0 => 0
  | n+1 => 2*bitCode f n + if f n then 1 else 0

theorem bitCode_bound (f : Nat -> Bool) (n : Nat) : bitCode f n < 2^n := by
  induction n with
  | zero => simp [bitCode]
  | succ n ih =>
    rw [bitCode,Nat.pow_succ]
    cases f n <;> simp <;> omega

theorem bitCode_inj (f g : Nat -> Bool) (n : Nat) (he : bitCode f n=bitCode g n) :
    forall i, i<n -> f i=g i := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    rw [bitCode,bitCode] at he
    have hh : f n=g n := by
      cases hf : f n <;> cases hg : g n <;> simp [hf,hg] at he ⊢ <;> omega
    have hc : bitCode f n=bitCode g n := by rw [hh] at he; omega
    intro i hi
    by_cases h : i=n
    · simpa [h] using hh
    · exact ih hc i (by omega)

def coverBit {w v a b : Nat} (cin : Fin a -> Fin w) (cout : Fin b -> Fin v)
    (A : Fin w -> Bool) (B : Fin v -> Bool) (k : Nat) : Bool :=
  if h : k<a then A (cin ⟨k,h⟩)
  else if h' : k-a<b then B (cout ⟨k-a,h'⟩) else false

theorem cover_code_inj {w v a b : Nat} (edge : Fin w -> Fin v -> Prop)
    (cin : Fin a -> Fin w) (cout : Fin b -> Fin v)
    (cover : forall i j, edge i j -> (Exists fun k => cin k=i) \/ (Exists fun k => cout k=j))
    (A A' : Fin w -> Bool) (B B' : Fin v -> Bool)
    (hs : forall j, B j=true <-> Exists fun i => A i=true /\ edge i j)
    (hs' : forall j, B' j=true <-> Exists fun i => A' i=true /\ edge i j)
    (he : bitCode (coverBit cin cout A B) (a+b)=bitCode (coverBit cin cout A' B') (a+b)) :
    B=B' := by
  have h := bitCode_inj _ _ _ he
  apply cover_output_eq edge cin cout cover A A' B B' hs hs'
  · intro k
    have hh := h k.val (by omega)
    simpa [coverBit,k.isLt] using hh
  · intro k
    have hh := h (a+k.val) (by omega)
    have ha : Not (a+k.val<a) := by omega
    have hb : a+k.val-a<b := by omega
    simpa [coverBit,ha,hb] using hh

/-- Pigeonhole for injectively encoded finite indices. -/
theorem finite_injection_bound {n cap : Nat} (f : Fin n -> Nat)
    (hrange : forall x, f x < cap)
    (hinj : forall x y, f x = f y -> x = y) : n <= cap := by
  have hn : (List.ofFn f).Nodup := by
    rw [List.Nodup, List.pairwise_iff_getElem]
    intro i j hi hj hij heq
    simp only [List.getElem_ofFn] at heq
    have h := hinj _ _ heq
    have hh := congrArg Fin.val h
    simp only at hh
    omega
  have hs : List.Subset (List.ofFn f) (List.range cap) := by
    intro u hu
    obtain ⟨x, rfl⟩ := List.mem_ofFn.mp hu
    exact List.mem_range.mpr (hrange x)
  simpa using List.Nodup.length_le_of_subset hn hs

/-- Any family of N distinct successor masks has size at most 2^(a+b),
    where a+b is the size of the specified bipartite vertex cover. -/
theorem cover_capacity {w v a b n : Nat} (edge : Fin w -> Fin v -> Prop)
    (cin : Fin a -> Fin w) (cout : Fin b -> Fin v)
    (cover : forall i j, edge i j -> (Exists fun k => cin k=i) \/ (Exists fun k => cout k=j))
    (A : Fin n -> Fin w -> Bool) (B : Fin n -> Fin v -> Bool)
    (hs : forall x j, B x j=true <-> Exists fun i => A x i=true /\ edge i j)
    (hinj : forall x y, B x=B y -> x=y) : n<=2^(a+b) := by
  apply finite_injection_bound (f := fun x => bitCode (coverBit cin cout (A x) (B x)) (a+b))
  · intro x; exact bitCode_bound _ _
  · intro x y he
    exact hinj x y (cover_code_inj edge cin cout cover (A x) (A y) (B x) (B y) (hs x) (hs y) he)

/-- Prefix sums of an integer-valued nonnegative sequence. -/
def sum0 (f : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | n+1 => sum0 f n + f n

def decrement (u c : Nat -> Nat) (j : Nat) : Nat := u j+c (j+1)-c j

/-- The nonnegative decrement code telescopes. With c(D)=0 its total budget
    is at most the sum of unmatched counts. -/
theorem decrement_telescope (u c : Nat -> Nat) (D : Nat)
    (hb : forall j, j<D -> c j<=u j+c (j+1)) :
    sum0 (decrement u c) D+c 0=sum0 u D+c D := by
  induction D with
  | zero => simp [sum0]
  | succ D ih =>
    have hh := ih (fun j hj => hb j (by omega))
    have hb' := hb D (by omega)
    simp only [sum0, decrement]
    omega

theorem decrement_budget (u c : Nat -> Nat) (D : Nat)
    (hb : forall j, j<D -> c j<=u j+c (j+1)) (hzero : c D=0) :
    sum0 (decrement u c) D<=sum0 u D := by
  have h := decrement_telescope u c D hb
  omega

/-- A prefix of the decrement sequence and the final count of that prefix
    uniquely recover all earlier counts by backward subtraction. -/
theorem prefix_decode (u c c' : Nat -> Nat) (t : Nat)
    (hb : forall j, j<t -> c j<=u j+c (j+1))
    (hb' : forall j, j<t -> c' j<=u j+c' (j+1))
    (he : c t=c' t) (hd : forall j, j<t -> decrement u c j=decrement u c' j) :
    forall j, j<=t -> c j=c' j := by
  induction t with
  | zero =>
    intro j hj
    have h : j=0 := by omega
    simpa [h] using he
  | succ t ih =>
    have hh := hd t (by omega)
    have h1 := hb t (by omega)
    have h2 := hb' t (by omega)
    unfold decrement at hh
    have hlast : c t=c' t := by omega
    intro j hj
    by_cases h : j=t+1
    · simpa [h] using he
    · exact ih (fun k hk => hb k (by omega)) (fun k hk => hb' k (by omega)) hlast (fun k hk => hd k (by omega)) j (by omega)

#print axioms matching_decrement
#print axioms cover_output_eq
#print axioms cover_code_inj
#print axioms cover_capacity
#print axioms decrement_telescope
#print axioms decrement_budget
#print axioms prefix_decode

end MatchingDecrements24
