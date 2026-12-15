// Complete ten-point MSTD affine census with sharp 14-root classification.
// A118: seed-energy extension of A106 and uncovered-difference branch from A143.
// Quotient states are canonical RREF row spaces over p=65521; exact faithfulness
// follows from the integer relation-minor bound. Witnesses lifted by cofactors.
#include <algorithm>
#include <array>
#include <bit>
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
constexpr int P=65521,N=10,D=6;
using I=int64_t;using W=__int128_t;
using V=array<uint16_t,D>;
struct Line{uint64_t lo=0,hi=0;bool operator==(Line const&)const=default;bool operator<(Line const&o)const{return hi<o.hi||(hi==o.hi&&lo<o.lo);}};
struct LH{size_t operator()(Line const&v)const{return v.lo^(v.hi+0x9e3779b97f4a7c15ULL+(v.lo<<6)+(v.lo>>2));}};
struct Key{array<uint64_t,4> a{};bool operator==(Key const&)const=default;};
struct KH{size_t operator()(Key const&v)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:v.a)h^=a+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct State{array<V,N> a{};array<V,D> basis{};int d=6,b=8;uint8_t piv=63;};
array<uint16_t,P> inv{};
inline int add(int a,int b){int x=a+b;return x>=P?x-P:x;}
inline int sub(int a,int b){int x=a-b;return x<0?x+P:x;}
inline int mul(int a,int b){return uint64_t(a)*b%P;}
Line pack(V const&v,int d){Line k;for(int j=0;j<min(4,d);j++)k.lo|=uint64_t(v[j])<<(16*j);for(int j=4;j<d;j++)k.hi|=uint64_t(v[j])<<(16*(j-4));return k;}
V unpack(Line k,int d){V v{};for(int j=0;j<min(4,d);j++)v[j]=k.lo>>(16*j);for(int j=4;j<d;j++)v[j]=k.hi>>(16*(j-4));return v;}
Line direction(V const&a,V const&b,int d){V v{};int pivot=-1;for(int i=0;i<d;i++){v[i]=sub(a[i],b[i]);if(v[i])pivot=i;}if(pivot<0)abort();int u=inv[v[pivot]];for(int i=0;i<pivot;i++)v[i]=mul(v[i],u);v[pivot]=1;return pack(v,d);}
State quotient(State const&s,Line line){V v=unpack(line,s.d);int p=s.d-1;while(!v[p])p--;assert(v[p]==1);State t;t.d=s.d-1;t.b=s.b;int oldpivot=0,j=0;for(;oldpivot<D;oldpivot++)if((s.piv>>oldpivot)&1){if(j++==p)break;}assert(oldpivot<D);t.piv=s.piv&~(1<<oldpivot);auto project=[&](V const&w){V z{};int j=0;for(int k=0;k<s.d;k++)if(k!=p)z[j++]=sub(w[k],mul(w[p],v[k]));return z;};for(int i=0;i<N;i++)t.a[i]=project(s.a[i]);for(int i=0;i<D;i++)t.basis[i]=project(s.basis[i]);return t;}
Key key(State const&s){Key k;k.a[0]=s.piv;int off=16;for(int j=0;j<D;j++)if(!((s.piv>>j)&1))for(int i=0;i<s.d;i++){k.a[off/64]|=uint64_t(s.basis[j][i])<<(off%64);off+=16;}assert(off<=256);return k;}
struct Expr{Line k;uint8_t i,j;int8_t sign;};
V value(State const&s,Expr e){V v{};for(int i=0;i<s.d;i++)v[i]=e.sign==1?add(s.a[e.i][i],s.a[e.j][i]):sub(s.a[e.i][i],s.a[e.j][i]);return v;}
Expr expr(State const&s,int i,int j,int sign){Expr e{{},uint8_t(i),uint8_t(j),int8_t(sign)};e.k=pack(value(s,e),s.d);return e;}
void uniq(vector<Expr>&a){sort(a.begin(),a.end(),[](auto const&a,auto const&b){return a.k<b.k;});a.erase(unique(a.begin(),a.end(),[](auto const&a,auto const&b){return a.k==b.k;}),a.end());}
void outside(vector<Expr>&a,vector<Expr> const&b){size_t k=0,j=0;for(auto e:a){while(j<b.size()&&b[j].k<e.k)j++;if(j==b.size()||!(b[j].k==e.k))a[k++]=e;}a.resize(k);}
struct Sets{vector<Expr> U,E,F;};
Sets make_sets(State const&s){Sets z;z.U.reserve(45);z.E.reserve(10);z.F.reserve(100);for(int i=0;i<s.b;i++)for(int j=i;j<N;j++)z.U.push_back(expr(s,i,j,1));for(int i=s.b;i<N;i++)for(int j=i;j<N;j++)z.E.push_back(expr(s,i,j,1));for(int i=0;i<N;i++)for(int j=0;j<N;j++)z.F.push_back(expr(s,i,j,-1));uniq(z.U);uniq(z.E);uniq(z.F);outside(z.E,z.U);outside(z.F,z.U);return z;}
// All selected F values are distinct; choose as many as possible from one
// translate of B (whose internal collisions necessarily collapse points).
vector<int> choose(State const&s,Sets const&z){int e=z.E.size();vector<int> a;for(int c=s.b;c<N;c++){vector<int>b;for(int i=0;i<s.b;i++){Line k=expr(s,i,c,-1).k;auto it=lower_bound(z.F.begin(),z.F.end(),k,[](auto const&e,auto const&k){return e.k<k;});if(it!=z.F.end()&&it->k==k)b.push_back(it-z.F.begin());}if(b.size()>a.size())a=move(b);}if((int)a.size()>e)a.resize(e);for(int i=0;i<(int)z.F.size()&&(int)a.size()<e;i++)if(find(a.begin(),a.end(),i)==a.end())a.push_back(i);assert((int)a.size()==e);return a;}
// Signed permutations of the opposite pairs and arbitrary permutations of
// the other noncentral points preserve each simple core root.
V rootorbit(Line line,int d,int pairs){V v=unpack(line,d),best;best.fill(P);for(int i=0;i<d;i++)if(v[i])for(int sign:{1,-1}){V z{};int t=sign==1?inv[v[i]]:P-inv[v[i]];for(int j=0;j<d;j++){int x=mul(v[j],t);z[j]=j<pairs?min(x,P-x):x;}for(int j=0;j<d;j++)for(int k=j+1;k<d;k++)if((j<pairs)==(k<pairs)&&z[k]<z[j])swap(z[j],z[k]);best=min(best,z);}return best;}
// Exact determinant of an 8x8 matrix, with pivoting and Bareiss division.
I det8(array<array<I,8>,8> a){I prev=1,sgn=1;for(int k=0;k<7;k++){int p=k;while(p<8&&!a[p][k])p++;if(p==8)return 0;if(p!=k){swap(a[p],a[k]);sgn=-sgn;}I v=a[k][k];for(int i=k+1;i<8;i++){for(int j=k+1;j<8;j++){W z=W(a[i][j])*v-W(a[i][k])*a[k][j];if(z%prev)abort();z/=prev;if(z<INT64_MIN||z>INT64_MAX)abort();a[i][j]=(I)z;}a[i][k]=0;}prev=v;}return sgn*a[7][7];}
// Lift the modular equality pattern to the primitive integer coordinate vector.
array<I,N> lift(State const&s){assert(s.d==1);vector<array<I,9>> rows;array<pair<int,int>,P> rep;for(auto &x:rep)x={-1,-1};for(int i=0;i<N;i++)for(int j=i;j<N;j++){int x=add(s.a[i][0],s.a[j][0]);auto [u,v]=rep[x];if(u<0){rep[x]={i,j};continue;}array<I,9> a{};if(i)a[i-1]++;if(j)a[j-1]++;if(u)a[u-1]--;if(v)a[v-1]--;rows.push_back(a);}
 array<array<int,9>,9> basis{};vector<array<I,9>> orig;for(auto a:rows){array<int,9> v{};for(int j=0;j<9;j++)v[j]=(a[j]+P)%P;for(int k=0;k<9;k++)if(v[k]){if(basis[k][k]){int t=v[k];for(int j=k;j<9;j++)v[j]=sub(v[j],mul(t,basis[k][j]));}else{int t=inv[v[k]];for(int j=k;j<9;j++)basis[k][j]=mul(v[j],t);orig.push_back(a);break;}}}if(orig.size()!=8){cerr<<"rank-one lift rank "<<orig.size()<<"\n";exit(5);}array<I,N>a{};for(int j=0;j<9;j++){array<array<I,8>,8> m{};for(int i=0;i<8;i++){int k=0;for(int l=0;l<9;l++)if(l!=j)m[i][k++]=orig[i][l];}a[j+1]=(j%2?-1:1)*det8(m);}I g=0;for(auto x:a)g=gcd(g,abs(x));if(!g)abort();for(auto&x:a)x/=g;sort(a.begin(),a.end());I low=a[0];for(auto&x:a)x-=low;for(int i=1;i<N;i++)if(a[i]==a[i-1])abort();set<I> ss,dd;for(auto x:a)for(auto y:a){ss.insert(x+y);dd.insert(x-y);}if(ss.size()<=dd.size()){cerr<<"lift not MSTD\n";exit(5);}array<I,N>b;for(int i=0;i<N;i++)b[i]=a.back()-a[N-1-i];return min(a,b);}
