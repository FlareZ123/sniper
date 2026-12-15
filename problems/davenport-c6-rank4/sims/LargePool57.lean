import Std
namespace Agent57LargePool

def parity (x : Nat) : Nat :=
  (List.range 4).foldl (fun r i => r + ((x / 2^i) % 2)) 0 % 2

def dot (a b : Nat) : Nat := parity (a &&& b)

def types : List Nat := (List.range 12).map (fun i => i + 4)

def weight (w : Nat) : Nat :=
  types.foldl (fun s t => s + dot w t) 0

def gap (E Q : List Nat) (w : Nat) : Int :=
  types.foldl (fun s t =>
    if E.contains t then s else
      s + Int.ofNat (dot w t) * (if Q.contains t then -1 else 1)) 0

def valid (E : List Nat) (g : Nat) (Q : List Nat) : Bool :=
  E.contains g && Q.length == 2 &&
  Q.all (fun t => types.contains t && !E.contains t) &&
  (List.range 16).all (fun w =>
    let W := weight w
    let q := Q.foldl (fun s t => s + dot w t) 0
    gap E Q w >= 0 &&
    (w == 0 || W == 6 || W == 8) &&
    (dot w g == 0 || W != 6 || q <= 1))

def rowValid (E : List Nat) (Qs : List (List Nat)) : Bool :=
  E.length == 4 && Qs.length == 4 &&
  (E.zip Qs).all (fun (g,Q) => valid E g Q)

theorem full_row :
    rowValid [4,5,6,7] [[8,12],[8,13],[8,14],[8,15]] = true := by decide
theorem aligned :
    rowValid [4,5,8,9] [[6,7],[6,7],[6,14],[6,15]] = true := by decide
theorem three_one :
    rowValid [4,5,6,8] [[9,13],[9,12],[10,12],[7,15]] = true := by decide
theorem skew :
    rowValid [4,5,8,10] [[6,7],[6,7],[6,14],[6,12]] = true := by decide
theorem good :
    rowValid [4,5,8,12] [[6,7],[6,7],[6,14],[6,10]] = true := by decide
theorem bad :
    rowValid [4,5,8,14] [[6,7],[6,7],[7,15],[7,9]] = true := by decide

theorem forbidden_distance (p m e W q : Int)
    (hm : p-1 <= m-e)
    (hw : W=6 ∨ W=8) (hq : q<=2)
    (h6 : W=6 → q<=1) :
    p-1 < m-2-e+W-2*q := by omega

theorem capacity_enough (p k mg M : Int)
    (hp : p>=2*k+4) (hm : mg>=p-1)
    (hM : M>=2*mg-k) : M>=p+k+2 := by omega

theorem pool_mask_parity (p k mg e : Int)
    (hp : p%2=1) (he : e=mg%2) :
    (p+k-mg+e)%2=(k+1)%2 := by omega

theorem majority_switch (p k oldCount newCount : Int)
    (hp : p>3*k+6)
    (ho : oldCount>=p-k-4)
    (hn : newCount>=p-k-2)
    (ht : oldCount+newCount<=p+k) : False := by omega

theorem split_available (p k q : Int)
    (hp : p>=3*k+6) (hq : q>=0) :
    4*(k+1-q)<=p+k-q := by omega

theorem retained_budget (p k C N : Int)
    (hp : p>=3*k+6) (hk : k>=0)
    (hC : 1<=C ∧ C<=k+2) (hN : N=p-C) :
    N>=2*k+4 ∧ 2*(p+k)+4-2*N<=4*k+8 := by omega

theorem cap_excludes_single_majority (p m : Int)
    (h : m=p-1) (cap : m<=p-2) : False := by omega

end Agent57LargePool
