#!/usr/bin/env node
"use strict";
/*
Agent 31: exact certificate for a connected simple graph with D(G,-8)=0.
Run: node minus-eight-witness-agent31.js
No packages, floating-point polynomial evaluation, or external data required.
The 21 branch specifications below define the complete graph.
*/
const BRANCHES = [
  {
    "id": 0,
    "multiplicity": 15,
    "n": 1,
    "root": 0,
    "edges": [],
    "expected": {
      "A": "-8",
      "B": "0",
      "C": "1"
    },
    "ratio": [
      "8",
      "7"
    ]
  },
  {
    "id": 1,
    "multiplicity": 8,
    "n": 5,
    "root": 3,
    "edges": [
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        1,
        2
      ],
      [
        1,
        3
      ]
    ],
    "expected": {
      "A": "-18432",
      "B": "2240",
      "C": "64"
    },
    "ratio": [
      "253",
      "252"
    ]
  },
  {
    "id": 2,
    "multiplicity": 17,
    "n": 5,
    "root": 2,
    "edges": [
      [
        0,
        2
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        1,
        2
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ]
    ],
    "expected": {
      "A": "-19328",
      "B": "2368",
      "C": "64"
    },
    "ratio": [
      "265",
      "264"
    ]
  },
  {
    "id": 3,
    "multiplicity": 1,
    "n": 6,
    "root": 4,
    "edges": [
      [
        0,
        2
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        1,
        2
      ],
      [
        1,
        3
      ],
      [
        1,
        5
      ],
      [
        2,
        3
      ]
    ],
    "expected": {
      "A": "134720",
      "B": "-19200",
      "C": "2368"
    },
    "ratio": [
      "1805",
      "1842"
    ]
  },
  {
    "id": 4,
    "multiplicity": 1,
    "n": 7,
    "root": 6,
    "edges": [
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        6
      ],
      [
        2,
        3
      ]
    ],
    "expected": {
      "A": "-906240",
      "B": "129024",
      "C": "-15296"
    },
    "ratio": [
      "12144",
      "12383"
    ]
  },
  {
    "id": 5,
    "multiplicity": 3,
    "n": 6,
    "root": 2,
    "edges": [
      [
        0,
        2
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        5
      ],
      [
        2,
        3
      ]
    ],
    "expected": {
      "A": "135232",
      "B": "-16576",
      "C": "-384"
    },
    "ratio": [
      "309",
      "308"
    ]
  },
  {
    "id": 6,
    "multiplicity": 3,
    "n": 6,
    "root": 2,
    "edges": [
      [
        0,
        1
      ],
      [
        0,
        2
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        5
      ],
      [
        2,
        3
      ]
    ],
    "expected": {
      "A": "135296",
      "B": "-16584",
      "C": "-392"
    },
    "ratio": [
      "14839",
      "14790"
    ]
  },
  {
    "id": 7,
    "multiplicity": 5,
    "n": 6,
    "root": 1,
    "edges": [
      [
        0,
        1
      ],
      [
        0,
        2
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ]
    ],
    "expected": {
      "A": "131648",
      "B": "-16648",
      "C": "64"
    },
    "ratio": [
      "14375",
      "14383"
    ]
  },
  {
    "id": 8,
    "multiplicity": 3,
    "n": 6,
    "root": 5,
    "edges": [
      [
        0,
        3
      ],
      [
        0,
        5
      ],
      [
        1,
        2
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ]
    ],
    "expected": {
      "A": "134784",
      "B": "-19264",
      "C": "2752"
    },
    "ratio": [
      "1805",
      "1848"
    ]
  },
  {
    "id": 9,
    "multiplicity": 3,
    "n": 6,
    "root": 0,
    "edges": [
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        1,
        2
      ],
      [
        1,
        4
      ],
      [
        1,
        5
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ]
    ],
    "expected": {
      "A": "134336",
      "B": "-16256",
      "C": "64"
    },
    "ratio": [
      "1845",
      "1846"
    ]
  },
  {
    "id": 10,
    "multiplicity": 1,
    "n": 7,
    "root": 2,
    "edges": [
      [
        0,
        1
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        0,
        6
      ],
      [
        1,
        2
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        5
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ]
    ],
    "expected": {
      "A": "-925120",
      "B": "116992",
      "C": "-392"
    },
    "ratio": [
      "101016",
      "101065"
    ]
  },
  {
    "id": 11,
    "multiplicity": 1,
    "n": 7,
    "root": 2,
    "edges": [
      [
        0,
        1
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        0,
        6
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        5
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ]
    ],
    "expected": {
      "A": "-925120",
      "B": "114304",
      "C": "2296"
    },
    "ratio": [
      "2472",
      "2465"
    ]
  },
  {
    "id": 12,
    "multiplicity": 8,
    "n": 7,
    "root": 5,
    "edges": [
      [
        0,
        5
      ],
      [
        0,
        6
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        5
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ]
    ],
    "expected": {
      "A": "-930816",
      "B": "114176",
      "C": "2560"
    },
    "ratio": [
      "319",
      "318"
    ]
  },
  {
    "id": 13,
    "multiplicity": 6,
    "n": 7,
    "root": 6,
    "edges": [
      [
        0,
        1
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        0,
        6
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        5
      ],
      [
        1,
        6
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ],
      [
        2,
        5
      ]
    ],
    "expected": {
      "A": "-939456",
      "B": "115200",
      "C": "2240"
    },
    "ratio": [
      "12879",
      "12844"
    ]
  },
  {
    "id": 14,
    "multiplicity": 3,
    "n": 6,
    "root": 5,
    "edges": [
      [
        0,
        2
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        1,
        2
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        2,
        5
      ],
      [
        3,
        4
      ]
    ],
    "expected": {
      "A": "134336",
      "B": "-16448",
      "C": "-384"
    },
    "ratio": [
      "307",
      "306"
    ]
  },
  {
    "id": 15,
    "multiplicity": 1,
    "n": 7,
    "root": 6,
    "edges": [
      [
        0,
        1
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        1,
        2
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        2,
        6
      ],
      [
        3,
        4
      ]
    ],
    "expected": {
      "A": "-921536",
      "B": "131648",
      "C": "-18816"
    },
    "ratio": [
      "2057",
      "2106"
    ]
  },
  {
    "id": 16,
    "multiplicity": 2,
    "n": 7,
    "root": 2,
    "edges": [
      [
        0,
        2
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        0,
        6
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        6
      ],
      [
        2,
        3
      ],
      [
        2,
        6
      ],
      [
        3,
        4
      ]
    ],
    "expected": {
      "A": "-921088",
      "B": "115968",
      "C": "-448"
    },
    "ratio": [
      "12580",
      "12587"
    ]
  },
  {
    "id": 17,
    "multiplicity": 4,
    "n": 7,
    "root": 0,
    "edges": [
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        0,
        6
      ],
      [
        1,
        3
      ],
      [
        1,
        5
      ],
      [
        1,
        6
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ],
      [
        2,
        6
      ],
      [
        3,
        4
      ]
    ],
    "expected": {
      "A": "-939968",
      "B": "116352",
      "C": "-384"
    },
    "ratio": [
      "12869",
      "12875"
    ]
  },
  {
    "id": 18,
    "multiplicity": 2,
    "n": 7,
    "root": 2,
    "edges": [
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        0,
        6
      ],
      [
        1,
        3
      ],
      [
        1,
        5
      ],
      [
        1,
        6
      ],
      [
        2,
        3
      ],
      [
        2,
        4
      ],
      [
        2,
        6
      ],
      [
        3,
        4
      ]
    ],
    "expected": {
      "A": "-943040",
      "B": "119424",
      "C": "-448"
    },
    "ratio": [
      "12869",
      "12876"
    ]
  },
  {
    "id": 19,
    "multiplicity": 1,
    "n": 7,
    "root": 4,
    "edges": [
      [
        0,
        2
      ],
      [
        0,
        3
      ],
      [
        0,
        4
      ],
      [
        0,
        5
      ],
      [
        0,
        6
      ],
      [
        1,
        2
      ],
      [
        1,
        3
      ],
      [
        1,
        4
      ],
      [
        1,
        5
      ],
      [
        1,
        6
      ],
      [
        2,
        4
      ],
      [
        2,
        5
      ],
      [
        2,
        6
      ],
      [
        3,
        4
      ],
      [
        3,
        5
      ],
      [
        3,
        6
      ]
    ],
    "expected": {
      "A": "-941312",
      "B": "117632",
      "C": "64"
    },
    "ratio": [
      "12870",
      "12869"
    ]
  },
  {
    "id": 20,
    "multiplicity": 15,
    "n": 8,
    "root": 2,
    "edges": [
      [
        0,
        4
      ],
      [
        0,
        6
      ],
      [
        0,
        7
      ],
      [
        1,
        5
      ],
      [
        1,
        7
      ],
      [
        2,
        4
      ],
      [
        2,
        6
      ],
      [
        3,
        5
      ],
      [
        3,
        7
      ]
    ],
    "expected": {
      "A": "6645760",
      "B": "-775168",
      "C": "-19392"
    },
    "ratio": [
      "30576",
      "30475"
    ]
  }
];

