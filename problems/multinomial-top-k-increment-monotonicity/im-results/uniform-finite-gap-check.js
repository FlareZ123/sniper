"use strict";
// Exact finite gate in the all-time uniform three-category proof.
const expected = [
  {
    "r": 5,
    "s": 12,
    "determinant": "69027851376"
  },
  {
    "r": 6,
    "s": 14,
    "determinant": "2735858020896"
  },
  {
    "r": 6,
    "s": 15,
    "determinant": "68201575762320"
  },
  {
    "r": 7,
    "s": 16,
    "determinant": "109380668791680"
  },
  {
    "r": 7,
    "s": 17,
    "determinant": "3003355726443072"
  },
  {
    "r": 7,
    "s": 18,
    "determinant": "59420162527622208"
  },
  {
    "r": 8,
    "s": 18,
    "determinant": "4033998039696768"
  },
  {
    "r": 8,
    "s": 19,
    "determinant": "131521260431433600"
  },
  {
    "r": 8,
    "s": 20,
    "determinant": "2823751505619233280"
  },
  {
    "r": 8,
    "s": 21,
    "determinant": "48595802149182435840"
  },
  {
    "r": 9,
    "s": 20,
    "determinant": "153568722789256320"
  },
  {
    "r": 9,
    "s": 21,
    "determinant": "5276677664147329440"
  },
  {
    "r": 9,
    "s": 22,
    "determinant": "132453700501687044480"
  },
  {
    "r": 9,
    "s": 23,
    "determinant": "2446709084924777129952"
  },
  {
    "r": 9,
    "s": 24,
    "determinant": "38321081976779321212944"
  },
  {
    "r": 10,
    "s": 22,
    "determinant": "5930268586896509856"
  },
  {
    "r": 10,
    "s": 23,
    "determinant": "217852723107005695632"
  },
  {
    "r": 10,
    "s": 24,
    "determinant": "5675528953390070126880"
  },
  {
    "r": 10,
    "s": 25,
    "determinant": "121111243342746109287120"
  },
  {
    "r": 10,
    "s": 26,
    "determinant": "2019012570180698316681600"
  },
  {
    "r": 10,
    "s": 27,
    "determinant": "29535580067540401845516240"
  }
];

const factorial = [1n];
for (let t = 1; t <= 40; ++t) factorial[t] = factorial[t - 1] * BigInt(t);
function numerators(r, t) {
  let A = 0n, B = 0n;
  for (let x = 0; x <= t; ++x) {
    for (let y = 0; y <= t - x; ++y) {
      const z = t - x - y;
      const values = [x, y, z];
      const ordered = values.slice().sort((a, b) => b - a);
      const median = ordered[1], maximum = ordered[0];
      const multiplicity = factorial[t] /
        (factorial[x] * factorial[y] * factorial[z]);
      const atLeastMedian = values.filter(v => v >= median).length;
      if (median > r) {
        A += multiplicity * BigInt(atLeastMedian);
      } else if (median === r) {
        B += multiplicity * BigInt(3 - atLeastMedian);
      } else {
        const atLeastMaximum = values.filter(v => v >= maximum).length;
        B += multiplicity * BigInt(3 - atLeastMaximum);
      }
    }
  }
  return { A, B };
}
let checked = 0;
for (let r = 5; r <= 10; ++r) {
  for (let t = 2 * r + 2; t <= 3 * r - 3; ++t) {
    const row = expected.find(e => e.r === r && e.s === t);
    if (!row) throw new Error("Missing required finite-gap comparison");
    const now = numerators(r, t), next = numerators(r, t + 1);
    const determinant = next.A * now.B - now.A * next.B;
    if (determinant !== BigInt(row.determinant) || determinant <= 0n) {
      throw new Error("Certificate mismatch at r=" + r + ", t=" + t);
    }
    ++checked;
  }
}
if (checked !== 21 || expected.length !== checked) {
  throw new Error("Incorrect finite-gap scope");
}
console.log("Verified all 21 exact positive finite-gap determinants.");
