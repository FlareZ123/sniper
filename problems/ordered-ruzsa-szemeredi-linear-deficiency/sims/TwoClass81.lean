import CyclicPeeling81

open CyclicPeeling81
namespace TwoClass81

/-- Unlike the earlier graph encoding, the antipodal class is not automatic. -/
def gph (n : Nat) (S : State) : Graph := fun x y =>
  ∃ r, 0<r ∧ 2*r≤n ∧ S r ∧ cls n r x y

def gunion (G R : Graph) : Graph := fun x y => G x y ∨ R x y

def delClass (S : State) (r : Nat) : State := fun x => S x ∧ x≠r

def gphase (n : Nat) (S : State) (a b k : Nat) : Graph := fun x y =>
  gph n S x y ∧ ∀ t, t<k → ¬ diag1 n a b t x y ∧ ¬ diag2 n a b t x y

theorem gp_side {n a b c d k r x y : Nat} (P : Params n a b c d) (hk : k≤n)
    (hr : r=a ∨ r=b) {S : State} (hS : S r) (hxy : cls n r x y) :
    gphase n S a b k x y := by
  have hb := param_bounds P; have hneq := P.hneq
  have hrb : 0<r ∧ 2*r≤n := by omega
  refine ⟨⟨r,hrb.1,hrb.2,hS,hxy⟩,?_⟩
  intro t ht; constructor
  · intro h; have he := cls_unique hrb (by omega) hxy (diag1_class P (by omega) h); omega
  · intro h; have he := cls_unique hrb (by omega) hxy (diag2_class P (by omega) h); omega

theorem gp_d1 {n a b c d k : Nat} (P : Params n a b c d) (hk : k<n)
    {S : State} (hS : S c) : gphase n S a b k k (addC n k (a+b)) := by
  have hb := param_bounds P; have hn := P.hneq
  have hxy : cls n c k (addC n k (a+b)) := diag1_class P hk (Or.inl ⟨rfl,rfl⟩)
  refine ⟨⟨c,by omega,by omega,hS,hxy⟩,?_⟩
  intro t ht; constructor
  · intro h; have he := diag1_distinct P (by omega) hk h; omega
  · intro h; have he := cls_unique (by omega) (by omega) hxy (diag2_class P (by omega) h); omega

theorem gp_d2 {n a b c d k : Nat} (P : Params n a b c d) (hk : k<n)
    {S : State} (hS : S d) : gphase n S a b k (addC n k a) (addC n k b) := by
  have hb := param_bounds P; have hn := P.hneq
  have hxy : cls n d (addC n k a) (addC n k b) := diag2_class P hk (Or.inl ⟨rfl,rfl⟩)
  refine ⟨⟨d,by omega,by omega,hS,hxy⟩,?_⟩
  intro t ht; constructor
  · intro h; have he := cls_unique (by omega) (by omega) hxy (diag1_class P (by omega) h); omega
  · intro h; have he := diag2_distinct P (by omega) hk h; omega

theorem gp_step {n a b c d k : Nat} (P : Params n a b c d) (hk : k<n)
    {S : State} (hS : S a ∧ S b ∧ S c ∧ S d) :
    Peel (gphase n S a b k) (gphase n S a b (k+1)) := by
  have hb := param_bounds P; have hab := P.hab
  let u := k; let v := addC n k a; let w := addC n k b; let z := addC n k (a+b)
  have huv : cls n a u v := by
    have h := forward_add (i:=0) (j:=a) hk (by omega) (by omega)
    exact Or.inl (by simpa [u,v,add_zero hk] using h)
  have huw : cls n b u w := by
    have h := forward_add (i:=0) (j:=b) hk (by omega) (by omega)
    exact Or.inl (by simpa [u,w,add_zero hk] using h)
  have hvz : cls n b v z := by
    have h := forward_add (i:=a) (j:=a+b) hk (by omega) (by omega)
    have he : a+b-a=b := by omega
    exact Or.inl (by simpa [v,z,he] using h)
  have hwz : cls n a w z := by
    have h := forward_add (i:=b) (j:=a+b) hk (by omega) (by omega)
    have he : a+b-b=a := by omega
    exact Or.inl (by simpa [w,z,he] using h)
  have huz : cls n c u z := diag1_class P hk (Or.inl ⟨rfl,rfl⟩)
  have hvw : cls n d v w := diag2_class P hk (Or.inl ⟨rfl,rfl⟩)
  have distinct : u≠v ∧ u≠w ∧ u≠z ∧ v≠w ∧ v≠z ∧ w≠z :=
    ⟨cls_not_loop (by omega) huv,cls_not_loop (by omega) huw,cls_not_loop (by omega) huz,
     cls_not_loop (by omega) hvw,cls_not_loop (by omega) hvz,cls_not_loop (by omega) hwz⟩
  have live : gphase n S a b k u v ∧ gphase n S a b k u w ∧ gphase n S a b k u z ∧
      gphase n S a b k v w ∧ gphase n S a b k v z ∧ gphase n S a b k w z :=
    ⟨gp_side P (by omega) (Or.inl rfl) hS.1 huv,
     gp_side P (by omega) (Or.inr rfl) hS.2.1 huw,
     gp_d1 P hk hS.2.2.1, gp_d2 P hk hS.2.2.2,
     gp_side P (by omega) (Or.inr rfl) hS.2.1 hvz,
     gp_side P (by omega) (Or.inl rfl) hS.1 hwz⟩
  have he : delete (gphase n S a b k) u v w z = gphase n S a b (k+1) := by
    funext x y; apply propext
    change (gphase n S a b k x y ∧ ¬ diag1 n a b k x y ∧ ¬ diag2 n a b k x y) ↔ _
    constructor
    · rintro ⟨⟨hg,hprev⟩,h1,h2⟩
      refine ⟨hg,?_⟩; intro t ht
      by_cases h : t=k
      · subst t; exact ⟨h1,h2⟩
      · exact hprev t (by omega)
    · rintro ⟨hg,hprev⟩
      exact ⟨⟨hg,fun t ht => hprev t (by omega)⟩,(hprev k (by omega)).1,(hprev k (by omega)).2⟩
  rw [← he]
  exact Peel.mk _ _ _ _ _ distinct live

