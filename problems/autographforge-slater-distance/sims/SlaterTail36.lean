import SlaterPacking36

namespace SlaterTail36
open SlaterPacking36

/-- Padded walks preserve a unit-Lipschitz integer level bound. -/
theorem level_walk {V : Type} {A : V → V → Prop} (level : V → Nat)
    (lip : ∀ a b, A a b → level a≤level b+1 ∧ level b≤level a+1)
    (r : Nat) (a b : V) (path : Within A r a b) :
    level a≤level b+r ∧ level b≤level a+r := by
  induction r generalizing a with
  | zero => change a=b at path; subst a; simp
  | succ r ih =>
    obtain ⟨z,haz,hzb⟩ := path
    have e : level a≤level z+1 ∧ level z≤level a+1 := by
      rcases haz with he|ha
      · subst z; omega
      · exact lip _ _ ha
    obtain ⟨h1,h2⟩ := ih z hzb
    omega

def intervals {V : Type} (lev : V → Nat) : (k : Nat) → (Fin k → V) → List Nat
  | 0,_ => []
  | k+1,f => (List.range (2*k+1)).map (fun j => j+(lev (f ⟨k,by omega⟩)-k)) ++
      intervals lev k (fun i => f i.castSucc)

theorem intervals_length {V : Type} (lev : V → Nat) (k : Nat) (f : Fin k → V) :
    (intervals lev k f).length=k*k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [intervals,List.length_append,List.length_map,List.length_range,ih]
    simp only [Nat.succ_mul,Nat.mul_succ]
    omega

theorem interval_member {V : Type} (lev : V → Nat) (k : Nat) (f : Fin k → V)
    (i : Fin k) (v : Nat) (h1 : lev (f i)≤v+i.val) (h2 : v≤lev (f i)+i.val) :
    v ∈ intervals lev k f := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [intervals,List.mem_append]
    by_cases h : i.val=k
    · left
      have he : i=⟨k,by omega⟩ := Fin.ext h
      rw [he] at h1 h2
      dsimp at h1 h2
      let a := lev (f ⟨k,by omega⟩)-k
      apply List.mem_map.mpr
      refine ⟨v-a,List.mem_range.mpr ?_,?_⟩
      · dsimp [a]; omega
      · dsimp [a]; omega
    · right
      let j : Fin k := ⟨i.val,by omega⟩
      have he : j.castSucc=i := Fin.ext rfl
      apply ih (fun x => f x.castSucc) j
      · change lev (f j.castSucc)≤v+j.val
        rw [he]; exact h1
      · change v≤lev (f j.castSucc)+j.val
        rw [he]; exact h2

/-- The interval capacity of the radii 0,...,k-1 is exactly k squared. -/
theorem level_lower {V : Type} {A : V → V → Prop} (level : V → Nat)
    (lip : ∀ a b, A a b → level a≤level b+1 ∧ level b≤level a+1)
    (L k : Nat) (surj : ∀ j<L, ∃ v, level v=j) (burn : Burns A k) : L≤k*k := by
  obtain ⟨f,cover⟩ := burn
  have sub : List.range L ⊆ intervals level k f := by
    intro j hj
    obtain ⟨v,hv⟩ := surj j (List.mem_range.mp hj)
    obtain ⟨i,hi⟩ := cover v
    obtain ⟨h1,h2⟩ := level_walk level lip i.val (f i) v hi
    rw [hv] at h1 h2
    exact interval_member level k f i j h1 h2
  have h := (List.nodup_range (n:=L)).length_le_of_subset sub
  simpa [intervals_length] using h

/-- h universal-in-core hubs, m-h independent pages, t new path vertices.
    The path attaches at the last page m-1. -/
def Adj (h m t : Nat) (a b : Fin (m+t)) : Prop :=
  a≠b ∧ ((a.val<m ∧ b.val<m ∧ (a.val<h ∨ b.val<h)) ∨
    (m-1≤a.val ∧ m-1≤b.val ∧ (a.val+1=b.val ∨ b.val+1=a.val)))

instance (h m t : Nat) : DecidableRel (Adj h m t) := fun a b => by
  unfold Adj
  infer_instance

theorem adj_sym (h m t : Nat) (a b : Fin (m+t)) (ha : Adj h m t a b) : Adj h m t b a := by
  unfold Adj at ha ⊢
  obtain ⟨hn,ha⟩ := ha
  refine ⟨Ne.symm hn,?_⟩
  rcases ha with ⟨h1,h2,h3⟩|⟨h1,h2,h3⟩
  · exact Or.inl ⟨h2,h1,h3.symm⟩
  · exact Or.inr ⟨h2,h1,h3.symm⟩

theorem adj_irref (h m t : Nat) (a : Fin (m+t)) : ¬Adj h m t a a := by simp [Adj]