array<unordered_set<Key,KH>,D+1> cache;
set<array<I,N>> found;
uint64_t nodes[D+1]{},dups[D+1]{},branches[D+1]{},dead[D+1]{},pruned[D+1]{},visits=0;
chrono::steady_clock::time_point start;
void report(){cerr<<"sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" found="<<found.size();for(int d=D;d>=1;d--)cerr<<" d"<<d<<":"<<nodes[d]<<","<<dups[d]<<","<<branches[d]<<","<<pruned[d]<<" cache="<<cache[d].size();cerr<<"\n";}
// Terminal dimension two: directions in P^1(F_p), normalized to (t,1)
// or (1,0) with index P. Count possible F losses before testing a child.
inline int dir2(V const&a,V const&b){int y=sub(a[1],b[1]);return y?mul(sub(a[0],b[0]),inv[y]):P;}
Line line2(int t){return {t==P?1ULL:uint64_t(t)|(1ULL<<16),0};}
array<int16_t,P+1> counts{};
struct Solver{
 int rootd=6,pairs=0,shard=0,shards=1;size_t roots=0;
 void dfs(State const&s){nodes[s.d]++;if(++visits%1000000==0)report();if(s.d>=2){auto k=key(s);if(!cache[s.d].insert(k).second){dups[s.d]++;return;}}
  if(s.d==1){static array<uint64_t,P> smark{},dmark{};static uint64_t stamp=0;++stamp;int sc=0,dc=0;for(int i=0;i<N;i++)for(int j=i;j<N;j++){int z=add(s.a[i][0],s.a[j][0]);if(smark[z]!=stamp){smark[z]=stamp;sc++;}if(i!=j){int x=sub(s.a[i][0],s.a[j][0]);if(!x)abort();x=min(x,P-x);if(dmark[x]!=stamp){dmark[x]=stamp;dc++;}}}if(sc>2*dc+1){auto a=lift(s);if(found.insert(a).second){cout<<"CLASS";for(auto x:a)cout<<" "<<x;cout<<"\n";cout.flush();}}else pruned[s.d]++;return;}
  Sets z=make_sets(s);int e=z.E.size(),f=z.F.size();if(e>f){cerr<<"unexpected noncollinear MSTD witness\n";exit(3);}if(!e){pruned[s.d]++;return;}
  vector<V> U,F;for(auto v:z.U)U.push_back(value(s,v));for(auto v:z.F)F.push_back(value(s,v));
  if(s.d==2){vector<int> touched,bad;for(int i=0;i<N;i++)for(int j=0;j<i;j++){int t=dir2(s.a[i],s.a[j]);if(counts[t]==0){counts[t]=-1;bad.push_back(t);}}auto bump=[&](int t){if(counts[t]<0)return;if(counts[t]++==0)touched.push_back(t);};for(int i=0;i<f;i++){for(auto const&u:U)bump(dir2(F[i],u));for(int j=0;j<i;j++)bump(dir2(F[i],F[j]));}vector<int> next;for(int t:touched){if(counts[t]>=f-e+1)next.push_back(t);else pruned[s.d]++;counts[t]=0;}for(int t:bad)counts[t]=0;for(int t:next){branches[s.d]++;dfs(quotient(s,line2(t)));}return;}
  unordered_set<Line,LH> bad,rel;bad.reserve(50);rel.reserve(1000);for(int i=0;i<N;i++)for(int j=0;j<i;j++)bad.insert(direction(s.a[i],s.a[j],s.d));auto ch=choose(s,z);auto push=[&](Line k){if(!bad.count(k))rel.insert(k);};for(int i:ch)for(auto const&u:U)push(direction(F[i],u,s.d));for(int i=0;i<e;i++)for(int j=0;j<i;j++)push(direction(F[ch[i]],F[ch[j]],s.d));vector<Line> lines(rel.begin(),rel.end());sort(lines.begin(),lines.end());
  if(s.d==rootd){set<V> seen;vector<Line> unique;for(auto l:lines)if(!pairs||seen.insert(rootorbit(l,s.d,pairs)).second)unique.push_back(l);roots=unique.size();cerr<<"ROOTS "<<roots<<" shard "<<shard<<"/"<<shards<<"\n";for(size_t i=0;i<unique.size();i++)if(i%shards==size_t(shard)){branches[s.d]++;dfs(quotient(s,unique[i]));}return;}
  for(auto l:lines){branches[s.d]++;dfs(quotient(s,l));}
 }
};
void init_basis(State&s){s.piv=(1<<s.d)-1;for(int i=0;i<s.d;i++)s.basis[i][i]=1;}
State core(int pairs,bool center){State s;s.b=2*pairs+center;s.d=pairs+N-s.b;init_basis(s);for(int i=0;i<2*pairs;i++)s.a[i][i/2]=i%2?P-1:1;for(int i=s.b;i<N;i++)s.a[i][pairs+i-s.b]=1;return s;}
State two_centres(int type){using Path=pair<int,int>;using Type=array<Path,4>;vector<Path> options{{0,0}};for(int l=1;l<=6;l++){options.push_back({l,0});if(l%2)options.push_back({l,1});}vector<Type> types;Type a;auto gen=[&](auto&&self,int i,int lo,int z,int o)->void{if(i==4){if(z==3&&o==3)types.push_back(a);return;}for(int j=lo;j<(int)options.size();j++){auto[l,c]=options[j];int nz=z,no=o;for(int k=0;k<l;k++)((c+k)%2==0?nz:no)++;if(nz<=3&&no<=3){a[i]=options[j];self(self,i+1,j,nz,no);}}};gen(gen,0,0,0,0);if(types.size()!=12||type<0||type>=12)abort();State s;s.b=6;s.d=5;init_basis(s);vector<V>B,C;for(int j=0;j<4;j++){auto[l,c]=types[type][j];V v{};v[j+1]=1;for(int i=0;i<=l;i++){bool inB=(i>0&&(c+i-1)%2==0)||(i<l&&(c+i)%2==0);(inB?B:C).push_back(v);for(auto&x:v)if(x)x=P-x;if((c+i)%2==1)v[0]=add(v[0],1);}}if(B.size()!=6||C.size()!=4)abort();int j=0;for(auto v:B)s.a[j++]=v;for(auto v:C)s.a[j++]=v;return s;}
int main(int argc,char**argv){for(int i=2;i*i<=P;i++)assert(P%i!=0);inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-uint64_t(P/i)*inv[P%i]%P;int root=argc>1?atoi(argv[1]):0;if(root<0||root>=14)return 2;Solver sol;State s=root==0?core(4,false):root==1?core(3,true):two_centres(root-2);sol.rootd=s.d;sol.pairs=root==0?4:root==1?3:0;if(argc>3){sol.shard=atoi(argv[2]);sol.shards=atoi(argv[3]);}if(sol.shards<1||sol.shard<0||sol.shard>=sol.shards)return 2;start=chrono::steady_clock::now();sol.dfs(s);report();cout<<"EXHAUSTED root="<<root<<" shard="<<sol.shard<<"/"<<sol.shards<<" roots="<<sol.roots<<" classes="<<found.size()<<"\n";}
