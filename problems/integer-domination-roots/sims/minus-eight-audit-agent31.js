#!/usr/bin/env node
"use strict";
/* Independent internal audit within Agent 31. Gray-code selected-set counts,
   followed by BigInt Horner evaluation; no optimizer or external packages. */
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

function audit(branches) {
  function check(b,msg){if(!b)throw new Error(msg);}
  function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){const r=a%b;a=b;b=r;}return a;}
  function evaluate(coefficients){let value=0n;for(let i=coefficients.length-1;i>=0;i--)value=-8n*value+BigInt(coefficients[i]);return value;}
  const states=[],edges=[],ids=new Set();
  let nextVertex=1,copies=0,singletons=0,subsets=0;
  let productD=1n,productT=1n,productB=1n;
  for(const branch of branches){
    const {id,n,root,multiplicity}=branch;
    check(!ids.has(id),"Repeated type id");ids.add(id);
    check(Number.isInteger(n)&&n>=1&&n<=8,"Invalid branch order");
    check(Number.isInteger(root)&&root>=0&&root<n,"Invalid root");
    check(Number.isInteger(multiplicity)&&multiplicity>0,"Invalid multiplicity");
    const neighbors=Array.from({length:n},(_,v)=>[v]),seen=new Set();
    for(const pair of branch.edges){
      check(Array.isArray(pair)&&pair.length===2,"Malformed edge");
      const [u,v]=pair;
      check(Number.isInteger(u)&&Number.isInteger(v)&&u>=0&&v>=0&&u<n&&v<n&&u!==v,"Bad edge");
      const key=Math.min(u,v)+":"+Math.max(u,v);
      check(!seen.has(key),"Repeated branch edge");seen.add(key);
      neighbors[u].push(v);neighbors[v].push(u);
    }
    const reached=new Set([root]),queue=[root];
    for(let k=0;k<queue.length;k++)for(const w of neighbors[queue[k]])if(!reached.has(w)){reached.add(w);queue.push(w);}
    check(reached.size===n,"Disconnected branch");
    const coefficients=Array.from({length:3},()=>Array(n+1).fill(0));
    const covered=new Int16Array(n);
    let previous=0,cardinality=0;
    for(let index=0;index<(1<<n);index++){
      const chosen=index^(index>>1);
      if(index){
        const changed=chosen^previous;
        let vertex=0;while((1<<vertex)!==changed)vertex++;
        const delta=(chosen&changed)?1:-1;
        cardinality+=delta;
        for(const w of neighbors[vertex])covered[w]+=delta;
      }
      let missing=0,lastMissing=-1;
      for(let v=0;v<n;v++)if(covered[v]===0){missing++;lastMissing=v;}
      if(missing===0)coefficients[(chosen&(1<<root))?0:1][cardinality]++;
      else if(missing===1&&lastMissing===root)coefficients[2][cardinality]++;
      previous=chosen;
    }
    subsets+=1<<n;
    const [A,B,C]=coefficients.map(evaluate),D=A+B,T=D+C;
    check(T!==0n,"Zero ratio denominator");
    for(const [key,value]of Object.entries({A,B,C}))check(value===BigInt(branch.expected[key]),"State mismatch: "+id+" "+key);
    check(D*BigInt(branch.ratio[1])===T*BigInt(branch.ratio[0]),"Ratio mismatch: "+id);
    const common=gcd(D,T),sign=T<0n?-1n:1n;
    states.push({id,multiplicity,n,root,A:A.toString(),B:B.toString(),C:C.toString(),D:D.toString(),T:T.toString(),ratio:[(sign*D/common).toString(),(sign*T/common).toString()],coefficients});
    productD*=D**BigInt(multiplicity);
    productT*=T**BigInt(multiplicity);
    productB*=B**BigInt(multiplicity);
    if(n===1)singletons+=multiplicity;
    for(let j=0;j<multiplicity;j++){
      for(const [u,v]of branch.edges)edges.push([nextVertex+u,nextVertex+v]);
      edges.push([0,nextVertex+root]);
      nextVertex+=n;copies++;
    }
  }
  const graph=Array.from({length:nextVertex},()=>[]),unique=new Set();
  for(const [u,v]of edges){
    check(u>=0&&v>=0&&u<nextVertex&&v<nextVertex&&u!==v,"Invalid full edge");
    const key=Math.min(u,v)+":"+Math.max(u,v);
    check(!unique.has(key),"Repeated full edge");unique.add(key);
    graph[u].push(v);graph[v].push(u);
  }
  const reached=new Set([0]),queue=[0];
  for(let k=0;k<queue.length;k++)for(const v of graph[queue[k]])if(!reached.has(v)){reached.add(v);queue.push(v);}
  check(reached.size===nextVertex,"Expanded graph disconnected");
  const residual=-8n*productT+productD-productB;
  check(productB===0n,"Leaf cancellation missing");
  check(productD===8n*productT,"Product identity fails");
  check(residual===0n,"Hub evaluation fails");
  check(nextVertex===576&&edges.length===810&&copies===103&&branches.length===21,"Wrong counts");
  check(singletons===15,"Wrong singleton count");
  return {vertices:nextVertex,edges:edges.length,branches:copies,types:branches.length,singleton_branches:singletons,all_branch_subsets_examined:subsets,simple:true,connected:true,method:"Independent Gray-code selected-set coefficient enumeration and BigInt Horner evaluation",product_D:productD.toString(),product_T:productT.toString(),product_B:productB.toString(),ratio_product:"8/1",D_at_minus_8:residual.toString(),branch_states:states};
}

console.log(JSON.stringify(audit(BRANCHES),null,2));
