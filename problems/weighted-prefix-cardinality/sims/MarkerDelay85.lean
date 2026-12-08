import MarkerGap85
namespace MarkerDelay85
open MarkerGap85

def Left (m i : Nat) : Prop := ∃ d r : Nat, d≤1 ∧ r<m ∧ i=1+m*(m*d)+r

def Right (m j : Nat) : Prop := ∃ s : Nat, s<m ∧ j=1+m*s

theorem digit_unique (m r s q v : Nat) (hr : r<m) (hs : s<m)
    (he : r+m*q=s+m*v) : r=s ∧ q=v := by
  have h := congrArg (fun x : Nat=>x%m) he
  simp only [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hr,Nat.mod_eq_of_lt hs] at h
  have hm : 0<m := by omega
  have he' : m*q=m*v := by omega
  exact ⟨h,Nat.mul_left_cancel hm he'⟩

theorem left_right_injective {m i j k l : Nat} (hi : Left m i) (hj : Right m j)
    (hk : Left m k) (hl : Right m l) (he : i+j=k+l) : i=k ∧ j=l := by
  obtain ⟨d,r,hd,hr,hi⟩ := hi
  obtain ⟨s,hs,hj⟩ := hj
  obtain ⟨e,t,he',ht,hk⟩ := hk
  obtain ⟨v,hv,hl⟩ := hl
  have hh : r+m*(m*d+s)=t+m*(m*e+v) := by
    simp only [Nat.mul_add]
    omega
  obtain ⟨hrt,hsum⟩ := digit_unique m r t (m*d+s) (m*e+v) hr ht hh
  have hsum' : s+m*d=v+m*e := by omega
  obtain ⟨hsv,hde⟩ := digit_unique m s v d e hs hv hsum'
  simp_all

def Bayonets (I J : Nat→Prop) (D : List Chunk) : Prop :=
  ∀ c ∈ D, c.middle=[] ∧ I c.left ∧ J c.right

theorem plain_ne_nil (r : Nat) (xs : List Chunk) : plain r xs ≠ [] := by
  cases xs <;> simp [plain]

theorem bayonet_plain_injective {I J : Nat→Prop} {D : List Chunk}
    (hb : Bayonets I J D)
    (hinj : ∀ i j k l, I i → J j → I k → J l → i+j=k+l → i=k ∧ j=l)
    (r s : Nat) (xs ys : List Chunk) (hr : J r) (hs : J s)
    (hx : ∀ c ∈ xs, c∈D) (hy : ∀ c ∈ ys, c∈D)
    (he : plain r xs=plain s ys) : r=s ∧ xs=ys := by
  induction xs generalizing r s ys with
  | nil =>
    cases ys with
    | nil => simpa [plain] using he
    | cons y ys =>
      have hm := (hb y (hy y (by simp))).1
      simp [plain,hm] at he
      exact (plain_ne_nil y.right ys he.2).elim
  | cons x xs ih =>
    have hx0 := hb x (hx x (by simp))
    have hx' : ∀ c ∈ xs,c∈D := fun c hc => hx c (by simp [hc])
    cases ys with
    | nil =>
      simp [plain,hx0.1] at he
      exact (plain_ne_nil x.right xs he.2).elim
    | cons y ys =>
      have hy0 := hb y (hy y (by simp))
      have hy' : ∀ c ∈ ys,c∈D := fun c hc => hy c (by simp [hc])
      simp [plain,hx0.1,hy0.1] at he
      have he' : x.left+r=y.left+s := by omega
      obtain ⟨hl,hrs⟩ := hinj _ _ _ _ hx0.2.1 hr hy0.2.1 hs he'
      obtain ⟨hxy,ht⟩ := ih x.right y.right ys hx0.2.2 hy0.2.2 hx' hy' he.2
      have hchunk : x=y := by
        cases x; cases y; simp_all
      exact ⟨hrs,by simp [hchunk,ht]⟩

