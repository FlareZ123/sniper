#define main graded_main
#include "graded_enum27_agent4.cpp"
#undef main
namespace Outward {
constexpr int R2MAX=12, R2DEG=25;
struct Rank2Sig { array<uint32_t,R2MAX> a{}; };
vector<Rank2Sig> rank2_cache;
vector<unsigned char> rank2_done;
vector<int> rank2_mass_cache;
vector<unsigned char> rank2_mass_done;
uint64_t rank2_rejected=0;
const uint32_t R2MASK=(1u<<(R2DEG+1))-1u;
int rank2_mass(int id){
 if(rank2_mass_cache.size()<nodes.size()){
  rank2_mass_cache.resize(nodes.size());
  rank2_mass_done.resize(nodes.size());
 }
 if(rank2_mass_done[id]) return rank2_mass_cache[id];
 int z=nodes[id].weight;
 for(int c:nodes[id].children) z+=rank2_mass(c/2);
 rank2_mass_done[id]=1;
 return rank2_mass_cache[id]=z;
}
const Rank2Sig& rank2_sig(int id){
 if(rank2_cache.size()<nodes.size()){
  rank2_cache.resize(nodes.size());
  rank2_done.resize(nodes.size());
 }
 if(rank2_done[id]) return rank2_cache[id];
 const auto& n=nodes[id];
 Rank2Sig s;
 for(int r=1;r<=R2MAX;r++){
  uint32_t v=(r*n.weight<=R2DEG)?(1u<<(r*n.weight)):0;
  for(int c:n.children){
   assert(c%2==1);
   const auto& t=rank2_sig(c/2);
   for(int j=1;j<=r;j++){
    int sh=(r-j)*n.weight;
    if(sh<=R2DEG) v ^= (t.a[j-1]<<sh)&R2MASK;
   }
  }
  s.a[r-1]=v&R2MASK;
 }
 rank2_done[id]=1;
 return rank2_cache[id]=s;
}
uint32_t rank2_mul(uint32_t a,uint32_t b,int K){
 uint64_t z=0;
 while(a){int j=__builtin_ctz(a);z^=(uint64_t)b<<j;a&=a-1;}
 return (uint32_t)(z&((1u<<(K+1))-1u));
}
uint32_t rank2_obstruction(int id){
 const auto& root=nodes[id];
 int mx=0;
 for(int c:root.children) mx=max(mx,rank2_mass(c/2));
 int K=M-mx-1, RR=K/2;
 uint32_t z=0;
 for(int i=0;i<(int)root.children.size();i++){
  const auto& a=rank2_sig(root.children[i]/2);
  for(int j=i+1;j<(int)root.children.size();j++){
   const auto& b=rank2_sig(root.children[j]/2);
   for(int r=0;r<RR;r++) z ^= rank2_mul(a.a[r],b.a[r],K);
  }
 }
 return z;
}

constexpr int SL=8;
Profile sub[M+1], roots[M+1][M];
using Counts=array<uint64_t,SL+1>;
using CountProfile=array<Counts,Q>;
CountProfile cs[M+1], cr[M+1][M];
constexpr uint64_t INF=1000000000000000000ULL;
void add(uint64_t &a,uint64_t b,uint64_t c){__uint128_t x=(__uint128_t)b*c+a;a=(x>=INF?INF:uint64_t(x));}
void addcount(Counts &dest,int slack,const Counts&a,const Counts&b){if(slack<0||slack>SL)return;for(int i=0;i+slack<=SL;i++)if(a[i])for(int j=0;i+j+slack<=SL;j++)if(b[j])add(dest[i+j+slack],a[i],b[j]);}
void maxdp(){
 for(int w=1;w<=M;w++){
  sub[w]=base(w,0);for(int u=1;u<w;u++)combine(sub[w],sub[w-u],sub[u],1,cut_cost(u,1));
  for(int k=0;k<M;k++)roots[w][k].fill(NEG);roots[w][0]=base(w,0);
  for(int u=1;u<w;u++)for(int k=1;k<w;k++)combine(roots[w][k],roots[w-u][k-1],sub[u],1,cut_cost(u,1));
 }
}
void countmerge(CountProfile &dest,const Profile& d,const Profile&p,const Profile&q,const CountProfile& pc,const CountProfile& qc,int cost){
 for(int x=0;x<Q;x++)if(p[x]>NEG)for(int y=0;y<Q;y++)if(q[y]>NEG){int val=p[x]+q[y]-cost;for(auto t:tr[1][x][y])addcount(dest[t.state],d[t.state]-val-t.reward,pc[x],qc[y]);}
}
void countdp(){
 for(int w=1;w<=M;w++){
  auto b=base(w,0);for(int i=0;i<Q;i++)if(b[i]==0){int s=sub[w][i];if(s<=SL)cs[w][i][s]++;cr[w][0][i][0]++;}
  for(int u=1;u<w;u++)countmerge(cs[w],sub[w],sub[w-u],sub[u],cs[w-u],cs[u],cut_cost(u,1));
  for(int u=1;u<w;u++)for(int k=1;k<w;k++)countmerge(cr[w][k],roots[w][k],roots[w-u][k-1],sub[u],cr[w-u][k-1],cs[u],cut_cost(u,1));
 }
}
using Memo=unordered_map<uint64_t,unique_ptr<vector<int>>>;
Memo memo;
uint64_t querykey(int w,int k,int s,int slack){return (((uint64_t(w)*(M+1)+k+1)*Q+s)*(SL+1)+slack);}
const Profile& prof(int w,int k){return k<0?sub[w]:roots[w][k];}
const CountProfile& cprof(int w,int k){return k<0?cs[w]:cr[w][k];}
const vector<int>& enumerate(int w,int k,int s,int slack){
 assert(0<=slack&&slack<=SL&&cprof(w,k)[s][slack]);
 uint64_t key=querykey(w,k,s,slack);auto it=memo.find(key);if(it!=memo.end())return *it->second;
 int target=prof(w,k)[s]-slack;unordered_set<int> found;
 if(k<=0&&target==0&&base(w,0)[s]==0)found.insert(leaf(w));
 if(k!=0)for(int u=1;u<w;u++){
  int cost=cut_cost(u,1),pk=k<0?-1:k-1;
  auto& b=prof(u,-1);auto& bc=cprof(u,-1);
  auto& p=prof(w-u,pk);auto& pc=cprof(w-u,pk);
  for(auto r:rev[1][s]){
   int x=r.x,y=r.y;if(p[x]<=NEG||b[y]<=NEG)continue;
   int diff=p[x]+b[y]-cost+r.reward-target;
   if(diff<0||diff>SL)continue;
   for(int i=0;i<=diff;i++)if(pc[x][i]&&bc[y][diff-i]){
    const auto& left=enumerate(w-u,pk,x,i);
    const auto& right=enumerate(u,-1,y,diff-i);
    for(int l:left)for(int r:right)if(nodes[l].children.empty()||nodes[l].children.back()<=2*r+1){int id=append(l,r,1);if(w==M&&k==7&&rank2_obstruction(id)!=0)rank2_rejected++;else found.insert(id);}
   }
  }
 }
 assert(!found.empty() || (w==M&&k==7));
 auto p=make_unique<vector<int>>(found.begin(),found.end());auto& ref=*p;memo.emplace(key,move(p));return ref;
}
void check_outward(int id){for(int c:nodes[id].children){assert(c%2==1);check_outward(c/2);}}
int run(int argc,char**argv){prepare();reverse_transitions();auto start=chrono::steady_clock::now();maxdp();countdp();int select=argc>1?atoi(argv[1]):0;
 Evaluator e1(makefield(1999979,173476)),e2(makefield(2000003,193377));
 uint64_t total_deriv=0,total_trees=0,total_zeros=0;int checksum=0;
 for(int k=3;k<M;k+=2){
  int mx=close_root(roots[M][k]);assert(mx<=27+SL);uint64_t num=0;for(int x=0;x<Q;x++){int rr=root_reward(x);if(rr<=NEG)continue;int v=roots[M][k][x]+rr;for(int s=0;s<=SL&&v-s>=27;s++)add(num,cr[M][k][x][s],1);}
  cout<<"degree "<<k<<" max excess "<<mx-9<<" witness derivations "<<num<<endl;
  if(select==-1||(select&&select!=k)||!num)continue;
  unordered_set<int> candidates;
  for(int x=0;x<Q;x++){int rr=root_reward(x);if(rr<=NEG)continue;int v=roots[M][k][x]+rr;for(int s=0;s<=SL&&v-s>=27;s++)if(cr[M][k][x][s]){cout<<"query "<<x<<" slack "<<s<<" count "<<cr[M][k][x][s]<<endl;const auto& ids=enumerate(M,k,x,s);candidates.insert(ids.begin(),ids.end());cout<<"partial candidates "<<candidates.size()<<" nodes "<<nodes.size()<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
  uint64_t zeros=0;for(int id:candidates){assert(nodes[id].children.size()==k);check_outward(id);assert(fixed_excess(id)>=18);int a=e1.evaluate(id);checksum=(checksum+a)%e1.f.p;if(!a){zeros++;int b=e2.evaluate(id);if(!b){cerr<<"DOUBLE ZERO "<<show(id)<<endl;return 1;}}}
  cout<<"PASS degree "<<k<<" rooted candidates "<<candidates.size()<<" field1 zeros "<<zeros<<" double zero 0 checksum "<<checksum<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  add(total_deriv,num,1);total_trees+=candidates.size();total_zeros+=zeros;
 }
 cout<<"PASS selected outward degree "<<select<<" witness derivations "<<total_deriv<<" rooted candidates "<<total_trees<<" rank2 rejected derivations "<<rank2_rejected<<" field1 zeros "<<total_zeros<<" double zero 0 checksum "<<checksum<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 return 0;
}
}
int main(int argc,char**argv){return Outward::run(argc,argv);}
