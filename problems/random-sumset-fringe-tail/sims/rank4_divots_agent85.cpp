// Exhaustive connected collision bases through rank four.
// A scalar homomorphism is used ONLY to upper-bound loss; all candidates
// whose upper bound reaches 18 (or has a point collision) get exact integer
// quotient replay. No probabilistic assertion is used in the theorem.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <numeric>
#include <tuple>
#include <vector>
#include <omp.h>
using I=int64_t;using U=uint64_t;
constexpr int N=16;
using Vec=std::array<I,N>;
struct State {int m=0,d=0,r=0;std::array<Vec,N> p{};};
struct Row {int k=0;std::array<int,4> ix{},c{};};
State initial(int m){State s;s.m=s.d=m;for(int i=0;i<m;++i)s.p[i][i]=1;return s;}
State extend(State s,int m){assert(m>=s.m);for(int i=s.m;i<m;++i)s.p[i][s.d+i-s.m]=1;s.d+=m-s.m;s.m=m;return s;}
Vec rowvec(const State&s,const Row&w){Vec v{};for(int j=0;j<w.k;++j)for(int a=0;a<s.d;++a)v[a]+=w.c[j]*s.p[w.ix[j]][a];return v;}
int pivot(const Vec&v,int d){for(int i=0;i<d;++i)if(v[i])return i;return -1;}
// Exact elimination over Q, without dividing individual point images.
// All images share the same scale; one global gcd is safe.
State eliminate(const State&s,const Vec&v,int k){State t;t.m=s.m;t.d=s.d-1;t.r=s.r+1;I g=0;
 for(int i=0;i<s.m;++i){int z=0;for(int j=0;j<s.d;++j)if(j!=k){__int128 a=(__int128)v[k]*s.p[i][j]-(__int128)s.p[i][k]*v[j];assert(a>=INT64_MIN && a<=INT64_MAX);t.p[i][z]=I(a);g=std::gcd(g,t.p[i][z]);++z;}}
 if(g>1)for(int i=0;i<t.m;++i)for(int j=0;j<t.d;++j)t.p[i][j]/=g;
 return t;
}
bool distinct(const State&s){for(int j=1;j<s.m;++j)for(int i=0;i<j;++i)if(s.p[i]==s.p[j])return false;return true;}
Vec diff(const State&s,int i,int j){Vec v{};for(int k=0;k<s.d;++k)v[k]=s.p[i][k]-s.p[j][k];int p=pivot(v,s.d);assert(p>=0);if(v[p]<0)for(int k=0;k<s.d;++k)v[k]=-v[k];return v;}
int exact_loss(const State&s){std::vector<Vec>a;a.reserve(s.m*(s.m-1)/2);for(int j=1;j<s.m;++j)for(int i=0;i<j;++i)a.push_back(diff(s,i,j));std::sort(a.begin(),a.end());return int(a.end()-std::unique(a.begin(),a.end()));}
int max_equal_sum_pairs(const State&s){std::vector<Vec>a;for(int j=1;j<s.m;++j)for(int i=0;i<j;++i){Vec v{};for(int k=0;k<s.d;++k)v[k]=s.p[i][k]+s.p[j][k];a.push_back(v);}std::sort(a.begin(),a.end());int best=0;for(size_t i=0,j;i<a.size();i=j){for(j=i+1;j<a.size()&&a[j]==a[i];++j){}best=std::max(best,int(j-i));}return best;}
// Supports use a nonempty old-index subset and all consecutive fresh indices.
std::vector<Row> extensions(int m){std::vector<Row> out;for(int k:{3,4})for(int fresh=0;fresh<k;++fresh){int old=k-fresh;assert(old>=1);for(unsigned mask=1;mask<(1u<<m);++mask){if(__builtin_popcount(mask)!=old)continue;Row w;w.k=k;int z=0;for(int i=0;i<m;++i)if(mask>>i&1)w.ix[z++]=i;for(int i=0;i<fresh;++i)w.ix[z++]=m+i;assert(z==k);
 if(k==3)for(int mid=0;mid<3;++mid){w.c={1,1,1,0};w.c[mid]=-2;out.push_back(w);}
 else for(int pos=1;pos<4;++pos){w.c={1,-1,-1,-1};w.c[pos]=1;out.push_back(w);}
 }}return out;}
