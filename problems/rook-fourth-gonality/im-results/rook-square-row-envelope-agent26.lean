import Std

namespace RookEnvelope

def quad (a b x : Int) : Int := x*x + a*x + b

theorem quad_endpoint (a b l x r : Int) (hl : l ≤ x) (hr : x ≤ r) :
    quad a b x ≤ max (quad a b l) (quad a b r) := by
  by_cases h : l = r
  · have hx : x = l := by omega
    simp [hx, h]
  have hpos : 0 < r-l := by omega
  let M := max (quad a b l) (quad a b r)
  have h1 : (r-x) * quad a b l ≤ (r-x) * M :=
    Int.mul_le_mul_of_nonneg_left (Int.le_max_left _ _) (by omega)
  have h2 : (x-l) * quad a b r ≤ (x-l) * M :=
    Int.mul_le_mul_of_nonneg_left (Int.le_max_right _ _) (by omega)
  have h3 : 0 ≤ (r-l)*(x-l)*(r-x) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have heq : (r-x)*quad a b l+(x-l)*quad a b r-(r-l)*quad a b x =
      (r-l)*(x-l)*(r-x) := by unfold quad; grind
  have h4 : (r-x)*M+(x-l)*M=(r-l)*M := by grind
  have h5 : (r-l)*quad a b x ≤ (r-l)*M := by omega
  exact Int.le_of_mul_le_mul_left h5 hpos

def lenSum (L : List (Int × Int)) : Int := (L.map Prod.fst).sum
def squareSum (L : List (Int × Int)) : Int := (L.map fun p => p.1*p.1).sum
def residualSum (L : List (Int × Int)) : Int := (L.map Prod.snd).sum
def weightedSum (L : List (Int × Int)) : Int := (L.map fun p => p.1*p.2).sum

def blockLower (q : Int) : List (Int × Int) → Int
  | [] => 0
  | (t,v)::L => t*(q-v)+blockLower (q+t) L

theorem block_identity (q : Int) (L : List (Int × Int)) :
    2*blockLower q L = 2*q*lenSum L + lenSum L*lenSum L - squareSum L - 2*weightedSum L := by
  induction L generalizing q with
  | nil => simp [blockLower,lenSum,squareSum,weightedSum]
  | cons p L ih =>
    rcases p with ⟨t,v⟩
    simp only [blockLower,lenSum,squareSum,weightedSum,List.map_cons,List.sum_cons] at *
    have h := ih (q+t)
    grind

theorem length_ge (L : List (Int × Int)) (h : ∀ p ∈ L, 1 ≤ p.1) :
    (L.length : Int) ≤ lenSum L := by
  induction L with
  | nil => simp [lenSum]
  | cons p L ih =>
    have hp := h p (by simp)
    have hl := ih (by intro a ha; exact h a (by simp [ha]))
    simp [lenSum] at hl ⊢
    omega

theorem squares_bound (L : List (Int × Int)) (h : ∀ p ∈ L, 1 ≤ p.1) :
    squareSum L ≤ (lenSum L-(L.length : Int)+1)*(lenSum L-(L.length : Int)+1)+(L.length : Int)-1 := by
  induction L with
  | nil => simp [squareSum,lenSum]
  | cons p L ih =>
    have hp := h p (by simp)
    have hl : ∀ a ∈ L, 1 ≤ a.1 := by intro a ha; exact h a (by simp [ha])
    have hsum := length_ge L hl
    have hb := ih hl
    have hcross : 0 ≤ (p.1-1)*(lenSum L-(L.length : Int)) :=
      Int.mul_nonneg (by omega) (by omega)
    simp only [squareSum,lenSum,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_succ] at *
    grind

theorem weighted_bound (L : List (Int × Int)) (m : Int)
    (h : ∀ p ∈ L, 1 ≤ p.1 ∧ p.2 ≤ m) :
    weightedSum L ≤ residualSum L+(lenSum L-(L.length : Int))*m := by
  induction L with
  | nil => simp [weightedSum,residualSum,lenSum]
  | cons p L ih =>
    have hp := h p (by simp)
    have hb := ih (by intro a ha; exact h a (by simp [ha]))
    have hc : 0 ≤ (p.1-1)*(m-p.2) := Int.mul_nonneg (by omega) (by omega)
    simp only [weightedSum,residualSum,lenSum,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_succ] at *
    grind

