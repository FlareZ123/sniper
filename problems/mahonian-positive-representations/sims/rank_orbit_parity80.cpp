// Exact parity sieve via independent consecutive-rank block orbits.
// g++ -O3 -march=native -fopenmp -std=c++17 rank_orbit_parity80.cpp -o rank_orbit_parity80
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <random>
#include <string>
#include <type_traits>
#include <unordered_map>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint32_t; using V=uint64_t;
constexpr int MAXN=20,D=34,K=32;
const int piv[D]={0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30};
using Word=array<int,MAXN>;
struct Occ{int o,i,j,k;};
struct PairOcc{int o,i,j,k,swap;};
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
vector<Occ> occurrences(int n){vector<Occ> v;auto add=[&](int o,int i,int j,int k){v.push_back({o,i,j,k});};add(0,0,1,2);add(6,n-3,n-2,n-1);for(int i=1;i<n-3;i++)add(12,i,i+1,i+2);for(int i=1;i<n-1;i++)add(18,0,i,n-1);for(int i=2;i<n;i++){add(24,0,1,i);add(30,0,i-1,i);}for(int i=0;i<n-2;i++){add(36,i,n-2,n-1);add(42,i,i+1,n-1);}return v;}
array<long long,D> sums(int n){Word w{};iota(w.begin(),w.begin()+n,0);auto occ=occurrences(n);array<long long,D>S{};do{array<int,50> f{};for(auto a:occ)f[a.o+typ(w[a.i],w[a.j],w[a.k])]++;f[48+(w[0]>w[n-1])]++;for(int i=0;i<D;i++)S[i]+=f[piv[i]];}while(next_permutation(w.begin(),w.begin()+n));return S;}
array<U,50> rawmap{};
void setup(){auto A=sums(4),B=sums(5);long long det=A[0]*B[8]-A[8]*B[0];assert(det);int j=0;for(int i=0;i<D;i++)if(i!=0&&i!=8){long long u=-A[i]*B[8]+A[8]*B[i],v=-A[0]*B[i]+A[i]*B[0];assert(u%det==0&&v%det==0);u/=det;v/=det;rawmap[piv[0]]|=U(u&1)<<j;rawmap[piv[8]]|=U(v&1)<<j;rawmap[piv[i]]=U(1)<<j++;}assert(j==32);}
int mak(const Word&w,int n){int ans=0;U tail=(U(1)<<n)-1;for(int i=0;i<n-1;i++){int u=w[i],v=w[i+1];tail^=U(1)<<u;if(u>v){ans+=v+1+__builtin_popcount(tail&((U(1)<<u)-(U(1)<<(v+1))));}}return ans;}
int literal_mak(const Word&w,int n){int m=0;for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){m++;for(int j=0;j<i;j++)m+=(w[j]<w[i+1]);for(int j=i+2;j<n;j++)m+=(w[j]<w[i]);}return m;}
struct Span{
 array<U,K> row{},code{};vector<U>b;
 void add(U x){U y=x,c=0;for(int i=31;i>=0;i--)if(y>>i&1){if(row[i]){y^=row[i];c^=code[i];}else{row[i]=y;code[i]=c^(U(1)<<b.size());b.push_back(x);return;}}}
 U encode(U x)const{U c=0;for(int i=31;i>=0;i--)if(x>>i&1){assert(row[i]);x^=row[i];c^=code[i];}assert(x==0);return c;}
};
struct LUT{
 array<U,65536>lo{},hi{};
 LUT()=default;
 explicit LUT(const vector<U>&images){assert(images.size()<=32);for(int i=1;i<65536;i++){int j=__builtin_ctz(i);lo[i]=lo[i&(i-1)]^(j<(int)images.size()?images[j]:0);hi[i]=hi[i&(i-1)]^(j+16<(int)images.size()?images[j+16]:0);}}
 U operator()(U x)const{return lo[x&65535]^hi[x>>16];}
};
LUT eval_lut(const Span&s){vector<U>v(32);for(int i=0;i<32;i++)for(size_t j=0;j<s.b.size();j++)if(s.b[j]>>i&1)v[i]|=U(1)<<j;return LUT(v);}
vector<U> dual(const vector<U>&b){assert(b.size()==32);array<U,32>a{},v{};for(int i=0;i<32;i++){a[i]=b[i];v[i]=U(1)<<i;}for(int i=0;i<32;i++){int j=i;while(j<32&&!(a[j]>>i&1))j++;assert(j<32);swap(a[i],a[j]);swap(v[i],v[j]);for(j=0;j<32;j++)if(j!=i&&(a[j]>>i&1)){a[j]^=a[i];v[j]^=v[i];}}vector<U>d(32);for(int i=0;i<32;i++)for(int j=0;j<32;j++)if(v[i]>>j&1)d[j]|=U(1)<<i;for(int i=0;i<32;i++)for(int j=0;j<32;j++)assert(__builtin_parity(b[i]&d[j])==(i==j));return d;}
struct Model{
 int n,k; vector<Occ> occ; array<vector<PairOcc>,MAXN*MAXN> pairOcc;
 array<array<U,6>,8> col{}; U ep[2]{}; int swtype[6][3]{}; bool empty[MAXN][MAXN]{};
 explicit Model(int n):n(n),k(n/2),occ(occurrences(n)){
  for(int i=0;i<8;i++)for(int t=0;t<6;t++)col[i][t]=rawmap[6*i+t];ep[0]=rawmap[48];ep[1]=rawmap[49];
  int x[3]={0,1,2};do{int t=typ(x[0],x[1],x[2]);int s=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){swap(x[i],x[j]);swtype[t][s++]=typ(x[0],x[1],x[2]);swap(x[i],x[j]);}}while(next_permutation(x,x+3));
  for(auto a:occ){int p[3]={a.i,a.j,a.k};int s=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){pairOcc[p[i]*MAXN+p[j]].push_back({a.o,a.i,a.j,a.k,s++});}}
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)empty[i][j]=pairOcc[i*MAXN+j].empty()&&!(i==0&&j==n-1);
 }
 U eval(const Word&w)const{U a=ep[w[0]>w[n-1]];for(auto x:occ)a^=col[x.o/6][typ(w[x.i],w[x.j],w[x.k])];return a;}
 U diff(const Word&w,int p,int q)const{U a=0;if(p==0&&q==n-1)a^=ep[0]^ep[1];for(auto x:pairOcc[p*MAXN+q]){int t=typ(w[x.i],w[x.j],w[x.k]);a^=col[x.o/6][t]^col[x.o/6][swtype[t][x.swap]];}return a;}
 int delta_mak(const Word&w,int p,int q)const{assert(p<q&&w[q]==w[p]+1);if(q==p+1)return w[p]+1;return (w[p]>w[p+1])-(w[q-1]>w[q]);}
};
struct Test{Span s;vector<V>zero;LUT L;V nz=0,orbits=0,leaves=0,kept=0;bool exact=false;bool test(U x)const{U y=L(x);return (zero[y>>6]>>(y&63))&1;}};
template<class T> void wht(vector<T>&v){size_t m=v.size();for(size_t h=1;h<m;h*=2){size_t blocks=m/(2*h);size_t k=min(h,size_t(32768));size_t per=h/k;size_t tasks=blocks*per;
 #pragma omp parallel for schedule(static)
 for(size_t t=0;t<tasks;t++){size_t i=(t/per)*2*h+(t%per)*k;for(size_t j=i;j<i+k;j++){T a=v[j],b=v[j+h];v[j]=a+b;v[j+h]=a-b;}}
 }}