def family (m : Nat) : List Chunk :=
  ((List.range m).map (fun r=>⟨1+r,[],1⟩)) ++
  ((List.range m).map (fun r=>⟨1+m*(m*1)+r,[],1⟩)) ++
  ((List.range m).map (fun s=>⟨1,[],1+m*s⟩))

theorem family_bayonets {m : Nat} (hm : 0<m) : Bayonets (Left m) (Right m) (family m) := by
  intro c hc
  simp only [family,List.mem_append,List.mem_map,List.mem_range] at hc
  rcases hc with (⟨r,hr,rfl⟩|⟨r,hr,rfl⟩)|⟨s,hs,rfl⟩
  · refine ⟨rfl,⟨0,r,by omega,hr,by simp⟩,⟨0,hm,by simp⟩⟩
  · refine ⟨rfl,⟨1,r,by omega,hr,rfl⟩,⟨0,hm,by simp⟩⟩
  · refine ⟨rfl,⟨0,0,by omega,hm,by simp⟩,⟨s,hs,rfl⟩⟩

/-- The nonzero endpoint shifts require the initial carry 0 only for the first gap.
    Compare the first left endpoint and then use the general injective gap tail. -/
theorem family_ud {m : Nat} (hm : 0<m) : LiteralUD (family m) := by
  intro xs ys hx hy he
  have hg := congrArg runs he
  have hxg := runs_literal_plain xs 0
  have hyg := runs_literal_plain ys 0
  simp at hxg hyg
  rw [hxg,hyg] at hg
  cases xs with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys =>
      have hy0 := family_bayonets hm y (hy y (by simp))
      simp [plain,hy0.1] at hg
      exact (plain_ne_nil y.right ys hg.2).elim
  | cons x xs =>
    have hx0 := family_bayonets hm x (hx x (by simp))
    cases ys with
    | nil =>
      simp [plain,hx0.1] at hg
      exact (plain_ne_nil x.right xs hg.2).elim
    | cons y ys =>
      have hy0 := family_bayonets hm y (hy y (by simp))
      simp [plain,hx0.1,hy0.1] at hg
      have hx' : ∀ c ∈ xs,c∈family m := fun c hc=>hx c (by simp [hc])
      have hy' : ∀ c ∈ ys,c∈family m := fun c hc=>hy c (by simp [hc])
      obtain ⟨hr,ht⟩ := bayonet_plain_injective (family_bayonets hm)
        (fun _ _ _ _=>left_right_injective) x.right y.right xs ys hx0.2.2 hy0.2.2 hx' hy' hg.2
      have hchunk : x=y := by cases x; cases y; simp_all
      exact by simp [hchunk,ht]

def base : Chunk := ⟨1,[],1⟩
def rightWord (m s : Nat) : Chunk := ⟨1,[],1+m*s⟩
def leftWord (m r : Nat) : Chunk := ⟨1+m*m+r,[],1⟩

theorem collision_identity (m r s : Nat) :
  [Atom.code (rightWord m s),Atom.code (leftWord m r)].flatMap
    (atomLetters (m*m+m*s+r)) =
  [Atom.code base,Atom.marker,Atom.code base].flatMap (atomLetters (m*m+m*s+r)) := by
  change (atomList 0 [⟨rightWord m s,0⟩,⟨leftWord m r,0⟩]).flatMap
    (atomLetters (m*m+m*s+r)) =
    (atomList 0 [⟨base,1⟩,⟨base,0⟩]).flatMap (atomLetters (m*m+m*s+r))
  rw [atoms_marked,atoms_marked]
  apply runs_injective
  rw [runs_marked,runs_marked]
  simp [decorate,inner,total,rightWord,leftWord,base]
  omega

#print axioms digit_unique
#print axioms left_right_injective
#print axioms bayonet_plain_injective
#print axioms family_ud
#print axioms collision_identity

