#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint32_t;
inline int pc(Mask x){return __builtin_popcount(x);}
inline int ctz(Mask x){return __builtin_ctz(x);}
using Pattern=vector<Mask>; // canonical rows, smaller side first
Pattern transpose(const Pattern& a,int q){Pattern b(q);for(int i=0;i<int(a.size());i++)for(Mask v=a[i];v;v&=v-1)b[ctz(v)]|=1u<<i;return b;}
Pattern canonical_one(Pattern a,int q){
 int p=a.size();sort(a.begin(),a.end(),[](Mask x,Mask y){return pc(x)>pc(y);});
 vector<int> perm(p);iota(perm.begin(),perm.end(),0);Pattern best(q,~0u);
 // Sort all row degrees descending; permute only within equal degree classes.
 auto rec=[&](auto&& self,int start)->void{
   if(start==p){Pattern cols(q);for(int i=0;i<p;i++)for(Mask v=a[perm[i]];v;v&=v-1)cols[ctz(v)]|=1u<<i;sort(cols.begin(),cols.end());best=min(best,cols);return;}
   int end=start+1;while(end<p&&pc(a[end])==pc(a[start]))end++;
   do{self(self,end);}while(next_permutation(perm.begin()+start,perm.begin()+end));
 };
 rec(rec,0);return transpose(best,p);
}
Pattern canonical(Pattern a,int q){int p=a.size();if(p>q){a=transpose(a,q);swap(p,q);}Pattern b=canonical_one(a,q);if(p==q)b=min(b,canonical_one(transpose(a,q),p));return b;}
struct Clause{Mask pos,neg;};
struct Check {
 int p,q,m,idx; Mask all; Pattern a; array<Mask,28> rm{},cm{},adj{};array<array<int,28>,28> cell{};
 vector<pair<int,int>> E; vector<Clause> clauses;
 vector<Mask> F; array<vector<Mask>,28> cand;
 uint64_t nodes=0,contrad=0,colorok=0,mergeok=0,matchok=0,forestok=0,forestfail=0,forestnodes=0,leaves=0;
 bool impossible=false,forestbuilt=false;
 Check(Pattern aa,int qq,int ii):p(aa.size()),q(qq),idx(ii),a(aa){
   for(auto& row:cell)row.fill(-1);
   for(int i=0;i<p;i++)for(Mask v=a[i];v;v&=v-1){int j=ctz(v),k=E.size();cell[i][j]=k;E.emplace_back(i,j);rm[i]|=1u<<k;cm[j]|=1u<<k;}
   m=E.size();assert(m<=27);all=(1u<<m)-1;
   for(int x=0;x<m;x++)for(int y=0;y<x;y++){auto [i,j]=E[x];auto [k,l]=E[y];if(i!=k&&j!=l&&(cell[i][l]>=0||cell[k][j]>=0)){adj[x]|=1u<<y;adj[y]|=1u<<x;}}
   if(p==7){for(int i=0;i<p;i++)clauses.push_back({rm[i],0});for(int i=0;i<p;i++)for(int j=0;j<i;j++)pair_clauses(true,i,j);}
   if(q==7){for(int i=0;i<q;i++)clauses.push_back({cm[i],0});for(int i=0;i<q;i++)for(int j=0;j<i;j++)pair_clauses(false,i,j);}
 }
 void pair_clauses(bool row,int i,int j){
   vector<Mask> pairs;Mask u=0;
   for(int k=0;k<(row?q:p);k++){int x=row?cell[i][k]:cell[k][i],y=row?cell[j][k]:cell[k][j];if(x>=0&&y>=0){Mask b=(1u<<x)|(1u<<y);pairs.push_back(b);u|=b;}}
   if(!u){impossible=true;return;}
   // Forbid all common cells zero, and each pattern with exactly one common column/row both positive, all others zero.
   // Exactly these are the supports on which the two lines can be merged into a zero-free induced forest.
   clauses.push_back({u,0});for(Mask b:pairs)clauses.push_back({u^b,b});
 }
 bool color_rec(Mask U,int used,array<int,28>& forb){
   if(!U)return true;int best=-1,bs=-1,bd=-1;
   for(Mask V=U;V;V&=V-1){int i=ctz(V),s=pc(forb[i]),d=pc(adj[i]&U);if(s>bs||(s==bs&&d>bd)){best=i;bs=s;bd=d;}}
   if(bs>=6)return false;U^=1u<<best;Mask al=((1u<<min(used+1,6))-1)&~Mask(forb[best]);
   while(al){Mask b=al&-al;al-=b;Mask changed=0;for(Mask V=adj[best]&U;V;V&=V-1){int i=ctz(V);if(!(forb[i]&b)){forb[i]|=b;changed|=1u<<i;}}
     if(color_rec(U,max(used,ctz(b)+1),forb))return true;
     for(Mask V=changed;V;V&=V-1)forb[ctz(V)]^=b;
   }return false;
 }
 bool color(Mask U){array<int,28> forb{};return color_rec(U,0,forb);}
 bool augment(int i,Mask P,Mask& seen,array<int,28>& mate){for(Mask V=rm[i]&P;V;V&=V-1){int j=E[ctz(V)].second;if(seen>>j&1)continue;seen|=1u<<j;if(mate[j]<0||augment(mate[j],P,seen,mate)){mate[j]=i;return true;}}return false;}
 bool matching7(Mask P){array<int,28> mate;mate.fill(-1);int k=0;for(int i=0;i<p;i++){Mask seen=0;if(augment(i,P,seen,mate)&&++k>=7)return true;}return false;}
 // Guaranteed mergeability for every completion of a partial support assignment.
 bool pair_merge(bool row,int i,int j,Mask P,Mask Z){int both=0;for(int k=0;k<(row?q:p);k++){
   int x=row?cell[i][k]:cell[k][i],y=row?cell[j][k]:cell[k][j];if(x<0||y<0)continue;Mask b=(1u<<x)|(1u<<y);
   if((Z&b)==b)continue;if((P&b)==b&&++both<=1)continue;return false;
 }return true;}
 bool matchpairs(Mask U,const Mask* adj,int s){if(s<=0)return true;if(pc(U)<2*s)return false;int i=ctz(U);U^=1u<<i;for(Mask v=U&adj[i];v;v&=v-1)if(matchpairs(U^(v&-v),adj,s-1))return true;return matchpairs(U,adj,s);}
 bool merge_side(bool row,Mask P,Mask Z){int n=row?p:q;const auto& masks=row?rm:cm;Mask A=0;for(int i=0;i<n;i++)if(masks[i]&~Z)A|=1u<<i;int s=pc(A)-6;if(s<=0)return true;
   // The p=7/q=7 cases are handled also by CNF, but this test is safe for partial supports of all sizes.
   array<Mask,28> ad{};for(Mask v=A;v;v&=v-1){int i=ctz(v);for(Mask u=v&(v-1);u;u&=u-1){int j=ctz(u);if(pair_merge(row,i,j,P,Z)){ad[i]|=1u<<j;ad[j]|=1u<<i;}}}
   return matchpairs(A,ad.data(),s);
 }
 bool acyclic(Mask f){array<int,56> par; iota(par.begin(),par.end(),0);auto root=[&](int i){while(i!=par[i])i=par[i];return i;};for(Mask v=f;v;v&=v-1){auto [i,j]=E[ctz(v)];int x=root(i),y=root(j+p);if(x==y)return false;par[x]=y;}return true;}
 void build_forest(){if(forestbuilt)return;forestbuilt=true;assert(p+q<=24);
   vector<Mask> R(1u<<p),C(1u<<q);for(Mask v=1;v<R.size();v++)R[v]=R[v&(v-1)]|rm[ctz(v)];for(Mask v=1;v<C.size();v++)C[v]=C[v&(v-1)]|cm[ctz(v)];
   // Deduplicate masks without allocating 2^m bytes per pattern.
   vector<Mask> allF;for(Mask r=1;r<R.size();r++)for(Mask c=1;c<C.size();c++){Mask f=R[r]&C[c];if(f&&acyclic(f))allF.push_back(f);}
   sort(allF.begin(),allF.end());allF.erase(unique(allF.begin(),allF.end()),allF.end());F.swap(allF);
   sort(F.begin(),F.end(),[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});for(Mask f:F)for(Mask v=f;v;v&=v-1)cand[ctz(v)].push_back(f);
 }
 bool cover(Mask U,Mask P,int left){forestnodes++;if(!U)return true;if(!left)return false;
   if(left==1){for(Mask f:cand[ctz(U)])if(!(f&~P)&&!(U&~f))return true;return false;}
   int best=-1,nmin=1000000000;for(Mask v=U;v;v&=v-1){int k=ctz(v),n=0;for(Mask f:cand[k])if(!(f&~P))n++;if(n<nmin){nmin=n;best=k;}}
   vector<Mask> choices;for(Mask f:cand[best])if(!(f&~P))choices.push_back(f&U);
   sort(choices.begin(),choices.end(),[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});choices.erase(unique(choices.begin(),choices.end()),choices.end());
   // If a choice is contained in an earlier choice, covering the larger one is never worse.
   vector<Mask> maxchoices;for(Mask f:choices){bool dominated=false;for(Mask g:maxchoices)if(!(f&~g)){dominated=true;break;}if(!dominated)maxchoices.push_back(f);}
   for(Mask f:maxchoices)if(cover(U&~f,P,left-1))return true;return false;
 }
 void support(Mask P){leaves++;if(!matching7(P)){matchok++;return;}if(merge_side(true,P,all^P)||merge_side(false,P,all^P)){mergeok++;return;}if(color(P)){colorok++;return;}build_forest();if(cover(P,P,6)){forestok++;return;}forestfail++;printf("FAIL %d %u\n",idx,P);fflush(stdout);}
 void rec(Mask P,Mask Z,int depth,bool known_bad=false){
   nodes++;bool change=true;while(change){change=false;Mask U=all&~(P|Z);for(auto c:clauses){if((c.pos&P)||(c.neg&Z))continue;Mask v=U&(c.pos|c.neg);if(!v){contrad++;return;}if(!(v&(v-1))){if(c.pos&v)P|=v;else Z|=v;change=true;U^=v;}}}
   Mask U=all&~(P|Z);if(!U){support(P);return;}
   // A coloring on all possibly positive observations works for every sub-support, because conflicts use the full observed pattern.
   // These optional tests only prune by explicit sufficient conditions.
   if(depth%3==0){if(!matching7(all^Z)){matchok++;return;}if(merge_side(true,P,Z)||merge_side(false,P,Z)){mergeok++;return;}
     if(!known_bad){if(color(all^Z)){colorok++;return;}if(pc(P)>=7&&!color(P))known_bad=true;}
   }
   array<int,28> weight{};for(auto c:clauses)if(!(c.pos&P)&&!(c.neg&Z)){Mask v=U&(c.pos|c.neg);int w=32/pc(v);for(;v;v&=v-1)weight[ctz(v)]+=w;}
   int k=-1,bs=-1;for(Mask v=U;v;v&=v-1){int x=ctz(v),w=64*weight[x]+pc(adj[x]&(all^Z));if(w>bs){bs=w;k=x;}}
   assert(k>=0);Mask b=1u<<k;rec(P,Z|b,depth+1,known_bad);rec(P|b,Z,depth+1,known_bad);
 }
 void run(){if(!impossible)rec(0,0,0);printf("SUPPORT %d %d %d %d %llu %llu %llu %llu %llu %llu %llu %llu %llu %zu\n",idx,p,q,m,(unsigned long long)nodes,(unsigned long long)contrad,(unsigned long long)colorok,(unsigned long long)mergeok,(unsigned long long)matchok,(unsigned long long)leaves,(unsigned long long)forestok,(unsigned long long)forestfail,(unsigned long long)forestnodes,F.size());fflush(stdout);}
};
int main(int argc,char**argv){if(argc<2){fprintf(stderr,"usage: support [files ...] ; environment ONLY_CLASS, SHARD, SHARDS\n");return 2;}map<pair<int,Pattern>,int> classes;int total=0;
 for(int fi=1;fi<argc;fi++){ifstream in(argv[fi]);assert(in);string line;while(getline(in,line)){
   if(line.rfind("BAD ",0)!=0)continue;istringstream ss(line);string k;int p,q,m;ss>>k>>p>>q>>m;Pattern a(p);for(auto& r:a)ss>>r;assert(ss&&p>=7&&q>=7&&m<=27);assert(accumulate(a.begin(),a.end(),0,[](int s,Mask r){return s+pc(r);})==m);
   Pattern c=canonical(a,q);classes[{max(p,q),c}]++;total++;
 }}
 printf("TOTAL %d %zu\n",total,classes.size());fflush(stdout);int idx=0;int only=getenv("ONLY_CLASS")?atoi(getenv("ONLY_CLASS")):-1,shard=getenv("SHARD")?atoi(getenv("SHARD")):0,shards=getenv("SHARDS")?atoi(getenv("SHARDS")):1;
 for(auto& [key,n]:classes){int q=key.first;auto& a=key.second;if((only<0||only==idx)&&idx%shards==shard){printf("CLASS %d %zu %d %d",idx,a.size(),q,n);for(auto r:a)printf(" %u",r);puts("");fflush(stdout);Check c(a,q,idx);c.run();}idx++;}
}