// A basis of independent pair differences with their affine sign characters.
struct AffineBasis{array<U,32> a{};U rhs=0;int d=0;U rows[10]{};int signs[10]{};bool add(U x,int b){for(int i=31;i>=0;i--)if(x>>i&1){if(a[i]){x^=a[i];b^=(rhs>>i)&1;}else{a[i]=x;rhs|=U(b)<<i;rows[d]=x;signs[d]=b;d++;return true;}}return b==0;}};
struct OrbitCounts{V leaves=0,kept=0,pruned=0;array<V,11>ranks{};OrbitCounts&operator+=(const OrbitCounts&o){leaves+=o.leaves;kept+=o.kept;pruned+=o.pruned;for(int j=0;j<11;j++)ranks[j]+=o.ranks[j];return *this;}};
// Recursion over multiset permutations, assigning low member before high member.
// Only pruning before a leaf: a completed pair appears in no correction occurrence
// and has odd MAK difference. Other incompatible affine signs are pruned at leaves.
template<class T> struct Enumerator{
 const Model&M;const LUT&enc;U base;int r;vector<T>&v;bool atomic,diagnostic;
 Word w{};array<int,10> first{},second{};OrbitCounts counts;
 Enumerator(const Model&M,const LUT&enc,U base,int r,vector<T>&v,bool atomic,bool diagnostic):M(M),enc(enc),base(base),r(r),v(v),atomic(atomic),diagnostic(diagnostic){}
 void addbin(U j,T a){assert(j<v.size());if(atomic){
 #pragma omp atomic update
  v[j]+=a;
 }else v[j]+=a;}
 void leaf(){counts.leaves++;AffineBasis B;for(int j=0;j<M.k;j++){int p=first[j],q=second[j];int b=M.delta_mak(w,p,q)&1;U a=M.diff(w,p,q);if(diagnostic){auto z=w;swap(z[p],z[q]);assert((M.eval(w)^M.eval(z))==a);assert((mak(z,M.n)-mak(w,M.n))==M.delta_mak(w,p,q));assert(mak(w,M.n)==literal_mak(w,M.n));}if(!B.add(a,b))return;}
  counts.kept++;counts.ranks[B.d]++;U a0=enc(M.eval(w)^base);assert((V(a0)>>r)==0);int b0=mak(w,M.n)&1;
  U rows[10];for(int j=0;j<B.d;j++){rows[j]=enc(B.rows[j]);assert((V(rows[j])>>r)==0);}T mult=T(1)<<(M.k-B.d);if(b0)mult=T(0)-mult;U curr=a0;T z=mult;addbin(curr,z);for(U i=1;i<(U(1)<<B.d);i++){int j=__builtin_ctz(i);curr^=rows[j];if(B.signs[j])z=T(0)-z;addbin(curr,z);}
 }
 void rec(int pos,U opened,U closed,bool odd){if(pos==M.n){leaf();return;}U all=(U(1)<<M.k)-1;U av=all&~closed;while(av){int j=__builtin_ctz(av);U bit=U(1)<<j;av^=bit;if(opened&bit){int p=first[j];w[pos]=2*j+1;if(M.empty[p][pos]&&(M.delta_mak(w,p,pos)&1)){counts.pruned++;continue;}second[j]=pos;rec(pos+1,opened,closed|bit,odd);}else{w[pos]=2*j;first[j]=pos;rec(pos+1,opened|bit,closed,odd);}}
  if(M.n%2&&!odd){w[pos]=M.n-1;rec(pos+1,opened,closed,true);}
 }
 // Enumerate all two-letter prefixes, then distribute disjoint subtrees.
 struct Prefix{Word w{};array<int,10>first{},second{};U opened=0,closed=0;bool odd=false;};
 void prefixes(int pos,U opened,U closed,bool odd,int depth,vector<Prefix>&out){if(pos==depth){out.push_back({w,first,second,opened,closed,odd});return;}U av=((U(1)<<M.k)-1)&~closed;while(av){int j=__builtin_ctz(av);U bit=U(1)<<j;av^=bit;if(opened&bit){int p=first[j];w[pos]=2*j+1;if(M.empty[p][pos]&&(M.delta_mak(w,p,pos)&1))continue;second[j]=pos;prefixes(pos+1,opened,closed|bit,odd,depth,out);}else{w[pos]=2*j;first[j]=pos;prefixes(pos+1,opened|bit,closed,odd,depth,out);}}if(M.n%2&&!odd){w[pos]=M.n-1;prefixes(pos+1,opened,closed,true,depth,out);}}
};
V fact(int n){V z=1;for(int i=2;i<=n;i++){assert(z<=numeric_limits<V>::max()/i);z*=i;}return z;}
// All retained rows are checked to lie in the sampled affine span. The sampling
// only proposes a compression basis; it is not used as a coverage premise.
Span affine_span(const Model&M,U base){Span s;Word w{};iota(w.begin(),w.begin()+M.n,0);if(M.n<=6){do{s.add(M.eval(w)^base);}while(next_permutation(w.begin(),w.begin()+M.n));}else{mt19937 rng(80124169+M.n);for(int j=0;j<20000;j++){shuffle(w.begin(),w.begin()+M.n,rng);s.add(M.eval(w)^base);}}return s;}
template<class T> Test make_test(int n, bool diag){double st=omp_get_wtime();Model M(n);Word w{};iota(w.begin(),w.begin()+n,0);U base=M.eval(w);Span s=affine_span(M,base);int r=s.b.size();assert(r<=30);Span full=s;for(int i=0;i<32;i++)full.add(U(1)<<i);assert(full.b.size()==32);vector<U>images(32);for(int i=0;i<32;i++)images[i]=full.encode(U(1)<<i);LUT enc(images);size_t m=size_t(1)<<r;cerr<<"S"<<n<<" affine rank "<<r<<" array "<<m*sizeof(T)<<" bytes\n";vector<T>v(m);OrbitCounts total;
 Enumerator<T> root(M,enc,base,r,v,false,diag);vector<typename Enumerator<T>::Prefix> P;int depth=min(n,3);root.prefixes(0,0,0,false,depth,P);
 #pragma omp parallel
 {Enumerator<T>E(M,enc,base,r,v,omp_get_num_threads()>1,diag);OrbitCounts local;
 #pragma omp for schedule(dynamic,1)
 for(size_t i=0;i<P.size();i++){auto&p=P[i];E.w=p.w;E.first=p.first;E.second=p.second;E.rec(depth,p.opened,p.closed,p.odd);}
 #pragma omp critical
 total+=E.counts;
 }
 V orbits=fact(n)>>M.k;assert(total.kept<=total.leaves&&total.leaves<=orbits);V retained=total.kept<<M.k;
 // A zero modulo 2^bits is an exact zero whenever retained<2^bits.
 // Otherwise it remains a valid necessary gate, but is labelled modular.
 bool exact=sizeof(T)==8||retained<(V(1)<<(8*sizeof(T)%64));
 cerr<<"S"<<n<<" canonical "<<orbits<<" leaves "<<total.leaves<<" kept "<<total.kept<<" retained bound "<<retained<<" exact "<<exact<<" enumeration sec "<<omp_get_wtime()-st<<" ranks";for(int j=0;j<=M.k;j++)cerr<<' '<<total.ranks[j];cerr<<'\n';
 if(diag){assert(n<=8);vector<T> brute(m);iota(w.begin(),w.begin()+n,0);do{U a=enc(M.eval(w)^base);assert((V(a)>>r)==0);assert(mak(w,n)==literal_mak(w,n));brute[a]+=(mak(w,n)&1)?T(0)-T(1):T(1);}while(next_permutation(w.begin(),w.begin()+n));assert(brute==v);cerr<<"literal signed row measure PASS\n";}
 wht(v);Test out;out.s=s;out.L=eval_lut(s);out.zero.resize((m+63)/64);for(size_t j=0;j<m;j++)if(v[j]==0){out.zero[j>>6]|=V(1)<<(j&63);out.nz++;}out.orbits=orbits;out.leaves=total.leaves;out.kept=total.kept;out.exact=exact;cerr<<"S"<<n<<" zero "<<out.nz<<" / "<<m<<" seconds "<<omp_get_wtime()-st<<"\n";return out;}
