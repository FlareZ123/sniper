import Std

namespace TwoSiteOnline104

inductive Outcome where
  | zero | one | high
  deriving DecidableEq, Repr

structure Low where
  a : Nat
  b : Nat
  deriving DecidableEq, Repr

def park (q : Low) (r p : Nat) : Option Outcome :=
  if 2 + r ≤ p then some .high
  else if 1 ≤ p ∧ q.b = 0 then some .one
  else if q.a = 0 then some .zero else none

def advance (m : Nat) (q : Low) : Outcome → Low
  | .zero => ⟨m, q.b - 1⟩
  | .one => ⟨q.a - 1, m⟩
  | .high => ⟨q.a - 1, q.b - 1⟩

-- This relaxed game permits fresh, independent tail completions at every node.
-- An actual online injection induces such a game by projecting to sites 0,1.
def Emb (n t s : Nat) : Nat → Low → Low → Prop
  | 0, _, _ => True
  | h+1, q, Q => ∃ (r R : Nat) (f : Nat → Nat), r ≤ t ∧ R ≤ s ∧
      (∀ i j, i < n → j < n → (park Q R i).isSome = true →
        (park Q R j).isSome = true → f i = f j → i = j) ∧
      (∀ i v, i < n → park Q R i = some v →
        ∃ u, f i < n ∧ park q r (f i) = some u ∧
          Emb n t s h (advance t q u) (advance s Q v))