function popcount(x) {
  let count = 0;
  while (x) { x &= x - 1; ++count; }
  return count;
}
function gcd(a, b) {
  if (a < 0n) a = -a;
  if (b < 0n) b = -b;
  while (b) { const t = a % b; a = b; b = t; }
  return a;
}
function assert(condition, message) {
  if (!condition) throw new Error(message);
}
function neighborhoods(n, edges) {
  const closed = Array.from({ length: n }, (_, v) => 1 << v);
  const seen = new Set();
  for (const [a, b] of edges) {
    assert(Number.isInteger(a) && Number.isInteger(b) &&
      a >= 0 && a < n && b >= 0 && b < n && a !== b,
      "Invalid branch edge");
    const key = Math.min(a,b) + "," + Math.max(a,b);
    assert(!seen.has(key), "Repeated branch edge");
    seen.add(key);
    closed[a] |= 1 << b;
    closed[b] |= 1 << a;
  }
  return closed;
}

// Direct enumeration of selected vertex sets.
function selectedSetStates(n, edges, root) {
  const closed = neighborhoods(n, edges);
  const full = (1 << n) - 1;
  let A = 0n, B = 0n, C = 0n;
  for (let S = 0; S <= full; ++S) {
    let covered = 0;
    for (let v = 0; v < n; ++v)
      if (S & (1 << v)) covered |= closed[v];
    const weight = (-8n) ** BigInt(popcount(S));
    if (covered === full) {
      if (S & (1 << root)) A += weight;
      else B += weight;
    } else if (covered === (full ^ (1 << root))) {
      C += weight;
    }
  }
  return { A, B, C, D: A + B, T: A + B + C };
}