theorem selected_block (q : Int) (L : List (Int × Int))
    (h : ∀ p ∈ L, 1 ≤ p.1 ∧ p.2 ≤ (L.length : Int)-2) :
    2*blockLower q L ≥
      2*q*lenSum L + 2*(lenSum L-(L.length : Int)) +
      (L.length : Int)*((L.length : Int)-1) - 2*residualSum L := by
  have hsq := squares_bound L (by intro p hp; exact (h p hp).1)
  have hw := weighted_bound L ((L.length : Int)-2) h
  have he := block_identity q L
  grind

def e (n b j : Int) : Int := max 0 (b-n+j)
def cScaled (n b E j : Int) : Int := 2*j*b-j*(n-j)+E
def capScaled (n b E j : Int) : Int := max (2*n*e n b j+E) (cScaled n b E j)
def hScaled (n b E j s : Int) : Int := 2*n*(j-s)+2*s*b-s*(n-s)+E

theorem cap_mono (n b E i j : Int) (hn : 0 ≤ n) (hi : 0 ≤ i) (hij : i ≤ j) :
    capScaled n b E i ≤ capScaled n b E j := by
  have he : e n b i ≤ e n b j := by unfold e; omega
  have he0 : 0 ≤ e n b j := by unfold e; omega
  have hm := Int.mul_le_mul_of_nonneg_left he (show 0 ≤ 2*n by omega)
  have he1 : 2*n*e n b i+E ≤ 2*n*e n b j+E := by omega
  have hE : E ≤ 2*n*e n b j+E := by
    have h := Int.mul_nonneg (show 0 ≤ 2*n by omega) he0
    omega
  have hq := quad_endpoint (2*b-n) E 0 i j hi hij
  have hq0 : quad (2*b-n) E 0 = E := by simp [quad]
  have hqi : quad (2*b-n) E i = cScaled n b E i := by unfold quad cScaled; grind
  have hqj : quad (2*b-n) E j = cScaled n b E j := by unfold quad cScaled; grind
  rw [hq0,hqi,hqj] at hq
  unfold capScaled
  omega

theorem block_cap (n b E j s : Int) (hn : 0 ≤ n) (hj : j ≤ s) (hs : s ≤ n) :
    hScaled n b E j s ≤ capScaled n b E j := by
  have h := quad_endpoint (2*b-3*n) (2*n*j+E) j s n hj hs
  have hqj : quad (2*b-3*n) (2*n*j+E) j = cScaled n b E j := by
    unfold quad cScaled; grind
  have hqs : quad (2*b-3*n) (2*n*j+E) s = hScaled n b E j s := by
    unfold quad hScaled; grind
  have hqn : quad (2*b-3*n) (2*n*j+E) n = 2*n*(b-n+j)+E := by
    unfold quad; grind
  rw [hqj,hqs,hqn] at h
  have he : b-n+j ≤ e n b j := by unfold e; omega
  have hm := Int.mul_le_mul_of_nonneg_left he (show 0 ≤ 2*n by omega)
  unfold capScaled
  omega

theorem block_to_quadratic (n b E tail : Int) (L : List (Int × Int))
    (hn : 0 ≤ n)
    (h : ∀ p ∈ L, 1 ≤ p.1 ∧ p.2 ≤ (L.length : Int)-2)
    (hrow : blockLower (n-lenSum L) L ≤ tail)
    (hcap : 2*n*tail ≤ (2*n-1)*lenSum L*(n-lenSum L)+2*lenSum L*b+E) :
    n*((L.length : Int)*((L.length : Int)-1)-2*residualSum L) ≤
      hScaled n b E (L.length : Int) (lenSum L) := by
  have hblock := selected_block (n-lenSum L) L h
  have h2 : 2*blockLower (n-lenSum L) L ≤ 2*tail := by omega
  have h3 := Int.mul_le_mul_of_nonneg_left hblock hn
  have h4 := Int.mul_le_mul_of_nonneg_left h2 hn
  unfold hScaled
  grind