Test get_test(int n,bool diag=false){Model M(n);Word w{};iota(w.begin(),w.begin()+n,0);int r=affine_span(M,M.eval(w)).b.size();if(n<=12)return make_test<U>(n,diag);if(r<=28)return make_test<V>(n,diag);return make_test<U>(n,diag);}
void save(const string&name,const vector<U>&cand){ofstream f(name,ios::binary);assert(f);f.write(reinterpret_cast<const char*>(cand.data()),cand.size()*sizeof(U));assert(f);}
vector<U>load(const string&name){ifstream f(name,ios::binary|ios::ate);assert(f);auto n=f.tellg();assert(n>=0&&n%4==0);vector<U>v(n/4);f.seekg(0);f.read(reinterpret_cast<char*>(v.data()),n);assert(f);assert(is_sorted(v.begin(),v.end())&&adjacent_find(v.begin(),v.end())==v.end());return v;}
// Larger consecutive-rank blocks: each length<=3 occurrence can depend on
// relative ranks inside at most one block. The orbit row measure factors.
constexpr int MAXB=6,MAXG=10,MAXPAIR=15,MAXTRI=20;
struct PermSig{U inv=0,desc[2]{};V tri=0;};
struct BlockTables{
 int b=0,np=0,nt=0;int pi[MAXB][MAXB]{},ti[MAXB][MAXB][MAXB]{};vector<PermSig>P;
 explicit BlockTables(int b=1):b(b){
  for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)pi[i][j]=np++;
  for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)for(int k=j+1;k<b;k++)ti[i][j][k]=nt++;
  assert(np<=MAXPAIR&&nt<=MAXTRI);array<int,MAXB>a{};iota(a.begin(),a.begin()+b,0);
  do{PermSig s;for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)if(a[i]>a[j])s.inv|=U(1)<<pi[i][j];for(int i=0;i+1<b;i++)if(a[i]>a[i+1]){int z=a[i+1]+1;for(int j=i+2;j<b;j++)z+=(a[i+1]<a[j]&&a[j]<a[i]);for(int p=0;p<2;p++)if((z+p)&1)s.desc[p]|=U(1)<<i;}for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)for(int k=j+1;k<b;k++)s.tri|=V(typ(a[i],a[j],a[k]))<<(3*ti[i][j][k]);P.push_back(s);}while(next_permutation(a.begin(),a.begin()+b));assert(P.size()==fact(b));
 }
};
struct Work{array<U,MAXPAIR>pw{};array<array<U,6>,MAXTRI>tw{};U ext=0,adj=0,ap=0,at=0;int parity=0;};
struct LocalTerm{V tri=0;U inv=0;int coeff=0;};
bool local_less(const LocalTerm&a,const LocalTerm&b){return a.inv<b.inv||(a.inv==b.inv&&a.tri<b.tri);}
using Measure=vector<pair<U,int64_t>>;
void compress(Measure&v){sort(v.begin(),v.end(),[](auto&a,auto&b){return a.first<b.first;});size_t j=0;for(size_t i=0;i<v.size();){size_t k=i+1;int64_t c=v[i].second;while(k<v.size()&&v[k].first==v[i].first)c+=v[k++].second;if(c)v[j++]={v[i].first,c};i=k;}v.resize(j);}
struct LocalCache{
 unordered_map<V,vector<LocalTerm>>m[MAXB+1];size_t records=0,entries=0;V hits=0,misses=0;
 const vector<LocalTerm>& get(const BlockTables&T,const Work&w){
  V key=V(w.ext)|(V(w.adj)<<15)|(V(w.parity)<<20)|(V(w.ap)<<21)|(V(w.at)<<36);
  auto& C=m[T.b];auto it=C.find(key);if(it!=C.end()){hits++;return it->second;}misses++;
  if(entries>=100000||records>=1500000){for(auto&a:m)a.clear();records=entries=0;}
  V tm=0;for(U bits=w.at;bits;bits&=bits-1)tm|=V(7)<<(3*__builtin_ctz(bits));vector<LocalTerm> v;v.reserve(T.P.size());
  if(!w.ap&&!w.at){int c=0;for(auto&s:T.P)c+=(__builtin_parity(s.inv&w.ext)^__builtin_parity(s.desc[w.parity]&w.adj))?-1:1;if(c)v.push_back({0,0,c});}
  else{for(auto&s:T.P)v.push_back({s.tri&tm,s.inv&w.ap,(__builtin_parity(s.inv&w.ext)^__builtin_parity(s.desc[w.parity]&w.adj))?-1:1});sort(v.begin(),v.end(),local_less);size_t j=0;for(size_t i=0;i<v.size();){size_t k=i+1;int c=v[i].coeff;while(k<v.size()&&v[k].inv==v[i].inv&&v[k].tri==v[i].tri)c+=v[k++].coeff;if(c)v[j++]={v[i].tri,v[i].inv,c};i=k;}v.resize(j);}
  records+=v.size();entries++;return C.emplace(key,move(v)).first->second;
 }
 Measure measure(const BlockTables&T,const Work&w){const auto& terms=get(T,w);Measure v;v.reserve(terms.size());for(auto&s:terms){U r=0;for(U bits=s.inv;bits;bits&=bits-1)r^=w.pw[__builtin_ctz(bits)];for(U bits=w.at;bits;bits&=bits-1){int j=__builtin_ctz(bits);r^=w.tw[j][(s.tri>>(3*j))&7];}v.emplace_back(r,s.coeff);}compress(v);return v;}
};
struct BlockModel{
 const Model&M;vector<int> sizes,start;vector<BlockTables>T;int g;
 BlockModel(const Model&M,vector<int> b):M(M),sizes(move(b)),g(sizes.size()){assert(g>0&&g<=MAXG);for(int i=0;i<=MAXB;i++)T.emplace_back(max(1,i));int n=0;for(int s:sizes){assert(s>=1&&s<=MAXB);start.push_back(n);n+=s;}assert(n==M.n);}
};
struct BlockCounts{V leaves=0,kept=0,terms=0,hits=0,misses=0;BlockCounts&operator+=(const BlockCounts&o){leaves+=o.leaves;kept+=o.kept;terms+=o.terms;hits+=o.hits;misses+=o.misses;return *this;}};
template<class T> struct BlockEnumerator{
 const BlockModel&B;const LUT&enc;U base;int r;vector<T>&v;bool atomic,diag;
 Word w{},group{},local{};array<array<int,MAXB>,MAXG>pos{};array<int,MAXG>count{};LocalCache cache;BlockCounts stats;
 BlockEnumerator(const BlockModel&B,const LUT&enc,U base,int r,vector<T>&v,bool atomic,bool diag):B(B),enc(enc),base(base),r(r),v(v),atomic(atomic),diag(diag){}
 void addbin(U j,T a){assert(j<v.size());if(atomic){
 #pragma omp atomic update
 v[j]+=a;
 }else v[j]+=a;}
 void leaf(){stats.leaves++;const Model&M=B.M;array<Work,MAXG> W{};U a0=M.ep[w[0]>w[M.n-1]];
  if(group[0]==group[M.n-1]){int g=group[0];auto&t=B.T[B.sizes[g]];W[g].pw[t.pi[local[0]][local[M.n-1]]]^=M.ep[0]^M.ep[1];}
  for(auto a:M.occ){int pp[3]={a.i,a.j,a.k};int g[3]={group[a.i],group[a.j],group[a.k]};int t=typ(w[a.i],w[a.j],w[a.k]);a0^=M.col[a.o/6][t];
   if(g[0]==g[1]&&g[1]==g[2]){int k=g[0];auto&Tb=B.T[B.sizes[k]];int j=Tb.ti[local[a.i]][local[a.j]][local[a.k]];assert(t==0);for(int z=1;z<6;z++)W[k].tw[j][z]^=M.col[a.o/6][z]^M.col[a.o/6][0];}
   else{int k=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++,k++)if(g[i]==g[j]){int h=g[i];auto&Tb=B.T[B.sizes[h]];int p=Tb.pi[local[pp[i]]][local[pp[j]]];W[h].pw[p]^=M.col[a.o/6][t]^M.col[a.o/6][M.swtype[t][k]];}}
  }
  if(diag)assert(a0==M.eval(w));
  array<Measure,MAXG> measures;int64_t scalar=1;vector<int>active;
  for(int h=0;h<B.g;h++){auto&Tb=B.T[B.sizes[h]];auto&Q=W[h];int b=Tb.b;Q.parity=B.start[h]&1;bool A[MAXB]{},C[MAXB]{};for(int i=0;i<b;i++){int p=pos[h][i];A[i]=p+1<M.n&&group[p+1]<h;C[i]=p>0&&group[p-1]>h;if(i+1<b&&p+1==pos[h][i+1])Q.adj|=U(1)<<i;}
   for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)if(A[i]!=C[j])Q.ext|=U(1)<<Tb.pi[i][j];for(int i=0;i<Tb.np;i++)if(Q.pw[i])Q.ap|=U(1)<<i;for(int i=0;i<Tb.nt;i++)if(any_of(Q.tw[i].begin(),Q.tw[i].end(),[](U z){return z!=0;}))Q.at|=U(1)<<i;
   if(diag){Word z=w;array<int,MAXB> a{};iota(a.begin(),a.begin()+b,0);size_t it=0;int old=mak(w,M.n);do{auto s=Tb.P[it++];U rr=0;for(U bits=s.inv&Q.ap;bits;bits&=bits-1)rr^=Q.pw[__builtin_ctz(bits)];for(U bits=Q.at;bits;bits&=bits-1){int j=__builtin_ctz(bits);rr^=Q.tw[j][(s.tri>>(3*j))&7];}for(int j=0;j<b;j++)z[pos[h][j]]=B.start[h]+a[j];assert((M.eval(z)^a0)==rr);int dm=__builtin_parity(s.inv&Q.ext)^__builtin_parity(s.desc[Q.parity]&Q.adj);assert(((mak(z,M.n)-old)&1)==dm);}while(next_permutation(a.begin(),a.begin()+b));}
   auto m=cache.measure(Tb,Q);if(m.empty())return;if(m.size()==1&&m[0].first==0)scalar*=m[0].second;else{measures[h]=move(m);active.push_back(h);}
  }
  stats.kept++;if(mak(w,M.n)&1)scalar=-scalar;U row=enc(a0^base);assert((V(row)>>r)==0);sort(active.begin(),active.end(),[&](int i,int j){return measures[i].size()<measures[j].size();});Measure prod{{0,scalar}};for(int h:active){Measure next;assert(prod.size()<=fact(M.n)/measures[h].size());next.reserve(prod.size()*measures[h].size());for(auto[a,c]:prod)for(auto[b,d]:measures[h])next.emplace_back(a^b,c*d);compress(next);prod=move(next);if(prod.empty())return;}
  stats.terms+=prod.size();for(auto[a,c]:prod){U j=enc(a);assert((V(j)>>r)==0);addbin(row^j,T(c));}
 }
 void put(int p,int h){int i=count[h]++;group[p]=h;local[p]=i;pos[h][i]=p;w[p]=B.start[h]+i;}
 void rec(int p){if(p==B.M.n){leaf();return;}for(int h=0;h<B.g;h++)if(count[h]<B.sizes[h]){put(p,h);rec(p+1);count[h]--;}}
 struct Prefix{Word w,group,local;array<array<int,MAXB>,MAXG>pos;array<int,MAXG>count;};
 void prefixes(int p,int depth,vector<Prefix>&out){if(p==depth){out.push_back({w,group,local,pos,count});return;}for(int h=0;h<B.g;h++)if(count[h]<B.sizes[h]){put(p,h);prefixes(p+1,depth,out);count[h]--;}}
};
vector<int> balanced_blocks(int n,int cap){assert(cap>=2&&cap<=MAXB);int g=(n+cap-1)/cap;vector<int>b(g,n/g);for(int i=0;i<n%g;i++)b[i]++;return b;}
template<class T> Test make_block_test(int n,int cap,bool diag){double st=omp_get_wtime();Model M(n);auto sizes=balanced_blocks(n,cap);BlockModel B(M,sizes);Word w{};iota(w.begin(),w.begin()+n,0);U base=M.eval(w);Span s=affine_span(M,base);int r=s.b.size();assert(r<=28);Span full=s;for(int i=0;i<32;i++)full.add(U(1)<<i);assert(full.b.size()==32);vector<U>images(32);for(int i=0;i<32;i++)images[i]=full.encode(U(1)<<i);LUT enc(images);size_t m=size_t(1)<<r;cerr<<"S"<<n<<" BLOCKS";for(int b:sizes)cerr<<' '<<b;cerr<<" affine rank "<<r<<" array "<<m*sizeof(T)<<" bytes\n";vector<T>v(m);BlockCounts total;
 BlockEnumerator<T> root(B,enc,base,r,v,false,diag);vector<typename BlockEnumerator<T>::Prefix>P;int depth=min(n,5);root.prefixes(0,depth,P);
 #pragma omp parallel
 {BlockEnumerator<T>E(B,enc,base,r,v,omp_get_num_threads()>1,diag);
 #pragma omp for schedule(dynamic,1)
 for(size_t i=0;i<P.size();i++){auto&p=P[i];E.w=p.w;E.group=p.group;E.local=p.local;E.pos=p.pos;E.count=p.count;E.rec(depth);}
 E.stats.hits=E.cache.hits;E.stats.misses=E.cache.misses;
 #pragma omp critical
 total+=E.stats;
 }
 V orbits=fact(n),orbit_size=1;for(int b:sizes)orbit_size*=fact(b);assert(orbits%orbit_size==0);orbits/=orbit_size;assert(total.leaves==orbits&&total.kept<=orbits);V retained=total.kept*orbit_size;bool exact=sizeof(T)==8||retained<(V(1)<<(8*sizeof(T)%64));cerr<<"S"<<n<<" canonical "<<orbits<<" kept "<<total.kept<<" retained bound "<<retained<<" exact "<<exact<<" terms "<<total.terms<<" cache hits "<<total.hits<<" misses "<<total.misses<<" enumeration sec "<<omp_get_wtime()-st<<'\n';
 if(diag){assert(n<=8);vector<T>brute(m);iota(w.begin(),w.begin()+n,0);do{U a=enc(M.eval(w)^base);assert((V(a)>>r)==0);assert(mak(w,n)==literal_mak(w,n));brute[a]+=(mak(w,n)&1)?T(0)-T(1):T(1);}while(next_permutation(w.begin(),w.begin()+n));assert(brute==v);cerr<<"block literal signed row measure PASS\n";}
 wht(v);Test out;out.s=s;out.L=eval_lut(s);out.zero.resize((m+63)/64);for(size_t j=0;j<m;j++)if(v[j]==0){out.zero[j>>6]|=V(1)<<(j&63);out.nz++;}out.orbits=orbits;out.leaves=orbits;out.kept=total.kept;out.exact=exact;cerr<<"S"<<n<<" zero "<<out.nz<<" / "<<m<<" seconds "<<omp_get_wtime()-st<<"\n";return out;}
