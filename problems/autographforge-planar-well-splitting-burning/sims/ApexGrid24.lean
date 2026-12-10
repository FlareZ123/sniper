import GridWellSplitting24
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ApexGrid24
open GridWellSplitting24

def Boundary (m n : Nat) (x : V) : Prop := x.1=0 ∨ x.1+1=m ∨ x.2=0 ∨ x.2+1=n

def BoundaryConstant (m n : Nat) (S : List V) (f : V → Nat) (k : Nat) : Prop :=
  ∀ i j, i<m → j<n → Boundary m n (i,j) → (i,j)∉S → f (i,j)=k

theorem left_ray (f : Nat → Nat) (P : Nat → Prop) (a b k : Nat) (hab : a<b)
    (he : ∀ t, a≤t → t<b → ¬P t → ¬P (t+1) → f t=f (t+1))
    (ha : ¬P a → f a=k) (hb : ¬P b) (hd : f b≠k) :
    ∃ t, a≤t ∧ t<b ∧ P t := by
  classical
  by_cases h : P a
  · exact ⟨a,by omega,hab,h⟩
  · have hdiff : f a≠f b := fun heq => hd (heq.symm.trans (ha h))
    obtain ⟨t,ht,hp⟩ := blocker f P a b (fun t h1 h2 => he t (by omega) (by omega)) h hb hdiff
    unfold Between at ht
    exact ⟨t,by omega,by omega,hp⟩

theorem right_ray (f : Nat → Nat) (P : Nat → Prop) (a b k : Nat) (hab : a<b)
    (he : ∀ t, a≤t → t<b → ¬P t → ¬P (t+1) → f t=f (t+1))
    (hb : ¬P b → f b=k) (ha : ¬P a) (hd : f a≠k) :
    ∃ t, a<t ∧ t≤b ∧ P t := by
  classical
  by_cases h : P b
  · exact ⟨b,hab,by omega,h⟩
  · have hdiff : f a≠f b := fun heq => hd (heq.trans (hb h))
    obtain ⟨t,ht,hp⟩ := blocker f P a b (fun t h1 h2 => he t (by omega) (by omega)) ha h hdiff
    unfold Between at ht
    exact ⟨t,by omega,by omega,hp⟩

structure Four where
  l : V
  r : V
  u : V
  d : V

def Four.Valid (b : Four) (S : List V) (x : V) : Prop :=
  b.l∈S ∧ b.r∈S ∧ b.u∈S ∧ b.d∈S ∧
  b.l.1=x.1 ∧ b.r.1=x.1 ∧ b.u.2=x.2 ∧ b.d.2=x.2 ∧
  b.l.2<x.2 ∧ x.2<b.r.2 ∧ b.u.1<x.1 ∧ x.1<b.d.1

theorem four_blockers (m n : Nat) (S : List V) (f : V → Nat) (k i j : Nat)
    (hi : i<m) (hj : j<n) (he : EdgeConstant m n S f)
    (hb : BoundaryConstant m n S f k) (hs : (i,j)∉S) (hd : f (i,j)≠k) :
    ∃ b : Four, b.Valid S (i,j) := by
  have hinterior : ¬ Boundary m n (i,j) := fun h => hd (hb i j hi hj h hs)
  unfold Boundary at hinterior
  have ij1 : 0<i ∧ i<m-1 ∧ 0<j ∧ j<n-1 := by omega
  obtain ⟨l,hl1,hl2,hl⟩ := left_ray (fun t => f (i,t)) (fun t => (i,t)∈S) 0 j k ij1.2.2.1
    (fun t _ h => he.1 i t hi (by omega)) (fun h => hb i 0 hi (by omega) (by simp [Boundary]) h) hs hd
  obtain ⟨r,hr1,hr2,hr⟩ := right_ray (fun t => f (i,t)) (fun t => (i,t)∈S) j (n-1) k ij1.2.2.2
    (fun t _ h => he.1 i t hi (by omega)) (fun h => hb i (n-1) hi (by omega) (by unfold Boundary; simp; omega) h) hs hd
  obtain ⟨u,hu1,hu2,hu⟩ := left_ray (fun t => f (t,j)) (fun t => (t,j)∈S) 0 i k ij1.1
    (fun t _ h => he.2 t j (by omega) hj) (fun h => hb 0 j (by omega) hj (by simp [Boundary]) h) hs hd
  obtain ⟨d,hd1,hd2,hd'⟩ := right_ray (fun t => f (t,j)) (fun t => (t,j)∈S) i (m-1) k ij1.2.1
    (fun t _ h => he.2 t j (by omega) hj) (fun h => hb (m-1) j (by omega) hj (by unfold Boundary; simp; omega) h) hs hd
  exact ⟨⟨(i,l),(i,r),(u,j),(d,j)⟩,hl,hr,hu,hd',rfl,rfl,rfl,rfl,hl2,hr1,hu2,hd1⟩