theorem gp_start (n : Nat) (S : State) (a b : Nat) : gphase n S a b 0 = gph n S := by
  funext x y; apply propext; simp [gphase]

theorem gp_finish {n a b c d : Nat} (P : Params n a b c d) {S : State} :
    gphase n S a b n = gph n (erase S c d) := by
  funext x y; apply propext
  have hb := param_bounds P
  constructor
  · rintro ⟨⟨r,hr,h2,hS,hxy⟩,hprev⟩
    have hrc : r≠c := by
      intro he; subst r
      obtain ⟨t,ht,h⟩ := diag1_cover P hxy
      exact (hprev t ht).1 h
    have hrd : r≠d := by
      intro he; subst r
      obtain ⟨t,ht,h⟩ := diag2_cover P hxy
      exact (hprev t ht).2 h
    exact ⟨r,hr,h2,⟨hS,hrc,hrd⟩,hxy⟩
  · rintro ⟨r,hr,h2,hS,hxy⟩
    refine ⟨⟨r,hr,h2,hS.1,hxy⟩,?_⟩
    intro t ht; constructor
    · intro h; exact hS.2.1 (cls_unique ⟨hr,h2⟩ (by omega) hxy (diag1_class P ht h))
    · intro h; exact hS.2.2 (cls_unique ⟨hr,h2⟩ (by omega) hxy (diag2_class P ht h))

theorem gp_reach {n a b c d : Nat} (P : Params n a b c d) {S : State}
    (hS : S a ∧ S b ∧ S c ∧ S d) {k : Nat} (hk : k≤n) :
    PeelReach (gphase n S a b 0) (gphase n S a b k) := by
  induction k with
  | zero => exact PeelReach.refl _
  | succ k ih =>
    exact (ih (by omega)).trans (PeelReach.cons (gp_step P (by omega) hS) (PeelReach.refl _))

theorem sweep_gph {n : Nat} {S T : State} (h : Sweep n S T) : PeelReach (gph n S) (gph n T) := by
  cases h with
  | mk a b c d hab hc hd hneq hlive =>
    let P : Params n a b c d := ⟨hab,hc,hd,hneq⟩
    have h := gp_reach P hlive (k:=n) (by omega)
    rwa [gp_start, gp_finish P] at h

theorem reach_gph {n : Nat} {S T : State} (h : Reach n S T) : PeelReach (gph n S) (gph n T) := by
  induction h with
  | refl => exact PeelReach.refl _
  | cons h _ ih => exact (sweep_gph h).trans ih

theorem peel_subset {G H : Graph} (h : Peel G H) : subsetG H G := by
  cases h with
  | mk => intro x y he; exact he.1

theorem lift_union {G H R : Graph} (h : PeelReach G H) (hSym : Symm G) (hR : disjointG G R) :
    PeelReach (gunion G R) (gunion H R) := by
  induction h with
  | refl => exact PeelReach.refl _
  | @cons G J H hp _ ih =>
    have hR' : disjointG J R := fun x y hJ hRxy => hR x y (peel_subset hp x y hJ) hRxy
    cases hp with
    | mk u v w z hd hl =>
      have hSym' : Symm (delete G u v w z) := delete_symm hSym ⟨u,v,w,z⟩
      have hrest := ih hSym' hR'
      have hRcut1 : ∀ x y, R x y → ¬ pair u z x y := by
        intro x y hr hp
        exact hR _ _ (pair_live hSym hl.2.2.1 hp) hr
      have hRcut2 : ∀ x y, R x y → ¬ pair v w x y := by
        intro x y hr hp
        exact hR _ _ (pair_live hSym hl.2.2.2.1 hp) hr
      have he : delete (gunion G R) u v w z = gunion (delete G u v w z) R := by
        funext x y; apply propext
        change ((G x y ∨ R x y) ∧ ¬ pair u z x y ∧ ¬ pair v w x y) ↔ _
        constructor
        · rintro ⟨hg,h1,h2⟩
          exact hg.elim (fun h => Or.inl ⟨h,h1,h2⟩) Or.inr
        · intro h
          rcases h with ⟨hg,h1,h2⟩|hr
          · exact ⟨Or.inl hg,h1,h2⟩
          · exact ⟨Or.inr hr,hRcut1 _ _ hr,hRcut2 _ _ hr⟩
      have hstep := Peel.mk (gunion G R) u v w z hd
        ⟨Or.inl hl.1,Or.inl hl.2.1,Or.inl hl.2.2.1,Or.inl hl.2.2.2.1,
         Or.inl hl.2.2.2.2.1,Or.inl hl.2.2.2.2.2⟩
      rw [he] at hstep
      exact PeelReach.cons hstep hrest

theorem gph_symm (n : Nat) (S : State) : Symm (gph n S) := by
  rintro x y ⟨r,h1,h2,hS,hxy⟩
  exact ⟨r,h1,h2,hS,cls_symm hxy⟩

