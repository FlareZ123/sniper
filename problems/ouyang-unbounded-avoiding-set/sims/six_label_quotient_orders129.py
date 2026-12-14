#!/usr/bin/env python3
"""Exact scalar obstruction for collapsed six-label quotients of odd order <=19.

This verifies only the explicit finite residue problem, not an actual matching
configuration. With --generate it writes the deterministic 99-row ledger and a
standalone Lean source; ordinary invocation independently checks the ledger.
"""
from itertools import product
import argparse
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ORDERS = tuple(range(3, 20, 2))
COEFFICIENTS = tuple(c for c in product(range(-2, 3), repeat=3)
                     if 0 < sum(abs(x) for x in c) <= 4)

def obstruction(q, m, n):
    return next((c for c in COEFFICIENTS
                 if (c[0]*m + c[1]*n + c[2]) % q == 0), None)

def ledger():
    rows = []
    for q in ORDERS:
        for m in range(q):
            n = ((q-1)//2 + q - m) % q
            c = obstruction(q, m, n)
            if c is None:
                raise AssertionError((q, m, n))
            rows.append(dict(q=q, m=m, n=n, u=c[0], v=c[1], w=c[2]))
    return rows

def verify(rows):
    # Coverage is exact, ordered, and has no duplicates or omitted scalar pairs.
    assert [(r['q'], r['m']) for r in rows] == [(q, m) for q in ORDERS for m in range(q)]
    assert len(rows) == 99
    for r in rows:
        assert set(r) == {'q', 'm', 'n', 'u', 'v', 'w'}
        q,m,n,u,v,w = (r[k] for k in ('q','m','n','u','v','w'))
        assert all(type(x) is int for x in (q,m,n,u,v,w))
        assert q > 0 and 0 <= m < q and 0 <= n < q
        assert (2*m+2*n+1) % q == 0
        assert n == (-pow(2,-1,q)-m) % q
        assert all(-2 <= x <= 2 for x in (u,v,w))
        assert 0 < abs(u)+abs(v)+abs(w) <= 4
        assert (u*m+v*n+w) % q == 0
    # Independently enumerate the entire q=21 residual, without using the ledger.
    survivors = [(m,n) for m in range(21) for n in range(21)
                 if (2*m+2*n+1)%21 == 0 and obstruction(21,m,n) is None]
    assert survivors == [(13,18),(18,13)]
    return survivors

def lean_source(rows):
    values = ',\n  '.join('⟨' + ', '.join(str(r[k]) for k in ('q','m','n','u','v','w')) + '⟩' for r in rows)
    return '''import Std

/- Exact finite scalar certificate only. The graph-to-residue reduction is
   the analytic theorem in the associated manuscript. No native_decide,
   bv_decide, external axioms, or unproved graph assumptions are used here. -/
namespace SixLabelQuotientOrders129
set_option maxRecDepth 100000
set_option maxHeartbeats 0

structure Row where
  q : Nat
  m : Nat
  n : Nat
  u : Int
  v : Int
  w : Int
  deriving Repr, DecidableEq

def orders : List Nat := [3,5,7,9,11,13,15,17,19]
def rows : List Row := [
  ''' + values + ''']

def valid (r : Row) : Bool := decide (
  0 < r.q ∧ r.m < r.q ∧ r.n < r.q ∧
  r.n = ((r.q-1)/2 + r.q-r.m) % r.q ∧
  (2*r.m+2*r.n+1) % r.q = 0 ∧
  (-2 : Int) ≤ r.u ∧ r.u ≤ 2 ∧
  (-2 : Int) ≤ r.v ∧ r.v ≤ 2 ∧
  (-2 : Int) ≤ r.w ∧ r.w ≤ 2 ∧
  0 < r.u.natAbs+r.v.natAbs+r.w.natAbs ∧
  r.u.natAbs+r.v.natAbs+r.w.natAbs ≤ 4 ∧
  (r.u * Int.ofNat r.m + r.v * Int.ofNat r.n + r.w) % Int.ofNat r.q = 0)

def targetPairs : List (Nat × Nat) :=
  orders.flatMap (fun q => (List.range q).map (fun m => (q,m)))

theorem table_length : rows.length = 99 := by decide

theorem table_coverage : rows.map (fun r => (r.q,r.m)) = targetPairs := by decide

theorem all_rows_valid : rows.all valid = true := by decide

/-- Every m at each of the nine stated odd orders has an explicit, checked
    short relation in the ledger. This is a closed finite statement. -/
theorem every_small_pair_certified :
  orders.all (fun q => (List.range q).all (fun m =>
    rows.any (fun r => (r.q == q) && (r.m == m) && valid r))) = true := by decide

#print axioms table_length
#print axioms table_coverage
#print axioms all_rows_valid
#print axioms every_small_pair_certified
end SixLabelQuotientOrders129
'''

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--generate', action='store_true')
    args = parser.parse_args()
    path = HERE/'six_label_quotient_orders129.json'
    if args.generate:
        rs = ledger()
        verify(rs)
        path.write_text(json.dumps(rs, indent=2)+'\n')
        (HERE/'SixLabelQuotientOrders129.lean').write_text(lean_source(rs))
    rs = json.loads(path.read_text())
    survivors = verify(rs)
    print(f'PASS {len(rs)} explicit scalar certificates, exact coverage q=3,5,...,19')
    print(f'q=21 residue-only survivors: {survivors}')