def Four.pairs (b : Four) : List (V × V) := [(b.l,b.u),(b.l,b.d),(b.r,b.u),(b.r,b.d)]

theorem four_pair_nodup (b : Four) (S : List V) (x : V) (h : b.Valid S x) : b.pairs.Nodup := by
  obtain ⟨_,_,_,_,_,_,_,_,hl,hr,hu,hd⟩ := h
  have hlr : b.l≠b.r := fun e => by have eq := congrArg Prod.snd e; omega
  have hud : b.u≠b.d := fun e => by have eq := congrArg Prod.fst e; omega
  simp [Four.pairs,List.nodup_cons,Prod.mk.injEq,hlr,hud]

theorem four_pair_recover (b : Four) (S : List V) (x : V) (h : b.Valid S x)
    (p : V×V) (hp : p∈b.pairs) : x=(p.1.1,p.2.2) := by
  obtain ⟨_,_,_,_,hl,hr,hu,hd,_,_,_,_⟩ := h
  simp only [Four.pairs,List.mem_cons,List.mem_nil_iff,or_false] at hp
  rcases hp with he|he|he|he <;> subst p <;> exact Prod.ext (by simpa using (by first | exact hl.symm | exact hr.symm)) (by simpa using (by first | exact hu.symm | exact hd.symm))

theorem four_pair_mem (b : Four) (S : List V) (x : V) (h : b.Valid S x)
    (p : V×V) (hp : p∈b.pairs) : p∈GridWellSplitting24.pairs S := by
  obtain ⟨hls,hrs,hus,hds,hl,hr,hu,hd,hlt,hrt,hut,hdt⟩ := h
  have hlu : b.l≠b.u := fun e => by have eq := congrArg Prod.fst e; omega
  have hld : b.l≠b.d := fun e => by have eq := congrArg Prod.fst e; omega
  have hru : b.r≠b.u := fun e => by have eq := congrArg Prod.fst e; omega
  have hrd : b.r≠b.d := fun e => by have eq := congrArg Prod.fst e; omega
  simp only [Four.pairs,List.mem_cons,List.mem_nil_iff,or_false] at hp
  rcases hp with he|he|he|he <;> subst p
  · exact pair_mem S _ _ hls hus hlu
  · exact pair_mem S _ _ hls hds hld
  · exact pair_mem S _ _ hrs hus hru
  · exact pair_mem S _ _ hrs hds hrd

theorem nodup_flatMap_of {α β : Type} (xs : List α) (f : α → List β)
    (hn : xs.Nodup) (h1 : ∀ x∈xs, (f x).Nodup)
    (h2 : ∀ x∈xs, ∀ y∈xs, ∀ p∈f x, ∀ q∈f y, p=q → x=y) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,hxs⟩ := List.nodup_cons.mp hn
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨h1 x (by simp),ih hxs (fun y hy => h1 y (by simp [hy]))
      (fun a ha b hb => h2 a (by simp [ha]) b (by simp [hb])),?_⟩
    intro p hp q hq he
    obtain ⟨y,hy,hyq⟩ := List.mem_flatMap.mp hq
    have heq := h2 x (by simp) y (by simp [hy]) p hp q hyq he
    exact hx (heq.symm ▸ hy)