private theorem imageBound (a m : Nat) (f : Nat → Nat) (l : List Nat)
    (inj : ∀ i j, i < m → j < m → f (a+i) = f (a+j) → i = j)
    (mem : ∀ i, i < m → f (a+i) ∈ l) : m ≤ l.length := by
  let g := fun i : Nat => f (a+i)
  have hn : ((List.range m).map g).Nodup := by
    change List.Pairwise (· ≠ ·) ((List.range m).map g)
    rw [List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro i j hi hj hne heq
    exact hne (inj i j (List.mem_range.mp hi) (List.mem_range.mp hj) heq)
  have hs : (List.range m).map g ⊆ l := by
    intro x hx
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
    exact mem i (List.mem_range.mp hi)
  have h := hn.length_le_of_subset hs
  simpa [g] using h

private theorem bound (a m b : Nat) (f : Nat → Nat)
    (inj : ∀ i j, i < m → j < m → f (a+i) = f (a+j) → i = j)
    (val : ∀ i, i < m → f (a+i) < b) : m ≤ b := by
  simpa using imageBound a m f (List.range b) inj (fun i hi => List.mem_range.mpr (val i hi))

private theorem good0 (q : Low) (r p : Nat) (h : q.a = 0) :
    ∃ v, park q r p = some v := by
  unfold park
  split <;> try exact ⟨_, rfl⟩
  split <;> simp_all

private theorem good1 (q : Low) (r p : Nat) (h : q.b = 0) (hp : 1 ≤ p) :
    ∃ v, park q r p = some v := by
  unfold park
  split <;> simp [h, hp]

private theorem zeroLegal {q : Low} {r p : Nat} (h : park q r p = some .zero) : q.a = 0 := by
  unfold park at h
  split at h <;> simp_all
  split at h <;> simp_all

private theorem oneLegal {q : Low} {r p : Nat} (h : park q r p = some .one) : q.b = 0 := by
  unfold park at h
  split at h <;> simp_all

private theorem highLegal {q : Low} {r p : Nat} (h : park q r p = some .high) : 2+r ≤ p := by
  unfold park at h
  split at h <;> simp_all
  split at h <;> simp_all

private theorem zeroAt0 {q : Low} {r : Nat} (h : q.a = 0) : park q r 0 = some .zero := by
  simp [park, h]

private theorem oneAt1 {q : Low} {r : Nat} (h : q.b = 0) : park q r 1 = some .one := by
  simp [park, h] <;> omega

private theorem zeroAt1 {q : Low} {r : Nat} (ha : q.a = 0) (hb : q.b > 0) : park q r 1 = some .zero := by
  simp [park, ha, Nat.ne_of_gt hb]; omega

private theorem zeroOnly0 {q : Low} {r p : Nat} (hb : q.b = 0) (h : park q r p = some .zero) : p = 0 := by
  unfold park at h
  split at h <;> simp_all
  split at h <;> simp_all

private theorem noSuccess0 {q : Low} {r : Nat} (ha : q.a > 0) : park q r 0 = none := by
  simp [park, Nat.ne_of_gt ha]

private theorem noSuccess1 {q : Low} {r : Nat} (ha : q.a > 0) (hb : q.b > 0) : park q r 1 = none := by
  simp [park, Nat.ne_of_gt ha, Nat.ne_of_gt hb] <;> omega

private theorem isGood {q : Low} {r p : Nat} {v : Outcome} (h : park q r p = some v) :
    (park q r p).isSome = true := by simp [h]

private theorem cover {n t s h : Nat} {q Q : Low} {r R : Nat} {f : Nat → Nat}
    (ha : Q.a = 0) (inj : ∀ i j, i < n → j < n → (park Q R i).isSome = true →
        (park Q R j).isSome = true → f i = f j → i = j)
    (mate : ∀ i v, i < n → park Q R i = some v → ∃ u, f i < n ∧ park q r (f i) = some u ∧
          Emb n t s h (advance t q u) (advance s Q v))
    (z : Nat) (hz : z < n) : ∃ i v u, i < n ∧ f i = z ∧ park Q R i = some v ∧
       park q r z = some u ∧ Emb n t s h (advance t q u) (advance s Q v) := by
  apply Classical.byContradiction
  intro hno
  have hinj : ∀ i j, i < n → j < n → f (0+i) = f (0+j) → i = j := by
    intro i j hi hj heq
    obtain ⟨vi,hvi⟩ := good0 Q R i ha
    obtain ⟨vj,hvj⟩ := good0 Q R j ha
    apply inj i j hi hj (isGood hvi) (isGood hvj)
    simpa using heq
  have hm : ∀ i, i < n → f (0+i) ∈ (List.range n).erase z := by
    intro i hi
    obtain ⟨v,hv⟩ := good0 Q R i ha
    obtain ⟨u, hfn, hu, he⟩ := mate i v hi hv
    have hne : f i ≠ z := by
      intro heq
      have hu' : park q r z = some u := by simpa [heq] using hu
      exact hno ⟨i,v,u,hi,heq,hv,hu',he⟩
    simpa [List.mem_erase_of_ne hne] using (List.mem_range.mpr hfn : f i ∈ List.range n)
  have hlen := imageBound 0 n f ((List.range n).erase z) hinj hm
  rw [List.length_erase_of_mem (List.mem_range.mpr hz), List.length_range] at hlen
  omega

-- At least one of the first two small preferences must be selected when
-- exactly n-1 big preferences are successful.
private theorem hit01 {n t s h : Nat} {q Q : Low} {r R : Nat} {f : Nat → Nat}
    (hb : Q.b = 0) (inj : ∀ i j, i < n → j < n → (park Q R i).isSome = true →
        (park Q R j).isSome = true → f i = f j → i = j)
    (mate : ∀ i v, i < n → park Q R i = some v → ∃ u, f i < n ∧ park q r (f i) = some u ∧
          Emb n t s h (advance t q u) (advance s Q v)) (hn : 2 ≤ n) :
    ∃ i v u, i < n ∧ f i ≤ 1 ∧ park Q R i = some v ∧
       park q r (f i) = some u ∧ Emb n t s h (advance t q u) (advance s Q v) := by
  apply Classical.byContradiction
  intro hno
  have hf : ∀ i, i < n-1 → 2 ≤ f (1+i) ∧ f (1+i) < n := by
    intro i hi
    obtain ⟨v,hv⟩ := good1 Q R (1+i) hb (by omega)
    obtain ⟨u, hfn, hu, he⟩ := mate (1+i) v (by omega) hv
    constructor
    · by_cases hlt : 2 ≤ f (1+i)
      · exact hlt
      · exact (hno ⟨1+i,v,u,by omega,by omega,hv,hu,he⟩).elim
    · exact hfn
  have hi : ∀ i j, i < n-1 → j < n-1 → f (1+i)-2 = f (1+j)-2 → i=j := by
    intro i j hi hj heq
    obtain ⟨vi,hvi⟩ := good1 Q R (1+i) hb (by omega)
    obtain ⟨vj,hvj⟩ := good1 Q R (1+j) hb (by omega)
    have he := inj (1+i) (1+j) (by omega) (by omega) (isGood hvi) (isGood hvj) (by have := (hf i hi).1; have := (hf j hj).1; omega)
    omega
  have hlen := bound 1 (n-1) (n-2) (fun x => f x - 2) hi (fun i hi => by have := hf i hi; omega)
  omega

-- Any successful first level must preserve occupancy of site 0, and of {0,1}.
theorem prefix0 {n t s h : Nat} {q Q : Low} (hn : 2 ≤ n)
    (e : Emb n t s (h+1) q Q) (ha : q.a > 0) : Q.a > 0 := by
  apply Classical.byContradiction
  intro hQ
  have hQ0 : Q.a = 0 := by omega
  unfold Emb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,heq,hv,hu,he⟩ := cover hQ0 inj mate 0 (by omega)
  rw [noSuccess0 ha] at hu
  contradiction

theorem prefix01 {n t s h : Nat} {q Q : Low} (hn : 2 ≤ n)
    (e : Emb n t s (h+1) q Q) (ha : q.a > 0) (hb : q.b > 0) : Q.a > 0 ∧ Q.b > 0 := by
  refine ⟨prefix0 hn e ha, ?_⟩
  apply Classical.byContradiction
  intro hQ
  have hQ0 : Q.b = 0 := by omega
  unfold Emb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,hf,hv,hu,he⟩ := hit01 hQ0 inj mate hn
  have hd : f i = 0 ∨ f i = 1 := by omega
  rcases hd with hd|hd
  · rw [hd, noSuccess0 ha] at hu; contradiction
  · rw [hd, noSuccess1 ha hb] at hu; contradiction

-- n >= t+s+5 forces at least one high/high branch, independent of tail choices.
theorem highStep {n t s h : Nat} {q Q : Low} (wide : t+s+5 ≤ n)
    (e : Emb n t s (h+1) q Q) : Emb n t s h (advance t q .high) (advance s Q .high) := by
  unfold Emb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  apply Classical.byContradiction
  intro hno
  have hv (i : Nat) (hi : i < n-(2+R)) : park Q R (2+R+i) = some .high := by simp [park] <;> omega
  have hf : ∀ i, i < n-(2+R) → f (2+R+i) < 2+r := by
    intro i hi
    obtain ⟨u, hfn, hu, he⟩ := mate (2+R+i) .high (by omega) (hv i hi)
    apply Classical.byContradiction
    intro hh
    have hge : 2+r ≤ f (2+R+i) := by omega
    have hu' : park q r (f (2+R+i)) = some .high := by simp [park, hge]
    rw [hu'] at hu
    cases hu
    exact hno he
  have hi : ∀ i j, i < n-(2+R) → j < n-(2+R) → f (2+R+i) = f (2+R+j) → i=j := by
    intro i j hi hj heq
    have h := inj (2+R+i) (2+R+j) (by omega) (by omega) (isGood (hv i hi)) (isGood (hv j hj)) heq
    omega
  have hlen := bound (2+R) (n-(2+R)) (2+r) f hi hf
  omega

theorem highMany {n t s h k : Nat} {q Q : Low} (wide : t+s+5 ≤ n)
    (e : Emb n t s (h+k) q Q) : Emb n t s h ⟨q.a-k,q.b-k⟩ ⟨Q.a-k,Q.b-k⟩ := by
  induction k generalizing q Q with
  | zero => simpa using e
  | succ k ih =>
    have e' := highStep wide e
    have e'' := ih e'
    simpa [advance, Nat.sub_sub, Nat.add_comm] using e''

-- If the small side has a surviving occupant of site 1, and both sides have
-- site 0 vacant, a big side with both sites vacant cannot match all letters.
theorem orphanOne {n t s h : Nat} (hn : 2 ≤ n) (ht : 2 ≤ t)
    (e : Emb n t s (h+2) ⟨0,t⟩ ⟨0,0⟩) : False := by
  unfold Emb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,heq,hv,hu,he⟩ := cover (q := ⟨0,t⟩) (Q := ⟨0,0⟩) rfl inj mate 0 (by omega)
  rw [zeroAt0 rfl] at hu
  cases hu
  have ha : (advance t ⟨0,t⟩ .zero).a > 0 := by simp [advance]; omega
  have hb : (advance t ⟨0,t⟩ .zero).b > 0 := by simp [advance]; omega
  have hp := prefix01 hn he ha hb
  cases v <;> simp [advance] at hp

-- Initial matched branch parking at site 1 on both sides is unavoidable.
theorem firstOne {n t s h : Nat} (hn : 2 ≤ n) (ht : 2 ≤ t)
    (e : Emb n t s (h+3) ⟨0,0⟩ ⟨0,0⟩) : Emb n t s (h+2) ⟨0,t⟩ ⟨0,s⟩ := by
  unfold Emb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,heq,hv,hu,he⟩ := cover (q := ⟨0,0⟩) (Q := ⟨0,0⟩) rfl inj mate 1 (by omega)
  rw [oneAt1 rfl] at hu
  cases hu
  cases v with
  | one => simpa [advance] using he
  | high => exact (orphanOne hn ht (by simpa [advance] using he)).elim
  | zero =>
    have hi0 := zeroOnly0 (q := ⟨0,0⟩) rfl hv
    obtain ⟨j,w,u0,hj,hf,hv0,hu0,he0⟩ := cover (q := ⟨0,0⟩) (Q := ⟨0,0⟩) rfl inj mate 0 (by omega)
    rw [zeroAt0 rfl] at hu0
    cases hu0
    have hp := prefix0 hn he0 (by simp [advance]; omega)
    have hw : w = .zero := by cases w <;> simp [advance] at hp ⊢
    subst w
    have hj0 := zeroOnly0 (q := ⟨0,0⟩) rfl hv0
    rw [hi0] at heq
    rw [hj0] at hf
    omega

-- The small side is vacant, but the larger side has one final arrival left
-- at site 1. A selected small park at 1 must be matched to a big park at 0.
theorem expiringOne {n t s h : Nat} (hn : 2 ≤ n) (ht : 2 ≤ t)
    (e : Emb n t s (h+3) ⟨0,0⟩ ⟨0,1⟩) : Emb n t s (h+2) ⟨0,t⟩ ⟨s,0⟩ := by
  unfold Emb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,heq,hv,hu,he⟩ := cover (q := ⟨0,0⟩) (Q := ⟨0,1⟩) rfl inj mate 1 (by omega)
  rw [oneAt1 rfl] at hu
  cases hu
  cases v with
  | zero => simpa [advance] using he
  | one => have := oneLegal hv; contradiction
  | high => exact (orphanOne hn ht (by simpa [advance] using he)).elim

-- Once the larger side has only t arrivals left at site 0 and the small side
-- has only site 1 occupied, the larger side cannot protect site 0 long enough.
theorem late {n t s b : Nat} (wide : t+s+5 ≤ n) (ht : 2 ≤ t) (hb : 0 < b)
    (e : Emb n t s (t+1) ⟨0,b⟩ ⟨t,0⟩) : False := by
  have hn : 2 ≤ n := by omega
  unfold Emb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,hf,hv,hu,he⟩ := hit01 (q := ⟨0,b⟩) (Q := ⟨t,0⟩) rfl inj mate hn
  have hu0 : u = .zero := by
    have hd : f i = 0 ∨ f i = 1 := by omega
    rcases hd with hd|hd
    · rw [hd, zeroAt0 rfl] at hu; cases hu; rfl
    · rw [hd, zeroAt1 rfl hb] at hu; cases hu; rfl
  subst u
  have hv0 : v ≠ .zero := by intro hh; subst v; have := zeroLegal hv; simp at this; omega
  have hA : (advance s ⟨t,0⟩ v).a = t-1 := by cases v <;> simp_all [advance]
  have he' : Emb n t s (1+(t-1)) (advance t ⟨0,b⟩ .zero) (advance s ⟨t,0⟩ v) := by
    have hEq : 1+(t-1)=t := by omega
    rwa [hEq]
  have hf' := highMany (k:=t-1) (h:=1) wide he'
  have hp := prefix0 hn hf' (by simp [advance]; omega)
  simp [hA] at hp

-- Width and near-adjacency assumptions are the only numerical hypotheses.
theorem expiringImpossible {n t s : Nat} (wide : t+s+5 ≤ n) (ht : 2 ≤ t)
    (hs : t < s) (near : s < 2*t) (e : Emb n t s (s+2) ⟨0,0⟩ ⟨0,1⟩) : False := by
  have hn : 2 ≤ n := by omega
  have hEq : s+2 = (s-1)+3 := by omega
  rw [hEq] at e
  have e1 := expiringOne hn ht e
  have e2 : Emb n t s ((t+1)+(s-t)) ⟨0,t⟩ ⟨s,0⟩ := by
    have hEq2 : (t+1)+(s-t) = (s-1)+2 := by omega
    rwa [hEq2]
  have e3 := highMany (k:=s-t) (h:=t+1) wide e2
  have hh : s-(s-t)=t := by omega
  simp [hh] at e3
  exact late wide ht (by omega : 0 < t-(s-t)) e3

theorem bothOneImpossible {n t s : Nat} (wide : t+s+5 ≤ n) (ht : 2 ≤ t)
    (hs : t < s) (near : s < 2*t) (e : Emb n t s (2*s+1) ⟨0,t⟩ ⟨0,s⟩) : False := by
  have e' : Emb n t s ((s+2)+(s-1)) ⟨0,t⟩ ⟨0,s⟩ := by
    have hEq : (s+2)+(s-1)=2*s+1 := by omega
    rwa [hEq]
  have e'' := highMany (k:=s-1) (h:=s+2) wide e'
  have h1 : t-(s-1)=0 := by omega
  have h2 : s-(s-1)=1 := by omega
  exact expiringImpossible wide ht hs near (by simpa [h1,h2] using e'')

-- Full relaxed-game theorem, with literal finite weighted edge matching.
theorem noOnline {n t s : Nat} (wide : t+s+5 ≤ n) (ht : 2 ≤ t)
    (hs : t < s) (near : s < 2*t) : ¬ Emb n t s (2*s+2) ⟨0,0⟩ ⟨0,0⟩ := by
  intro e
  have hn : 2 ≤ n := by omega
  have e' : Emb n t s ((2*s-1)+3) ⟨0,0⟩ ⟨0,0⟩ := by
    have hEq : (2*s-1)+3=2*s+2 := by omega
    rwa [hEq]
  have e1 := firstOne hn ht e'
  have hEq : (2*s-1)+2=2*s+1 := by omega
  rw [hEq] at e1
  exact bothOneImpossible wide ht hs near e1

-- A final occupant at site 0 on the big side cannot receive the selected
-- small preference 0, so a selected preference 1 forces matched parks at 1.
theorem expiringZero {n t s h : Nat} (hn : 2 ≤ n) (ht : 2 ≤ t)
    (e : Emb n t s (h+3) ⟨0,0⟩ ⟨1,0⟩) : Emb n t s (h+2) ⟨0,t⟩ ⟨0,s⟩ := by
  unfold Emb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,hf,hv,hu,he⟩ := hit01 (q := ⟨0,0⟩) (Q := ⟨1,0⟩) rfl inj mate hn
  have hv0 : v ≠ .zero := by intro hh; subst v; have := zeroLegal hv; contradiction
  have hA : (advance s ⟨1,0⟩ v).a = 0 := by cases v <;> simp_all [advance]
  have hf1 : f i = 1 := by
    have hh : f i = 0 ∨ f i = 1 := by omega
    rcases hh with hh|hh
    · rw [hh, zeroAt0 rfl] at hu
      cases hu
      have hp := prefix0 hn he (by simp [advance]; omega)
      omega
    · exact hh
  rw [hf1, oneAt1 rfl] at hu
  cases hu
  cases v with
  | zero => contradiction
  | one => simpa [advance] using he
  | high => exact (orphanOne hn ht (by simpa [advance] using he)).elim

theorem shorten {n t s h k : Nat} {q Q : Low} (e : Emb n t s (h+k) q Q) : Emb n t s h q Q := by
  induction h generalizing q Q with
  | zero => trivial
  | succ h ih =>
    have he : Emb n t s ((h+k)+1) q Q := by simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using e
    unfold Emb at he ⊢
    rcases he with ⟨r,R,f,hr,hR,inj,mate⟩
    refine ⟨r,R,f,hr,hR,inj,?_⟩
    intro i v hi hv
    obtain ⟨u,hfn,hu,he⟩ := mate i v hi hv
    exact ⟨u,hfn,hu,ih he⟩

-- Every possible physical initial pair also fails within 3s+1 levels.
theorem noOnlineFromAny {n t s : Nat} {q Q : Low}
    (wide : t+s+5 ≤ n) (ht : 2 ≤ t) (hs : t < s) (near : s < 2*t)
    (ha : q.a ≤ t) (hb : q.b ≤ t) (hA : Q.a ≤ s) (hB : Q.b ≤ s)
    (distinct : Q.a = s → Q.b ≠ s) : ¬ Emb n t s (3*s+1) q Q := by
  intro e
  have hn : 2 ≤ n := by omega
  have he : Emb n t s ((2*s+2)+(s-1)) q Q := by
    have hh : (2*s+2)+(s-1)=3*s+1 := by omega
    rwa [hh]
  have e1 := highMany (k:=s-1) (h:=2*s+2) wide he
  have hqa : q.a-(s-1)=0 := by omega
  have hqb : q.b-(s-1)=0 := by omega
  have hQA : Q.a-(s-1)=0 ∨ Q.a-(s-1)=1 := by omega
  have hQB : Q.b-(s-1)=0 ∨ Q.b-(s-1)=1 := by omega
  rcases hQA with hQA|hQA <;> rcases hQB with hQB|hQB
  · exact noOnline wide ht hs near (by simpa [hqa,hqb,hQA,hQB] using e1)
  · have e2 : Emb n t s ((s+2)+s) ⟨0,0⟩ ⟨0,1⟩ := by
      have hh : (s+2)+s=2*s+2 := by omega
      simpa [hqa,hqb,hQA,hQB,hh] using e1
    exact expiringImpossible wide ht hs near (shorten e2)
  · have e2 : Emb n t s ((2*s-1)+3) ⟨0,0⟩ ⟨1,0⟩ := by
      have hh : (2*s-1)+3=2*s+2 := by omega
      simpa [hqa,hqb,hQA,hQB,hh] using e1
    have e3 := expiringZero hn ht e2
    have hh : (2*s-1)+2=2*s+1 := by omega
    rw [hh] at e3
    exact bothOneImpossible wide ht hs near e3
  · exact distinct (by omega) (by omega)

example : ¬ Emb 26 10 11 24 ⟨0,0⟩ ⟨0,0⟩ := by
  exact noOnline (n:=26) (t:=10) (s:=11) (by decide) (by decide) (by decide) (by decide)

#print axioms noOnline
#print axioms noOnlineFromAny
#print axioms highMany
#print axioms prefix01


-- A tighter relaxation: the initial occupied tail prefix plus the two
-- retained low occupants cannot exceed the meter. This suffices on every
-- street with at least two vacancies at the larger meter.
def occ (q : Low) : Nat := (if q.a = 0 then 0 else 1) + (if q.b = 0 then 0 else 1)

def CapEmb (n t s : Nat) : Nat → Low → Low → Prop
  | 0, _, _ => True
  | h+1, q, Q => ∃ (r R : Nat) (f : Nat → Nat), r + occ q ≤ t ∧ R + occ Q ≤ s ∧
      (∀ i j, i < n → j < n → (park Q R i).isSome = true →
        (park Q R j).isSome = true → f i = f j → i = j) ∧
      (∀ i v, i < n → park Q R i = some v →
        ∃ u, f i < n ∧ park q r (f i) = some u ∧
          CapEmb n t s h (advance t q u) (advance s Q v))

theorem capForget {n t s h : Nat} {q Q : Low} (e : CapEmb n t s h q Q) : Emb n t s h q Q := by
  induction h generalizing q Q with
  | zero => trivial
  | succ h ih =>
    unfold CapEmb at e
    rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
    refine ⟨r,R,f,by omega,by omega,inj,?_⟩
    intro i v hi hv
    obtain ⟨u,hfn,hu,he⟩ := mate i v hi hv
    exact ⟨u,hfn,hu,ih he⟩

theorem capShorten {n t s h k : Nat} {q Q : Low} (e : CapEmb n t s (h+k) q Q) : CapEmb n t s h q Q := by
  induction h generalizing q Q with
  | zero => trivial
  | succ h ih =>
    have he : CapEmb n t s ((h+k)+1) q Q := by simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using e
    unfold CapEmb at he ⊢
    rcases he with ⟨r,R,f,hr,hR,inj,mate⟩
    refine ⟨r,R,f,hr,hR,inj,?_⟩
    intro i v hi hv
    obtain ⟨u,hfn,hu,he⟩ := mate i v hi hv
    exact ⟨u,hfn,hu,ih he⟩

-- These two cardinality lemmas do not depend on the continuation predicate.
private theorem coverG {n : Nat} {q Q : Low} {r R : Nat} {f : Nat → Nat} {P : Outcome → Outcome → Prop}
    (ha : Q.a = 0) (inj : ∀ i j, i < n → j < n → (park Q R i).isSome = true →
        (park Q R j).isSome = true → f i = f j → i = j)
    (mate : ∀ i v, i < n → park Q R i = some v → ∃ u, f i < n ∧ park q r (f i) = some u ∧ P u v)
    (z : Nat) (hz : z < n) : ∃ i v u, i < n ∧ f i = z ∧ park Q R i = some v ∧ park q r z = some u ∧ P u v := by
  have mate0 : ∀ i v, i < n → park Q R i = some v → ∃ u, f i < n ∧ park q r (f i) = some u ∧ Emb n 0 0 0 (advance 0 q u) (advance 0 Q v) := by
    intro i v hi hv
    obtain ⟨u,hfn,hu,hp⟩ := mate i v hi hv
    exact ⟨u,hfn,hu,True.intro⟩
  obtain ⟨i,v,u,hi,hf,hv,hu,_⟩ := cover ha inj mate0 z hz
  obtain ⟨u',_,hu',hp⟩ := mate i v hi hv
  rw [hf,hu] at hu'
  cases hu'
  exact ⟨i,v,u,hi,hf,hv,hu,hp⟩

private theorem hitG {n : Nat} {q Q : Low} {r R : Nat} {f : Nat → Nat} {P : Outcome → Outcome → Prop}
    (hb : Q.b = 0) (inj : ∀ i j, i < n → j < n → (park Q R i).isSome = true →
        (park Q R j).isSome = true → f i = f j → i = j)
    (mate : ∀ i v, i < n → park Q R i = some v → ∃ u, f i < n ∧ park q r (f i) = some u ∧ P u v)
    (hn : 2 ≤ n) : ∃ i v u, i < n ∧ f i ≤ 1 ∧ park Q R i = some v ∧ park q r (f i) = some u ∧ P u v := by
  have mate0 : ∀ i v, i < n → park Q R i = some v → ∃ u, f i < n ∧ park q r (f i) = some u ∧ Emb n 0 0 0 (advance 0 q u) (advance 0 Q v) := by
    intro i v hi hv
    obtain ⟨u,hfn,hu,hp⟩ := mate i v hi hv
    exact ⟨u,hfn,hu,True.intro⟩
  obtain ⟨i,v,u,hi,hf,hv,hu,_⟩ := hit01 hb inj mate0 hn
  obtain ⟨u',_,hu',hp⟩ := mate i v hi hv
  rw [hu] at hu'
  cases hu'
  exact ⟨i,v,u,hi,hf,hv,hu,hp⟩

private theorem capFirstOne {n t s h : Nat} (hn : 2 ≤ n) (ht : 2 ≤ t)
    (e : CapEmb n t s (h+3) ⟨0,0⟩ ⟨0,0⟩) : CapEmb n t s (h+2) ⟨0,t⟩ ⟨0,s⟩ := by
  unfold CapEmb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,heq,hv,hu,he⟩ := coverG (q := ⟨0,0⟩) (Q := ⟨0,0⟩) rfl inj mate 1 (by omega)
  rw [oneAt1 rfl] at hu
  cases hu
  cases v with
  | one => simpa [advance] using he
  | high => exact (orphanOne hn ht (by simpa [advance] using capForget he)).elim
  | zero =>
    have hi0 := zeroOnly0 (q := ⟨0,0⟩) rfl hv
    obtain ⟨j,w,u0,hj,hf,hv0,hu0,he0⟩ := coverG (q := ⟨0,0⟩) (Q := ⟨0,0⟩) rfl inj mate 0 (by omega)
    rw [zeroAt0 rfl] at hu0
    cases hu0
    have hp := prefix0 hn (capForget he0) (by simp [advance]; omega)
    have hw : w = .zero := by cases w <;> simp [advance] at hp ⊢
    subst w
    have hj0 := zeroOnly0 (q := ⟨0,0⟩) rfl hv0
    rw [hi0] at heq
    rw [hj0] at hf
    omega

private theorem capExpiringOne {n t s h : Nat} (hn : 2 ≤ n) (ht : 2 ≤ t)
    (e : CapEmb n t s (h+3) ⟨0,0⟩ ⟨0,1⟩) : CapEmb n t s (h+2) ⟨0,t⟩ ⟨s,0⟩ := by
  unfold CapEmb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,heq,hv,hu,he⟩ := coverG (q := ⟨0,0⟩) (Q := ⟨0,1⟩) rfl inj mate 1 (by omega)
  rw [oneAt1 rfl] at hu
  cases hu
  cases v with
  | zero => simpa [advance] using he
  | one => have := oneLegal hv; contradiction
  | high => exact (orphanOne hn ht (by simpa [advance] using capForget he)).elim

-- At n >= s+2, a capacity-respecting tail always permits some big move.
-- If at least one of the two low sites is occupied, a high move is available.
private theorem highAvailable {n s R : Nat} {Q : Low} (hn : s+2 ≤ n) (hc : R+occ Q ≤ s)
    (hocc : occ Q > 0) : ∃ i, i < n ∧ park Q R i = some .high := by
  exact ⟨2+R,by omega,by simp [park]⟩

private theorem someAvailable {n s R : Nat} {Q : Low} (hn : s+2 ≤ n) (hc : R+occ Q ≤ s) : ∃ i v, i < n ∧ park Q R i = some v := by
  by_cases ha : Q.a = 0
  · exact ⟨0,.zero,by omega,zeroAt0 ha⟩
  · have ho : occ Q > 0 := by simp [occ,ha]; split <;> omega
    obtain ⟨i,hi,hv⟩ := highAvailable hn hc ho
    exact ⟨i,.high,hi,hv⟩

-- A currently occupied site cannot be refilled on the step of its departure.
private theorem age0Impossible {n t s b : Nat} {q Q : Low} (hn : s+2 ≤ n)
    (hB : Q.a = b) (ha : q.a > b) (e : CapEmb n t s (b+1) q Q) : False := by
  induction b generalizing q Q with
  | zero => exact (Nat.not_lt_zero 0) (by simpa [hB] using prefix0 (by omega) (capForget e) ha)
  | succ b ih =>
    unfold CapEmb at e
    rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
    obtain ⟨i,v,hi,hv⟩ := someAvailable hn hR
    obtain ⟨u,hfn,hu,he⟩ := mate i v hi hv
    have hu0 : u ≠ .zero := by intro hh; subst u; have := zeroLegal hu; omega
    have hv0 : v ≠ .zero := by intro hh; subst v; have := zeroLegal hv; omega
    apply ih (q:=advance t q u) (Q:=advance s Q v) _ _ he
    · cases v <;> simp_all [advance]
    · cases u <;> simp_all [advance] <;> omega

private theorem age1Impossible {n t s b : Nat} {q Q : Low} (hn : s+2 ≤ n)
    (hB : Q.b = b) (ha : q.a > b) (hb : q.b > b) (e : CapEmb n t s (b+1) q Q) : False := by
  induction b generalizing q Q with
  | zero => exact (Nat.not_lt_zero 0) (by simpa [hB] using (prefix01 (by omega) (capForget e) ha hb).2)
  | succ b ih =>
    unfold CapEmb at e
    rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
    obtain ⟨i,v,hi,hv⟩ := someAvailable hn hR
    obtain ⟨u,hfn,hu,he⟩ := mate i v hi hv
    have hu0 : u ≠ .zero := by intro hh; subst u; have := zeroLegal hu; omega
    have hu1 : u ≠ .one := by intro hh; subst u; have := oneLegal hu; omega
    have hv1 : v ≠ .one := by intro hh; subst v; have := oneLegal hv; omega
    apply ih (q:=advance t q u) (Q:=advance s Q v) _ _ _ he
    · cases v <;> simp_all [advance]
    · cases u <;> simp_all [advance] <;> omega
    · cases u <;> simp_all [advance] <;> omega

-- Fresh small site 1 cannot be protected by a shorter-lived big site 1
-- when both site-0 positions are vacant.
private theorem shortOneImpossible {n t s b : Nat} (hn : s+2 ≤ n) (ht : 2 ≤ t) (hb : b < t)
    (e : CapEmb n t s (t+1) ⟨0,t⟩ ⟨0,b⟩) : False := by
  unfold CapEmb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,hf,hv,hu,he⟩ := coverG (q := ⟨0,t⟩) (Q := ⟨0,b⟩) rfl inj mate 0 (by omega)
  rw [zeroAt0 rfl] at hu
  cases hu
  have hev : Emb n t s ((t-1)+1) (advance t ⟨0,t⟩ .zero) (advance s ⟨0,b⟩ v) := by
    have hh : (t-1)+1=t := by omega
    rw [hh]
    exact capForget he
  have hv0 : v = .zero := by
    have hp := prefix0 (by omega) hev (by simp [advance]; omega)
    cases v <;> simp [advance] at hp ⊢
  subst v
  have e' : CapEmb n t s ((b-1+1)+(t-(b-1+1))) ⟨t,t-1⟩ ⟨s,b-1⟩ := by
    have hh : (b-1+1)+(t-(b-1+1))=t := by omega
    simpa [advance,hh] using he
  exact age1Impossible (q:=⟨t,t-1⟩) (Q:=⟨s,b-1⟩) hn rfl (by simp; omega) (by simp; omega) (capShorten e')

-- While big site 1 is occupied, a high big branch cannot match small site 0.
-- If small site 1 is already occupied it cannot receive a park; if it is
-- vacant and big site 1 has <= t remaining, a new park violates age dominance.
private theorem phaseOneStep {n t s h a b : Nat} (hn : s+2 ≤ n) (ht : 2 ≤ t)
    (hb : b>0) (hh : a>0 ∨ b≤t) (depth : t+1≤h)
    (e : CapEmb n t s (h+1) ⟨0,a⟩ ⟨0,b⟩) : CapEmb n t s h ⟨0,a-1⟩ ⟨0,b-1⟩ := by
  unfold CapEmb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,hi,hv⟩ := highAvailable hn hR (by simp [occ,Nat.ne_of_gt hb])
  obtain ⟨u,hfn,hu,he⟩ := mate i .high hi hv
  cases u with
  | high => simpa [advance] using he
  | zero =>
    have he' : CapEmb n t s (1+(h-1)) (advance t ⟨0,a⟩ .zero) (advance s ⟨0,b⟩ .high) := by
      have hx : 1+(h-1)=h := by omega
      rwa [hx]
    have ep := capForget (capShorten he')
    have hp := prefix0 (h:=0) (by omega) ep (by simp [advance]; omega)
    simp [advance] at hp
  | one =>
    have ha := oneLegal hu
    simp at ha
    have hbt : b≤t := by omega
    have e' : CapEmb n t s ((t+1)+(h-(t+1))) ⟨0,t⟩ ⟨0,b-1⟩ := by
      have hx : (t+1)+(h-(t+1))=h := by omega
      simpa [advance,hx] using he
    exact (shortOneImpossible hn ht (by omega) (capShorten e')).elim

private theorem phaseOneMany {n t s k j : Nat} (hn : s+2 ≤ n) (ht : 2 ≤ t) (hs : t<s) (near : s<2*t)
    (hj : k+j≤s-1)
    (e : CapEmb n t s ((s+2)+j) ⟨0,t-k⟩ ⟨0,s-k⟩) : CapEmb n t s (s+2) ⟨0,t-(k+j)⟩ ⟨0,s-(k+j)⟩ := by
  induction j generalizing k with
  | zero => simpa using e
  | succ j ih =>
    have e' := phaseOneStep (h:=(s+2)+j) hn ht (by omega : s-k>0) (by omega : t-k>0 ∨ s-k≤t) (by omega) e
    have hx : t-k-1=t-(k+1) := by omega
    have hy : s-k-1=s-(k+1) := by omega
    rw [hx,hy] at e'
    have er := ih (k:=k+1) (by omega) e'
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using er

private theorem phaseTwoStep {n t s h a b : Nat} (hn : s+2 ≤ n) (ht : 2 ≤ t)
    (ha : a≥2) (hb : b>0) (depth : 1≤h)
    (e : CapEmb n t s (h+1) ⟨0,a⟩ ⟨b,0⟩) : CapEmb n t s h ⟨0,a-1⟩ ⟨b-1,0⟩ := by
  unfold CapEmb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,hi,hv⟩ := highAvailable hn hR (by simp [occ,Nat.ne_of_gt hb])
  obtain ⟨u,hfn,hu,he⟩ := mate i .high hi hv
  cases u with
  | high => simpa [advance] using he
  | one => have := oneLegal hu; simp at this; omega
  | zero =>
    have he' : CapEmb n t s (1+(h-1)) (advance t ⟨0,a⟩ .zero) (advance s ⟨b,0⟩ .high) := by
      have hx : 1+(h-1)=h := by omega
      rwa [hx]
    have hp := prefix01 (h:=0) (by omega) (capForget (capShorten he')) (by simp [advance]; omega) (by simp [advance]; omega)
    simp [advance] at hp

private theorem phaseTwoMany {n t s k j : Nat} (hn : s+2 ≤ n) (ht : 2 ≤ t) (hs : t<s) (near : s<2*t)
    (hj : k+j≤s-t)
    (e : CapEmb n t s ((t+1)+j) ⟨0,t-k⟩ ⟨s-k,0⟩) : CapEmb n t s (t+1) ⟨0,t-(k+j)⟩ ⟨s-(k+j),0⟩ := by
  induction j generalizing k with
  | zero => simpa using e
  | succ j ih =>
    have e' := phaseTwoStep (h:=(t+1)+j) hn ht (by omega : t-k≥2) (by omega : s-k>0) (by omega) e
    have hx : t-k-1=t-(k+1) := by omega
    have hy : s-k-1=s-(k+1) := by omega
    rw [hx,hy] at e'
    have er := ih (k:=k+1) (by omega) e'
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using er

private theorem capLate {n t s b : Nat} (hn : s+2 ≤ n) (ht : 2 ≤ t) (hb : 0 < b)
    (e : CapEmb n t s (t+1) ⟨0,b⟩ ⟨t,0⟩) : False := by
  unfold CapEmb at e
  rcases e with ⟨r,R,f,hr,hR,inj,mate⟩
  obtain ⟨i,v,u,hi,hf,hv,hu,he⟩ := hitG (q := ⟨0,b⟩) (Q := ⟨t,0⟩) rfl inj mate (by omega)
  have hu0 : u = .zero := by
    have hd : f i = 0 ∨ f i = 1 := by omega
    rcases hd with hd|hd
    · rw [hd, zeroAt0 rfl] at hu; cases hu; rfl
    · rw [hd, zeroAt1 rfl hb] at hu; cases hu; rfl
  subst u
  have hv0 : v ≠ .zero := by intro hh; subst v; have := zeroLegal hv; simp at this; omega
  have hA : (advance s ⟨t,0⟩ v).a = t-1 := by cases v <;> simp_all [advance]
  have he' : CapEmb n t s ((t-1)+1) (advance t ⟨0,b⟩ .zero) (advance s ⟨t,0⟩ v) := by
    have hh : (t-1)+1=t := by omega
    rwa [hh]
  exact age0Impossible hn hA (by simp [advance]; omega) he'

-- No width beyond two vacancies is needed for near-adjacent meters.
theorem noOnlineTwoVacancies {n t s : Nat} (hn : s+2 ≤ n) (ht : 2 ≤ t)
    (hs : t<s) (near : s<2*t) : ¬ CapEmb n t s (2*s+2) ⟨0,0⟩ ⟨0,0⟩ := by
  intro e
  have he : CapEmb n t s ((2*s-1)+3) ⟨0,0⟩ ⟨0,0⟩ := by
    have hh : (2*s-1)+3=2*s+2 := by omega
    rwa [hh]
  have e1 := capFirstOne (by omega) ht he
  have e2 : CapEmb n t s ((s+2)+(s-1)) ⟨0,t-0⟩ ⟨0,s-0⟩ := by
    have hh : (s+2)+(s-1)=(2*s-1)+2 := by omega
    simpa [hh] using e1
  have e3 := phaseOneMany (k:=0) (j:=s-1) hn ht hs near (by omega) e2
  have e4 : CapEmb n t s ((s-1)+3) ⟨0,0⟩ ⟨0,1⟩ := by
    have h1 : t-(s-1)=0 := by omega
    have h2 : s-(s-1)=1 := by omega
    have h3 : (s-1)+3=s+2 := by omega
    simpa [h1,h2,h3] using e3
  have e5 := capExpiringOne (by omega) ht e4
  have e6 : CapEmb n t s ((t+1)+(s-t)) ⟨0,t-0⟩ ⟨s-0,0⟩ := by
    have hh : (t+1)+(s-t)=(s-1)+2 := by omega
    simpa [hh] using e5
  have e7 := phaseTwoMany (k:=0) (j:=s-t) hn ht hs near (by omega) e6
  have hA : s-(s-t)=t := by omega
  exact capLate hn ht (by omega : 0<t-(s-t)) (by simpa [hA] using e7)

#print axioms noOnlineTwoVacancies

end TwoSiteOnline104
