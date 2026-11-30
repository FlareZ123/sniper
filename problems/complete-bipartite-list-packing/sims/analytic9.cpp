#define main enum_main
#include "enumerate9.cpp"
#undef main
#include <bitset>
#include <set>
constexpr int FULL=(1<<D)-1,TARGET=43046721;
struct Profile {Rows a;array<int,Q> c{};array<int,D> s{};int q=0,P=0;bool common=false;Profile(Key k):a(unpack(k)){for(int i=0;i<D;i++){s[i]=__builtin_popcount(a[i]);for(unsigned x=a[i];x;x&=x-1){int j=__builtin_ctz(x);c[j]|=1<<i;q=max(q,j+1);}}for(int j=0;j<q;j++){int r=__builtin_popcount(c[j]);assert(r>=2);P+=r/2;common|=(c[j]==FULL);}assert(P<D);}};
array<bitset<1<<D>,D> absent;
void init_absent(){for(int i=0;i<D;i++)for(int m=0;m<=FULL;m++)if(!(m>>i&1))absent[i].set(m);}
// Exact distinct-leaf counting (private colours or odd shared colours).
bool onefull(const Profile&p){if(p.P!=D-1)return false;array<int,D>priv{};int64_t prod=1;for(int i=0;i<D;i++){priv[i]=D-p.s[i];assert(priv[i]>0);prod*=priv[i];}if(prod>=TARGET)return true;
 array<int,Q>odd{};int q=0;for(int j=0;j<p.q;j++)if(__builtin_popcount(p.c[j])&1)odd[q++]=p.c[j];int64_t total=prod;
 for(int j=0;j<q;j++){for(int z=odd[j];z;z&=z-1)total+=prod/priv[__builtin_ctz(z)];if(total>=TARGET)return true;}
 if(q<=1)return false;
 for(int j=0;j<q;j++)for(int k=0;k<j;k++){bitset<1<<D>b;for(int z=odd[j];z;z&=z-1)for(int w=odd[k]&~(z&-z);w;w&=w-1)b.set((z&-z)|(w&-w));for(int m=b._Find_first();m<=FULL;m=b._Find_next(m)){int i=__builtin_ctz(m),l=__builtin_ctz(m&(m-1));total+=prod/(priv[i]*priv[l]);}if(total>=TARGET)return true;}
 if(q<=2)return false;
 // All size <=2 subsets were counted above; now compute reachable masks
 // for every actual subset of odd colours, adding the larger ones once.
 array<int,1<<D> products{};products[0]=prod;for(int m=1;m<=FULL;m++)products[m]=products[m&(m-1)]/priv[__builtin_ctz(m)];
 array<bitset<1<<D>,1<<Q>reach{};reach[0].set(0);
 for(int S=1;S<(1<<q);S++){int j=__builtin_ctz(S);const auto&prev=reach[S&(S-1)];for(int z=odd[j];z;z&=z-1){int i=__builtin_ctz(z);reach[S]|=(prev&absent[i])<<(1<<i);}if(__builtin_popcount(S)>=3){for(int m=reach[S]._Find_first();m<=FULL;m=reach[S]._Find_next(m))total+=products[m];if(total>=TARGET)return true;}}
 return false;
}
// Exact parity-defect occupancy test on a padded block. Rows outside the
// block may simply be included with s_i=0. Denominator d^(D-1).
bool occupancy(const array<int,Q>&c,int q){array<int,D>s{};int U=0;for(int j=0;j<q;j++){int r=__builtin_popcount(c[j]);assert(r>=2);U+=r;for(int z=c[j];z;z&=z-1)s[__builtin_ctz(z)]++;}int64_t A=1;for(int i=0;i<D;i++){assert(s[i]<D);A*=D-s[i];}array<int64_t,D>x{};int64_t rhs=U*int64_t(TARGET)-2*(D*int64_t(TARGET)-A);for(int i=0;i<D;i++){x[i]=A/(D-s[i]);rhs+=s[i]*x[i];}assert(rhs>=0);int64_t defects=0;for(int j=0;j<q;j++){int64_t sum=0,mx=0;for(int z=c[j];z;z&=z-1){int i=__builtin_ctz(z);sum+=x[i];mx=max(mx,x[i]);}defects+=max(int64_t(0),(__builtin_popcount(c[j])&1)?int64_t(TARGET)-sum:2*mx-sum);}return defects<=rhs;}
// Block decomposition. Only shared-colour edges are needed; omitted
// private leaves are trivial blocks. For no-common profiles, independently
// accepted padded blocks glue via the whole-row theorem.
struct BlockResult{bool cactus=true,all=true;vector<Key>bad;};
BlockResult blocks(const Profile&p,bool collect=false){BlockResult out;array<array<int,24>,D+Q> adj{};array<int,D+Q>degree{};array<int,24>eu{},ev{};int ne=0;for(int j=0;j<p.q;j++)for(int z=p.c[j];z;z&=z-1){int i=__builtin_ctz(z);eu[ne]=i;ev[ne]=D+j;adj[i][degree[i]++]=ne;adj[D+j][degree[D+j]++]=ne;ne++;}assert(ne<=24);array<int,D+Q>disc{},low{};array<int,24>stack{};int sp=0,tick=0;
 auto block=[&](int stop){array<int,Q>cols{};int er=0,rc=0,cc=0;for(;;){assert(sp);int e=stack[--sp];int u=eu[e],v=ev[e]-D;cols[v]|=1<<u;rc|=1<<u;cc|=1<<v;er++;if(e==stop)break;}if(er==1)return;int n=__builtin_popcount(rc),q=__builtin_popcount(cc);if(er==n+q)return;out.cactus=false;
  if(er==n*q)return;array<int,Q>local{};int j=0;for(int z=cc;z;z&=z-1){local[j++]=cols[__builtin_ctz(z)];}assert(j==q);if(occupancy(local,q))return;
  out.all=false;if(collect){Rows a{};for(int j=0;j<q;j++)for(int z=local[j];z;z&=z-1)a[__builtin_ctz(z)]|=1<<j;out.bad.push_back(canon(a,q));}
 };
 auto dfs=[&](auto&&self,int u,int pe)->void{disc[u]=low[u]=++tick;for(int k=0;k<degree[u];k++){int e=adj[u][k];if(e==pe)continue;int v=eu[e]^ev[e]^u;if(!disc[v]){stack[sp++]=e;self(self,v,e);low[u]=min(low[u],low[v]);if(low[v]>=disc[u])block(e);}else if(disc[v]<disc[u]){stack[sp++]=e;low[u]=min(low[u],disc[v]);}}};for(int u=0;u<D+p.q;u++)if(!disc[u])dfs(dfs,u,-1);assert(!sp);return out;
}
int classify(Key k){Profile p(k);if(onefull(p))return 1;if(occupancy(p.c,p.q))return 2;auto b=blocks(p);if(b.cactus)return 3;if(!p.common&&b.all)return 4;return 0;}

