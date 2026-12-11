import Std

namespace StrongTwoWing66

-- A sorted list of used vertices, represented by ranks starting at 1.
theorem rank_gap (u : Nat → Nat) (hs : ∀ i, u i + 1 ≤ u (i+1))
    (i d : Nat) : u i + d ≤ u (i+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := hs (i+d)
    have he : i+d+1 = i+(d+1) := by omega
    rw [he] at h
    omega

theorem rank_mono (u : Nat → Nat) (hs : ∀ i, u i + 1 ≤ u (i+1))
    (i j : Nat) (h : i ≤ j) : u i + (j-i) ≤ u j := by
  have g := rank_gap u hs i (j-i)
  have he : i+(j-i)=j := by omega
  rwa [he] at g

-- A consecutive sublist of h selected vertices, all of the same parity,
-- consumes h-1 additional gaps relative to ordinary unit growth.
theorem parity_gap (u : Nat → Nat) (hs : ∀ i, u i + 1 ≤ u (i+1))
    (i d p : Nat) (hpar : ∀ j, i ≤ j → j ≤ i+d → u j % 2 = p) :
    u i + 2*d ≤ u (i+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hprev := ih (fun j hj1 hj2 => hpar j hj1 (by omega))
    have h1 := hpar (i+d) (by omega) (by omega)
    have h2 := hpar (i+d+1) (by omega) (by omega)
    have hg := hs (i+d)
    have he : i+d+1=i+(d+1) := by omega
    rw [he] at hg h2
    omega

-- Suppose a crossing block of a edges has m left-wing and h right-wing
-- endpoints. The core vertices occupy ranks [m+1,2*a-h]. The last h left
-- endpoints and first m right endpoints are a consecutive parity cluster.
-- Thus the occupied core interval has length at least 2*a-1 when either
-- wing occurs; in the absence of wings it has length at least 2*a.
theorem wing_block_span (u : Nat → Nat) (hs : ∀ i, u i + 1 ≤ u (i+1))
    (a m h p : Nat) (ha : 1 ≤ a) (hmh : m+h ≤ a) (hw : 1 ≤ m+h)
    (hpar : ∀ j, a-h+1 ≤ j → j ≤ a+m → u j % 2 = p) :
    u (m+1) + (2*a-2) ≤ u (2*a-h) := by
  have hidx1 : m+1 ≤ a-h+1 := by omega
  have hidx2 : a+m ≤ 2*a-h := by omega
  have hidx3 : a-h+1 ≤ a+m := by omega
  have g1 := rank_mono u hs (m+1) (a-h+1) hidx1
  have g2 := parity_gap u hs (a-h+1) (a+m-(a-h+1)) p (by
    intro j h1 h2
    exact hpar j h1 (by omega))
  have he : a-h+1+(a+m-(a-h+1))=a+m := by omega
  rw [he] at g2
  have g3 := rank_mono u hs (a+m) (2*a-h) hidx2
  omega

-- Within a 2*r-1 core, the first and last core positions have the token
-- parity. Prefix/suffix intervals of length >=2*a-1 contain >=a tokens.
theorem prefix_tokens (a z : Nat) (h : 2*a-1 ≤ z) (ha : 1 ≤ a) :
    a ≤ (z+1)/2 := by omega

theorem suffix_tokens (r a z : Nat) (hr : 1 ≤ r) (ha : 1 ≤ a)
    (_hz : z ≤ 2*r-1) (h : z+(2*a-2) ≤ 2*r-1) :
    a ≤ r-z/2 := by omega

-- If both wings occur in one crossing block, its core span fits in the
-- entire core; the parity-cluster inequality gives a<=r.
theorem both_wings (u : Nat → Nat) (hs : ∀ i, u i + 1 ≤ u (i+1))
    (a m h p r L : Nat) (ha : 1 ≤ a) (hmh : m+h ≤ a) (hw : 1 ≤ m+h)
    (hpar : ∀ j, a-h+1 ≤ j → j ≤ a+m → u j % 2 = p)
    (hlo : L+1 ≤ u (m+1)) (hhi : u (2*a-h) ≤ L+2*r-1) : a ≤ r := by
  have g := wing_block_span u hs a m h p ha hmh hw hpar
  omega

-- An additive accounting proof: crossing blocks have disjoint core
-- intervals. A wing block consumes >=2*a-1 core vertices, an internal
-- block >=2*a. There can be at most one block using either wing unless
-- two distinct end blocks use the respective wings, so the total deficit
-- is at most 2. A matching of r+1 edges needs >=2*r core vertices.
theorem total_budget (r a deficit consumed : Nat)
    (hr : 1 ≤ r) (hcap : consumed ≤ 2*r-1) (hdef : deficit ≤ 2)
    (hreq : 2*a ≤ consumed+deficit) : a ≤ r := by omega

-- Edge count in doubled form, avoiding division. The core is a clique
-- on 2*r-1, r chosen vertices see every wing vertex, and r(r+1)/2
-- unusable extreme edges lie entirely between the wings (L,R>=r).
-- Excess over r*n is (r-1)(r-2)/2, i.e. source upper minus r-1.
theorem edge_count (r L R : Nat) (hr : 2 ≤ r) :
    (2*r-1)*(2*r-2) + 2*r*(L+R) + r*(r+1) =
      2*r*(L+R+2*r-1) + (r-1)*(r-2) := by
  obtain ⟨q,hq⟩ : ∃ q : Nat, r=q+2 := ⟨r-2, by omega⟩
  subst r
  have h1 : 2*(q+2)-1=2*q+3 := by omega
  have h2 : 2*(q+2)-2=2*q+2 := by omega
  have h3 : q+2-1=q+1 := by omega
  have h4 : q+2-2=q := by omega
  have h5 : L+R+2*(q+2)-1=L+R+2*q+3 := by omega
  rw [h1,h2,h3,h4,h5]
  grind

#print axioms rank_gap
#print axioms parity_gap
#print axioms wing_block_span
#print axioms prefix_tokens
#print axioms suffix_tokens
#print axioms both_wings
#print axioms total_budget
#print axioms edge_count
end StrongTwoWing66