theorem gph_subset {n : Nat} {S T : State} (h : ∀ r, S r → T r) :
    subsetG (gph n S) (gph n T) := by
  rintro x y ⟨r,h1,h2,hS,hxy⟩
  exact ⟨r,h1,h2,h r hS,hxy⟩

end TwoClass81

namespace TwoClass81

/-- Canonical index range for one distance class: all vertices for ordinary
    classes, one endpoint from each antipodal pair for the antipodal class. -/
def clen (n r : Nat) : Nat := if 2*r=n then r else n

def atEdge (n r i : Nat) : Graph := fun x y => pair i (addC n i r) x y

def lone (n r : Nat) : Graph := fun x y => clen n r % 2 = 1 ∧ atEdge n r (clen n r - 1) x y

theorem clen_bounds {n r : Nat} (hr : 0<r ∧ 2*r≤n) : 0<clen n r ∧ clen n r≤n := by
  unfold clen; split <;> omega

theorem edge_forward {n r i : Nat} (hi : i<n) (hr : r<n) : forward n r i (addC n i r) := by
  simpa [add_zero hi] using (forward_add (i:=0) (j:=r) hi (by omega) hr)

theorem at_class {n r i x y : Nat} (hr : 0<r ∧ 2*r≤n) (hi : i<clen n r)
    (he : atEdge n r i x y) : cls n r x y := by
  have := clen_bounds hr
  exact pair_class (Or.inl (edge_forward (by omega) (by omega))) he

theorem at_inj {n r i j : Nat} (hr : 0<r ∧ 2*r≤n) (hi : i<clen n r) (hj : j<clen n r)
    (he : atEdge n r i j (addC n j r)) : i=j := by
  by_cases ha : 2*r=n
  · simp [clen,ha] at hi hj
    simp only [atEdge,pair,addC] at he
    split at he <;> split at he <;> omega
  · have := clen_bounds hr
    exact pair_forward_injective (by omega) (edge_forward (by omega) (by omega))
      (edge_forward (by omega) (by omega)) he

theorem at_cover {n r x y : Nat} (hr : 0<r ∧ 2*r≤n) (hxy : cls n r x y) :
    ∃ i, i<clen n r ∧ atEdge n r i x y := by
  by_cases ha : 2*r=n
  · by_cases hx : x<y
    · have h : x<r ∧ forward n r x y := by simp only [cls,forward] at *; omega
      exact ⟨x,by simp [clen,ha]; omega,Or.inl ⟨rfl,forward_as_add h.2⟩⟩
    · have h : y<r ∧ forward n r y x := by simp only [cls,forward] at *; omega
      exact ⟨y,by simp [clen,ha]; omega,Or.inr ⟨rfl,forward_as_add h.2⟩⟩
  · rcases hxy with h|h
    · exact ⟨x,by simpa [clen,ha] using h.1,Or.inl ⟨rfl,forward_as_add h⟩⟩
    · exact ⟨y,by simpa [clen,ha] using h.1,Or.inr ⟨rfl,forward_as_add h⟩⟩

theorem at_eq_pair {n r i x y : Nat} (he : atEdge n r i x y) :
    x=i ∧ y=addC n i r ∨ y=i ∧ x=addC n i r := by
  simp only [atEdge,pair] at he; omega

theorem at_other_inj {n r i j x y : Nat} (hr : 0<r ∧ 2*r≤n) (hi : i<clen n r) (hj : j<clen n r)
    (he : atEdge n r i x y) (hf : atEdge n r j x y) : i=j := by
  have hf' := at_eq_pair hf
  rcases hf' with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact at_inj hr hi hj he
  · exact at_inj hr hi hj (pair_swap he)

/-- The non-antipodal target r uses side classes 1,r-1,r+1.  For the
    antipodal target r, r+1 folds to r-1. -/
structure SingleParams (n r c : Nat) : Prop where
  target : 2≤r ∧ 2*r≤n
  side : (2*r=n ∧ c=r-1) ∨ (2*(r+1)≤n ∧ c=r+1)

theorem single_bounds {n r c : Nat} (P : SingleParams n r c) :
    0<r ∧ 2*r≤n ∧ r+1<n ∧ 0<c ∧ 2*c≤n ∧ c≠r ∧ 1≠r ∧ r-1≠r := by
  have := P.target; have := P.side; omega

def sphase (n : Nat) (S : State) (r k : Nat) : Graph := fun x y =>
  gph n S x y ∧ ∀ i, i<2*k → ¬ atEdge n r i x y

theorem sphase_side {n r c k t x y : Nat} (P : SingleParams n r c) (hk : k≤clen n r/2)
    (ht : t=1 ∨ t=r-1 ∨ t=c) {S : State} (hS : S t) (hxy : cls n t x y) :
    sphase n S r k x y := by
  have hb := single_bounds P; have htar := P.target
  have htb : 0<t ∧ 2*t≤n := by omega
  have hneq : t≠r := by omega
  refine ⟨⟨t,htb.1,htb.2,hS,hxy⟩,?_⟩
  intro i hi he
  have hcl := at_class (r:=r) (by omega) (by omega : i<clen n r) he
  exact hneq (cls_unique htb (by omega) hxy hcl)

theorem sphase_target {n r k j : Nat} (hr : 0<r ∧ 2*r≤n) (hj : j<clen n r) (hjk : 2*k≤j)
    {S : State} (hS : S r) : sphase n S r k j (addC n j r) := by
  have hxy : cls n r j (addC n j r) := at_class hr hj (Or.inl ⟨rfl,rfl⟩)
  refine ⟨⟨r,hr.1,hr.2,hS,hxy⟩,?_⟩
  intro i hi he
  have heq := at_inj hr (by omega : i<clen n r) hj he
  omega