U splitmix(U x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
struct HashCtx{std::array<U,N> h1{},h2{};};
HashCtx weights(const State&s){HashCtx h;for(int i=0;i<s.m;++i)for(int k=0;k<s.d;++k){h.h1[i]+=U(s.p[i][k])*splitmix(0x129aaULL+U(k));h.h2[i]+=U(s.p[i][k])*splitmix(0x765adULL+U(k));}return h;}
// Map x -> h1(x) h2(v) - h2(x) h1(v) in Z/(2^64).  This kills
// the new collision row exactly; equal unoriented quotient differences
// always have equal scalar classes.  False collisions only INCREASE loss.
int upper_loss(const State&s,const Row&w,const HashCtx&h){U a=0,b=0;for(int j=0;j<w.k;++j){a+=U(w.c[j])*h.h1[w.ix[j]];b+=U(w.c[j])*h.h2[w.ix[j]];}std::array<U,N> x{};for(int i=0;i<s.m;++i){x[i]=h.h1[i]*b-h.h2[i]*a;for(int j=0;j<i;++j)if(x[i]==x[j])return -1;}
 U keys[256]{};int loss=0;for(int j=1;j<s.m;++j)for(int i=0;i<j;++i){U d=x[j]-x[i];d=std::min(d,U(0)-d);assert(d);unsigned k=unsigned((d*0x9e3779b97f4a7c15ULL)>>56);while(keys[k]&&keys[k]!=d)k=(k+1)&255;if(keys[k])++loss;else keys[k]=d;}
 return loss;
}
struct Stat{uint64_t considered=0,dependent=0,coincident=0,valid=0,fast=0,exact=0;int max=0;std::map<std::tuple<int,int,int>,uint64_t> hi;};
void merge(Stat&a,const Stat&b){a.considered+=b.considered;a.dependent+=b.dependent;a.coincident+=b.coincident;a.valid+=b.valid;a.fast+=b.fast;a.exact+=b.exact;a.max=std::max(a.max,b.max);for(auto [k,v]:b.hi)a.hi[k]+=v;}
void print(const Stat&s,int rank){printf("rank %d connected bases: considered=%llu dependent=%llu coincident=%llu valid=%llu fast_bound=%llu exact=%llu max=%d\n",rank,(unsigned long long)s.considered,(unsigned long long)s.dependent,(unsigned long long)s.coincident,(unsigned long long)s.valid,(unsigned long long)s.fast,(unsigned long long)s.exact,s.max);for(auto [k,v]:s.hi){auto [m,l,p]=k;printf("  support=%d loss=%d max_equal_sum_pairs=%d count=%llu\n",m,l,p,(unsigned long long)v);}fflush(stdout);}
int main(int argc,char**argv){int maxrank=argc>1?std::atoi(argv[1]):4;bool exactAll=argc>2;assert(maxrank>=2&&maxrank<=4);
 std::array<std::vector<Row>,N> rows;for(int m=3;m<=13;++m)rows[m]=extensions(m);
 std::vector<State> prev;for(int m:{3,4}){auto s=initial(m);Row w;w.k=m;for(int j=0;j<m;++j)w.ix[j]=j;w.c=m==3?std::array<int,4>{1,-2,1,0}:std::array<int,4>{1,1,-1,-1};auto v=rowvec(s,w);prev.push_back(eliminate(s,v,pivot(v,s.d)));}
 for(int rank=2;rank<=maxrank;++rank){Stat total;std::vector<State> next;
 #pragma omp parallel
 {Stat st;std::vector<State> local;
 #pragma omp for schedule(dynamic,32)
 for(size_t si=0;si<prev.size();++si){auto&s=prev[si];std::array<State,4> ext;std::array<HashCtx,4> hs;for(int f=0;f<=3;++f){ext[f]=extend(s,s.m+f);if(rank==4)hs[f]=weights(ext[f]);}
  for(const Row&w:rows[s.m]){auto&e=ext[std::max(0,w.ix[w.k-1]+1-s.m)];auto v=rowvec(e,w);int p=pivot(v,e.d);++st.considered;if(p<0){++st.dependent;continue;}
   if(rank==4&&!exactAll){int up=upper_loss(e,w,hs[e.m-s.m]);if(up>=0&&up<18){++st.fast;++st.valid;st.max=std::max(st.max,up);continue;}}
   auto q=eliminate(e,v,p);++st.exact;if(!distinct(q)){++st.coincident;continue;}++st.valid;int l=exact_loss(q);st.max=std::max(st.max,l);
   if(rank==2&&l>6)abort();if(rank==3&&l>12)abort();if(rank==4&&l>20){fprintf(stderr,"COUNTEREXAMPLE rank4 loss=%d support=%d\n",l,q.m);abort();}
   if(l>=(rank==4?18:rank==3?9:5))++st.hi[{q.m,l,max_equal_sum_pairs(q)}];
   if(rank<maxrank)local.push_back(q);
  }
 }
 #pragma omp critical
 {merge(total,st);next.insert(next.end(),local.begin(),local.end());}
 }
 print(total,rank);
 if(rank==2){assert(total.considered==129&&total.valid==111&&total.max==6);}
 if(rank==3){assert(total.considered==25797&&total.valid==21392&&total.max==12);
   const std::map<std::tuple<int,int,int>,uint64_t> expected={{{7,9,3},274},{{8,9,2},48},{{8,9,3},240},{{8,12,4},6}};
   assert(total.hi==expected);}
 if(rank==4){assert(total.considered==11799669&&total.dependent==88376&&total.coincident==1997035&&total.valid==9714258&&total.max==20);
   const std::map<std::tuple<int,int,int>,uint64_t> expected={{{10,20,5},24}};
   assert(total.hi==expected);}
 prev=std::move(next);
 }
}
