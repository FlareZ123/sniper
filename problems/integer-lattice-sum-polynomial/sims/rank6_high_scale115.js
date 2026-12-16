#!/usr/bin/env node
"use strict";
/* Exact arithmetic accompanying rank6_high_scale_agent115.md.
The Taylor and rank-extension arguments are analytic in that manuscript. */
function assert(c,m){if(!c)throw Error(m)}
const Q=[1n,0n,7n,18n,15n,12n,9n,2n];
const moments=Array.from({length:5},(_,j)=>Q.reduce((s,c,k)=>s+c*BigInt(k-4)**BigInt(j),0n));
assert(JSON.stringify(moments.map(String))===JSON.stringify(["64","0","128","0","704"]),"centered moments");
assert(Math.ceil((256-62*16)/63)===-11&&Math.floor((256+62*16)/63)===19,"balanced weight bounds");
assert(16n*10n===160n&&16n*8n===128n,"integer variance gap");
// 16 - 400/26 - (88/3)/26^2 * (13/11) = 22/39.
const den=3n*26n*26n*11n;
const num=16n*den-400n*(den/26n)-88n*13n;
assert(num*39n===22n*den&&num>0n,"uniform Taylor margin");
// 1/(1-4/26) = 13/11.
assert(26n*11n===(26n-4n)*13n,"exponential majorant");
console.log(JSON.stringify({balancedWeightRange:[-11,19],centeredMoments:moments.map(String),nonindicatorSecondMomentMinimum:160,uniformTaylorMargin:"22/39",interval:"exp(-1/26)<=x<1",status:"PASS"}));