#ifndef ANALYTIC9_NO_MAIN
int main(int argc,char**argv){init_choose();init_absent();int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):Q;vector<Key>allbad,allblocks,allcommon;uint64_t total[5]{};
 for(int q=start;q<=end;q++){auto begin=chrono::steady_clock::now();auto keys=load(q);int th=omp_get_max_threads();vector<vector<Key>>bad(th),badblocks(th),common(th);vector<array<uint64_t,5>>ct(th);
#pragma omp parallel for schedule(dynamic,1024)
 for(size_t i=0;i<keys.size();i++){int t=omp_get_thread_num(),r=classify(keys[i]);ct[t][r]++;if(!r){bad[t].push_back(keys[i]);Profile p(keys[i]);if(p.common)common[t].push_back(keys[i]);else{auto b=blocks(p,true);assert(!b.all);badblocks[t].insert(badblocks[t].end(),b.bad.begin(),b.bad.end());}}}
 uint64_t count[5]{};for(auto&a:ct)for(int j=0;j<5;j++)count[j]+=a[j];for(int j=0;j<5;j++)total[j]+=count[j];for(auto&v:bad)allbad.insert(allbad.end(),v.begin(),v.end());for(auto&v:badblocks)allblocks.insert(allblocks.end(),v.begin(),v.end());for(auto&v:common)allcommon.insert(allcommon.end(),v.begin(),v.end());cerr<<"q="<<q<<" profiles="<<keys.size()<<" onefull="<<count[1]<<" occupancy="<<count[2]<<" cactus="<<count[3]<<" blocks="<<count[4]<<" bad="<<count[0]<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";}
 uniq(allbad);uniq(allblocks);uniq(allcommon);assert(allbad.size()==total[0]);auto write=[&](const vector<Key>&v,const char*name){ofstream f(workdir()+"/"+name,ios::binary);uint64_t n=v.size();f.write((char*)&n,8);f.write((char*)v.data(),8*n);assert(f.good());};write(allbad,"bad.bin");write(allblocks,"badblocks.bin");write(allcommon,"badcommon.bin");cerr<<"total profiles="<<accumulate(total,total+5,uint64_t(0))<<" onefull="<<total[1]<<" occupancy="<<total[2]<<" cactus="<<total[3]<<" blocks="<<total[4]<<" bad="<<total[0]<<" unique badblocks="<<allblocks.size()<<" common="<<allcommon.size()<<"\n";
 return 0;
}

#endif
