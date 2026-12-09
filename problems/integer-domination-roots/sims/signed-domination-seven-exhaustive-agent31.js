#!/usr/bin/env node
"use strict";

/*
Exact finite certificate: D(H,-1) for every labelled simple graph on 7 vertices.
No dependencies; all arithmetic is integral and exactly representable.
Run: node signed-domination-seven-exhaustive-agent31.js

The binary-reflected Gray code visits every one of the 2^21 edge sets once.
For each graph and each nonempty vertex set S, closedUnion[S] is N_H[S].
The accumulated sign (-1)^|S| is included exactly when S dominates H.
Smaller orders follow by adding isolated vertices, which multiplies D(H,-1)
by -1 for each added vertex.
*/
const n = 7;
const full = (1 << n) - 1;
const edgeList = [];
for (let a = 0; a < n; ++a)
  for (let b = a + 1; b < n; ++b) edgeList.push([a, b]);
const graphCount = 2 ** edgeList.length;
const closed = Uint32Array.from({ length: n }, (_, v) => 1 << v);
const closedUnion = new Uint32Array(1 << n);
const sign = new Int8Array(1 << n);
const leastVertex = new Uint8Array(1 << n);
const remainder = new Uint8Array(1 << n);
sign[0] = 1;
for (let set = 1; set <= full; ++set) {
  const bit = set & -set;
  remainder[set] = set ^ bit;
  leastVertex[set] = 31 - Math.clz32(bit);
  sign[set] = -sign[remainder[set]];
}
const histogram = new Map();
for (let index = 0; index < graphCount; ++index) {
  if (index !== 0) {
    const changedEdge = 31 - Math.clz32(index & -index);
    const [a, b] = edgeList[changedEdge];
    closed[a] ^= 1 << b;
    closed[b] ^= 1 << a;
  }
  let value = 0;
  for (let set = 1; set <= full; ++set) {
    const union = closedUnion[remainder[set]] | closed[leastVertex[set]];
    closedUnion[set] = union;
    if (union === full) value += sign[set];
  }
  histogram.set(value, (histogram.get(value) || 0) + 1);
}
const rows = [...histogram.entries()].sort((a, b) => a[0] - b[0]);
const counted = rows.reduce((sum, row) => sum + row[1], 0);
if (counted !== graphCount) throw new Error("Incomplete graph count");
if (rows.some(([value]) => value % 7 === 0))
  throw new Error("Counterexample to the claimed 7-divisibility obstruction");
if (rows.some(([value]) => Math.abs(value) > 5))
  throw new Error("Counterexample to the claimed absolute bound");
console.log(JSON.stringify({
  vertices: n,
  labelled_graphs: graphCount,
  histogram: rows,
  maximum_absolute_value: Math.max(...rows.map(([value]) => Math.abs(value))),
  divisible_by_7: rows.filter(([value]) => value % 7 === 0),
  consequence: "No graph of order at most 7 has 7 dividing D(H,-1)."
}, null, 2));