def univ (n : Nat) : List (Fin n) := List.finRange n

def initial (n k : Nat) (le : k≤n) : List (Fin n) :=
  (List.finRange k).map (fun i => ⟨i.val,Nat.lt_of_lt_of_le i.isLt le⟩)

theorem prefix_length (n k : Nat) (le : k≤n) : (initial n k le).length=k := by simp [initial]

theorem prefix_mem (n k : Nat) (le : k≤n) (x : Fin n) : x∈initial n k le ↔ x.val<k := by
  constructor
  · intro hm
    obtain ⟨i,_,he⟩ := List.mem_map.mp hm
    have hi := i.isLt
    rw [←he]
    exact hi
  · intro hx
    exact List.mem_map.mpr ⟨⟨x.val,hx⟩,List.mem_finRange _,Fin.ext rfl⟩

theorem prefix_nodup (n k : Nat) (le : k≤n) : (initial n k le).Nodup := by
  unfold initial
  rw [List.Nodup,List.pairwise_map]
  apply List.Pairwise.imp _ (List.nodup_finRange k)
  intro a b hab he
  exact hab (Fin.ext (by have hv := congrArg (fun x : Fin n => x.val) he; exact hv))

theorem closed_mem (h m t : Nat) (a b : Fin (m+t)) :
    b∈closed (Adj h m t) (univ (m+t)) a ↔ a=b ∨ Adj h m t a b := by
  exact (mem_closed (fun v => List.mem_finRange v)).trans one_iff

/-- Each hub's closed neighborhood is exactly the core of m vertices. -/
theorem hub_closed (h m t : Nat) (hm : h+2≤m) (a : Fin (m+t)) (ha : a.val<h) :
    (closed (Adj h m t) (univ (m+t)) a).length=m := by
  let P := initial (m+t) m (by omega)
  have nd : (closed (Adj h m t) (univ (m+t)) a).Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have he : (closed (Adj h m t) (univ (m+t)) a).Perm P := by
    apply (List.perm_ext_iff_of_nodup nd (prefix_nodup _ _ _)).mpr
    intro b
    rw [closed_mem,prefix_mem]
    constructor
    · intro hb
      rcases hb with e|e
      · subst b; omega
      · unfold Adj at e
        rcases e.2 with ⟨_,hb,_⟩|⟨ha',_,_⟩
        · exact hb
        · omega
    · intro hb
      by_cases he : a=b
      · exact Or.inl he
      · exact Or.inr ⟨he,Or.inl ⟨by omega,hb,Or.inl ha⟩⟩
  rw [he.length_eq,prefix_length]

theorem max_closed (h m t : Nat) (h2 : 2≤h) (hm : h+2≤m) (ht : 1≤t)
    (a : Fin (m+t)) : (closed (Adj h m t) (univ (m+t)) a).length≤m := by
  by_cases ha : a.val<h
  · rw [hub_closed h m t hm a ha]; omega
  have nd : (closed (Adj h m t) (univ (m+t)) a).Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  by_cases hc : a.val<m
  · let Q := a::(⟨m,by omega⟩ : Fin (m+t))::initial (m+t) h (by omega)
    have sub : closed (Adj h m t) (univ (m+t)) a ⊆ Q := by
      intro b hb
      rcases (closed_mem h m t a b).mp hb with e|e
      · subst b; simp [Q]
      · unfold Adj at e
        rcases e.2 with ⟨_,_,hh⟩|⟨ha',hb',hd⟩
        · have hb : b.val<h := by omega
          exact List.mem_cons.mpr (Or.inr (List.mem_cons.mpr (Or.inr ((prefix_mem _ _ _ _).mpr hb))))
        · have hv : b.val=m := by omega
          have he : b=(⟨m,by omega⟩ : Fin (m+t)) := Fin.ext hv
          simp [Q,he]
    have le := nd.length_le_of_subset sub
    simp only [Q,List.length_cons,prefix_length] at le
    omega
  · let p : Fin (m+t) := ⟨a.val-1,by omega⟩
    let z : Fin (m+t) := ⟨min (a.val+1) (m+t-1),by have := a.isLt; omega⟩
    have sub : closed (Adj h m t) (univ (m+t)) a ⊆ [a,p,z] := by
      intro b hb
      rcases (closed_mem h m t a b).mp hb with e|e
      · subst b; simp
      · unfold Adj at e
        rcases e.2 with ⟨ha',_,_⟩|⟨_,_,hd⟩
        · omega
        · rcases hd with h1|h1
          · have he : b=z := Fin.ext (by dsimp [z]; have := b.isLt; omega)
            simp [he]
          · have he : b=p := Fin.ext (by dsimp [p]; omega)
            simp [he]
    have le := nd.length_le_of_subset sub
    simp at le
    omega

