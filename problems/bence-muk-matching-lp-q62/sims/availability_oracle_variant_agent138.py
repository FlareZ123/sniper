#!/usr/bin/env python3
"""Generate exact binary split-availability variant of maximal-cut solver."""
from pathlib import Path
import hashlib
p=Path('transactional_maxcut_agent138.cpp');b=p.read_bytes()
assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()=='33bd691747664339a8d0ea1b65a6f6696ba95c6c'
s=b.decode()
s=s.replace('#include <immintrin.h>','#include <immintrin.h>\n#include <omp.h>\nvoid zeta16(vector<uint16_t>&v,bool inv){size_t N=v.size();for(size_t h=1;h<N;h*=2){\n #pragma omp parallel for schedule(static) if(N>=1048576)\n for(size_t i=0;i<N/2;i++){size_t b=i&(h-1),a=(i-b)*2+b;if(inv)v[a+h]-=v[a];else v[a+h]+=v[a];}}}')
s=s.replace('r=argc>1?atoi(argv[1]):9;','omp_set_num_threads(3);r=argc>1?atoi(argv[1]):9;')
old='shuffle(order.begin(),order.end(),rng);int oldgap='
new='''shuffle(order.begin(),order.end(),rng);
   int ell=n-3,k=r-1;size_t Z=size_t(1)<<ell;vector<uint16_t>za(Z),zb(Z),both(Z);M all=(1u<<ell)-1;for(M A=(1u<<k)-1;A<=all;A=nxt(A)){int j=single[A];assert(j>=0);za[A]=!frozen[j];zb[A]=!frozen[j+1];}zeta16(za,false);zeta16(zb,false);
   #pragma omp parallel for schedule(static) if(Z>=1048576)
   for(size_t t=0;t<Z;t++)both[t]=uint32_t(za[t])*zb[t];zeta16(both,true);
   int skipped=0;long long scanned=0;int oldgap='''
assert old in s;s=s.replace(old,new)
s=s.replace('M comp=items[j].comp;int st=rng()%splits.size(),bb=-1,cc=-1,bscore=INT_MAX;', 'M comp=items[j].comp,C=comp>>2;unsigned z=oldcharge==1?both[C]:unsigned(za[C])+zb[C]-both[C];assert(z<=splits.size());if(!z){skipped++;return pair<int,int>{-1,-1};}trial=min((int)splits.size(),max(trial,int(8*splits.size()/z+1)));int st=rng()%splits.size(),bb=-1,cc=-1,bscore=INT_MAX;')
s=s.replace('M u=_pdep_u32(splits[(st+q)%splits.size()],comp)', 'scanned++;M u=_pdep_u32(splits[(st+q)%splits.size()],comp)')
s=s.replace('if(!wasP&&pcharge<oldcharge&&replace(j,-1,-1,true))', 'if(!wasP&&(pcharge<oldcharge||(pcharge==oldcharge&&pass==1))&&replace(j,-1,-1,true))')
s=s.replace('assert(demand-value<=oldgap);int extra=', 'za.clear();zb.clear();both.clear();za.shrink_to_fit();zb.shrink_to_fit();both.shrink_to_fit();assert(demand-value<=oldgap);int extra=')
s=s.replace('" extra "<<extra<<" M "',' skipped "<<skipped<<" scanned "<<scanned<<" extra "<<extra<<" M "')
s=s.replace('MAXCUTROUND','ORACLEROUND').replace('VERIFIED MAXCUT','VERIFIED ORACLE').replace('maxbest','oraclebest').replace('maxcut','oraclecut')
b=s.encode();assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()=='7567605970879a8ce075ecb2523e678efb1ad85a'
Path('transactional_oracle_agent138.cpp').write_bytes(b)
