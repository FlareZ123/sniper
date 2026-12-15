import Mask96

namespace Checker96
open Quotient96 Mask96

def Approx (m : Mask) (l : List V) : Prop :=
  ∀ v, memMask v m → ∃ s : List V, s.Sublist l ∧ total s=v

theorem approx_one (l : List V) : Approx 1 l := by
  intro v hv
  have h : code v=0 := by
    change (1 : Nat).testBit (code v)=true at hv
    have h' : (2^0 : Nat).testBit (code v)=true := hv
    rw [Nat.testBit_two_pow] at h'
    exact (of_decide_eq_true h').symm
  have hv0 : v=zero := code_inj (h.trans (by rfl))
  exact ⟨[],List.nil_sublist l,hv0.symm⟩

theorem approx_subset {m n : Mask} {l : List V} (h : subsetMask m n=true) (hn : Approx n l) : Approx m l :=
  fun v hv => hn v (subset_sound h hv)

theorem approx_cons {m : Mask} {l : List V} (hm : Approx m l) (a : V) : Approx (m ||| translate a m) (a::l) := by
  intro v hv
  rcases (mem_union _ _ _).mp hv with h | h
  · obtain ⟨s,hs,ht⟩ := hm v h
    exact ⟨s,hs.cons a,ht⟩
  · obtain ⟨x,hx,rfl⟩ := translate_mem a m v h
    obtain ⟨s,hs,rfl⟩ := hm x hx
    exact ⟨a::s,hs.cons_cons a,rfl⟩

def clash (B m : Mask) (a : V) : Bool := decide (translate a m &&& B ≠ 0)

theorem clash_cons {B m : Mask} {bad : V → Prop} {l : List V} {a : V}
    (hB : ∀ v, memMask v B → bad v) (hm : Approx m l) (hs : Safe bad (a::l)) : clash B m a=false := by
  cases h : clash B m a with
  | false => rfl
  | true =>
    have hc : translate a m &&& B ≠ 0 := of_decide_eq_true h
    obtain ⟨k,hk,hb⟩ := disjoint_false_sound hc
    have hlt : k < 625 := rotate_bit_bound .d a.2.2.2 _ k hk
    -- All bits of B have a literal vector interpretation via decode.
    let v := decode k
    have hcode : code v=k := by
      unfold v code decode; dsimp; omega
    have hv : memMask v (translate a m) := by unfold memMask; rwa [hcode]
    have hvB : memMask v B := by unfold memMask; rwa [hcode]
    obtain ⟨x,hx,he⟩ := translate_mem a m v hv
    obtain ⟨s,hs',ht⟩ := hm x hx
    have htot : total (a::s)=v := by simp [total,ht,he]
    exact False.elim (hs (a::s) (hs'.cons_cons a) (by simp) (htot ▸ hB v hvB))

-- A local certificate table has one row per cardinality; each mask in a row
-- is an UNDERapproximation of the subset sums of some safe list. Soundness only
-- requires the table collectively to cover every safe list (not exactness).
abbrev Table := List (List Mask)

def checkStep (B : Mask) (D : List V) (row next : List Mask) : Bool :=
  row.all (fun m => D.all (fun a => clash B m a || next.any (fun n => subsetMask n (m ||| translate a m))))

def checkTail (B : Mask) (D : List V) : Table → Bool
  | row::next::tail => checkStep B D row next && checkTail B D (next::tail)
  | _ => true

def checkTable (B : Mask) (D : List V) (T : Table) : Bool :=
  (T.headD []).any (fun m => subsetMask m 1) && checkTail B D T

theorem step_at {B : Mask} {D : List V} {T : Table} (h : checkTail B D T=true)
    (n : Nat) (hn : n+1<T.length) : checkStep B D T[n] T[n+1]=true := by
  induction n generalizing T with
  | zero =>
    cases T with
    | nil => simp at hn
    | cons row rest =>
      cases rest with
      | nil => simp at hn
      | cons next tail => exact (Bool.and_eq_true_iff.mp h).1
  | succ n ih =>
    cases T with
    | nil => simp at hn
    | cons row rest =>
      cases rest with
      | nil => simp at hn
      | cons next tail =>
        have ht := (Bool.and_eq_true_iff.mp h).2
        exact ih ht (by simp at hn ⊢; omega)

theorem table_complete {B : Mask} {bad : V → Prop} {D : List V} {T : Table}
    (hB : ∀ v, memMask v B → bad v) (hT : checkTable B D T=true)
    (l : List V) (hlen : l.length<T.length) (hD : ∀ x ∈ l, x ∈ D) (hs : Safe bad l) :
    ∃ m ∈ T[l.length], Approx m l := by
  induction l with
  | nil =>
    have hbase := (Bool.and_eq_true_iff.mp hT).1
    obtain ⟨m,hm,hsub⟩ := List.any_eq_true.mp hbase
    refine ⟨m,?_,approx_subset hsub (approx_one [])⟩
    cases T with
    | nil => simp at hlen
    | cons row rest => exact hm
  | cons a l ih =>
    have hlen' : l.length<T.length := by simp at hlen; omega
    have hD' : ∀ x ∈ l, x ∈ D := fun x hx => hD x (by simp [hx])
    have hs' := safe_sublist (List.Sublist.cons a (List.Sublist.refl l)) hs
    obtain ⟨m,hm,happrox⟩ := ih hlen' hD' hs'
    have hstep := step_at (Bool.and_eq_true_iff.mp hT).2 l.length (by simpa using hlen)
    have hnext := List.all_eq_true.mp (List.all_eq_true.mp hstep m hm) a (hD a (by simp))
    rw [clash_cons hB happrox hs] at hnext
    simp only [Bool.false_or] at hnext
    obtain ⟨n,hn,hsub⟩ := List.any_eq_true.mp hnext
    exact ⟨n,hn,approx_subset hsub (approx_cons happrox a)⟩

-- For merging, only nonzero sums are selected from the right group. Their
-- witnesses are necessarily nonempty. Zero may be used on the left as empty.
-- Binary divide-and-conquer avoids scanning all 625 positions of each
-- sparse local mask. Soundness does not require enumeration completeness.
def indices (m : Mask) : Nat → List Nat
  | 0 => if m.testBit 0 then [0] else []
  | k+1 => if m=0 then [] else
      indices (m &&& (2^(2^k)-1)) k ++ (indices (m >>> (2^k)) k).map (fun i => 2^k+i)

theorem indices_sound (m : Mask) (k i : Nat) (h : i ∈ indices m k) : m.testBit i=true := by
  induction k generalizing m i with
  | zero =>
    by_cases hm : m.testBit 0=true
    · simp [indices,hm] at h; simpa [h] using hm
    · simp [indices,hm] at h
  | succ k ih =>
    by_cases hm : m=0
    · simp [indices,hm] at h
    · simp only [indices,if_neg hm,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨j,hj,rfl⟩
      · have hb := ih _ _ h
        simp only [Nat.testBit_and,Bool.and_eq_true] at hb
        exact hb.1
      · have hb := ih _ _ hj
        rw [Nat.testBit_shiftRight] at hb
        simpa [Nat.add_comm] using hb

def points (m : Mask) : List V := (indices m 10).filterMap (fun n =>
    if n>0 ∧ n<625 then some (decode n) else none)

theorem points_mem {m : Mask} {v : V} (h : v ∈ points m) : memMask v m ∧ v≠zero := by
  obtain ⟨n,hn,he⟩ := List.mem_filterMap.mp h
  by_cases hlt : n>0 ∧ n<625
  · simp [hlt] at he; subst v
    have hc : code (decode n)=n := by unfold code decode; dsimp; omega
    refine ⟨?_,?_⟩
    · unfold memMask; rw [hc]; exact indices_sound m 10 n hn
    · intro hz
      have hh := congrArg code hz
      rw [hc] at hh
      have hzero : code zero=0 := rfl
      omega
  · simp [hlt] at he

def merge (m : Mask) (vs : List V) : Mask :=
  match vs with
  | [] => m
  | v::rest => translate v m ||| merge m rest

def clashes (B m : Mask) (vs : List V) : Bool := vs.any (clash B m)

theorem merge_approx {m n : Mask} {l r : List V} (hm : Approx m l) (hn : Approx n r)
    (vs : List V) (hvs : ∀ v ∈ vs, memMask v n) : Approx (merge m vs) (l++r) := by
  induction vs with
  | nil =>
    intro v hv
    obtain ⟨s,hs,ht⟩ := hm v hv
    exact ⟨s,by simpa using hs.append (List.nil_sublist r),ht⟩
  | cons a vs ih =>
    intro v hv
    rcases (mem_union _ _ _).mp hv with h | h
    · obtain ⟨x,hx,he⟩ := translate_mem a m v h
      obtain ⟨s,hs,ht⟩ := hm x hx
      obtain ⟨t,ht',htot⟩ := hn a (hvs a (by simp))
      refine ⟨s++t,hs.append ht',?_⟩
      rw [total_append,ht,htot,add_comm,he]
    · exact ih (fun x hx => hvs x (by simp [hx])) v h

theorem clash_merge {B m n : Mask} {bad : V → Prop} {l r : List V}
    (hB : ∀ v, memMask v B → bad v) (hm : Approx m l) (hn : Approx n r)
    (vs : List V) (hvs : ∀ v ∈ vs, memMask v n ∧ v≠zero) (hs : Safe bad (l++r)) :
    clashes B m vs=false := by
  cases h : clashes B m vs with
  | false => rfl
  | true =>
    obtain ⟨a,ha,hcl⟩ := List.any_eq_true.mp h
    have hc : translate a m &&& B ≠ 0 := of_decide_eq_true hcl
    obtain ⟨k,hk,hb⟩ := disjoint_false_sound hc
    have hlt : k < 625 := rotate_bit_bound .d a.2.2.2 _ k hk
    let v := decode k
    have hcode : code v=k := by unfold v code decode; dsimp; omega
    have hv : memMask v (translate a m) := by unfold memMask; rwa [hcode]
    have hvB : memMask v B := by unfold memMask; rwa [hcode]
    obtain ⟨x,hx,he⟩ := translate_mem a m v hv
    obtain ⟨s,hs',ht⟩ := hm x hx
    obtain ⟨t,ht',htot⟩ := hn a (hvs a ha).1
    have htn : t≠[] := by intro hz; subst t; exact (hvs a ha).2 htot.symm
    have hsn : s++t≠[] := by simp [htn]
    have htotal : total (s++t)=v := by rw [total_append,ht,htot,add_comm,he]
    exact False.elim (hs (s++t) (hs'.append ht') hsn (htotal ▸ hB v hvB))

-- Verifier may process arbitrary approximating local tables. The recursive
-- check is true precisely when the supplied overapproximation is excluded.
def blockGo (B m : Mask) : List Table → List Nat → Bool
  | [], [] => false
  | T::Ts, n::ns =>
    if n=0 then blockGo B m Ts ns else
    if h : n<T.length then
      T[n].all (fun p => let vs := points p; clashes B m vs || blockGo B (merge m vs) Ts ns)
    else false
  | _,_ => false

def TablesValid (B : Mask) : List Fiber → List Table → Prop
  | [],[] => True
  | g::gs,T::Ts => checkTable B g.members T=true ∧ TablesValid B gs Ts
  | _,_ => False

theorem blockGo_sound {B m : Mask} {bad : V → Prop} {gs bs : List _} {l pre : List V} {Ts : List Table}
    (hB : ∀ v, memMask v B → bad v) (hT : TablesValid B gs Ts)
    (hf : Filled gs bs l) (hm : Approx m pre) (hs : Safe bad (pre++l)) (hc : blockGo B m Ts bs=true) : False := by
  induction hf generalizing Ts m pre with
  | nil => cases Ts <;> simp [blockGo] at hc
  | @cons g gs n ns xs ys hmem hlen hfill ih =>
    cases Ts with
    | nil => simp [TablesValid] at hT
    | cons T Ts =>
      simp only [TablesValid] at hT
      by_cases hn : n=0
      · have hx : xs=[] := List.length_eq_zero_iff.mp (hlen.trans hn)
        subst xs; subst n
        have hc' : blockGo B m Ts ns=true := by simpa [blockGo] using hc
        exact ih hT.2 hm (by simpa using hs) hc'
      by_cases hlt : n<T.length
      · have hs' : Safe bad xs := safe_sublist ((List.sublist_append_left xs ys).trans (List.sublist_append_right pre (xs++ys))) hs
        obtain ⟨p,hp,happrox⟩ := table_complete hB hT.1 xs (hlen ▸ hlt) hmem hs'
        have hp' : p ∈ T[n] := by simpa [hlen] using hp
        have hcheck : clashes B m (points p) || blockGo B (merge m (points p)) Ts ns = true := by
          simp only [blockGo,if_neg hn,dif_pos hlt,List.all_eq_true] at hc
          exact hc p hp' 
        have hpre : Safe bad (pre++xs) := by
          apply safe_sublist _ hs
          rw [←List.append_assoc]
          simpa using List.sublist_append_left (pre++xs) ys
        have hcl := clash_merge hB hm happrox (points p) (fun v hv => points_mem hv) hpre
        rw [hcl] at hcheck
        simp only [Bool.false_or] at hcheck
        have hmer := merge_approx hm happrox (points p) (fun v hv => (points_mem hv).1)
        exact ih hT.2 hmer (by simpa [List.append_assoc] using hs) hcheck
      · simp [blockGo,hn,hlt] at hc

-- A check that a profile of length <=12 is blocked.
def checkBlock (B : Mask) (Ts : List Table) (b : List Nat) : Bool :=
  decide (b.sum≤12) && blockGo B 1 Ts b

theorem block_sound {B : Mask} {bad : V → Prop} {gs : List Fiber} {Ts : List Table} {b : List Nat}
    (hB : ∀ v, memMask v B → bad v) (hT : TablesValid B gs Ts) (hc : checkBlock B Ts b=true) :
    b.sum≤12 ∧ ∀ l, Filled gs b l → ¬ Safe bad l := by
  refine ⟨of_decide_eq_true (Bool.and_eq_true_iff.mp hc).1,?_⟩
  intro l hf hs
  exact blockGo_sound hB hT hf (approx_one []) hs (Bool.and_eq_true_iff.mp hc).2

#print axioms table_complete
#print axioms blockGo_sound
#print axioms block_sound
end Checker96
