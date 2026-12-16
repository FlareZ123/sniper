import Std
namespace PropertyOQueue54

-- Arithmetic of the queue invariant in a strongly connected component.
theorem preBranch (r spent remaining branchExtra q : Nat)
    (hbudget : spent + remaining = r)
    (hb : 1 ≤ branchExtra) (hrem : branchExtra ≤ remaining)
    (hq : q ≤ 1 + spent) : q ≤ r := by omega

theorem postBranch (r spent q : Nat)
    (hbudget : spent ≤ r) (hq : q + 1 ≤ 1 + spent) : q ≤ r := by omega

theorem noBranch (spent q : Nat) (hs : spent = 0)
    (hq : q ≤ 1 + spent) : q ≤ 1 := by omega

theorem queueStep (q q' a d spent spent' : Nat)
    (hactive : 1 ≤ q) (hstep : q' + 1 = q + a)
    (hdeg : 1 ≤ d) (ha : a ≤ d)
    (hspent : spent' + 1 = spent + d)
    (hq : q ≤ 1 + spent) : q' ≤ 1 + spent' := by omega

theorem deficitStep (q q' a d spent spent' : Nat)
    (hstep : q' + 1 = q + a) (ha : a + 1 ≤ d)
    (hspent : spent' + 1 = spent + d)
    (hq : q ≤ 1 + spent) : q' ≤ spent' := by omega

theorem preserveDeficit (q q' a d spent spent' : Nat)
    (hstep : q' + 1 = q + a) (ha : a ≤ d)
    (hspent : spent' + 1 = spent + d)
    (hq : q ≤ spent) : q' ≤ spent' := by omega

theorem blockConsistency (k r q span : Nat) (hk : 3 ≤ k)
    (hr : r ≤ k - 2) (hq : q ≤ max 1 r)
    (hs : span ≤ q) (hcons : k - 1 ≤ span) : False := by omega

theorem strictImprovement (n m k : Nat) (hk : 4 ≤ k)
    (hm : n + k - 1 ≤ m) : n + 2 < m := by omega

#print axioms preBranch
#print axioms postBranch
#print axioms noBranch
#print axioms queueStep
#print axioms deficitStep
#print axioms preserveDeficit
#print axioms blockConsistency
#print axioms strictImprovement
end PropertyOQueue54
