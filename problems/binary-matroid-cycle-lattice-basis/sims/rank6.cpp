#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <unordered_set>
#include <vector>
#include <omp.h>
using U=uint64_t; using I=int64_t; using W=__int128_t;
static inline int pc(U x){return __builtin_popcountll(x);} static inline int bit(U x){return __builtin_ctzll(x);} static inline U one(int x){return U(1)<<x;}
static inline std::vector<int> pts(U m){std::vector<int>a;while(m){int i=bit(m);a.push_back(i);m&=m-1;}return a;}
struct Info{
 U mask; std::vector<int> a; std::array<int,64> D{},degree{},color{};
 explicit Info(U m):mask(m),a(pts(m)){
  for(size_t i=0;i<a.size();i++)for(size_t j=0;j<i;j++)++D[a[i]^a[j]];
  std::vector<std::pair<std::array<int,33>,int>> keys;
  for(int p:a){std::array<int,33> k{};int s=0;for(int q:a)if(p!=q){int v=D[p^q];assert(v>=1&&v<=32);s+=v-1;++k[v];}assert(s%3==0);degree[p]=s/3;k[0]=degree[p];keys.emplace_back(k,p);}
  std::sort(keys.begin(),keys.end());int c=-1;for(size_t i=0;i<keys.size();i++){if(!i||keys[i].first!=keys[i-1].first)++c;color[keys[i].second]=c;}
 }
 bool pass(int x)const{int s=0;for(int p:a)s+=D[p^x];assert(s%3==0);s/=3;for(int p:a)if(degree[p]+D[p^x]<s)return false;return true;}
};
// A leaf is a complete ordered affine basis, encoded by its ordered span.
struct Leaf { U form=~U(0);std::array<int,64> span{};int n=0; };
struct Canon {
 const Info& f; U nodes=0;
 explicit Canon(const Info& v):f(v){}
 // Exact test of one simple affine automorphism fixing the ordered anchors.
 bool swapAuto(const Leaf& leaf,int r,int d)const{
  int n=leaf.n,lab=-1;for(int i=0;i<n;i++)if(leaf.span[i]==d){lab=i;break;}assert(lab>=0);int p=1<<r;
  if(lab==p)return true;
  int j=-1;if(!(lab&p)){for(int k=r+1;(1<<k)<n;k++)if(lab&(1<<k)){j=k;break;}if(j<0)return false;}
  // In canonical coordinates replace basis e_r by lab and, if necessary, e_j by e_r.
  for(int i=0;i<n;i++){
   int z=i;if(i&p)z^=p^lab;if(j>=0&&(i&(1<<j)))z^=(1<<j)^p;
   if(bool(f.mask&one(leaf.span[i]))!=bool(f.mask&one(leaf.span[z])))return false;
  }return true;
 }
 Leaf rec(std::array<int,64>& span,int n,U spanmask){
  ++nodes;U outside=f.mask&~spanmask;if(!outside){Leaf l;l.n=n;l.span=span;l.form=0;for(int i=0;i<n;i++)if(f.mask&one(span[i]))l.form|=one(i);return l;}
  struct Key{int color; U occ; std::array<unsigned char,64> d{};int p;};
  auto less=[](const Key&a,const Key&b){if(a.color!=b.color)return a.color<b.color;if(a.occ!=b.occ)return a.occ<b.occ;return a.d<b.d;};
  auto eq=[&](const Key&a,const Key&b){return !less(a,b)&&!less(b,a);};
  std::vector<Key> keys;while(outside){int p=bit(outside);outside&=outside-1;Key k{};k.p=p;k.color=f.color[p];for(int i=0;i<n;i++){k.d[i]=f.D[p^span[i]];if(f.mask&one(p^span[0]^span[i]))k.occ|=one(i);}keys.push_back(k);}
  std::sort(keys.begin(),keys.end(),less);size_t lo=0,hi=0,best=keys.size()+1;
  for(size_t a=0,b;a<keys.size();a=b){for(b=a+1;b<keys.size()&&eq(keys[a],keys[b]);b++);if(b-a<best){best=b-a;lo=a;hi=b;}}
  Leaf ans;std::vector<Leaf> done;int r=__builtin_ctz(unsigned(n));
  for(size_t i=lo;i<hi;i++){int p=keys[i].p;bool skip=false;for(const auto& l:done)if(swapAuto(l,r,p)){skip=true;break;}if(skip)continue;U m=spanmask;for(int j=0;j<n;j++){span[n+j]=span[j]^span[0]^p;m|=one(span[n+j]);}Leaf l=rec(span,n*2,m);done.push_back(l);if(l.form<ans.form)ans=l;}
  return ans;
 }
 U run(){if(!f.mask)return 0;int minc=64;for(int p:f.a)minc=std::min(minc,f.color[p]);Leaf ans;std::vector<Leaf> done;
  for(int p:f.a)if(f.color[p]==minc){bool skip=false;for(auto&l:done){int t=p^l.span[0];bool ok=true;for(int z:f.a)if(!(f.mask&one(z^t))){ok=false;break;}if(ok){skip=true;break;}}if(skip)continue;std::array<int,64>s{};s[0]=p;Leaf l=rec(s,1,one(p));done.push_back(l);if(l.form<ans.form)ans=l;}
  return ans.form;
 }
};
static inline int val(I x){return x?__builtin_ctzll(U(x<0?-x:x)):99;}
static inline bool power2(I x){U y=x<0?-x:x;return y&&!(y&(y-1));}
struct Cert {bool ok=false;int attempt=0;I det=0;int rank=0;std::vector<int> rows;};
Cert certify(U S,int tries=40){
 int r=0;for(int i=0;i<6;i++)if(S&one(1<<i))++r;int n=pc(S)-1-r;assert(n>=0);if(!n)return {true,0,1,r,{}};
 std::vector<int>a;for(int p:pts(S))if(pc(p)>=2)a.push_back(p);assert(int(a.size())==n);std::vector<int>x;for(int i=1;i<(1<<r);i++)if(pc(i)>=2)x.push_back(i);int m=x.size();assert(m>=n);
 std::vector<int> ro(m),co(n);std::iota(ro.begin(),ro.end(),0);std::iota(co.begin(),co.end(),0);std::mt19937_64 rng(S^0x9e3779b97f4a7c15ULL);Cert best;best.rank=r;
 for(int it=0;it<tries;it++){
  if(it){std::shuffle(ro.begin(),ro.end(),rng);std::shuffle(co.begin(),co.end(),rng);}I b[64][32]{};int ix[64]{};for(int i=0;i<m;i++){ix[i]=x[ro[i]];for(int j=0;j<n;j++)b[i][j]=pc(U(ix[i]&a[co[j]]))/2;}
  I prev=1;bool fail=false;for(int k=0;k<n;k++){int p=-1,q=-1,v=99;I mag=0;for(int i=k;i<m;i++)for(int j=k;j<n;j++)if(b[i][j]){int z=val(b[i][j]);I ab=std::abs(b[i][j]);if(z<v||(z==v&&ab<mag)){v=z;mag=ab;p=i;q=j;}if(v==0&&mag==1)break;}if(p<0){fail=true;break;}if(p!=k){for(int j=k;j<n;j++)std::swap(b[p][j],b[k][j]);std::swap(ix[p],ix[k]);}if(q!=k)for(int i=k;i<m;i++)std::swap(b[i][q],b[i][k]);I piv=b[k][k];for(int i=k+1;i<m;i++){for(int j=k+1;j<n;j++){W z=W(piv)*b[i][j]-W(b[i][k])*b[k][j];assert(z%prev==0);z/=prev;assert(z>=INT64_MIN&&z<=INT64_MAX);b[i][j]=I(z);}b[i][k]=0;}prev=piv;}
  assert(!fail);if(!best.det||std::abs(prev)<std::abs(best.det)){best.det=prev;best.rows.assign(ix,ix+n);best.attempt=it+1;}if(power2(prev)){best.ok=true;return best;}
 }
 return best;
}
int main(int argc,char**argv){
 int maxk=argc>1?atoi(argv[1]):18;std::string prefix=argc>2?argv[2]:"/tmp/rank6";int start=argc>3?atoi(argv[3]):1;assert(maxk<=32&&start>=1);std::vector<U> prev;
 if(start==1)prev={0};else{std::ifstream in(prefix+"-"+std::to_string(start-1)+".txt");U x;while(in>>std::hex>>x)prev.push_back(x);assert(!prev.empty());}
 int nt=omp_get_max_threads();for(int k=start;k<=maxk;k++){
  auto t=std::chrono::steady_clock::now();std::vector<std::unordered_set<U>> reps(nt),raw(nt);std::vector<U> counts(nt),nodes(nt),checks(nt),attempts(nt),bad(nt);std::vector<std::vector<U>> bads(nt);
 #pragma omp parallel for schedule(dynamic,32)
  for(size_t i=0;i<prev.size();i++){
   int th=omp_get_thread_num();Info f(prev[i]);U outside=~prev[i];while(outside){int x=bit(outside);outside&=outside-1;if(!f.pass(x))continue;U S=prev[i]|one(x);if(!raw[th].insert(S).second)continue;++counts[th];Info g(S);Canon c(g);U h=c.run();nodes[th]+=c.nodes;assert(pc(h)==k);reps[th].insert(h);}
  }
  std::unordered_set<U> all;for(auto& s:reps)all.insert(s.begin(),s.end());std::vector<U> next(all.begin(),all.end());std::sort(next.begin(),next.end());std::ofstream out(prefix+"-"+std::to_string(k)+".txt");for(U x:next)out<<std::hex<<x<<'\n';out.close();
  // Check literal selected residual rows for every orbit at the new frontier.
 #pragma omp parallel for schedule(dynamic,64)
  for(size_t i=0;i<next.size();i++){
   int th=omp_get_thread_num();U S=next[i];int r=0;for(int j=0;j<6;j++)if(S&one(1<<j))++r;if(r<6||k<=15)continue;++checks[th];auto c=certify(S);attempts[th]+=c.attempt;if(!c.ok){++bad[th];bads[th].push_back(S);}
  }
  std::ofstream bout(prefix+"-bad-"+std::to_string(k)+".txt");for(auto& b:bads)for(U x:b)bout<<std::hex<<x<<'\n';bout.close();auto sum=[](const std::vector<U>&a){return std::accumulate(a.begin(),a.end(),U(0));};double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count();std::cout<<"k="<<k<<" parents="<<prev.size()<<" raw="<<sum(counts)<<" canon_nodes="<<sum(nodes)<<" orbits="<<next.size()<<" checked="<<sum(checks)<<" attempts="<<sum(attempts)<<" unresolved="<<sum(bad)<<" sec="<<sec<<std::endl;prev=std::move(next);
 }
}
