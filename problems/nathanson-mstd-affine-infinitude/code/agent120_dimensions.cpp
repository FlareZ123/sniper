// Exact dimension census for 11/12-point MSTD patterns; TARGET=2 enumerates planar classes.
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
#ifndef NPOINTS
#define NPOINTS 11
#endif
#ifndef TARGET
#define TARGET 3
#endif
constexpr int P=65521,N=NPOINTS,MAXD=N-4,NS=N*(N+1)/2,PATHS=N-6;
static_assert(N==11||N==12); static_assert(TARGET==2||TARGET==3);
int BD=8,ROOTD=MAXD,ROOTTYPE=-1;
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
struct Key{array<uint64_t,(7*NS+63)/64> a{};bool operator==(const Key&b)const{return a==b.a;}};
struct Hash{size_t operator()(const Key&k)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:k.a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;a^=a>>31;h^=a+(h<<6)+(h>>2);}return h;}};
array<unordered_set<Key,Hash>,MAXD+1> cache;
set<array<uint32_t,N>> answers;
uint64_t nodes[MAXD+1]{},dups[MAXD+1]{},pruned[MAXD+1]{},branches[MAXD+1]{},hits=0;
chrono::steady_clock::time_point start;
void report(){cerr<<"sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" hits "<<hits<<" distinct "<<answers.size()<<" nodes";for(int d=MAXD;d>=1;d--)cerr<<' '<<d<<':'<<nodes[d]<<'/'<<dups[d]<<'/'<<pruned[d]<<'/'<<branches[d]<<'/'<<cache[d].size();cerr<<'\n';}
// All states retain distinguished B (first 6 labels). Refinement only chooses
// actual permutations of B and C; equal keys give genuine isomorphisms.
Key partkey(const array<array<K,N>,N>&S){
 array<pair<K,int>,NS> a;int t=0;for(int i=0;i<N;i++)for(int j=i;j<N;j++)a[t++]={S[i][j],i*N+j};sort(a.begin(),a.end());
 array<array<uint8_t,N>,N> c{};array<uint8_t,NS> mult{};int cls=-1;
 for(int l=0;l<NS;l++){if(!l||a[l].first!=a[l-1].first)cls++;auto ij=a[l].second;c[ij/N][ij%N]=c[ij%N][ij/N]=cls;mult[cls]++;}
 array<int,N> color{};for(int i=BD;i<N;i++)color[i]=1;array<int,N> perm{},newcolor{};iota(perm.begin(),perm.end(),0);
 int nc=2;for(int it=0;it<4;it++){
  array<array<int,N+2>,N> sig{};
  for(int i=0;i<N;i++){sig[i][0]=color[i];sig[i][1]=mult[c[i][i]];for(int j=0;j<N;j++)sig[i][j+2]=color[j]*128+mult[c[i][j]];sort(sig[i].begin()+2,sig[i].end());}
  stable_sort(perm.begin(),perm.end(),[&](int i,int j){return sig[i]<sig[j];});int k=0;for(int l=0;l<N;l++){if(l&&sig[perm[l]]!=sig[perm[l-1]])k++;newcolor[perm[l]]=k;}color=newcolor;if(k+1==nc||k+1==N)break;nc=k+1;
 }
 array<int,NS> ren;ren.fill(-1);int nn=0,cc=0;Key key;
 for(int i=0;i<N;i++)for(int j=i;j<N;j++){int cl=c[perm[i]][perm[j]];if(ren[cl]<0)ren[cl]=cc++;uint64_t v=ren[cl];int off=7*nn++;key.a[off/64]|=v<<(off%64);if(off%64>57)key.a[off/64+1]|=v>>(64-off%64);}
 return key;
}
void uniq(vector<K>&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
void removein(vector<K>&a,const vector<K>&b){size_t i=0;for(K x:a)if(!binary_search(b.begin(),b.end(),x))a[i++]=x;a.resize(i);}
void witness(const AType&A,int d,int ns,int nd){cout<<"WITNESS type "<<ROOTTYPE<<" dim "<<d<<" S "<<ns<<" D "<<nd<<'\n';for(auto a:A){for(int i=0;i<d;i++)cout<<a[i]<<' ';cout<<'\n';}cout.flush();report();exit(3);}
struct Table{uint64_t key[256]{};int n=0;void insert(uint64_t x){auto k=x+1;unsigned h=(k*0x9e3779b97f4a7c15ULL)>>56;while(key[h]&&key[h]!=k)h=(h+1)&255;if(!key[h]){key[h]=k;n++;}}};
void planar_output(const AType&A,int ns,int nd){hits++;array<uint32_t,N> best{};best.fill(UINT32_MAX);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(j!=i)for(int k=0;k<N;k++)if(k!=i&&k!=j){auto a=sub(A[j][0],A[i][0]),b=sub(A[k][0],A[i][0]),c=sub(A[j][1],A[i][1]),d=sub(A[k][1],A[i][1]);auto det=sub(mul(a,d),mul(b,c));if(!det)continue;auto t=inv[det];array<uint32_t,N> z;for(int l=0;l<N;l++){auto x=sub(A[l][0],A[i][0]),y=sub(A[l][1],A[i][1]);auto u=mul(sub(mul(d,x),mul(b,y)),t),v=mul(sub(mul(a,y),mul(c,x)),t);z[l]=(uint32_t(u)<<16)|v;}sort(z.begin(),z.end());best=min(best,z);}if(answers.insert(best).second){cout<<"CLASS "<<answers.size()<<" S "<<ns<<" D "<<nd<<" coords";for(auto a:A)cout<<' '<<a[0]<<','<<a[1];cout<<'\n';cout.flush();}}
void leaf(const AType&A){nodes[TARGET]++;Table s,d;for(int i=0;i<N;i++)for(int j=i;j<N;j++){s.insert(sum(A[i],A[j],TARGET));if(i<j){uint64_t x=sum(A[i],A[j],TARGET,true);if(!x)return;uint64_t y=sum(A[j],A[i],TARGET,true);d.insert(min(x,y));}}if(s.n>2*d.n+1){if constexpr(TARGET==2)planar_output(A,s.n,2*d.n+1);else witness(A,3,s.n,2*d.n+1);}}
// Root symmetry under signed permutations of three opposite-pair axes and
// permutations of four outsider coordinates. Canonical projective orbit.
K root_orbit(K h){auto v=unpack(h,MAXD);K best=~K(0);for(int j=0;j<MAXD;j++)if(v[j])for(int sg=0;sg<2;sg++){auto t=inv[sg?P-v[j]:v[j]];V w{};for(int i=0;i<MAXD;i++){w[i]=mul(v[i],t);if(i<4)w[i]=min<int>(w[i],P-w[i]);}sort(w.begin(),w.begin()+4);sort(w.begin()+4,w.end());best=min(best,pack(w,MAXD));}return best;}
int shard=0,nshards=1;uint64_t rootchildren=0;bool usecache=true;
void dfs(const AType&A,int d){
 nodes[d]++;if((nodes[d]%1000000)==0)report();
 array<K,N> a;for(int i=0;i<N;i++)a[i]=pack(A[i],d);for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(a[i]==a[j])return;
 array<array<K,N>,N> S;vector<K> U,E,F;U.reserve(45);E.reserve(10);F.reserve(100);
 for(int i=0;i<N;i++)for(int j=i;j<N;j++){K k=sum(A[i],A[j],d);S[i][j]=S[j][i]=k;(i<BD?U:E).push_back(k);}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)F.push_back(sum(A[i],A[j],d,true));
 uniq(U);uniq(E);uniq(F);removein(E,U);removein(F,U);int e=E.size(),f=F.size();
 if(e>f)witness(A,d,U.size()+e,U.size()+f);if(!e){pruned[d]++;return;}
 if(usecache&&!cache[d].insert(partkey(S)).second){dups[d]++;return;}
 vector<K> bad;bad.reserve(45);for(int i=0;i<N;i++)for(int j=0;j<i;j++)bad.push_back(dir(a[i],a[j],d));uniq(bad);
 vector<K> r;r.reserve(f*(U.size()+f));
 if(d==TARGET+1){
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
 set<K> rootseen;for(K h:r){if(d==ROOTD){if(ROOTTYPE<0&&!rootseen.insert(root_orbit(h)).second)continue;uint64_t idx=rootchildren++;if(idx%uint64_t(nshards)!=uint64_t(shard))continue;cerr<<"root "<<idx<<" of orbit representatives\n";}branches[d]++;dfs(quotient(A,d,h),d-1);if(d==ROOTD)report();}
}
using Path=pair<int,int>;using Type=array<Path,PATHS>;
vector<Type> types(){vector<Path> opts{{0,0}};for(int l=1;l<=6;l++){opts.push_back({l,0});if(l%2)opts.push_back({l,1});}vector<Type> out;Type a;auto gen=[&](auto&&self,int i,int lo,int z,int o)->void{if(i==PATHS){if(z==3&&o==3)out.push_back(a);return;}for(int j=lo;j<(int)opts.size();j++){auto[l,c]=opts[j];int nz=z,no=o;for(int k=0;k<l;k++)((c+k)%2==0?nz:no)++;if(nz<=3&&no<=3){a[i]=opts[j];self(self,i+1,j,nz,no);}}};gen(gen,0,0,0,0);return out;}
AType root(int type){AType A{};if(type<0){BD=8;ROOTD=MAXD;for(int i=0;i<4;i++){A[2*i][i]=1;A[2*i+1][i]=P-1;}for(int i=8;i<N;i++)A[i][i-4]=1;return A;}BD=6;ROOTD=PATHS+1;auto ts=types();assert(type<(int)ts.size());vector<V>B,C;for(int j=0;j<PATHS;j++){auto[l,c]=ts[type][j];V v{};v[j+1]=1;for(int i=0;i<=l;i++){bool inB=(i>0&&(c+i-1)%2==0)||(i<l&&(c+i)%2==0);(inB?B:C).push_back(v);for(int k=0;k<ROOTD;k++)if(v[k])v[k]=P-v[k];if((c+i)%2==1)v[0]=add(v[0],1);}}assert(B.size()==6&&C.size()==PATHS);int j=0;for(auto v:B)A[j++]=v;for(auto v:C)A[j++]=v;return A;}
// For N=12, dimension >=3 and no four-pair centre, the energy lower bound
// forces at least three distinct triple centres. Impose a third matching
// before general uncovered-difference descent. Every target occurs in one.
void third_centres(const AType&A){
 struct Pair{int i,j;K s;};vector<Pair> ps;K t=1;
 int ti=-1,tj=-1;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){K z=sum(A[i],A[j],ROOTD);if(z==t){ti=i;tj=j;}if(z!=0&&z!=t)ps.push_back({i,j,z});}
 assert(ti>=0);
 uint64_t candidates=0,retained=0;set<Key, bool(*)(const Key&,const Key&)> seen([](const Key&a,const Key&b){return a.a<b.a;});
 for(size_t i=0;i<ps.size();i++)for(size_t j=i+1;j<ps.size();j++){
  auto p=ps[i],q=ps[j];if(p.i==q.i||p.i==q.j||p.j==q.i||p.j==q.j)continue;
  for(size_t k=j+1;k<ps.size();k++){auto r=ps[k];if(r.i==p.i||r.i==p.j||r.i==q.i||r.i==q.j||r.j==p.i||r.j==p.j||r.j==q.i||r.j==q.j)continue;candidates++;
   AType B=A;int d=ROOTD;K h=dir(p.s,q.s,d);if(h){B=quotient(B,d,h);d--;}
   h=dir(sum(B[p.i],B[p.j],d),sum(B[r.i],B[r.j],d),d);if(h){B=quotient(B,d,h);d--;}
   K z=sum(B[p.i],B[p.j],d),tt=sum(B[ti],B[tj],d);if(!tt||!z||z==tt)continue;
   array<K,N> pts;for(int u=0;u<N;u++)pts[u]=pack(B[u],d);sort(pts.begin(),pts.end());if(adjacent_find(pts.begin(),pts.end())!=pts.end())continue;
   array<array<K,N>,N>S;for(int u=0;u<N;u++)for(int v=u;v<N;v++)S[u][v]=S[v][u]=sum(B[u],B[v],d);
   if(!seen.insert(partkey(S)).second)continue;retained++;dfs(B,d);
  }
 }
 cerr<<"third matching candidates "<<candidates<<" retained "<<retained<<'\n';
}
int main(int argc,char**argv){ROOTTYPE=argc>1?atoi(argv[1]):-1;if(ROOTTYPE==-2){cout<<types().size()<<'\n';return 0;}if(argc>2)shard=atoi(argv[2]);if(argc>3)nshards=atoi(argv[3]);assert(shard>=0&&shard<nshards);for(int i=2;i*i<=P;i++)assert(P%i);inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-int64_t(P/i)*inv[P%i]%P;AType A=root(ROOTTYPE);start=chrono::steady_clock::now();if(N==12&&TARGET==3&&ROOTTYPE>=0)third_centres(A);else dfs(A,ROOTD);report();cout<<"EXHAUSTED type "<<ROOTTYPE<<" shard "<<shard<<"/"<<nshards<<" roots "<<rootchildren<<'\n';}