theorem sum_upper {V : Type} (f : V → Nat) (m : Nat) (h : ∀ v, f v≤m) (P : List V) :
    (P.map f).sum≤m*P.length := by
  induction P with
  | nil => simp
  | cons p P ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ]
    have := h p
    omega

theorem sum_constant_on {V : Type} (f : V → Nat) (m : Nat) (P : List V)
    (h : ∀ v∈P, f v=m) : (P.map f).sum=m*P.length := by
  induction P with
  | nil => simp
  | cons p P ih =>
    have hp := h p (List.mem_cons_self)
    have ht := ih (fun v hv => h v (List.mem_cons.mpr (Or.inr hv)))
    simp [hp,ht,Nat.mul_succ,Nat.add_comm]

theorem closed_sum_degree {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (U : List V) (full : ∀ v, v∈U) (unique : U.Nodup)
    (irref : ∀ v, ¬A v v) (P : List V) :
    (P.map (fun v => (closed A U v).length)).sum=P.length+(P.map (degree A U)).sum := by
  induction P with
  | nil => simp
  | cons p P ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,closed_degree A U full unique irref p,ih]
    omega

theorem witness_iff {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (U : List V) (full : ∀ v, v∈U) (unique : U.Nodup)
    (irref : ∀ v, ¬A v v) (s : Nat) : DegreeSumWitness A U s ↔ SlaterWitness A U s := by
  constructor
  · rintro ⟨P,hn,hp,hs⟩
    refine ⟨P,hn,hp,?_⟩
    rw [closed_sum_degree A U full unique irref P,hp]
    exact hs
  · rintro ⟨P,hn,hp,hs⟩
    rw [closed_sum_degree A U full unique irref P,hp] at hs
    exact ⟨P,hn,hp,hs⟩

theorem slater_exact (h m t : Nat) (h2 : 2≤h) (hm : h+2≤m) (ht : 1≤t)
    (small : m+t≤h*m) (large : (h-1)*m<m+t) :
    SlaterExact (Adj h m t) (univ (m+t)) h := by
  have eq := witness_iff (Adj h m t) (univ (m+t)) (fun v => List.mem_finRange v) (List.nodup_finRange _) (adj_irref h m t)
  constructor
  · apply (eq h).mpr
    let P := initial (m+t) h (by omega)
    refine ⟨P,prefix_nodup _ _ _,prefix_length _ _ _,?_⟩
    have hs := sum_constant_on (fun v => (closed (Adj h m t) (univ (m+t)) v).length) m P
      (fun v hv => hub_closed h m t hm v ((prefix_mem _ _ _ _).mp hv))
    rw [hs,prefix_length]
    simpa [univ,Nat.mul_comm] using small
  · intro j hj hw
    obtain ⟨P,_,hp,hs⟩ := (eq j).mp hw
    have hu := sum_upper (fun v => (closed (Adj h m t) (univ (m+t)) v).length) m (max_closed h m t h2 hm ht) P
    rw [hp] at hu
    have hjm : m*j≤(h-1)*m := by
      rw [Nat.mul_comm m j]
      exact Nat.mul_le_mul_right m (by omega)
    have hn : (univ (m+t)).length=m+t := by simp [univ]
    rw [hn] at hs
    omega

def level (h m t : Nat) (a : Fin (m+t)) : Nat :=
  if a.val<m-1 then (if a.val<h then 1 else 0) else a.val-(m-1)+2

theorem level_lip (h m t : Nat) (hm : h+2≤m) (a b : Fin (m+t)) (ha : Adj h m t a b) :
    level h m t a≤level h m t b+1 ∧ level h m t b≤level h m t a+1 := by
  unfold Adj at ha
  unfold level
  rcases ha.2 with ⟨h1,h2,h3⟩|⟨h1,h2,h3⟩
  · rcases h3 with hh|hh <;> split <;> (try split) <;> (try split) <;> (try split) <;> omega
  · simp [Nat.not_lt.mpr h1,Nat.not_lt.mpr h2]
    omega

theorem level_surj (h m t : Nat) (h2 : 2≤h) (hm : h+2≤m) (ht : 1≤t) :
    ∀ j<t+3, ∃ v : Fin (m+t), level h m t v=j := by
  intro j hj
  by_cases h0 : j=0
  · subst j
    refine ⟨⟨h,by omega⟩,?_⟩
    simp [level,show h<m-1 by omega]
  by_cases h1 : j=1
  · subst j
    refine ⟨⟨0,by omega⟩,?_⟩
    simp [level,show 0<m-1 by omega,show 0<h by omega]
  · refine ⟨⟨m-1+(j-2),by omega⟩,?_⟩
    unfold level
    dsimp
    split <;> omega

theorem tail_path (h m t : Nat) (hm : h+2≤m) (j : Nat) (hj : j≤t) :
    Within (Adj h m t) j ⟨m-1,by omega⟩ ⟨m-1+j,by omega⟩ := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have hp := ih (by omega)
    have he : Within (Adj h m t) 1 ⟨m-1+j,by omega⟩ ⟨m-1+(j+1),by omega⟩ := by
      apply one_iff.mpr
      right
      refine ⟨?_,Or.inr ⟨by dsimp; omega,by dsimp; omega,Or.inl (by dsimp; omega)⟩⟩
      intro h
      have hh := congrArg Fin.val h
      dsimp at hh
      omega
    exact concat hp he

theorem from_hub (h m t : Nat) (h2 : 2≤h) (hm : h+2≤m) (a : Fin (m+t)) :
    ∃ r, Within (Adj h m t) r ⟨0,by omega⟩ a := by
  by_cases ha : a.val<m
  · refine ⟨1,one_iff.mpr ?_⟩
    by_cases he : (⟨0,by omega⟩ : Fin (m+t))=a
    · exact Or.inl he
    · exact Or.inr ⟨he,Or.inl ⟨by dsimp; omega,ha,Or.inl (by dsimp; omega)⟩⟩
  · have h1 : Within (Adj h m t) 1 ⟨0,by omega⟩ ⟨m-1,by omega⟩ := by
      apply one_iff.mpr
      right
      refine ⟨?_,Or.inl ⟨by dsimp; omega,by dsimp; omega,Or.inl (by dsimp; omega)⟩⟩
      intro he
      have hh := congrArg Fin.val he
      dsimp at hh
      omega
    let j := a.val-(m-1)
    have hj : j≤t := by dsimp [j]; have := a.isLt; omega
    have hp := tail_path h m t hm j hj
    have he : (⟨m-1+j,by omega⟩ : Fin (m+t))=a := Fin.ext (by dsimp [j]; omega)
    rw [he] at hp
    exact ⟨1+j,concat h1 hp⟩

theorem reverse_walk {V : Type} {A : V → V → Prop} (sym : ∀ a b, A a b → A b a)
    (r : Nat) (a b : V) (h : Within A r a b) : Within A r b a := by
  induction r generalizing a with
  | zero => exact h.symm
  | succ r ih =>
    obtain ⟨z,haz,hzb⟩ := h
    exact concat (ih z hzb) (one_rev sym (one_iff.mpr haz))

theorem connected (h m t : Nat) (h2 : 2≤h) (hm : h+2≤m) (a b : Fin (m+t)) :
    ∃ r, Within (Adj h m t) r a b := by
  obtain ⟨ra,ha⟩ := from_hub h m t h2 hm a
  obtain ⟨rb,hb⟩ := from_hub h m t h2 hm b
  exact ⟨ra+rb,concat (reverse_walk (adj_sym h m t) ra _ _ ha) hb⟩

/-- Every member of the family has exact source Slater number h, connectedness,
    and the sharp path-level lower bound k^2>=t+3. -/
theorem family (h m t : Nat) (h2 : 2≤h) (hm : h+2≤m) (ht : 1≤t)
    (small : m+t≤h*m) (large : (h-1)*m<m+t) :
    SlaterExact (Adj h m t) (univ (m+t)) h ∧
    (∀ a b, ∃ r, Within (Adj h m t) r a b) ∧
    ∀ k, Burns (Adj h m t) k → t+3≤k*k := by
  refine ⟨slater_exact h m t h2 hm ht small large,connected h m t h2 hm,?_⟩
  intro k burn
  exact level_lower (level h m t) (level_lip h m t hm) (t+3) k (level_surj h m t h2 hm ht) burn

/-- Literal original disproof on 14 vertices, independent of A16 and Critic.
    The source asserts Burns at s+1 for nontrivial connected simple graphs. -/
theorem original_counterexample :
    2≤(univ 14).length ∧
    (∀ a b, Adj 2 7 7 a b → Adj 2 7 7 b a) ∧
    (∀ a, ¬Adj 2 7 7 a a) ∧
    (∀ a b, ∃ r, Within (Adj 2 7 7) r a b) ∧
    SlaterExact (Adj 2 7 7) (univ 14) 2 ∧
    ¬Burns (Adj 2 7 7) (2+1) := by
  obtain ⟨hs,hc,hl⟩ := family 2 7 7 (by decide) (by decide) (by decide) (by decide) (by decide)
  refine ⟨by decide,adj_sym 2 7 7,adj_irref 2 7 7,hc,hs,?_⟩
  intro hb
  have := hl 3 hb
  omega

#print axioms level_lower
#print axioms hub_closed
#print axioms max_closed
#print axioms slater_exact
#print axioms level_surj
#print axioms connected
#print axioms family
#print axioms original_counterexample
end SlaterTail36
