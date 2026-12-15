// Exact ten-point MSTD affine-class census via symmetric-triple seed.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using K=__uint128_t;
constexpr int P=65521,N=10,BD=6,MAXD=7;
using V=array<uint16_t,MAXD>;
using AType=array<V,N>;
array<uint16_t,P> inv;
uint16_t add(uint16_t a,uint16_t b){int x=a+b;return x>=P?x-P:x;}
uint16_t sub(uint16_t a,uint16_t b){return a>=b?a-b:a+P-b;}
uint16_t mul(uint16_t a,uint16_t b){return uint64_t(a)*b%P;}
K pack(const V& a,int d){K k=0;for(int i=d-1;i>=0;i--)k=(k<<16)|a[i];return k;}
V unpack(K k,int d){V v{};for(int i=0;i<d;i++){v[i]=k&65535;k>>=16;}return v;}
K sum(const V&a,const V&b,int d,bool minus=false){K k=0;for(int i=d-1;i>=0;i--)k=(k<<16)|(minus?sub(a[i],b[i]):add(a[i],b[i]));return k;}
K dir(K a,K b,int d){V v{};int p=-1;for(int i=0;i<d;i++){v[i]=sub(a&65535,b&65535);a>>=16;b>>=16;if(v[i]&&p<0)p=i;}if(p<0)return 0;auto t=inv[v[p]];for(int i=p;i<d;i++)v[i]=mul(v[i],t);return pack(v,d);}
AType quotient(const AType&A,int d,K h){auto v=unpack(h,d);int p=0;while(!v[p])p++;assert(v[p]==1);AType B{};for(int i=0;i<N;i++){int j=0;for(int k=0;k<d;k++)if(k!=p)B[i][j++]=sub(A[i][k],mul(A[i][p],v[k]));}return B;}
struct Key{array<uint64_t,6> a{};bool operator==(const Key&b)const{return a==b.a;}};
struct Hash{size_t operator()(const Key&k)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:k.a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;a^=a>>31;h^=a+(h<<6)+(h>>2);}return h;}};
array<unordered_set<Key,Hash>,MAXD+1> cache;
set<array<uint16_t,N>> answers;
uint64_t nodes[MAXD+1]{},dups[MAXD+1]{},pruned[MAXD+1]{},branches[MAXD+1]{},hits=0;
chrono::steady_clock::time_point start;
void report(){cerr<<"sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" hits "<<hits<<" distinct "<<answers.size()<<" nodes";for(int d=MAXD;d>=1;d--)cerr<<' '<<d<<':'<<nodes[d]<<'/'<<dups[d]<<'/'<<pruned[d]<<'/'<<branches[d]<<'/'<<cache[d].size();cerr<<'\n';}
// All states retain distinguished B (first 6 labels). Refinement only chooses
// actual permutations of B and C; equal keys give genuine isomorphisms.
Key partkey(const array<array<K,N>,N>&S){
 array<pair<K,int>,55> a;int t=0;for(int i=0;i<N;i++)for(int j=i;j<N;j++)a[t++]={S[i][j],i*N+j};sort(a.begin(),a.end());
 array<array<uint8_t,N>,N> c{};array<uint8_t,55> mult{};int cls=-1;
 for(int l=0;l<55;l++){if(!l||a[l].first!=a[l-1].first)cls++;auto ij=a[l].second;c[ij/N][ij%N]=c[ij%N][ij/N]=cls;mult[cls]++;}
 array<int,N> color{};for(int i=BD;i<N;i++)color[i]=1;array<int,N> perm{},newcolor{};iota(perm.begin(),perm.end(),0);
 int nc=2;for(int it=0;it<4;it++){
  array<array<int,N+2>,N> sig{};
  for(int i=0;i<N;i++){sig[i][0]=color[i];sig[i][1]=mult[c[i][i]];for(int j=0;j<N;j++)sig[i][j+2]=color[j]*64+mult[c[i][j]];sort(sig[i].begin()+2,sig[i].end());}
  stable_sort(perm.begin(),perm.end(),[&](int i,int j){return sig[i]<sig[j];});int k=0;for(int l=0;l<N;l++){if(l&&sig[perm[l]]!=sig[perm[l-1]])k++;newcolor[perm[l]]=k;}color=newcolor;if(k+1==nc||k+1==N)break;nc=k+1;
 }
 array<int,55> ren;ren.fill(-1);int nn=0,cc=0;Key key;
 for(int i=0;i<N;i++)for(int j=i;j<N;j++){int cl=c[perm[i]][perm[j]];if(ren[cl]<0)ren[cl]=cc++;uint64_t v=ren[cl];int off=6*nn++;key.a[off/64]|=v<<(off%64);if(off%64>58)key.a[off/64+1]|=v>>(64-off%64);}
 return key;
}
void uniq(vector<K>&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
void removein(vector<K>&a,const vector<K>&b){size_t i=0;for(K x:a)if(!binary_search(b.begin(),b.end(),x))a[i++]=x;a.resize(i);}
// Canonical field-affine orbit of a one-dimensional MSTD set. If two
// outputs coincide, all pair-sum partitions match under the induced
// permutation. The rational rank is one, hence rational classes agree.
void output(const AType&A,int s,int d){hits++;array<uint16_t,N> best{};best.fill(P);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){array<uint16_t,N> a;auto t=inv[sub(A[j][0],A[i][0])];for(int k=0;k<N;k++)a[k]=mul(sub(A[k][0],A[i][0]),t);sort(a.begin(),a.end());best=min(best,a);}if(answers.insert(best).second){cout<<"CLASS "<<answers.size()<<" S "<<s<<" D "<<d<<" residues";for(auto a:A)cout<<' '<<a[0];cout<<'\n';cout.flush();}}
struct Table{uint16_t key[128]{};int n=0;bool insert(uint16_t x){auto k=uint16_t(x+1);unsigned h=(uint32_t(k)*0x9e3779b1u)>>25;while(key[h]&&key[h]!=k)h=(h+1)&127;if(key[h])return false;key[h]=k;n++;return true;}};
void leaf(const AType&A){nodes[1]++;Table s,d;for(int i=0;i<N;i++)for(int j=i;j<N;j++){s.insert(add(A[i][0],A[j][0]));if(i<j){uint16_t v=sub(A[i][0],A[j][0]);if(!v)return;d.insert(min<int>(v,P-v));}}if(s.n>2*d.n+1)output(A,s.n,2*d.n+1);}
// Root symmetry under signed permutations of three opposite-pair axes and
// permutations of four outsider coordinates. Canonical projective orbit.
K root_orbit(K h){auto v=unpack(h,7);K best=~K(0);for(int j=0;j<7;j++)if(v[j])for(int sg=0;sg<2;sg++){auto t=inv[sg?P-v[j]:v[j]];V w{};for(int i=0;i<7;i++){w[i]=mul(v[i],t);if(i<3)w[i]=min<int>(w[i],P-w[i]);}sort(w.begin(),w.begin()+3);sort(w.begin()+3,w.end());best=min(best,pack(w,7));}return best;}
int shard=0,nshards=1;uint64_t rootchildren=0;bool usecache=true;
void dfs(const AType&A,int d){
 nodes[d]++;if((nodes[d]%1000000)==0)report();
 array<K,N> a;for(int i=0;i<N;i++)a[i]=pack(A[i],d);for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(a[i]==a[j])return;
 array<array<K,N>,N> S;vector<K> U,E,F;U.reserve(45);E.reserve(10);F.reserve(100);
 for(int i=0;i<N;i++)for(int j=i;j<N;j++){K k=sum(A[i],A[j],d);S[i][j]=S[j][i]=k;(i<BD?U:E).push_back(k);}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)F.push_back(sum(A[i],A[j],d,true));
 uniq(U);uniq(E);uniq(F);removein(E,U);removein(F,U);int e=E.size(),f=F.size();
 if(e>f){cerr<<"ERROR: noncollinear witness d="<<d<<" S="<<U.size()+e<<" D="<<U.size()+f<<'\n';exit(3);}if(!e){pruned[d]++;return;}
 if(usecache&&!cache[d].insert(partkey(S)).second){dups[d]++;return;}
 vector<K> bad;bad.reserve(45);for(int i=0;i<N;i++)for(int j=0;j<i;j++)bad.push_back(dir(a[i],a[j],d));uniq(bad);
 vector<K> r;r.reserve(f*(U.size()+f));
 if(d==2){
  // At least f-e+1 uncovered differences must disappear. Count every
  // possible equality with U or another F, grouped by the line killed.
  for(int i=0;i<f;i++){for(K u:U)r.push_back(dir(F[i],u,d));for(int j=0;j<i;j++)r.push_back(dir(F[i],F[j],d));}
  sort(r.begin(),r.end());for(size_t i=0;i<r.size();){size_t j=i+1;while(j<r.size()&&r[j]==r[i])j++;if(j-i>=size_t(f-e+1)&&!binary_search(bad.begin(),bad.end(),r[i])){branches[d]++;leaf(quotient(A,d,r[i]));}i=j;}return;
 }
 vector<int> chosen;
 for(int c=BD;c<N;c++){vector<int> cur;for(int b=0;b<BD;b++){K k=sum(A[b],A[c],d,true);auto it=lower_bound(F.begin(),F.end(),k);if(it!=F.end()&&*it==k)cur.push_back(it-F.begin());}if(cur.size()>chosen.size())chosen=move(cur);}
 if((int)chosen.size()>e)chosen.resize(e);for(int i=0;i<f&&(int)chosen.size()<e;i++)if(find(chosen.begin(),chosen.end(),i)==chosen.end())chosen.push_back(i);assert((int)chosen.size()==e);
 for(int i:chosen)for(K u:U)r.push_back(dir(F[i],u,d));for(int i=0;i<e;i++)for(int j=0;j<i;j++)r.push_back(dir(F[chosen[i]],F[chosen[j]],d));
 uniq(r);removein(r,bad);
 set<K> rootseen;for(K h:r){if(d==MAXD){if(!rootseen.insert(root_orbit(h)).second)continue;uint64_t idx=rootchildren++;if(idx%uint64_t(nshards)!=uint64_t(shard))continue;cerr<<"root "<<idx<<" of orbit representatives\n";}branches[d]++;dfs(quotient(A,d,h),d-1);if(d==MAXD)report();}
}
int main(int argc,char**argv){if(argc>1)shard=atoi(argv[1]);if(argc>2)nshards=atoi(argv[2]);if(argc>3)usecache=atoi(argv[3]);assert(shard>=0&&shard<nshards);for(int i=2;i*i<=P;i++)assert(P%i);inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-int64_t(P/i)*inv[P%i]%P;AType A{};for(int i=0;i<3;i++){A[2*i][i]=1;A[2*i+1][i]=P-1;}for(int i=6;i<N;i++)A[i][i-3]=1;start=chrono::steady_clock::now();dfs(A,7);report();cout<<"EXHAUSTED shard "<<shard<<"/"<<nshards<<" roots "<<rootchildren<<" classes "<<answers.size()<<'\n';}