// Independent inclusion-exclusion over failed domination constraints.
function failureSetStates(n, edges, root) {
  const closed = neighborhoods(n, edges);
  const full = (1 << n) - 1;
  const nonNeighbors = full ^ closed[root];
  let D = 0n, T = 0n, A = 0n;
  for (let U = 0; U <= full; ++U) {
    let covered = 0;
    for (let v = 0; v < n; ++v)
      if (U & (1 << v)) covered |= closed[v];
    const sign = popcount(U) % 2 ? -1n : 1n;
    const term = sign * ((-7n) ** BigInt(n - popcount(covered)));
    D += term;
    if (!(U & (1 << root))) T += term;
    if (!(U & ~nonNeighbors))
      A += -8n * sign * ((-7n) ** BigInt(n - 1 - popcount(covered)));
  }
  return { A, B: D - A, C: T - D, D, T };
}

let productD = 1n, productT = 1n, productB = 1n;
let ratioNumerator = 1n, ratioDenominator = 1n;
let order = 1, branchCount = 0;
const graphEdges = [];
for (const branch of BRANCHES) {
  const first = selectedSetStates(branch.n, branch.edges, branch.root);
  const second = failureSetStates(branch.n, branch.edges, branch.root);
  for (const name of ["A", "B", "C", "D", "T"])
    assert(first[name] === second[name],
      "Enumeration disagreement at branch " + branch.id + ", " + name);
  for (const name of ["A", "B", "C"])
    assert(first[name] === BigInt(branch.expected[name]),
      "Wrong stated value at branch " + branch.id + ", " + name);
  assert(first.T !== 0n, "Zero denominator");
  assert(first.D * BigInt(branch.ratio[1]) ===
    first.T * BigInt(branch.ratio[0]), "Wrong stated branch ratio");
  for (let copy = 0; copy < branch.multiplicity; ++copy) {
    productD *= first.D;
    productT *= first.T;
    productB *= first.B;
    ratioNumerator *= first.D;
    ratioDenominator *= first.T;
    const common = gcd(ratioNumerator, ratioDenominator);
    ratioNumerator /= common;
    ratioDenominator /= common;
    if (ratioDenominator < 0n) {
      ratioNumerator = -ratioNumerator;
      ratioDenominator = -ratioDenominator;
    }
    const offset = order;
    for (const [a, b] of branch.edges)
      graphEdges.push([offset + a, offset + b]);
    graphEdges.push([0, offset + branch.root]);
    order += branch.n;
    ++branchCount;
  }
}

const seenEdges = new Set();
const adjacent = Array.from({ length: order }, () => []);
for (const [a, b] of graphEdges) {
  assert(a !== b && a >= 0 && b < order, "Invalid full-graph edge");
  const key = Math.min(a,b) + "," + Math.max(a,b);
  assert(!seenEdges.has(key), "Parallel full-graph edge");
  seenEdges.add(key);
  adjacent[a].push(b);
  adjacent[b].push(a);
}
const reached = new Set([0]), queue = [0];
for (let i = 0; i < queue.length; ++i) {
  for (const v of adjacent[queue[i]]) if (!reached.has(v)) {
    reached.add(v);
    queue.push(v);
  }
}
const value = -8n * productT + productD - productB;
assert(order === 576 && graphEdges.length === 810 && branchCount === 103,
  "Wrong graph counts");
assert(reached.size === order, "Graph is disconnected");
assert(productB === 0n, "Private leaf cancellation failed");
assert(ratioNumerator === 8n && ratioDenominator === 1n,
  "Product of branch ratios is not 8");
assert(value === 0n, "D(G,-8) is not zero");
console.log(JSON.stringify({
  vertices: order,
  edges: graphEdges.length,
  branches: branchCount,
  rooted_branch_types: BRANCHES.length,
  connected: true,
  simple: true,
  branch_checks: "Selected-set enumeration and failure-set inclusion-exclusion agree",
  branch_ratio_product: "8/1",
  product_B: "0",
  D_at_minus_8: "0"
}, null, 2));
