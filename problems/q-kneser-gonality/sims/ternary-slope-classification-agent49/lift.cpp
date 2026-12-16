// Exact lift of nonzero high-degree slope parts: GF_3 linear elimination
// and complete local-domain branching. No probabilistic search or SAT solver.
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <fstream>
#include <sstream>
#include <string>
using namespace std;
constexpr int N=40,D=131,M=10,B=177147,W=3;
struct Row {
 array<uint64_t,W> a{},b{};
 int get(int j)const{uint64_t t=1ULL<<(j%64);return a[j/64]&t?1:b[j/64]&t?2:0;}
 void set(int j,int v){uint64_t t=1ULL<<(j%64);a[j/64]&=~t;b[j/64]&=~t;if(v==1)a[j/64]|=t;else if(v==2)b[j/64]|=t;}
 void neg(){swap(a,b);}
 void add(const Row&r,bool minus=false){for(int k=0;k<W;++k){uint64_t x=a[k],y=b[k],u=minus?r.b[k]:r.a[k],v=minus?r.a[k]:r.b[k];a[k]=(x&~(u|v))|(~(x|y)&u)|(y&v);b[k]=(y&~(u|v))|(~(x|y)&v)|(x&u);}}
 int pivot()const{for(int k=0;k<W;++k){uint64_t t=a[k]|b[k];if(t){int j=k*64+__builtin_ctzll(t);if(j<D)return j;break;}}return D;}
};
struct Sys{
 array<Row,D> rows{};array<bool,D> has{};int rank=0;
 void reduce(Row&r)const{for(int j=0;j<D;++j){if(has[j]){int s=r.get(j);if(s)r.add(rows[j],s==1);}}}
 bool add(Row r){while(true){int j=r.pivot();if(j==D)return r.get(D)==0;int s=r.get(j);if(!has[j]){if(s==2)r.neg();has[j]=true;rows[j]=r;++rank;return true;}r.add(rows[j],s==1);}}
};
using V=array<uint8_t,M>;
struct Tag{array<uint8_t,M> v{};void add(const Tag&t,int s){for(int j=0;j<M;++j)v[j]=(v[j]+s*t.v[j])%3;}void neg(){for(auto&x:v)x=(3-x)%3;}};
struct Dep{Tag t;int rhs;};
struct LocalBasis{array<Row,M> rows;array<Tag,M> tags;int rank=0;vector<Dep> deps;};
Row lowrows[N][M];int EI[M][27],c0[N][M];
vector<V> allowed[B];vector<uint32_t> masks[B];
using Domains=array<vector<uint16_t>,N>;
int keys[N];uint64_t nodes=0;int maxrank=0,maxdepth=0;
int md(int x){x%=3;return x<0?x+3:x;}
LocalBasis local_basis(const Sys&s,int i){LocalBasis L;for(int j=0;j<M;++j){Row r=lowrows[i][j];r.set(D,md(-c0[i][j]));Tag t;t.v[j]=1;s.reduce(r);
 // Eliminate local rows from r, maintaining the linear combination of output coords.
 for(int l=0;l<L.rank;++l){int p=L.rows[l].pivot();int x=r.get(p);if(x){r.add(L.rows[l],x==1);t.add(L.tags[l],3-x);}}
 int p=r.pivot();if(p==D){L.deps.push_back({t,r.get(D)});continue;}if(r.get(p)==2){r.neg();t.neg();}L.rows[L.rank]=r;L.tags[L.rank]=t;++L.rank;}
 return L;}