theorem four_injection (S T : List V) (hn : T.Nodup)
    (ex : ∀ x∈T, ∃ b : Four, b.Valid S x) : 4*T.length≤S.length*(S.length-1) := by
  classical
  let chooseB : V → Four := fun x => if hx:x∈T then Classical.choose (ex x hx) else ⟨(0,0),(0,0),(0,0),(0,0)⟩
  have sp : ∀ x∈T, (chooseB x).Valid S x := by
    intro x hx
    simp only [chooseB,dite_eq_left hx]
    exact Classical.choose_spec (ex x hx)
  let F : V → List (V×V) := fun x => (chooseB x).pairs
  have hf : (T.flatMap F).Nodup := by
    apply nodup_flatMap_of T F hn
    · intro x hx
      exact four_pair_nodup _ S x (sp x hx)
    · intro x hx y hy p hp q hq he
      have hx' := four_pair_recover _ S x (sp x hx) p hp
      have hy' := four_pair_recover _ S y (sp y hy) q hq
      exact hx'.trans (he ▸ hy'.symm)
  have sub : T.flatMap F ⊆ GridWellSplitting24.pairs S := by
    intro p hp
    obtain ⟨x,hx,hp'⟩ := List.mem_flatMap.mp hp
    exact four_pair_mem _ S x (sp x hx) p hp'
  have h := hf.length_le_of_subset sub
  rw [pair_length,List.length_flatMap] at h
  have map_eq : T.map (fun x => (F x).length) = T.map (fun _ => 4) := by
    apply List.map_congr_left
    intro x hx
    rfl
  rw [map_eq,sum_constant] at h
  omega

-- The apex's component is represented by its label k; the apex contributes one vertex.
theorem apex_giant (m n : Nat) (S : List V) (f : V → Nat) (k : Nat)
    (hs : S.Nodup) (hsub : S ⊆ grid m n) (hm : S.length≤m) (hn : S.length≤n)
    (hnontriv : 2≤m*n) (he : EdgeConstant m n S f) (hb : BoundaryConstant m n S f k) :
    (m*n+1-S.length+1)/2 < (colorClass (residual m n S) f k).length+1 := by
  let R := residual m n S
  let T := badClass R f k
  have ht : T.Nodup := filter_nodup _ _ (filter_nodup _ _ (grid_nodup m n))
  have ex : ∀ x∈T, ∃ b : Four, b.Valid S x := by
    intro x hx
    rcases x with ⟨i,j⟩
    have hT := List.mem_filter.mp hx
    have hR := List.mem_filter.mp hT.1
    have hg := (mem_grid m n i j).mp hR.1
    have hnot : (i,j)∉S := by simpa using hR.2
    have hdiff : f (i,j)≠k := by simpa using hT.2
    exact four_blockers m n S f k i j hg.1 hg.2 he hb hnot hdiff
  have cnt := four_injection S T ht ex
  have part := filter_partition R (fun x => f x==k)
  change (colorClass R f k).length+T.length=R.length at part
  have hlen : R.length=m*n-S.length := residual_length m n S hs hsub
  have sprod := Nat.mul_le_mul hm hn
  have hpos : 1≤m ∧ 1≤n := by
    cases m <;> cases n <;> simp_all
  have sle : S.length≤m*n := by
    have h := Nat.mul_le_mul hm hpos.2
    simpa using h
  have arith : S.length*(S.length-1) + 2 ≤ 2*(m*n-S.length) := by
    cases hsz : S.length with
    | zero => simp; omega
    | succ t =>
      cases t with
      | zero => simp; omega
      | succ t =>
        have hprod : (t+2)*(t+2)≤m*n := by simpa [hsz,Nat.succ_eq_add_one,Nat.add_assoc] using sprod
        have hsquare : t*t+4*t+4≤m*n := by
          simp [Nat.mul_add,Nat.mul_comm] at hprod
          omega
        simp [Nat.add_mul,Nat.mul_add]
        omega
  change (m*n+1-S.length+1)/2 < (colorClass R f k).length+1
  omega

theorem apex6 (S : List V) (f : V → Nat) (k : Nat)
    (hs : S.Nodup) (hsub : S ⊆ grid 6 6) (hsize : S.length≤6)
    (he : EdgeConstant 6 6 S f) (hb : BoundaryConstant 6 6 S f k) :
    (37-S.length+1)/2 < (colorClass (residual 6 6 S) f k).length+1 := by
  exact apex_giant 6 6 S f k hs hsub hsize hsize (by decide) he hb

#print axioms left_ray
#print axioms right_ray
#print axioms four_blockers
#print axioms four_pair_nodup
#print axioms four_pair_recover
#print axioms four_pair_mem
#print axioms four_injection
#print axioms apex_giant
#print axioms apex6
end ApexGrid24