theorem interval_digits {m h : Nat} (hm : 0<m) (hlo : m*m≤h) (hhi : h<2*(m*m)) :
    ∃ r s, r<m ∧ s<m ∧ h=m*m+m*s+r := by
  let n := h-m*m
  have hn : n<m*m := by dsimp [n]; omega
  have hr := Nat.mod_lt n hm
  have hs : n/m<m := (Nat.div_lt_iff_lt_mul hm).mpr hn
  have he := Nat.mod_add_div n m
  exact ⟨n%m,n/m,hr,hs,by dsimp [n] at he ⊢; omega⟩

theorem interval_collision {m h : Nat} (hm : 0<m) (hlo : m*m≤h) (hhi : h<2*(m*m)) :
    ∃ xs ys, AtomsIn (family m) xs ∧ AtomsIn (family m) ys ∧ xs≠ys ∧
      xs.flatMap (atomLetters h)=ys.flatMap (atomLetters h) := by
  obtain ⟨r,s,hr,hs,he⟩ := interval_digits hm hlo hhi
  have hbase : base∈family m := by
    simp only [family,List.mem_append,List.mem_map,List.mem_range]
    exact Or.inl (Or.inl ⟨0,hm,by simp [base]⟩)
  have hright : rightWord m s∈family m := by
    simp only [family,List.mem_append,List.mem_map,List.mem_range]
    exact Or.inr ⟨s,hs,rfl⟩
  have hleft : leftWord m r∈family m := by
    simp only [family,List.mem_append,List.mem_map,List.mem_range]
    exact Or.inl (Or.inr ⟨r,hr,by simp [leftWord]⟩)
  refine ⟨[Atom.code (rightWord m s),Atom.code (leftWord m r)],
    [Atom.code base,Atom.marker,Atom.code base],?_,?_,by intro e; have he := congrArg List.length e; simp at he,?_⟩
  · intro c hc
    simp at hc
    rcases hc with h|h
    · simpa [h] using hright
    · simpa [h] using hleft
  · intro c hc
    simp at hc
    simpa [hc] using hbase
  · rw [he]; exact collision_identity m r s

theorem left_bound {m i : Nat} (h : Left m i) : 1≤i ∧ i≤m*m+m := by
  obtain ⟨d,r,hd,hr,he⟩ := h
  have hb : m*(m*d)≤m*m := by
    have x := Nat.mul_le_mul_left m hd
    simp at x
    exact Nat.mul_le_mul_left m x
  omega

theorem right_bound {m j : Nat} (h : Right m j) : 1≤j ∧ j+m≤m*m+1 := by
  obtain ⟨s,hs,he⟩ := h
  have hh := Nat.mul_le_mul_left m (Nat.succ_le_of_lt hs)
  rw [Nat.mul_succ] at hh
  omega

theorem family_good {m : Nat} (hm : 2≤m) (xs ys : List Atom)
    (hx : AtomsIn (family m) xs) (hy : AtomsIn (family m) ys)
    (he : xs.flatMap (atomLetters (2*(m*m)))=ys.flatMap (atomLetters (2*(m*m)))) : xs=ys := by
  have hp : 0<m := by omega
  have hmul := Nat.mul_le_mul_left m hm
  have hsq : 2*m≤m*m := by simpa [Nat.mul_comm] using hmul
  have hb : Bound (family m) (2*(m*m)) := by
    intro c hc
    obtain ⟨hmid,hi,hj⟩ := family_bayonets hp c hc
    have h1 := left_bound hi
    have h2 := right_bound hj
    exact ⟨by omega,by omega,by simp [hmid]⟩
  have hn : NoWrap (family m) (2*(m*m)) := by
    intro r s hr hs he'
    obtain ⟨x,hx,y,hy,hr⟩ := hr
    obtain ⟨u,hu,v,hv,hs⟩ := hs
    have h1 := right_bound (family_bayonets hp x hx).2.2
    have h2 := left_bound (family_bayonets hp y hy).2.1
    have h3 := right_bound (family_bayonets hp u hu).2.2
    have h4 := left_bound (family_bayonets hp v hv).2.1
    omega
  exact augmented_literalUD (by omega) hb hn (family_ud hp) xs ys hx hy he

#print axioms interval_digits
#print axioms interval_collision
#print axioms family_good
end MarkerDelay85