def seg (a : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 0
  | l+1 => a i + seg a (i+1) l

theorem seg_split (a : Nat → Int) (i l r : Nat) :
    seg a i (l+r) = seg a i l + seg a (i+l) r := by
  induction l generalizing i with
  | zero => simp [seg]
  | succ l ih =>
    have he : l.succ+r = (l+r).succ := by omega
    rw [he]
    simp only [seg]
    rw [ih]
    have he2 : i+l.succ = i+1+l := by omega
    rw [he2]
    omega

theorem seg_ge (a : Nat → Int) (mono : ∀ i j, i ≤ j → a i ≤ a j)
    (base i l : Nat) (hi : base ≤ i) :
    (l : Int)*a base ≤ seg a i l := by
  induction l generalizing i with
  | zero => simp [seg]
  | succ l ih =>
    have h1 := mono base i hi
    have h2 := ih (i+1) (by omega)
    simp only [seg,Int.natCast_succ]
    grind

def v (a : Nat → Int) (i : Nat) : Int := (i : Int)-a i

def makeBlocks (a : Nat → Int) (n i : Nat) : List Nat → List (Int × Int)
  | [] => [((n-i : Nat),v a i)]
  | j::rest => ((j-i : Nat),v a i)::makeBlocks a n j rest

def validFrom (n i : Nat) (rest : List Nat) : Prop :=
  i<n ∧ (∀ j ∈ rest, i<j ∧ j<n) ∧ List.Pairwise (· < ·) rest

theorem next_valid (n i j : Nat) (rest : List Nat)
    (h : validFrom n i (j::rest)) : validFrom n j rest := by
  have hj := h.2.1 j (by simp)
  have hp := List.pairwise_cons.mp h.2.2
  refine ⟨hj.2,?_,hp.2⟩
  intro x hx
  exact ⟨hp.1 x hx,(h.2.1 x (by simp [hx])).2⟩

theorem blocks_stats (a : Nat → Int) (n i : Nat) (rest : List Nat)
    (h : validFrom n i rest) :
    lenSum (makeBlocks a n i rest) = (n-i : Nat) ∧
    (makeBlocks a n i rest).length = (i::rest).length ∧
    residualSum (makeBlocks a n i rest) = ((i::rest).map (v a)).sum ∧
    (∀ p ∈ makeBlocks a n i rest, 1 ≤ p.1 ∧ ∃ q ∈ i::rest, p.2 = v a q) := by
  induction rest generalizing i with
  | nil =>
    have hi : i<n := h.1
    simp [makeBlocks,lenSum,residualSum]
    omega
  | cons j rest ih =>
    have hj := h.2.1 j (by simp)
    have hnext := next_valid n i j rest h
    have hs := ih j hnext
    rcases hs with ⟨hlen,hcount,hv,hmem⟩
    refine ⟨?_,?_,?_,?_⟩
    · simp [makeBlocks,lenSum] at hlen ⊢
      omega
    · simp [makeBlocks,hcount]
    · simp [makeBlocks,residualSum] at hv ⊢
      omega
    · intro p hp
      simp only [makeBlocks,List.mem_cons] at hp
      rcases hp with he | hp
      · subst p
        refine ⟨?_,i,by simp,rfl⟩
        simp; omega
      · rcases hmem p hp with ⟨hp1,q,hq,hqv⟩
        exact ⟨hp1,q,by simp [hq],hqv⟩

theorem blocks_le_seg (a : Nat → Int) (mono : ∀ i j, i ≤ j → a i ≤ a j)
    (n i : Nat) (rest : List Nat) (h : validFrom n i rest) :
    blockLower (i : Int) (makeBlocks a n i rest) ≤ seg a i (n-i) := by
  induction rest generalizing i with
  | nil =>
    have h1 := seg_ge a mono i i (n-i) (by omega)
    simpa [makeBlocks,blockLower,v,show (i:Int)-((i:Int)-a i)=a i by omega] using h1
  | cons j rest ih =>
    have hj := h.2.1 j (by simp)
    have hnext := next_valid n i j rest h
    have h1 := seg_ge a mono i i (j-i) (by omega)
    have h2 := ih j hnext
    have hd : n-i = (j-i)+(n-j) := by omega
    have hi : i+(j-i)=j := by omega
    have hq : (i : Int)+(↑(j-i) : Int)=(j : Int) := by omega
    rw [hd,seg_split,hi]
    simp [makeBlocks,blockLower,v,hq,show (i:Int)-((i:Int)-a i)=a i by omega]
    omega

theorem sum_map_erase (f : Nat → Int) (L : List Nat) (i : Nat) (hi : i ∈ L) :
    ((L.erase i).map f).sum + f i = (L.map f).sum := by
  induction L with
  | nil => simp at hi
  | cons x L ih =>
    by_cases hx : x=i
    · subst x
      simp
      omega
    · have hmem : i ∈ L := by simpa [hx,Ne.symm hx] using hi
      have h := ih hmem
      simp [hx]
      omega

def disc2 (a : Nat → Int) (L : List Nat) : Int :=
  (L.length : Int)*((L.length : Int)-1)-2*(L.map (v a)).sum

theorem removal_math (k x s : Int) (hx:k-1≤x) :
    k*(k-1)-2*(s+x) ≤ (k-1)*(k-2)-2*s := by grind

-- Full selected-subset upper envelope: the statement quantifies over
-- every increasing list of selected positions, not just a maximizer.
theorem subset_prefix_upper (n : Nat) (b E : Int) (a : Nat → Int)
    (hn : 0<n) (hE : 0≤E)
    (mono : ∀ i j, i ≤ j → a i ≤ a j)
    (tails : ∀ i : Nat, i≤n →
      2*(n : Int)*seg a i (n-i) ≤
      (2*(n : Int)-1)*(↑(n-i) : Int)*((n : Int)-(↑(n-i) : Int))+
        2*(↑(n-i) : Int)*b+E)
    (L : List Nat) (sorted : List.Pairwise (· < ·) L) (bound : ∀ i ∈ L, i<n) :
    (n : Int)*disc2 a L ≤ capScaled n b E (L.length : Int) := by
  by_cases hempty : L=[]
  · subst L
    simp [disc2,capScaled,cScaled]
    omega
  by_cases hrem : ∃ i ∈ L, v a i ≥ (L.length : Int)-1
  · rcases hrem with ⟨i,hi,hv⟩
    have hsub : (L.erase i).Sublist L := List.erase_sublist
    have hsorted : List.Pairwise (· < ·) (L.erase i) := sorted.sublist hsub
    have hbound : ∀ j ∈ L.erase i, j<n := by intro j hj; exact bound j (hsub.subset hj)
    have hlen := List.length_erase_of_mem hi
    have hpos : 0<L.length := by cases L with | nil => simp at hi | cons => simp
    have hlen' : ((L.erase i).length : Int) = (L.length : Int)-1 := by omega
    have hsmall : (L.erase i).length<L.length := by omega
    have hs := sum_map_erase (v a) L i hi
    have hdisc : disc2 a L ≤ disc2 a (L.erase i) := by
      unfold disc2
      rw [hlen', ← hs]
      simpa [show ((L.length:Int)-1-1)=(L.length:Int)-2 by omega] using removal_math (L.length:Int) (v a i) ((L.erase i).map (v a)).sum hv
    have hmul := Int.mul_le_mul_of_nonneg_left hdisc (show 0≤(n : Int) by omega)
    have hind := subset_prefix_upper n b E a hn hE mono tails (L.erase i) hsorted hbound
    have hcap := cap_mono n b E ((L.erase i).length : Int) (L.length : Int)
      (by omega) (by omega) (by omega)
    omega
  · cases L with
    | nil => contradiction
    | cons i rest =>
      have hi : i<n := bound i (by simp)
      have hp := List.pairwise_cons.mp sorted
      have hvalid : validFrom n i rest := ⟨hi,fun j hj => ⟨hp.1 j hj,bound j (by simp [hj])⟩,hp.2⟩
      let blocks := makeBlocks a n i rest
      have hstats := blocks_stats a n i rest hvalid
      rcases hstats with ⟨hlen,hcount,hvs,hmem⟩
      have hblock : ∀ p ∈ blocks, 1≤p.1 ∧ p.2≤(blocks.length : Int)-2 := by
        intro p hp
        rcases hmem p hp with ⟨hp1,j,hj,hv⟩
        have hno : v a j < ((i::rest).length : Int)-1 := by
          have hnot : ¬ v a j ≥ ((i::rest).length : Int)-1 := fun ht => hrem ⟨j,hj,ht⟩
          omega
        exact ⟨hp1,by dsimp [blocks]; rw [hcount,hv]; omega⟩
      have hseg := blocks_le_seg a mono n i rest hvalid
      have htail := tails i (by omega)
      have hq : (n : Int)-lenSum blocks=(i : Int) := by dsimp [blocks]; rw [hlen]; omega
      have hrow : blockLower ((n : Int)-lenSum blocks) blocks ≤ seg a i (n-i) := by rw [hq]; exact hseg
      have hcap : 2*(n : Int)*seg a i (n-i) ≤
          (2*(n : Int)-1)*lenSum blocks*((n : Int)-lenSum blocks)+2*lenSum blocks*b+E := by
        dsimp [blocks]; rw [hlen]; exact htail
      have hquad := block_to_quadratic n b E (seg a i (n-i)) blocks (by omega) hblock hrow hcap
      have hjs := length_ge blocks (by intro p hp; exact (hblock p hp).1)
      have hsn : lenSum blocks≤(n : Int) := by dsimp [blocks]; rw [hlen]; omega
      have hfin := block_cap n b E (blocks.length : Int) (lenSum blocks) (by omega) hjs hsn
      dsimp [blocks] at hquad hfin
      rw [hcount,hvs] at hquad
      rw [hcount] at hfin
      unfold disc2
      omega
termination_by L.length

end RookEnvelope
#print axioms RookEnvelope.subset_prefix_upper