Test get_block_test(int n,int cap,bool diag=false){if(n<=12)return make_block_test<U>(n,cap,diag);return make_block_test<V>(n,cap,diag);}

int main(int argc,char**argv){setup();if(argc>1&&string(argv[1])=="diagnostic"){assert(argc==4);get_block_test(stoi(argv[2]),stoi(argv[3]),true);return 0;}int last=argc>1?stoi(argv[1]):12;assert(last>=6&&last<=20);int cap=argc==5?stoi(argv[4]):0;vector<U>cand;int start=7;if(argc>2){start=stoi(argv[2]);assert((argc==4||argc==5)&&start>=7&&start<=last);cand=load(argv[3]);}else{Test t4=get_test(4,true),t5=get_test(5,true),t6=get_test(6,true);int r=t5.s.b.size();Span full=t5.s;for(int i=0;i<32;i++)full.add(U(1)<<i);assert(full.b.size()==32);auto d=dual(full.b);LUT base(d);vector<U>ker(size_t(1)<<(32-r));for(size_t j=0;j<ker.size();j++)ker[j]=base(U(j)<<r);V c45=0,c456=0;size_t m=size_t(1)<<r;vector<U> v4(r),v6(r),k4(ker.size()),k6(ker.size());for(int j=0;j<r;j++){v4[j]=t4.L(d[j]);v6[j]=t6.L(d[j]);}LUT l4(v4),l6(v6);for(size_t j=0;j<ker.size();j++){k4[j]=t4.L(ker[j]);k6[j]=t6.L(ker[j]);}size_t n4=size_t(1)<<t4.s.b.size();vector<vector<unsigned char>> good4(n4);assert(ker.size()<=256);for(size_t u=0;u<n4;u++)for(size_t j=0;j<ker.size();j++){U z=U(u)^k4[j];if((t4.zero[z>>6]>>(z&63))&1)good4[u].push_back(j);}
 #pragma omp parallel
 {vector<U>local;V a45=0,a456=0;
 #pragma omp for schedule(static)
 for(size_t y=0;y<m;y++){if(!((t5.zero[y>>6]>>(y&63))&1))continue;U x0=base(y),u=l4(y),v=l6(y);const auto& good=good4[u];a45+=good.size();for(unsigned char j:good){U z=v^k6[j];if(!((t6.zero[z>>6]>>(z&63))&1))continue;a456++;local.push_back(x0^ker[j]);}}
 #pragma omp critical
 {c45+=a45;c456+=a456;cand.insert(cand.end(),local.begin(),local.end());}
 }cerr<<"S4/S5 pass "<<c45<<"; S4..S6 pass "<<c456<<"\n";assert(c45==249429856&&c456==35691144);sort(cand.begin(),cand.end());save("parity_pair80_6.bin",cand);}
 for(int n=start;n<=last;n++){Test t=cap?get_block_test(n,cap,false):get_test(n,false);size_t j=0;for(U x:cand)if(t.test(x))cand[j++]=x;cand.resize(j);cerr<<"through S"<<n<<" pass "<<j<<" exact "<<t.exact<<"\n";if(start==7&&n<=11){size_t expect[]={2986112,667968,450768,422112,412912};assert(j==expect[n-7]);}save(string(cap?"parity_block80_":"parity_pair80_")+to_string(n)+".bin",cand);if(cand.empty())break;}
 cerr<<"PASS "<<cand.size()<<" residues\n";
 return 0;
}
