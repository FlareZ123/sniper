"""Generate the all-unit-count census from mus5_all_binary.cpp.

Usage: python3 sims/make_mus5_units.py > /tmp/mus5_units.cpp
The generated file was the exact source used in the full census.
"""
from pathlib import Path
p=Path(__file__).with_name('mus5_all_binary.cpp')
s=p.read_text().replace('int p5[NP]','int K=19,R=1; int p5[NP]').replace('if(s!=20)continue;','if(s!=K)continue;').replace('assert(raw==137846528820ull);','')
insert=r'''
struct UnitSearch{
 uint16_t adj[10],paircount[10][10];int single[10],root,cycles;uint64_t nodes=0;
 void paths(int t,unsigned used){
  nodes++;
  for(unsigned a=adj[t];a;a&=a-1){int v=__builtin_ctz(a);unsigned b=1u<<v;
   if(used&(b^0u))continue;
   if(used&(1u<<(v^1))){cycles++;continue;}
   paircount[root][v^1]++;
   paths(v,used|b);
  }
 }
 int score(V F,int bin,int r,int &umask){
  memset(adj,0,sizeof(adj));memset(paircount,0,sizeof(paircount));
  for(V m=F;m;m&=m-1){int i=__builtin_ctzll(m),k=i/4,b=i%4;int u=2*pairs[k][0]+(b>>1),v=2*pairs[k][1]+(b&1); // literals indexed by falsifying truth value
   adj[u^1]|=1u<<v;adj[v^1]|=1u<<u;
  }
  for(root=0;root<10;root++){cycles=0;paircount[root][root^1]=1;paths(root,1u<<root);assert(cycles%2==0);single[root]=cycles/2;}
  int best=-1;
  if(r==1){for(int i=0;i<10;i++)if(single[i]>best){best=single[i];umask=1<<i;}return bin+best;}
  for(int i=0;i<10;i++)for(int j=0;j<i;j++)assert(paircount[i][j]==paircount[j][i]);
  if(r==2){for(int i=0;i<10;i++)for(int j=0;j<i;j++){int x=single[i]+single[j]+paircount[i][j];if(x>best){best=x;umask=(1<<i)|(1<<j);}}return bin+best;}
  // exact enumeration of unit sets; only C(10,r) candidates, 252 at worst
  for(unsigned m=(1u<<r)-1;m<1024;){int x=0;for(unsigned a=m;a;a&=a-1){int i=__builtin_ctz(a);x+=single[i];for(unsigned b=a&(a-1);b;b&=b-1)x+=paircount[i][__builtin_ctz(b)];}if(x>best){best=x;umask=m;}
   unsigned c=m&-m,d=m+c;m=(((d^m)>>2)/c)|d;
  }
  return bin+best;
 }
};
'''
s=s.replace('struct Result{',insert+'\nstruct Result{').replace('int best;V witness;','int best;V witness;int unit;uint64_t unodes;')
s=s.replace('V bestmask=0;Search S;','V bestmask=0;int bestunit=0;Search S;UnitSearch US;').replace('int v=S.score(F);if(v>mx){mx=v;ext=n;bestmask=F;}else if(v==mx){ext+=n;bestmask=min(bestmask,F);}','int unit=0,v=US.score(F,S.score(F),R,unit);if(v>mx){mx=v;ext=n;bestmask=F;bestunit=unit;}else if(v==mx){ext+=n;if(F<bestmask){bestmask=F;bestunit=unit;}}').replace('mx,bestmask};','mx,bestmask,bestunit,US.nodes};')
s=s.replace('init();uint64_t raw=0;','if(argc<2){cerr<<"usage r [start end]\\n";return 1;}R=atoi(argv[1]);assert(1<=R&&R<=10);K=20-R;init();uint64_t raw=0;').replace('if(argc==2&&string(argv[1])=="list")','if(argc==3&&string(argv[2])=="list")').replace('int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):patterns.size();','int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):patterns.size();').replace('int best=-1;V witness=0;','int best=-1,unit=0;V witness=0;uint64_t unodes=0;').replace('nodes+=r.nodes;','nodes+=r.nodes;unodes+=r.unodes;').replace('witness=r.witness;}else if(r.best==best){ext+=r.ext*P.orbit;witness=min(witness,r.witness);}','witness=r.witness;unit=r.unit;}else if(r.best==best){ext+=r.ext*P.orbit;if(r.witness<witness){witness=r.witness;unit=r.unit;}}').replace('<<r.nodes<<"\\n"','<<r.nodes<<" " <<r.unit<<" "<<r.unodes<<"\\n"').replace('<<" nodes "<<nodes<<" secs "','<<" unit "<<unit<<" nodes "<<nodes<<" unodes "<<unodes<<" secs "')
# Preserve exact original formatting, including the absence of a space in the row output.
s=s.replace('<<r.nodes<<" " <<r.unit','<<r.nodes<<" "<<r.unit')
print(s,end='')