bool consistent(const vector<Dep>&deps,const V&v){for(const auto&d:deps){int s=d.rhs;for(int j=0;j<M;++j)s+=d.t.v[j]*v[j];if(s%3)return false;}return true;}
// Add all affine-hull equations of the surviving local values.
bool hull(Sys&s,int i,const vector<uint16_t>&ids){const auto&vs=allowed[keys[i]];assert(!ids.empty());auto &v0=vs[ids[0]];int R[M][M]={},rank=0,piv[M];
 for(size_t a=1;a<ids.size();++a){int v[M];for(int j=0;j<M;++j)v[j]=md(vs[ids[a]][j]-v0[j]);for(int l=0;l<rank;++l){int c=v[piv[l]];if(c)for(int j=0;j<M;++j)v[j]=md(v[j]-c*R[l][j]);}int p=0;while(p<M&&!v[p])++p;if(p==M)continue;int c=v[p];for(int j=0;j<M;++j)R[rank][j]=v[j]*c%3;piv[rank++]=p;}
 bool used[M]={};for(int l=0;l<rank;++l)used[piv[l]]=true;
 for(int a=0;a<M;++a)if(!used[a]){int v[M]={};v[a]=1;for(int l=rank-1;l>=0;--l){int p=piv[l],c=0;for(int j=0;j<M;++j)if(j!=p)c+=R[l][j]*v[j];v[p]=md(-c);}
 // v annihilates all differences; impose v dot (c0 + L_i*z) = v dot v0.
 Row r;int b=0;for(int j=0;j<M;++j)if(v[j]){r.add(lowrows[i][j],v[j]==2);b+=v[j]*(int(v0[j])-c0[i][j]);}r.set(D,md(b));if(!s.add(r))return false;
 }return true;
}
bool solve(Sys s,Domains domains,int depth){++nodes;maxrank=max(maxrank,s.rank);maxdepth=max(maxdepth,depth);int best=-1;
 while(true){int old=s.rank;best=-1;bool narrowed=false;
  for(int i=0;i<N;++i){if(domains[i].size()==1){if(!hull(s,i,domains[i]))return false;continue;}auto L=local_basis(s,i);auto &ids=domains[i];auto &vs=allowed[keys[i]];size_t before=ids.size();ids.erase(remove_if(ids.begin(),ids.end(),[&](uint16_t j){return !consistent(L.deps,vs[j]);}),ids.end());if(ids.empty())return false;if(ids.size()!=before)narrowed=true;
   if(!hull(s,i,ids))return false;if(ids.size()>1&&(best<0||ids.size()<domains[best].size()))best=i;
  }
  if(best<0){printf("WITNESS depth=%d rank=%d masks:",depth,s.rank);for(int i=0;i<N;++i)printf(" %u",masks[keys[i]][domains[i][0]]);puts("");fflush(stdout);return true;}
  if(s.rank==old&&!narrowed)break;
 }
 assert(best>=0);auto ids=domains[best];for(uint16_t j:ids){Domains d=domains;d[best]={j};if(solve(s,d,depth+1))return true;}return false;
}
int main(int argc,char**argv){assert(argc>=2);for(auto&r:EI)for(int&i:r)assert(scanf("%d",&i)==1);for(auto&block:lowrows)for(auto&r:block)for(int j=0;j<D;++j){int x;assert(scanf("%d",&x)==1);r.set(j,x);}ifstream f(argv[1]);string line;uint64_t total=0;while(getline(f,line)){istringstream ss(line);int key;ss>>key;uint32_t m;while(ss>>m){V v{};for(int j=0;j<M;++j){int x=0;for(int k=0;k<27;++k)x+=EI[j][k]*(1+((m>>k)&1));v[j]=x%3;}allowed[key].push_back(v);masks[key].push_back(m);++total;}}assert(total==183230);int K;assert(scanf("%d",&K)==1&&K==3244);
 int start=argc>2?atoi(argv[2]):1,end=argc>3?atoi(argv[3]):K;uint64_t rejected=0;auto t0=chrono::steady_clock::now();for(int k=1;k<=K;++k){for(int&i:keys)assert(scanf("%d",&i)==1);for(auto&r:c0)for(int&i:r)assert(scanf("%d",&i)==1);if(k<start||k>end)continue;Domains ds;for(int i=0;i<N;++i){assert(!allowed[keys[i]].empty());for(size_t j=0;j<allowed[keys[i]].size();++j)ds[i].push_back(j);}
 uint64_t before=nodes;Sys s;bool ok=true;for(int i=0;i<N;++i)if(!hull(s,i,ds[i])){ok=false;break;}if(ok){printf("hull candidate %d rank=%d\n",k,s.rank);fflush(stdout);ok=solve(s,ds,0);}if(ok){printf("FOUND candidate %d\n",k);return 0;}++rejected;if(k%100==0||nodes-before>1000){printf("progress candidate=%d rejected=%llu nodes=%llu this=%llu maxrank=%d maxdepth=%d elapsed=%.3f\n",k,(unsigned long long)rejected,(unsigned long long)nodes,(unsigned long long)(nodes-before),maxrank,maxdepth,chrono::duration<double>(chrono::steady_clock::now()-t0).count());fflush(stdout);}}
 printf("FINAL rejected=%llu nodes=%llu maxrank=%d maxdepth=%d elapsed=%.3f\n",(unsigned long long)rejected,(unsigned long long)nodes,maxrank,maxdepth,chrono::duration<double>(chrono::steady_clock::now()-t0).count());
}