theorem add_one_shift {n x r : Nat} (_hx : x+1<n) (_hr : r+1<n) :
    addC n (x+1) r = addC n x (r+1) := by
  simp only [addC]; split <;> split <;> omega

theorem single_step {n r c k : Nat} (P : SingleParams n r c) (hk : k<clen n r/2)
    {S : State} (hS : S r ∧ S 1 ∧ S (r-1) ∧ S c) :
    Peel (sphase n S r k) (sphase n S r (k+1)) := by
  have hb := single_bounds P; have hlen := clen_bounds (n:=n) (r:=r) (by omega)
  let u := 2*k; let v := 2*k+1; let w := addC n (2*k+1) r; let z := addC n (2*k) r
  have huv : cls n 1 u v := by
    apply Or.inl
    exact ⟨by dsimp [u]; omega,by dsimp [v]; omega,Or.inl rfl⟩
  have huz : cls n r u z := at_class (n:=n) (r:=r) (i:=2*k) (by omega) (by omega) (Or.inl ⟨rfl,rfl⟩)
  have hvw : cls n r v w := at_class (n:=n) (r:=r) (i:=2*k+1) (by omega) (by omega) (Or.inl ⟨rfl,rfl⟩)
  have hw : w=addC n u (r+1) := add_one_shift (n:=n) (x:=2*k) (r:=r) (by omega) (by omega)
  have huw : cls n c u w := by
    rw [hw]
    have h := edge_forward (n:=n) (i:=u) (r:=r+1) (by dsimp [u]; omega) (by omega)
    exact forward_fold h (by have := P.side; omega)
  have hvz : cls n (r-1) v z := by
    have h := forward_add (n:=n) (x:=u) (i:=1) (j:=r) (by dsimp [u]; omega) (by omega) (by omega)
    have hu1 : addC n u 1=v := by simp [addC,u,v]; omega
    rw [hu1] at h
    exact Or.inl h
  have hwz : cls n 1 w z := by
    rw [hw]
    have h := forward_add (n:=n) (x:=u) (i:=r) (j:=r+1) (by dsimp [u]; omega) (by omega) (by omega)
    have hsub : r+1-r=1 := by omega
    rw [hsub] at h
    exact Or.inr h
  have distinct : u≠v ∧ u≠w ∧ u≠z ∧ v≠w ∧ v≠z ∧ w≠z :=
    ⟨cls_not_loop (by omega) huv,cls_not_loop (by omega) huw,cls_not_loop (by omega) huz,
     cls_not_loop (by omega) hvw,cls_not_loop (by omega) hvz,cls_not_loop (by omega) hwz⟩
  have live : sphase n S r k u v ∧ sphase n S r k u w ∧ sphase n S r k u z ∧
      sphase n S r k v w ∧ sphase n S r k v z ∧ sphase n S r k w z :=
    ⟨sphase_side P (by omega) (Or.inl rfl) hS.2.1 huv,
     sphase_side P (by omega) (Or.inr (Or.inr rfl)) hS.2.2.2 huw,
     sphase_target (by omega) (by dsimp [u]; omega) (by dsimp [u]; omega) hS.1,
     sphase_target (by omega) (by dsimp [v]; omega) (by dsimp [v]; omega) hS.1,
     sphase_side P (by omega) (Or.inr (Or.inl rfl)) hS.2.2.1 hvz,
     sphase_side P (by omega) (Or.inl rfl) hS.2.1 hwz⟩
  have he : delete (sphase n S r k) u v w z = sphase n S r (k+1) := by
    funext x y; apply propext
    change (sphase n S r k x y ∧ ¬ atEdge n r (2*k) x y ∧ ¬ atEdge n r (2*k+1) x y) ↔ _
    constructor
    · rintro ⟨⟨hg,hprev⟩,h1,h2⟩
      refine ⟨hg,?_⟩; intro i hi
      by_cases h : i=2*k
      · subst i; exact h1
      · by_cases h' : i=2*k+1
        · subst i; exact h2
        · exact hprev i (by omega)
    · rintro ⟨hg,hprev⟩
      exact ⟨⟨hg,fun i hi => hprev i (by omega)⟩,hprev _ (by omega),hprev _ (by omega)⟩
  rw [← he]
  exact Peel.mk _ _ _ _ _ distinct live

theorem single_start (n r : Nat) (S : State) : sphase n S r 0 = gph n S := by
  funext x y; apply propext; simp [sphase]

theorem single_finish {n r : Nat} (hr : 0<r ∧ 2*r≤n) {S : State} (hS : S r) :
    sphase n S r (clen n r/2) = gunion (gph n (delClass S r)) (lone n r) := by
  have hb := clen_bounds hr
  funext x y; apply propext
  constructor
  · rintro ⟨⟨t,ht1,ht2,hSt,hxy⟩,hprev⟩
    by_cases htr : t=r
    · subst t
      obtain ⟨i,hi,he⟩ := at_cover hr hxy
      have hi' : 2*(clen n r/2)≤i := by
        by_cases h : i<2*(clen n r/2)
        · exact False.elim (hprev i h he)
        · omega
      have hin : i=clen n r-1 ∧ clen n r%2=1 := by omega
      exact Or.inr ⟨hin.2,by rwa [← hin.1]⟩
    · exact Or.inl ⟨t,ht1,ht2,⟨hSt,htr⟩,hxy⟩
  · intro h
    rcases h with ⟨t,ht1,ht2,hSt,hxy⟩|⟨hodd,he⟩
    · refine ⟨⟨t,ht1,ht2,hSt.1,hxy⟩,?_⟩
      intro i hi hf
      exact hSt.2 (cls_unique ⟨ht1,ht2⟩ hr hxy (at_class hr (by omega) hf))
    · have hlast : clen n r-1<clen n r := by omega
      refine ⟨⟨r,hr.1,hr.2,hS,at_class hr hlast he⟩,?_⟩
      intro i hi hf
      have heq := at_other_inj hr (by omega : i<clen n r) hlast hf he
      omega

