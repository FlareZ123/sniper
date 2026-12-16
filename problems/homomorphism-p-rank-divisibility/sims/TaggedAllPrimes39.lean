import Std

namespace TaggedAllPrimes39

-- Geometric lower bound, used to see Q>=d*(p-1)>=p when d>=3.
theorem geometric_lower (p h : Nat) (hp : 1≤p) : h*(p-1)+1≤p^h := by
  induction h with
  | zero => simp
  | succ h ih =>
    have hp1 : p = (p-1)+1 := by omega
    have hpos : 1≤p^h := by
      exact Nat.one_le_pow h p hp
    have hm : p-1≤p^h*(p-1) := by
      calc
        p-1 = 1*(p-1) := by simp
        _ ≤ p^h*(p-1) := Nat.mul_le_mul_right _ hpos
    calc
      (h+1)*(p-1)+1 = h*(p-1)+1+(p-1) := by rw [Nat.add_mul, Nat.one_mul]; omega
      _ ≤ p^h+p^h*(p-1) := Nat.add_le_add ih hm
      _ = p^(h+1) := by
        rw [Nat.pow_succ]
        calc
          _ = p^h*((p-1)+1) := by rw [Nat.mul_add,Nat.mul_one,Nat.add_comm]
          _ = _ := by congr 1; omega

-- The correction budget drops by one on each degree split; the weighted
-- base increases by at least one, so the refined bound is maximized at
-- the longest admissible invariant-factor list.
theorem refined_split_gain (p t i old new slack : Nat)
    (hp : 2≤p) (hi : i<t) (hs : 1≤slack)
    (hg : new+(p-1)*p^i = old+(p-1)*p^t) :
    old+slack≤new+(slack-1) := by
  have hpow : p^i < p^t := Nat.pow_lt_pow_right (by omega) hi
  have hpos : 0<p-1 := by omega
  have hmul : (p-1)*p^i < (p-1)*p^t := Nat.mul_lt_mul_of_pos_left hpow hpos
  omega

-- h0=1 forces the projection onto the shifted component to contain the
-- ideal of d-1 independent linear forms, of dimension n-p.
theorem shifted_generator_impossible (n p Q s l K : Nat)
    (hQ : p≤Q) (hs : s+Q<n) (hK : K+l≤s) (hcost : n-p≤K) : False := by omega

-- Any two bad linear relations in two full top blocks cost >=n.
theorem rank_two_pair_budget (n m p K U V : Nat)
    (hp : 2≤p) (hm : m≤n) (hU : n-m≤U)
    (hV : (p-1)*m≤V) (hK : U+V≤K) : n≤K := by
  have hmv : m≤(p-1)*m := by
    calc
      m = 1*m := by simp
      _ ≤ (p-1)*m := Nat.mul_le_mul_right _ (by omega)
  omega

-- The common rank-one relation leaves one full block. Its nonscalar
-- projected ideal cannot fit the remaining budget.
theorem rank_one_budget (n m p Q D K : Nat)
    (hn : 2*m≤n) (hQ : p≤Q)
    (hD : n+Q<D) (hK : D+K+3≤n+m)
    (hcost : n-m-p≤K) : False := by omega

-- In the single rank-two linear relation case, two copies of a nonscalar
-- W-only relation ideal already cost n_W-2, using n_W=p*m.
theorem rank_two_projection (p m : Nat) (hp : 2≤p) (hm : 2≤m) :
    p*m-2 ≤ 2*(p*m-m-p+1) := by
  obtain ⟨a,rfl⟩ : ∃ a,p=a+2 := ⟨p-2,by omega⟩
  obtain ⟨b,rfl⟩ : ∃ b,m=b+2 := ⟨m-2,by omega⟩
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem rank_two_extra_impossible (nW Q D n K U : Nat)
    (hD : n+Q<D) (hK : D+K+2≤n+nW)
    (hcost : nW-2≤2*U) (hproj : 2*U≤K) : False := by omega

-- Restriction of a free final row to K0, including its constant-size fiber.
theorem free_row_factor (p d q w : Nat) (hw : 1≤w) (hqw : w≤q) :
    p^(d-q)*(p^q-p^(w-1)) = p^(d-q+w-1)*(p^(q-(w-1))-1) := by
  have hq : q=(w-1)+(q-(w-1)) := by omega
  have hd : d-q+w-1=(d-q)+(w-1) := by omega
  have hpow : p^q=p^(w-1)*p^(q-(w-1)) := by
    calc
      p^q = p^((w-1)+(q-(w-1))) := congrArg (fun x => p^x) hq
      _ = _ := Nat.pow_add ..
  calc
    _ = p^(d-q)*(p^(w-1)*p^(q-(w-1))-p^(w-1)) := by rw [hpow]
    _ = p^(d-q)*(p^(w-1)*(p^(q-(w-1))-1)) := by
      have hinner : p^(w-1)*p^(q-(w-1))-p^(w-1)=p^(w-1)*(p^(q-(w-1))-1) := by
        rw [Nat.mul_sub_left_distrib,Nat.mul_one]
      rw [hinner]
    _ = _ := by rw [hd,Nat.pow_add,Nat.mul_assoc]

-- The two small-generator radical bounds contradict the lower residue.
theorem residue_exclusion (n Q s v D : Nat)
    (hs : s+Q<n) (hv : v≤1) (hl : n*(v+1)≤D+s)
    (h0 : v=0 → D≤Q) (h1 : v=1 → D≤n+Q) : False := by
  have h : v=0 ∨ v=1 := by omega
  rcases h with rfl | rfl
  · simp at hl; have := h0 rfl; omega
  · simp at hl; have := h1 rfl; omega

#print axioms geometric_lower
#print axioms refined_split_gain
#print axioms shifted_generator_impossible
#print axioms rank_two_pair_budget
#print axioms rank_one_budget
#print axioms rank_two_projection
#print axioms rank_two_extra_impossible
#print axioms free_row_factor
#print axioms residue_exclusion
end TaggedAllPrimes39
