Finite extremal calculation for the translation-invariant 5-colour cycle state graph:

{
  "N": 20,
  "E": 80,
  "best": 50,
  "minBackward": 30,
  "threshold": 55,
  "canRuleBeAcyclicByEdgeCount": false,
  "exactlyOnePairsInOptimalOrder": 4,
  "pairCounts": [
    {
      "a": 0,
      "c": 0,
      "bad": 2
    },
    {
      "a": 0,
      "c": 1,
      "bad": 0
    },
    {
      "a": 0,
      "c": 2,
      "bad": 0
    },
    {
      "a": 0,
      "c": 3,
      "bad": 0
    },
    {
      "a": 0,
      "c": 4,
      "bad": 0
    },
    {
      "a": 1,
      "c": 0,
      "bad": 2
    },
    {
      "a": 1,
      "c": 1,
      "bad": 2
    },
    {
      "a": 1,
      "c": 2,
      "bad": 0
    },
    {
      "a": 1,
      "c": 3,
      "bad": 0
    },
    {
      "a": 1,
      "c": 4,
      "bad": 0
    },
    {
      "a": 2,
      "c": 0,
      "bad": 2
    },
    {
      "a": 2,
      "c": 1,
      "bad": 1
    },
    {
      "a": 2,
      "c": 2,
      "bad": 1
    },
    {
      "a": 2,
      "c": 3,
      "bad": 0
    },
    {
      "a": 2,
      "c": 4,
      "bad": 0
    },
    {
      "a": 3,
      "c": 0,
      "bad": 2
    },
    {
      "a": 3,
      "c": 1,
      "bad": 1
    },
    {
      "a": 3,
      "c": 2,
      "bad": 0
    },
    {
      "a": 3,
      "c": 3,
      "bad": 1
    },
    {
      "a": 3,
      "c": 4,
      "bad": 0
    },
    {
      "a": 4,
      "c": 0,
      "bad": 3
    },
    {
      "a": 4,
      "c": 1,
      "bad": 3
    },
    {
      "a": 4,
      "c": 2,
      "bad": 3
    },
    {
      "a": 4,
      "c": 3,
      "bad": 3
    },
    {
      "a": 4,
      "c": 4,
      "bad": 4
    }
  ],
  "order": [
    [
      2,
      0
    ],
    [
      3,
      0
    ],
    [
      0,
      1
    ],
    [
      1,
      0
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
      3,
      1
    ],
    [
      1,
      2
    ],
    [
      2,
      1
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
      3,
      2
    ],
    [
      2,
      4
    ],
    [
      3,
      4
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

Method: exact subset DP over all 20! vertex orders (2^20 states). A rule deletes exactly one transition for each ordered endpoint pair (a,c), leaving 55 of the 80 arcs. If max_forward < 55, no such remaining graph can be acyclic.