theorem single_reach {n r c : Nat} (P : SingleParams n r c) {S : State}
    (hS : S r ∧ S 1 ∧ S (r-1) ∧ S c) {k : Nat} (hk : k≤clen n r/2) :
    PeelReach (sphase n S r 0) (sphase n S r k) := by
  induction k with
  | zero => exact PeelReach.refl _
  | succ k ih => exact (ih (by omega)).trans (PeelReach.cons (single_step P (by omega) hS) (PeelReach.refl _))

theorem single_sound {n r c : Nat} (P : SingleParams n r c) {S : State}
    (hS : S r ∧ S 1 ∧ S (r-1) ∧ S c) :
    PeelReach (gph n S) (gunion (gph n (delClass S r)) (lone n r)) := by
  have h := single_reach P hS (k:=clen n r/2) (by omega)
  have hb := single_bounds P
  rwa [single_start, single_finish (by omega) hS.1] at h

end TwoClass81

namespace TwoClass81

def loneList (n r : Nat) : List (Nat×Nat) :=
  if clen n r%2=1 then [edgeRep n r (clen n r-1)] else []

theorem loneList_length (n r : Nat) : (loneList n r).length = clen n r%2 := by
  unfold loneList; split <;> simp <;> omega

theorem lone_cover (n r : Nat) : edgeCover (lone n r) (loneList n r) := by
  rintro x y hxy ⟨hodd,he⟩
  have he' := at_eq_pair he
  rcases he' with ⟨hx,hy⟩|⟨hy,hx⟩
  · have hy' : addC n x r=y := by rw [hx]; exact hy.symm
    simp [loneList,hodd,edgeRep,← hx,hy',Nat.min_eq_left (by omega : x≤y),Nat.max_eq_right (by omega : x≤y)]
  · have hx' : addC n y r=x := by rw [hy]; exact hx.symm
    simp [loneList,hodd,edgeRep,← hy,hx',Nat.min_eq_right (by omega : x≤y),Nat.max_eq_left (by omega : x≤y)]

theorem lone_disjoint {n r : Nat} {S : State} (hr : 0<r ∧ 2*r≤n) (hS : ¬ S r) :
    disjointG (gph n S) (lone n r) := by
  rintro x y ⟨t,ht,ht2,hT,hxy⟩ ⟨_,he⟩
  have hb := clen_bounds hr
  have hcl := at_class hr (by omega : clen n r-1<clen n r) he
  have heq := cls_unique ⟨ht,ht2⟩ hr hxy hcl
  subst t; exact hS hT

theorem cover_union {G R : Graph} {E F : List (Nat×Nat)}
    (hE : edgeCover G E) (hF : edgeCover R F) : edgeCover (gunion G R) (E++F) := by
  intro x y hxy h
  exact List.mem_append.mpr (h.elim (fun h => Or.inl (hE x y hxy h)) (fun h => Or.inr (hF x y hxy h)))

def Two (S : State) : Prop := ∃ a b, ∀ x, S x ↔ x=a ∨ x=b

theorem cover_two {n : Nat} {S : State} (hT : Two S) :
    ∃ E, edgeCover (gph n S) E ∧ E.length=2*n := by
  obtain ⟨a,b,he⟩ := hT
  refine ⟨edgeList n a n++edgeList n b n,?_,by simp [edgeList_length]; omega⟩
  rintro x y hxy ⟨r,_,_,hS,hcl⟩
  rcases (he r).mp hS with rfl|rfl
  · exact List.mem_append.mpr (Or.inl (edgeList_mem hxy hcl))
  · exact List.mem_append.mpr (Or.inr (edgeList_mem hxy hcl))

theorem finish_single {n r c : Nat} {S T : State} (P : SingleParams n r c)
    (hS : S r ∧ S 1 ∧ S (r-1) ∧ S c) (hR : Reach n (delClass S r) T) (hT : Two T) :
    ∃ G E, PeelReach (gph n S) G ∧ edgeCover G E ∧ E.length=2*n+clen n r%2 := by
  have hb := single_bounds P
  have h0 := single_sound P hS
  have hdis : disjointG (gph n (delClass S r)) (lone n r) := lone_disjoint (by omega) (by simp [delClass])
  have h1 := lift_union (reach_gph hR) (gph_symm _ _) hdis
  obtain ⟨E,hE,hlen⟩ := cover_two (n:=n) hT
  refine ⟨_,E++loneList n r,h0.trans h1,cover_union hE (lone_cover n r),?_⟩
  simp [hlen,loneList_length]

theorem finish_pure {n : Nat} {S T : State} (hR : Reach n S T) (hT : Two T) :
    ∃ G E, PeelReach (gph n S) G ∧ edgeCover G E ∧ E.length=2*n := by
  obtain ⟨E,hE,hlen⟩ := cover_two (n:=n) hT
  exact ⟨_,E,reach_gph hR,hE,hlen⟩

theorem terminal8new {n : Nat} (hn : 16<n) :
    Reach n (delClass (gap 8) 2) (fun x => x=3 ∨ x=4) := by
  let S := delClass (gap 8) 2
  have h1 := plain (n:=n) (S:=S) 1 7 (by omega) (by decide) (by simp [S,delClass,gap,full])
  let T := erase S 8 6
  have h2 := plain (n:=n) (S:=T) 3 4 (by omega) (by decide) (by simp [T,S,erase,delClass,gap,full])
  have he : erase T 7 1 = (fun x => x=3 ∨ x=4) := by
    funext x; simp only [T,S,erase,delClass,gap,full]; apply propext; omega
  rw [← he]
  exact Reach.cons h1 (Reach.cons h2 (Reach.refl _))

theorem terminal10new {n : Nat} (hn : 20<n) :
    Reach n (delClass (gap 10) 9) (fun x => x=1 ∨ x=4) := by
  let S := delClass (gap 10) 9
  have h1 := plain (n:=n) (S:=S) 2 8 (by omega) (by decide) (by simp [S,delClass,gap,full])
  let T := erase S 10 6
  have h2 := plain (n:=n) (S:=T) 3 5 (by omega) (by decide) (by simp [T,S,erase,delClass,gap,full])
  let U := erase T 8 2
  have h3 := plain (n:=n) (S:=U) 1 4 (by omega) (by decide) (by simp [U,T,S,erase,delClass,gap,full])
  have he : erase U 5 3 = (fun x => x=1 ∨ x=4) := by
    funext x; simp only [U,T,S,erase,delClass,gap,full]; apply propext; omega
  rw [← he]
  exact Reach.cons h1 (Reach.cons h2 (Reach.cons h3 (Reach.refl _)))

theorem gap_reduce {n L : Nat} (hL : 8≤L) (hn : 2*L<n) :
    ∃ T, 8≤T ∧ T≤11 ∧ 2*T<n ∧ T%2=L%2 ∧ Reach n (gap L) (gap T) := by
  induction L using Nat.strongRecOn with
  | ind L ih =>
    by_cases h : 12≤L
    · obtain ⟨T,hT1,hT2,hTn,hpar,hR⟩ := ih (L-4) (by omega) (by omega) (by omega)
      exact ⟨T,hT1,hT2,hTn,by omega,(four_step h hn).trans hR⟩
    · exact ⟨L,hL,by omega,hn,rfl,Reach.refl _⟩

theorem nonantipodal_large {n m : Nat} (hm : 9≤m) (hn : 2*m<n) :
    ∃ G E, PeelReach (gph n (full m)) G ∧ edgeCover G E ∧
      E.length≤2*n+(if m%2=1 then n%2 else 0) := by
  obtain ⟨L,hL1,hL2,hLn,hpar,hR⟩ := gap_reduce (n:=n) (L:=m-1) (by omega) (by omega)
  have h0 := reach_gph ((first hm hn).trans hR)
  have hcases : L=8 ∨ L=9 ∨ L=10 ∨ L=11 := by omega
  rcases hcases with h|h|h|h <;> subst L
  · have P : SingleParams n 2 3 := ⟨by omega,Or.inr (by omega)⟩
    obtain ⟨G,E,hR,hE,hlen⟩ := finish_single P (S:=gap 8) (by simp [gap,full])
      (terminal8new (by omega)) (by exact ⟨3,4,fun _ => Iff.rfl⟩)
    refine ⟨G,E,h0.trans hR,hE,?_⟩
    have hp : m%2=1 := by omega
    have hcl : clen n 2=n := by simp [clen]; omega
    simp [hlen,hp,hcl]
  · obtain ⟨G,E,hR,hE,hlen⟩ := finish_pure (terminal9 (by omega : 18<n)) (by exact ⟨1,4,fun _ => Iff.rfl⟩)
    refine ⟨G,E,h0.trans hR,hE,?_⟩
    omega
  · have P : SingleParams n 9 10 := ⟨by omega,Or.inr (by omega)⟩
    obtain ⟨G,E,hR,hE,hlen⟩ := finish_single P (S:=gap 10) (by simp [gap,full])
      (terminal10new (by omega)) (by exact ⟨1,4,fun _ => Iff.rfl⟩)
    refine ⟨G,E,h0.trans hR,hE,?_⟩
    have hp : m%2=1 := by omega
    have hcl : clen n 9=n := by simp [clen]; omega
    simp [hlen,hp,hcl]
  · obtain ⟨G,E,hR,hE,hlen⟩ := finish_pure (terminal11 (by omega : 22<n)) (by exact ⟨1,5,fun _ => Iff.rfl⟩)
    refine ⟨G,E,h0.trans hR,hE,?_⟩
    omega

theorem tiny5new {n : Nat} (hn : 10<n) :
    Reach n (delClass (full 5) 2) (fun x => x=1 ∨ x=4) := by
  let S := delClass (full 5) 2
  have h := plain (n:=n) (S:=S) 1 4 (by omega) (by decide) (by simp [S,delClass,full])
  have he : erase S 5 3 = (fun x => x=1 ∨ x=4) := by
    funext x; simp only [S,erase,delClass,full]; apply propext; omega
  rw [← he]; exact Reach.cons h (Reach.refl _)

theorem tiny15new : ∃ G E, PeelReach (gph 15 (full 7)) G ∧ edgeCover G E ∧ E.length=31 := by
  let S := erase (full 7) 6 5
  have h0 : Sweep 15 (full 7) S := by
    apply Sweep.mk (full 7) 2 7 6 5 <;> simp [full]
  have h1 := sweep_gph h0
  let T := delClass S 2
  have h2 := plain (n:=15) (S:=T) 3 4 (by decide) (by decide) (by simp [T,S,erase,delClass,full])
  have he : erase T 7 1 = (fun x => x=3 ∨ x=4) := by
    funext x; simp only [T,S,erase,delClass,full]; apply propext; omega
  have h3 : Reach 15 T (fun x => x=3 ∨ x=4) := by
    rw [← he]; exact Reach.cons h2 (Reach.refl _)
  have P : SingleParams 15 2 3 := ⟨by decide,Or.inr (by decide)⟩
  obtain ⟨G,E,hR,hE,hlen⟩ := finish_single P (S:=S) (by simp [S,erase,full]) h3
    (by exact ⟨3,4,fun _ => Iff.rfl⟩)
  exact ⟨G,E,h1.trans hR,hE,by simpa [clen] using hlen⟩

theorem tiny16new : ∃ G E, PeelReach (gph 16 (full 7)) G ∧ edgeCover G E ∧ E.length=32 := by
  let S := delClass (full 7) 3
  have h1 : Sweep 16 S (erase S 4 2) := by
    apply Sweep.mk S 5 7 4 2 <;> simp [S,delClass,full]
  let T := erase S 4 2
  have h2 := plain (n:=16) (S:=T) 1 6 (by decide) (by decide) (by simp [T,S,erase,delClass,full])
  have he : erase T 7 5 = (fun x => x=1 ∨ x=6) := by
    funext x; simp only [T,S,erase,delClass,full]; apply propext; omega
  have h3 : Reach 16 S (fun x => x=1 ∨ x=6) := by
    rw [← he]; exact Reach.cons h1 (Reach.cons h2 (Reach.refl _))
  have P : SingleParams 16 3 4 := ⟨by decide,Or.inr (by decide)⟩
  obtain ⟨G,E,hR,hE,hlen⟩ := finish_single P (S:=full 7) (by simp [full]) h3
    (by exact ⟨1,6,fun _ => Iff.rfl⟩)
  exact ⟨G,E,hR,hE,by simpa [clen] using hlen⟩

theorem nonantipodal_all {n m : Nat} (hm : 2≤m) (hn : n=2*m+1 ∨ n=2*m+2) :
    ∃ G E, PeelReach (gph n (full m)) G ∧ edgeCover G E ∧
      E.length≤2*n+(if m%2=1 then n%2 else 0) := by
  by_cases h : 9≤m
  · exact nonantipodal_large h (by omega)
  have hc : m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 := by omega
  rcases hc with h|h|h|h|h|h|h <;> subst m
  · obtain ⟨G,E,hR,hE,hlen⟩ := finish_pure (n:=n) (Reach.refl (full 2))
      (by refine ⟨1,2,?_⟩; intro x; simp [full]; omega)
    exact ⟨G,E,hR,hE,by omega⟩
  · have P : SingleParams n 2 3 := ⟨by omega,Or.inr (by omega)⟩
    obtain ⟨G,E,hR,hE,hlen⟩ := finish_single P (S:=full 3) (by simp [full])
      (Reach.refl _) (by refine ⟨1,3,?_⟩; intro x; simp [delClass,full]; omega)
    have hcl : clen n 2=n := by simp [clen]; omega
    exact ⟨G,E,hR,hE,by simp [hlen,hcl]⟩
  · obtain ⟨G,E,hR,hE,hlen⟩ := finish_pure (tiny4 (by omega : 8<n))
      (by exact ⟨1,3,fun _ => Iff.rfl⟩)
    exact ⟨G,E,hR,hE,by omega⟩
  · have P : SingleParams n 2 3 := ⟨by omega,Or.inr (by omega)⟩
    obtain ⟨G,E,hR,hE,hlen⟩ := finish_single P (S:=full 5) (by simp [full])
      (tiny5new (by omega)) (by exact ⟨1,4,fun _ => Iff.rfl⟩)
    have hcl : clen n 2=n := by simp [clen]; omega
    exact ⟨G,E,hR,hE,by simp [hlen,hcl]⟩
  · obtain ⟨G,E,hR,hE,hlen⟩ := finish_pure (tiny6 (by omega : 12<n))
      (by exact ⟨2,3,fun _ => Iff.rfl⟩)
    exact ⟨G,E,hR,hE,by omega⟩
  · have hc : n=15 ∨ n=16 := by omega
    rcases hc with h|h <;> subst n
    · obtain ⟨G,E,hR,hE,hlen⟩ := tiny15new
      exact ⟨G,E,hR,hE,by simp [hlen]⟩
    · obtain ⟨G,E,hR,hE,hlen⟩ := tiny16new
      exact ⟨G,E,hR,hE,by omega⟩
  · have hc : n=17 ∨ n=18 := by omega
    rcases hc with h|h <;> subst n
    · obtain ⟨G,E,hR,hE,hlen⟩ := finish_pure tiny8odd (by exact ⟨2,8,fun _ => Iff.rfl⟩)
      exact ⟨G,E,hR,hE,by omega⟩
    · obtain ⟨G,E,hR,hE,hlen⟩ := finish_pure tiny8even (by exact ⟨1,7,fun _ => Iff.rfl⟩)
      exact ⟨G,E,hR,hE,by omega⟩

/-- Remove the antipodal class first, except for its parity-forced last
    edge. For odd n, the auxiliary graph is empty. -/
theorem initial_reach {n m : Nat} (hm : 2≤m) (hn : n=2*m+1 ∨ n=2*m+2) :
    ∃ R E, PeelReach (complete n) (gunion (gph n (full m)) R) ∧
      disjointG (gph n (full m)) R ∧ edgeCover R E ∧
      E.length=(if n%4=2 then 1 else 0) := by
  let S : State := fun x => full m x ∨ 2*x=n
  have hfull : gph n S = complete n := graph_full hn
  rcases hn with hodd|heven
  · have he : gph n S = gunion (gph n (full m)) (fun _ _ => False) := by
      funext x y; apply propext
      simp only [gph,S,gunion,or_false]; constructor
      · rintro ⟨r,hr,h2,hS,hxy⟩
        exact ⟨r,hr,h2,hS.elim id (by omega),hxy⟩
      · rintro ⟨r,hr,h2,hS,hxy⟩; exact ⟨r,hr,h2,Or.inl hS,hxy⟩
    refine ⟨fun _ _ => False,[],?_,by simp [disjointG],by simp [edgeCover],?_⟩
    · rw [← he,hfull]; exact PeelReach.refl _
    · have h : n%4≠2 := by omega
      simp [h]
  · let r := m+1
    have hr : 2*r=n := by dsimp [r]; omega
    have P : SingleParams n r (r-1) := ⟨by dsimp [r]; omega,Or.inl ⟨hr,rfl⟩⟩
    have hs : S r ∧ S 1 ∧ S (r-1) ∧ S (r-1) := by
      simp [S,full,r]; omega
    have h := single_sound P hs
    have he : delClass S r = full m := by
      funext x; simp only [delClass,S,full,r]; apply propext; omega
    rw [hfull,he] at h
    refine ⟨lone n r,loneList n r,h,lone_disjoint (by omega) (by simp [full,r]),lone_cover n r,?_⟩
    rw [loneList_length]
    simp [clen,hr]
    split <;> omega

def parityAllowance (n : Nat) : Nat := if n%4=2 ∨ n%4=3 then 1 else 0

theorem allowance_eq {n m : Nat} (hn : n=2*m+1 ∨ n=2*m+2) :
    (if m%2=1 then n%2 else 0)+(if n%4=2 then 1 else 0)=parityAllowance n := by
  unfold parityAllowance; split <;> split <;> split <;> omega

theorem improved_all_graph {n m : Nat} (hm : 2≤m) (hn : n=2*m+1 ∨ n=2*m+2) :
    ∃ G E, PeelReach (complete n) G ∧ edgeCover G E ∧ E.length≤2*n+parityAllowance n := by
  obtain ⟨R,F,h0,hdis,hF,hFlen⟩ := initial_reach (by omega) hn
  obtain ⟨G,E,h1,hE,hElen⟩ := nonantipodal_all hm hn
  have h2 := lift_union h1 (gph_symm _ _) hdis
  refine ⟨gunion G R,E++F,h0.trans h2,cover_union hE hF,?_⟩
  rw [List.length_append,hFlen]
  have h := allowance_eq hn
  omega

def ImprovedDeficiency (n : Nat) : Prop :=
  ∃ (qs : List Quad) (E : List (Nat×Nat)), Ordered qs ∧
    (∀ q, q∈qs → subsetG q.allEdges (complete n)) ∧
    (∀ x y, x<y → complete n x y → ¬ cutUnion qs x y → (x,y)∈E) ∧
    E.length≤2*n+parityAllowance n

theorem graph_to_improved {n : Nat} {G : Graph} {E : List (Nat×Nat)}
    (h : PeelReach (complete n) G) (hE : edgeCover G E) (hlen : E.length≤2*n+parityAllowance n) :
    ImprovedDeficiency n := by
  have hsym : Symm (complete n) := by intro x y h; exact ⟨h.2.1,h.1,Ne.symm h.2.2⟩
  obtain ⟨qs,hord,hlive,_,hu⟩ := trace_of_reach h hsym
  refine ⟨qs.reverse,E,reverse_order hord,?_,?_,hlen⟩
  · intro q hq; exact hlive q (List.mem_reverse.mp hq)
  · intro x y hxy hG hno
    rcases (hu x y).mp hG with hG|hcut
    · exact hE x y hxy hG
    · obtain ⟨q,hq,hcut⟩ := hcut
      exact False.elim (hno ⟨q,List.mem_reverse.mpr hq,hcut⟩)

theorem improved_all (n : Nat) (hn : 5≤n) : ImprovedDeficiency n := by
  let m := (n-1)/2
  have hm : 2≤m := by dsimp [m]; omega
  have he : n=2*m+1 ∨ n=2*m+2 := by dsimp [m]; omega
  obtain ⟨G,E,hR,hE,hlen⟩ := improved_all_graph hm he
  exact graph_to_improved hR hE hlen

/-- The literal stronger original-order bound, with no restriction on n. -/
theorem literal_improved_all_n (n : Nat) (hn : 1≤n) : ImprovedDeficiency n := by
  by_cases h : 5≤n
  · exact improved_all n h
  · by_cases h1 : n=1
    · refine ⟨[],[],trivial,by simp,?_,by simp⟩
      intro x y hxy hG _; simp only [complete] at hG; omega
    · by_cases h2 : n=2
      · refine ⟨[],[(0,1)],trivial,by simp,?_,by simp; omega⟩
        intro x y hxy hG _; simp [complete] at hG; simp; omega
      · refine ⟨[],[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)],trivial,by simp,?_,by simp; omega⟩
        intro x y hxy hG _; simp [complete] at hG; simp; omega

#print axioms tiny15new
#print axioms tiny16new
#print axioms nonantipodal_all
#print axioms literal_improved_all_n
#print axioms sweep_gph
#print axioms lift_union
#print axioms at_inj
#print axioms at_cover
#print axioms single_step
#print axioms single_finish
#print axioms single_sound
#print axioms finish_single
#print axioms gap_reduce
#print axioms nonantipodal_large
#print axioms initial_reach
#print axioms improved_all_graph
#print axioms improved_all
end TwoClass81
