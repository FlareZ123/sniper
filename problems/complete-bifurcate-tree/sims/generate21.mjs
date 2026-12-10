// Build explicit Lean kernel-checkable proof terms from a word/gap certificate.
// This generator is untrusted: the resulting Lean declarations prove every branch.
import { readFileSync, writeFileSync } from 'node:fs';
function generate(cert) {
  const canon = s => { const m = new Map(); return [...s].map(a=>{if(!m.has(a))m.set(a,m.size);return m.get(a)}).join(''); };
  const rev = s => [...s].reverse().join('');
  const lit = s => '['+[...s].join(',')+']';
  const square = s => {for(let i=0;i<s.length;i++)for(let p=1;p<=6&&i+2*p<=s.length;p++)if(s.slice(i,i+p)===s.slice(i+p,i+2*p))return [s.slice(0,i),s.slice(i,i+p),s.slice(i+2*p)]; return null;};
  const rows=[], known=new Map();
  const out=['import InsertionGame21','','namespace FiveLetterInsertion','','set_option maxHeartbeats 0','set_option maxRecDepth 8192',''];
  for(const [j,line] of cert.trim().split(/\r?\n/).entries()) {
    const [w,gap]=line.trim().split(/\s+/), g=Number(gap);
    if(!/^[0-4]+$/.test(w)||!Number.isInteger(g)||g<0||g>w.length||square(w))throw Error('invalid row '+(j+1));
    const l=w.slice(0,g),r=w.slice(g), branches=[];
    for(let a=0;a<5;a++) {
      const s=l+a+r, sq=square(s);
      if(sq){branches.push({sq,rank:0});continue;}
      let best=null;
      for(let i=0;i<s.length;i++)for(let k=i+1;k<=s.length;k++) {
        const f=s.slice(i,k), x=known.get(canon(f));
        if(x&&(!best||x.rank<best.rank||(x.rank===best.rank&&x.w.length<best.w.length)))best={...x,i,k,f};
      }
      if(!best)throw Error('missing branch '+(j+1)+' '+a);
      branches.push(best);
    }
    const n=Math.max(...branches.map(b=>b.rank)), rank=n+1;
    out.push(`theorem c${j} : Lost ${rank} ${lit(w)} :=`, `  step5 (n := ${n}) ${lit(l)} ${lit(r)}`);
    for(let a=0;a<5;a++) {
      const b=branches[a], s=l+a+r;
      if(b.sq){out.push(`    (square_lost ${n} ${b.sq.map(lit).join(' ')} (by decide) (by decide))`);continue;}
      const orig=b.reverse?rev(b.w):b.w, perm=Array(5).fill(null), avail=new Set([0,1,2,3,4]);
      for(let i=0;i<orig.length;i++){
        const x=Number(orig[i]),y=Number(b.f[i]);
        if(perm[x]!==null&&perm[x]!==y)throw Error('inconsistent perm');
        perm[x]=y;avail.delete(y);
      }
      for(let x=0;x<5;x++)if(perm[x]===null){const y=avail.values().next().value;perm[x]=y;avail.delete(y);}
      if(new Set(perm).size!==5||[...orig].map(x=>perm[x]).join('')!==b.f)throw Error('bad permutation');
      const f=`(table ${perm.join(' ')})`, p=b.reverse?`(lost_reverse c${b.j})`:`c${b.j}`;
      out.push(`    (lost_context ${lit(s.slice(0,b.i))} ${lit(s.slice(b.k))} (lost_map ${f} (by decide) (lost_le (by decide : ${b.rank} <= ${n}) ${p})))`);
    }
    out.push('');
    rows.push({w,rank});
    for(const reverse of [false,true]){
      const k=canon(reverse?rev(w):w),x=known.get(k);
      if(!x||x.rank>rank)known.set(k,{w,rank,j,reverse});
    }
  }
  const j=rows.length-1;
  if(rows[j].w!=='0')throw Error('last row must be root 0');
  out.push(`theorem five_letter_root_lost : Lost ${rows[j].rank} [0] := c${j}`,'',
    `theorem every_singleton_lost (a : Letter) : Lost ${rows[j].rank} [a] := by`,
    '  have hs : ∀ b : Letter, ∃ c : Letter, (if c = 0 then a else if c = a then 0 else c) = b := by',
    '    intro b',
    '    by_cases h : b = a',
    '    · subst b; exact ⟨0, by simp⟩',
    '    · by_cases h0 : b = 0',
    '      · subst b; refine ⟨a, ?_⟩; simp [show a ≠ 0 from Ne.symm h]',
    '      · exact ⟨b, by simp [h,h0]⟩',
    '  simpa using lost_map (fun c => if c = 0 then a else if c = a then 0 else c) hs five_letter_root_lost','',
    'theorem no_complete_bifurcate_tree : ¬ ∃ (P : Word → Prop) (a : Letter), InsertionClosed P ∧ P [a] := by',
    '  rintro ⟨P,a,hc,hroot⟩',
    '  exact lost_excludes_closed hc (every_singleton_lost a) hroot','',
    '#print axioms five_letter_root_lost','#print axioms every_singleton_lost','#print axioms no_complete_bifurcate_tree','',
    'end FiveLetterInsertion','');
  return out.join('\n');
}
const src=generate(readFileSync(process.argv[2]||'root6.cert','utf8'));
writeFileSync(process.argv[3]||'FiveLetterLoss21.lean',src);
