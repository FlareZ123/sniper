"""Adapt the exact n=16 sparse implementation for the four dense primes.
Run in this directory; generated files are intentionally untracked.
"""
from pathlib import Path
import runpy,re
runpy.run_path("../ouyang-sixteen/make16.py")
old=Path("../ouyang-fourteen")
# At p=67 there are 33 possible unsigned classes. Widen every class-indexed
# 32-slot array (including suffix sentinel slots), and the adjacency mask.
s=(old/"threshold24.hpp").read_text().replace("[32]","[64]")
Path("threshold-dense.hpp").write_text(s)
s=Path("hist16-prefix.cpp").read_text().replace("[32]","[64]").replace("../ouyang-fourteen/threshold24.hpp","threshold-dense.hpp")
assert 'rec(1,T,argc>=8?atoi(argv[7]):N-1,0)' in s
# Output every surviving histogram's largest multiplicity, separately from
# the existing exact stage counts, for a more precise shape-domain ledger.
s=s.replace("int minw;","int minw; unsigned long long byMax[16];")
s=s.replace("minw=min(minw,w[1]);","minw=min(minw,w[1]);++byMax[w[1]];")
s=s.replace("minw=N;rec(","minw=N;fill(byMax,byMax+16,0);rec(")
s=s.replace("<<prefixReject<<'\\n'<<flush;","<<prefixReject;for(int j=1;j<N;j++)if(byMax[j])cout<<','<<j<<':'<<byMax[j];cout<<'\\n'<<flush;")
assert s.count("++byMax[w[1]]")==1 and s.count("fill(byMax,byMax+16,0)")==1 and s.count("if(byMax[j])")==1
Path("scalar.cpp").write_text(s)
s=(old/"shape24.hpp").read_text().replace("[32]","[64]").replace("uint32_t","uint64_t").replace("1u<<","1ull<<").replace("__builtin_popcount(nb[i])","__builtin_popcountll(nb[i])").replace("__builtin_ctz(q)","__builtin_ctzll(q)").replace("assert(r<=23)","assert(r<=33)")
# Actual disjoint bipartite parallelogram edges consume separate slacks.
a=s.index(" for(int m=N;m<=2*N-4;m++)if(live")
s=s[:a]+"int match[64];fill(match,match+64,-1);int mat=0;\n function<bool(int,uint64_t&)> aug=[&](int i,uint64_t&seen){uint64_t q=nb[i]&~seen;while(q){int j=__builtin_ctzll(q);q&=q-1;if(seen>>j&1)continue;seen|=1ull<<j;if(match[j]<0||aug(match[j],seen)){match[j]=i;return true;}}return false;};\n for(int i=0;i<r;i++){uint64_t seen=0;mat+=aug(i,seen);}\n "+s[a:]
s=s.replace("if(KA<0||KX<0||!env24","if(KA<0||KX<0||KA+KX<H*mat||!env24")
assert s.count("KA+KX<H*mat")==1
Path("shape-dense.hpp").write_text(s)
s=Path("runs16.cpp").read_text().replace("../ouyang-fourteen/shape24.hpp","shape-dense.hpp")
s=s.replace("p>=71&&p<257&&wtarget>=6&&wtarget<=15&&rcap==22","p>=53&&p<=67&&wtarget>=1&&wtarget<=15&&rcap>=15&&rcap<=p/2")
assert "rcap<=p/2" in s
# Restrict only using an exact scalar ledger. Each row represents ALL
# histograms with that (r,wmax,m) or a deliberately conservative superset.
s=s.replace("int mMask;","int mMask,allowed[64];")
s=s.replace("int live=mMask;if(p>=113&&rectifies(cnt))return;","int live=mMask&allowed[r];")
s=s.replace("prep();mMask=liveSizes();part(0,N,N);","prep();mMask=liveSizes();int rr,mm;while(cin>>rr>>mm){assert(rr>=15&&rr<=rcap&&mm>0);allowed[rr]|=mm;}part(0,N,N);")
assert "mMask&allowed[r]" in s and "while(cin>>rr>>mm)" in s
# New exact pruning: a partial union of runs cannot lose a pair or a
# difference class when further runs are inserted. Reject an overfull
# unsigned class immediately, not only at complete configurations.
s=s.replace("int p,rcap,wtarget,k,L[N],starts[N],b[N],inv[P];","int p,rcap,wtarget,k,L[N],starts[N],b[N],inv[P],partialCnt[P],placed[N],nPlaced;")
a=s.index("void dfs(");z=s.index("void part(",a)
s=s[:a]+'''void dfs(int i,Mask mask){
 nodes[i]++;if(i==k){assert(nPlaced==N);leaf(mask);return;}
 int a=(L[i]==L[i-1]?starts[i-1]+1:L[0]+1),end=p-L[i]-1;
 for(int s=a;s<=end;s++){tries[i]++;Mask z=mask;bool ok=true;
  for(int j=0;j<i;j++){int d=s-starts[j];if(d<0)d+=p;Mask add=support[L[j]][L[i]][d];if(!add){ok=false;break;}z|=add;if(pc(z)>rcap){ok=false;break;}}
  if(!ok)continue;
  int old=nPlaced,changed[N*N],nc=0;
  for(int u=0;u<L[i]&&ok;u++){
   int v=s+u;for(int j=0;j<nPlaced;j++){int d=cls(v-placed[j]);assert(d);changed[nc++]=d;if(++partialCnt[d]>wtarget){ok=false;break;}}
   placed[nPlaced++]=v;
  }
  if(ok){starts[i]=s;dfs(i+1,z);}
  while(nc) --partialCnt[changed[--nc]];nPlaced=old;
 }
}
''' + s[z:]
s=s.replace("starts[0]=0;dfs(1,","starts[0]=0;nPlaced=L[0];fill(partialCnt,partialCnt+P,0);for(int u=0;u<nPlaced;u++){placed[u]=u;for(int v=0;v<u;v++)++partialCnt[u-v];}dfs(1,")
assert s.count("partialCnt[u-v]")==1
Path("runs-dense.cpp").write_text(s)
