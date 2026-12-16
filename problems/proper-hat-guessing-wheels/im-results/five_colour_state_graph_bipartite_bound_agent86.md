Exact max-cut computation for the full 5-colour state digraph.

{
  "vertices": 20,
  "arcs": 80,
  "maxCut": 60,
  "minSameColorArcs": 20,
  "forbiddenBudget": 25,
  "canRemainBipartite": true,
  "partitionA": [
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
    ],
    [
      3,
      4
    ]
  ],
  "partitionB": [
    [
      1,
      0
    ],
    [
      2,
      0
    ],
    [
      2,
      1
    ],
    [
      3,
      0
    ],
    [
      3,
      1
    ],
    [
      3,
      2
    ],
    [
      4,
      0
    ],
    [
      4,
      1
    ],
    [
      4,
      2
    ],
    [
      4,
      3
    ]
  ]
}

Each directed arc contributes one unit to the cut if its endpoints lie in different parts. A bipartite subgraph after deleting at most 25 rule-forbidden arcs would require a 2-colouring with at most 25 same-part arcs.