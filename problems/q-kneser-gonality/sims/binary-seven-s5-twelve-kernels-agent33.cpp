#include <numeric>
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std; using U=uint32_t;using U64=uint64_t;
U shift(U m,int t){for(int i=0;i<5;i++)if(t>>i&1){int s=1<<i;U lo=(i==0?0x55555555u:i==1?0x33333333u:i==2?0x0f0f0f0fu:i==3?0x00ff00ffu:0x0000ffffu);m=((m&lo)<<s)|((m&~lo)>>s);}return m;}
U canon(U m){U b=m;for(U u=m;u;u&=u-1)b=min(b,shift(m,__builtin_ctz(u)));return b;}
uint16_t can16[65536];
int eval(int a,int x){int v=0;for(int i=0;i<3;i++)if(x>>i&1)v^=(a>>(3*i))&7;return v;}
int A[6]={102,156,250,375,397,491},B[6]={115,142,253,354,415,492}; int t[7],ts[7],nt;U nbr[32];
struct Edge{int l,r,mask,dual;};vector<Edge> edges;
int highbasis[7][2],hcoeff[7][512];
vector<U> spaces3;
struct Shape{U mask,period,span;int sum,dim;array<uint16_t,7> sig;};vector<Shape> heavy,light;
void addshape(U m,bool h){if(canon(m)!=m)return;Shape s{};s.mask=m;s.period=1;s.sum=0;s.span=1;for(U u=m;u;u&=u-1){int a=__builtin_ctz(u);s.sum^=a;if(!(s.span>>a&1))s.span|=shift(s.span,a);if(shift(m,a)==m)s.period|=1u<<a;}
s.dim=__builtin_ctz(__builtin_popcount(s.span));
for(int j=0;j<nt;j++){int t=ts[j],p=__builtin_ctz(t);int low=(1<<p)-1;U pr=0;for(U u=m;u;u&=u-1){int a=__builtin_ctz(u);if(a>>p&1)a^=t;int q=(a&low)|((a>>(p+1))<<p);pr|=1u<<q;}assert(__builtin_popcount(pr)==(h?12:4));s.sig[j]=can16[h?(pr^65535):pr];}
(h?heavy:light).push_back(s);}
void rec(U m,U avail,int need,bool h){if(!need){addshape(m,h);return;}while(__builtin_popcount(avail)>=need){int p=__builtin_ctz(avail);avail&=avail-1;rec(m|(1u<<p),avail&~nbr[p],need-1,h);}}
struct Lin {
 array<bitset<126>,125> rows; int rank=0;
 bool add(bitset<126> row){for(int i=124;i>=0;i--)if(row[i]){if(rows[i].any())row^=rows[i];else{rows[i]=row;rank++;return true;}}return !row[125];}
};
// High offsets: independent linear c_x on the two-dimensional type-kernel at each high x.
// This relaxes global realizability of the section, so inconsistency is a valid obstruction.
bool high_offset(const array<U,12>&m, Lin &ls){
 for(auto e:edges){int a=e.l,b=e.r,d=A[a]^B[b-6];for(int x=0;x<7;x++)if(e.mask>>x&1){
   int T=t[x];U ph=m[a]|shift(m[a],T),pl=m[b]|shift(m[b],T),allowed=0;
   for(int r=0;r<32;r++)if(shift(pl,r)==~ph)allowed|=1u<<r;
   assert(allowed);int r0=__builtin_ctz(allowed);U dir=shift(allowed,r0);
   int cf=hcoeff[x][d];assert(cf>0);
   for(int f=1;f<32;f++){bool annih=true;for(U u=dir;u;u&=u-1)if(__builtin_parity(f&__builtin_ctz(u))){annih=false;break;}if(!annih)continue;
    bitset<126> row;for(int j=0;j<5;j++)if(f>>j&1){for(int k:{a,b}){int p=(k/6)*3+k%3;row.flip(25+5*p+j);if(k%6>=3&&p>0)row.flip(5*(p-1)+j);}if(cf&1)row.flip(55+10*x+j);if(cf&2)row.flip(60+10*x+j);}row[125]=__builtin_parity(f&r0);
    if(!ls.add(row))return false;
   }
 }}return true;
}
int pairidx(int k){return k/6*3+k%3;}
int partner(int k){return k/6*6+(k%6+3)%6;}
int rep(U S,int x){return __builtin_ctz(shift(S,x));}
template<class V> void uniq(V &x){sort(x.begin(),x.end());x.erase(unique(x.begin(),x.end()),x.end());}
struct LowBin {vector<int> u;};vector<LowBin> low3,low2;
// Common 3-space tetrahedron-coset obstruction.
bool tetra3(array<U,12>const&m,int v){if(!v)return false;for(U J:spaces3){bool ok=true;for(int i=6;i<12;i++)if(m[i]&~J){ok=false;break;}if(!ok)continue;for(int i=0;i<6;i++){vector<int> sizes;U a=m[i];while(a){int t=__builtin_ctz(a);U c=shift(J,t);sizes.push_back(__builtin_popcount(a&c));a&=~c;}sort(sizes.begin(),sizes.end());if(sizes!=vector<int>{4,8}){ok=false;break;}}if(ok)return true;}return false;}
// Common two-direction pair-coset structure; a+b=v and all full/partial K-cosets
// have sizes 4 or 2, with the two partial pairs in directions a and b.
bool pair2(array<U,12>const&m,int v){if(!v)return false;for(int a=1;a<32;a++){int b=a^v;if(!b||a>=b)continue;U K=1u|(1u<<a)|(1u<<b)|(1u<<v);bool ok=true;for(int i=0;i<12;i++){int full=0,pa=0,pb=0;U left=m[i];while(left){int x=__builtin_ctz(left);U c=shift(K,x),z=left&c;left&=~c;int n=__builtin_popcount(z);if(n==4)full++;else if(n==2){if(shift(z,a)==z)pa++;else if(shift(z,b)==z)pb++;else{ok=false;break;}}else{ok=false;break;}}if(!ok||full!=(i<6?2:0)||pa!=1||pb!=1){ok=false;break;}}if(ok)return true;}return false;}

// Fix the 39-dimensional affine coordinate gauge: five affine-independent
// base types modulo I have offset zero; each high lift has pivot T coordinate zero.
vector<int> gauge;
void initgauge(){set<int> S{0};int origin=A[0];for(int i=0;i<6;i++){int t=i<3?A[i]:B[i-3];int d=t^origin;if(i==0){gauge.push_back(i);S.insert(273);continue;}if(!S.count(d)){gauge.push_back(i);auto s=S;for(int x:s)S.insert(x^d);}}assert(gauge.size()==5&&S.size()==32);}
void gauge_fix(Lin&ls){for(int p:gauge)for(int j=0;j<5;j++){bitset<126> row;row.set(25+5*p+j);assert(ls.add(row));}for(int x=0;x<7;x++)for(int k=0;k<2;k++){bitset<126>row;row.set(55+10*x+5*k+__builtin_ctz(t[x]));assert(ls.add(row));}}
vector<bitset<126>> solutions(Lin const&ls,int cap=20){vector<int> free;for(int i=0;i<125;i++)if(!ls.rows[i].any())free.push_back(i);if((int)free.size()>cap)return {};vector<bitset<126>>out;for(int m=0;m<(1<<free.size());m++){bitset<126>z;z.set(125);for(size_t j=0;j<free.size();j++)if(m>>j&1)z.set(free[j]);for(int i=0;i<125;i++)if(ls.rows[i].any()&&(ls.rows[i]&z).count()%2)z.set(i);out.push_back(z);}return out;}
int z5(bitset<126>const&z,int i){int x=0;for(int j=0;j<5;j++)if(z[i+j])x|=1<<j;return x;}
using K7=array<int,7>;
array<K7,7> getKs(bitset<126>const&z){array<K7,7> K;for(int x=0;x<7;x++){int a=(highbasis[x][0]<<5)|z5(z,55+10*x),b=(highbasis[x][1]<<5)|z5(z,60+10*x);K[x]={t[x],a,b,a^b,a^t[x],b^t[x],a^b^t[x]};sort(K[x].begin(),K[x].end());}return K;}
bool highKok(array<K7,7>const&K){for(int x=1;x<8;x++)for(int y=x+1;y<8;y++)for(int a:K[x-1])if(binary_search(K[y-1].begin(),K[y-1].end(),a)&&!binary_search(K[(x^y)-1].begin(),K[(x^y)-1].end(),a))return false;return true;}

int hc[512];array<int,32> ht;vector<int> hb;
void initH(){set<int> s{0};for(int a:{273,A[0],A[1],B[0],B[1]})if(!s.count(a)){hb.push_back(a);auto q=s;for(int x:q)s.insert(x^a);}assert(hb.size()==5);fill(hc,hc+512,-1);for(int x=0;x<32;x++){int a=0;for(int j=0;j<5;j++)if(x>>j&1)a^=hb[j];ht[x]=a;hc[a]=x;}}
int compact(int x){assert(hc[x>>5]>=0);return hc[x>>5]*32+(x&31);}
using Pts=vector<int>;
struct M128{U64 a=0,b=0;bool get(int x)const{return (x<64?a>>x:b>>(x-64))&1;}void put(int x){if(x<64)a|=1ull<<x;else b|=1ull<<(x-64);}int count()const{return __builtin_popcountll(a)+__builtin_popcountll(b);}M128 operator^(M128 q)const{return {a^q.a,b^q.b};}M128 operator&(M128 q)const{return {a&q.a,b&q.b};}bool operator==(M128 q)const{return a==q.a&&b==q.b;}M128 operator|(M128 q)const{return {a|q.a,b|q.b};}bool contains(M128 q)const{return (a&q.a)==q.a&&(b&q.b)==q.b;}int first()const{return a?__builtin_ctzll(a):64+__builtin_ctzll(b);} };
U64 xshift64(U64 m,int t){for(int j=0;j<6;j++)if(t>>j&1){int s=1<<j;U64 lo=j==0?0x5555555555555555ull:j==1?0x3333333333333333ull:j==2?0x0f0f0f0f0f0f0f0full:j==3?0x00ff00ff00ff00ffull:j==4?0x0000ffff0000ffffull:0x00000000ffffffffull;m=((m&lo)<<s)|((m&~lo)>>s);}return m;}
M128 shift128(M128 m,int t){M128 z{xshift64(m.a,t&63),xshift64(m.b,t&63)};if(t&64)swap(z.a,z.b);return z;}
struct SmlSplit {U a,b;int p,q;};
struct HInfo{U dir=0;int p=0;vector<SmlSplit> split;};map<pair<U,int>,HInfo> hinfocache;
U subdir(U h){int p=__builtin_ctz(h);U s=shift(h,p);for(U v=s;v;v&=v-1)if(shift(s,__builtin_ctz(v))!=s)return 0;return s;}
HInfo const& hinfo(U h,int k){auto key=make_pair(h,k);auto it=hinfocache.find(key);if(it!=hinfocache.end())return it->second;HInfo out;out.p=__builtin_ctz(h);out.dir=subdir(h);vector<int> v;for(U u=h;u;u&=u-1)v.push_back(__builtin_ctz(u));assert(v.size()==(1u<<(k-2)));if(k==4){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){U a=(1u<<v[i])|(1u<<v[j]),b=h^a;U A=subdir(a),B=subdir(b);assert(A&&B);out.split.push_back({A,B,__builtin_ctz(a),__builtin_ctz(b)});}}
 else{for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)for(int l=j+1;l<8;l++)for(int m=l+1;m<8;m++)if(!(v[i]^v[j]^v[l]^v[m])){U a=(1u<<v[i])|(1u<<v[j])|(1u<<v[l])|(1u<<v[m]),b=h^a;U A=subdir(a),B=subdir(b);if(A&&B)out.split.push_back({A,B,__builtin_ctz(a),__builtin_ctz(b)});}}
 return hinfocache.emplace(key,move(out)).first->second;}
M128 full_dir(U a,vector<int> const&gens){M128 R{a,0};for(int x:gens)R=R|shift128(R,x);return R;}
bool twoflats_fast(M128 F,int k,array<M128,2>*out=nullptr){int n=7-k,N=1<<n;vector<HInfo const*> h;for(int q=0;q<N;q++){U m=0;for(int w=0;w<(1<<k);w++)if(F.get((q<<k)|w))m|=1u<<w;if(__builtin_popcount(m)!=(1<<(k-2)))return false;h.push_back(&hinfo(m,k));}
 // Disjoint projection: complementary affine hyperplanes, same vertical direction within each.
 for(int f=1;f<N;f++){bool ok=true;M128 R[2];for(int c=0;c<2;c++){int q0=-1;for(int q=0;q<N;q++)if(__builtin_parity(f&q)==c){q0=q;break;}U a=h[q0]->dir;if(!a){ok=false;break;}M128 s{a,0};for(int q=0;q<N;q++)if(__builtin_parity(f&q)==c){if(h[q]->dir!=a){ok=false;break;}int v=((q^q0)<<k)|(h[q]->p^h[q0]->p);if(!s.get(v))s=s|shift128(s,v);}if(!ok||s.count()!=16){ok=false;break;}R[c]=s;}if(ok&&(R[0]&R[1]).count()==4){if(out)*out={R[0],R[1]};return true;}}
 // Full projection: exact affine offsets of both constant vertical directions.
 for(auto s:h[0]->split){U a=s.a,b=s.b;vector<vector<pair<int,int>>> opts(N);bool ok=true;for(int q=0;q<N;q++){for(auto z:h[q]->split)if(z.a==a&&z.b==b)opts[q].push_back({rep(a,z.p^s.p),rep(b,z.q^s.q)});uniq(opts[q]);if(opts[q].empty()){ok=false;break;}}if(!ok)continue;int aa[3]{},bb[3]{};auto rec=[&](auto&&self,int i)->bool{if(i==n){for(int q=0;q<N;q++){int u=0,v=0;for(int j=0;j<n;j++)if(q>>j&1){u^=aa[j];v^=bb[j];}if(!binary_search(opts[q].begin(),opts[q].end(),make_pair(rep(a,u),rep(b,v))))return false;}vector<int> ga,gb;for(int j=0;j<n;j++){ga.push_back((1<<(k+j))|aa[j]);gb.push_back((1<<(k+j))|bb[j]);}auto R=full_dir(a,ga),S=full_dir(b,gb);if((R&S).count()!=4)return false;if(out)*out={R,S};return true;}
  for(auto [u,v]:opts[1<<i]){aa[i]=u;bb[i]=v;if(self(self,i+1))return true;}return false;};if(rec(rec,0))return true;}
 return false;}
K7 kfrom(int a,int b,int c){K7 k{a,b,c,a^b,a^c,b^c,a^b^c};sort(k.begin(),k.end());assert(k[0]);return k;}
// quotient coordinates by eliminating three highest pivot bits, with a precomputed table.
bool lowgeom(K7 const&K,Pts const&pts){int row[10]={};for(int v:K){while(v){int i=31-__builtin_clz(v);if(row[i])v^=row[i];else{row[i]=v;break;}}}int tab[10];for(int i=0;i<10;i++){int v=1<<i;for(int j=9;j>=0;j--)if(row[j]&&(v>>j&1))v^=row[j];int w=0,k=0;for(int j=0;j<10;j++)if(!row[j]){if(v>>j&1)w|=1<<k;k++;}assert(k==7);tab[i]=w;}
 M128 used;for(int p:pts){int q=0;for(int v=p;v;v&=v-1)q^=tab[__builtin_ctz(v)];assert(!used.get(q));used.put(q);}assert(used.count()==96);int k=0;for(int j=0;j<5;j++)if(!row[j])k++;return twoflats_fast({~used.a,~used.b},k);}
vector<K7> lowKs(Pts const&pts){bool dif[1024]={};for(int a:pts)for(int b:pts)dif[a^b]=true;vector<K7> out;
 auto run=[&](LowBin const&lb,int T){vector<int> basis;set<int>S{0};for(int x:lb.u)if(!S.count(x)){basis.push_back(hc[x]);auto q=S;for(int a:q)S.insert(a^x);}int n=basis.size();assert(n==(T?2:3));int d[8]={};for(int x=1;x<(1<<n);x++)d[x]=d[x&(x-1)]^basis[__builtin_ctz(x)];vector<int> opts[8];bool ok[8][32]={};
 for(int x=1;x<(1<<n);x++)for(int w=0;w<32;w++){if(T&&(w>>__builtin_ctz(T)&1))continue;if(dif[d[x]*32+w]||(T&&dif[d[x]*32+(w^T)]))continue;opts[x].push_back(w);ok[x][w]=true;}
 for(int a:opts[1])for(int b:opts[2]){int s=a^b;if(!ok[3][s])continue;int p=d[1]*32+a,q=d[2]*32+b;if(T){K7 K=kfrom(p,q,T);if(lowgeom(K,pts))out.push_back(K);}else for(int c:opts[4]){if(!ok[5][a^c]||!ok[6][b^c]||!ok[7][s^c])continue;K7 K=kfrom(p,q,d[4]*32+c);if(lowgeom(K,pts))out.push_back(K);}}};
 for(auto&b:low3)run(b,0);for(int T=1;T<32;T++)if(!dif[T])for(auto&b:low2)run(b,T);uniq(out);return out;}
Pts getpts(array<U,12>const&m,bitset<126>const&z){Pts pts;for(int i=0;i<12;i++){int p=pairidx(i),o=z5(z,25+5*p);if(i%6>=3&&p>0)o^=z5(z,5*(p-1));int a=hc[i<6?A[i]:B[i-6]];assert(a>=0);for(U v=m[i];v;v&=v-1)pts.push_back(a*32+(__builtin_ctz(v)^o));}sort(pts.begin(),pts.end());assert(pts.size()==96);return pts;}
array<K7,7> compactKs(array<K7,7> K){for(auto &k:K){for(int &x:k)x=compact(x);sort(k.begin(),k.end());}return K;}
bool compK(K7 const&a,K7 const&b,K7 const&c){ // require all pair intersections equal
 for(int x:a){bool u=binary_search(b.begin(),b.end(),x),v=binary_search(c.begin(),c.end(),x);if(u!=v)return false;}for(int x:b)if(binary_search(c.begin(),c.end(),x)&&!binary_search(a.begin(),a.end(),x))return false;return true;}
struct BSys {array<int,10> rows{};bool add(int z){while(z&1023){int i=31-__builtin_clz(z&1023);if(rows[i])z^=rows[i];else{rows[i]=z;return true;}}return z==0;}bool addK(K7 const&K,int x){for(int p:K){int v=x?eval(ht[p>>5],x):0;if(!add(p|(v<<10)))return false;}return true;}
 bool possible_rank3()const{ // determine fixed values on W0 and bound maximal rank of B|W0.
  int fixedrank=0,basis[3]={};int dim=0;for(int i=0;i<5;i++)if(rows[i]){int z=rows[i]>>10;dim++;while(z){int j=31-__builtin_clz(z);if(basis[j])z^=basis[j];else{basis[j]=z;fixedrank++;break;}}}return fixedrank+5-dim>=3;}
};
// Tensor-span closure in the four-dimensional domain E0+<y0>.
U64 tensor(int y,int p){U64 v=0;for(int i=0;i<4;i++)if(y>>i&1)v^=(U64)p<<(10*i);return v;}
struct Tensor {array<U64,40> rows{};int rank=0;
 U64 reduce(U64 z)const{for(int j=39;j>=0;j--)if((z>>j&1)&&rows[j])z^=rows[j];return z;}
 void add(U64 z){z=reduce(z);if(z){int j=63-__builtin_clzll(z);rows[j]=z;rank++;}}
 void addK(K7 const&K,int y){for(int p:K)add(tensor(y,p));}
 // Every matrix forced to kill y by linearity lies in this kernel.
 vector<int> forced(int y)const{U64 piv[40]={};int back[40]={};vector<int> ker{0};for(int i=0;i<10;i++){U64 z=reduce(tensor(y,1<<i));int p=1<<i;while(z){int j=63-__builtin_clzll(z);if(piv[j]){z^=piv[j];p^=back[j];}else{piv[j]=z;back[j]=p;break;}}if(!z){int n=ker.size();for(int j=0;j<n;j++)ker.push_back(ker[j]^p);if(ker.size()>8)return ker;}}sort(ker.begin(),ker.end());return ker;}
};
bool containK(K7 const&K,vector<int> const&f){for(size_t i=1;i<f.size();i++)if(!binary_search(K.begin(),K.end(),f[i]))return false;return true;}
bool coset_tensor(vector<K7>const&ks,array<K7,7>const&high){int n=ks.size();if(n<8)return false;vector<array<vector<int>,7>> adj(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int x=0;x<7;x++)if(compK(ks[i],ks[j],high[x])){adj[i][x].push_back(j);adj[j][x].push_back(i);}for(auto&v:adj)for(auto &w:v)sort(w.begin(),w.end());
 Tensor base;for(int x=1;x<8;x++)base.addK(high[x-1],x);for(int x=1;x<8;x++)if(base.forced(x).size()!=8)return false;
 array<int,8> assign;assign.fill(-1);long long nodes=0;vector<int> all(n);iota(all.begin(),all.end(),0);
 auto rec=[&](auto&&self,int cnt,BSys const&L,Tensor const&T,array<vector<int>,8>const&D)->bool{nodes++;if(cnt==8)return true;
  int x=-1;for(int i=0;i<8;i++)if(assign[i]<0&&(x<0||D[i].size()<D[x].size()))x=i;if(D[x].empty())return false;
  for(int j:D[x]){BSys rows=L;if(!rows.addK(ks[j],x)||!rows.possible_rank3())continue;Tensor t=T;t.addK(ks[j],8+x);bool ok=true;
   // At every high input, tensor closure must still be exactly its specified 3-space.
   for(int y=1;y<8;y++)if(t.forced(y).size()!=8){ok=false;break;}if(!ok)continue;
   array<vector<int>,8> d=D;assign[x]=j;
   for(int y=0;y<8;y++){auto f=t.forced(8+y);if(f.size()>8){ok=false;break;}if(assign[y]>=0){if(!containK(ks[assign[y]],f)){ok=false;break;}continue;}
    vector<int> z;auto &a=adj[j][(x^y)-1];set_intersection(d[y].begin(),d[y].end(),a.begin(),a.end(),back_inserter(z));d[y].clear();for(int k:z)if(containK(ks[k],f)){BSys rr=rows;if(rr.addK(ks[k],y)&&rr.possible_rank3())d[y].push_back(k);}if(d[y].empty()){ok=false;break;}
   }
   if(ok&&self(self,cnt+1,rows,t,d))return true;assign[x]=-1;
  }return false;};
 array<vector<int>,8>D;for(auto&v:D)v=all;BSys L;bool result=rec(rec,0,L,base,D);return result;}
bool canonical4(array<U,12>const&m){for(int w=1;w<16;w++){array<U,12> n;for(int j=0;j<12;j++){U a=m[j]&65535u,b=m[j]&0xffff0000u;n[j]=canon(a|shift(b,w));}if(n<m)return false;}return true;}

struct LowZ{K7 K;array<int,10> tab;array<M128,2> dirs;};
bool lowgeomZ(K7 const&K,Pts const&pts,LowZ &out){int row[10]={};for(int v:K){while(v){int i=31-__builtin_clz(v);if(row[i])v^=row[i];else{row[i]=v;break;}}}out.K=K;auto &tab=out.tab;for(int i=0;i<10;i++){int v=1<<i;for(int j=9;j>=0;j--)if(row[j]&&(v>>j&1))v^=row[j];int w=0,k=0;for(int j=0;j<10;j++)if(!row[j]){if(v>>j&1)w|=1<<k;k++;}assert(k==7);tab[i]=w;}M128 used;for(int p:pts){int q=0;for(int v=p;v;v&=v-1)q^=tab[__builtin_ctz(v)];assert(!used.get(q));used.put(q);}int k=0;for(int j=0;j<5;j++)if(!row[j])k++;return twoflats_fast({~used.a,~used.b},k,&out.dirs);}
int qeval(array<int,10>const&tab,int v){int q=0;for(;v;v&=v-1)q^=tab[__builtin_ctz(v)];return q;}
struct ZRes{int state=0;vector<K7> ks;};
// state 1: a second period; 2: no low kernel; 3: fixed direction modulo p; 4: survives.
ZRes zeroLow(Pts const&pts,int p,bool all=false){bool dif[1024]={},in[1024]={};for(int a:pts){in[a]=true;for(int b:pts)dif[a^b]=true;}assert(dif[p]);for(int d=1;d<1024;d++)if(!(d>>__builtin_ctz(p)&1)&&dif[d]){bool per=true;for(int a:pts)if(!in[a^d]){per=false;break;}if(per)return {1,{}};}
 vector<int> common;for(int d=1;d<1024;d++)if(!(d>>__builtin_ctz(p)&1)&&dif[d])common.push_back(d);ZRes out;out.state=2;
 auto run=[&](LowBin const&lb,int T){vector<int> basis;set<int>S{0};for(int x:lb.u)if(!S.count(x)){basis.push_back(hc[x]);auto q=S;for(int a:q)S.insert(a^x);}int n=basis.size();assert(n==(T?2:3));int d[8]={};for(int x=1;x<(1<<n);x++)d[x]=d[x&(x-1)]^basis[__builtin_ctz(x)];vector<int> opts[8];bool ok[8][32]={};
 for(int x=1;x<(1<<n);x++)for(int w=0;w<32;w++){if(w>>__builtin_ctz(p)&1)continue;if(T&&(w>>__builtin_ctz(T)&1))continue;if(dif[d[x]*32+w]||(T&&dif[d[x]*32+(w^T)]))continue;opts[x].push_back(w);ok[x][w]=true;}
 auto check=[&](K7 K){LowZ l;if(!lowgeomZ(K,pts,l))return false;out.state=3;out.ks.push_back(K);int pe=qeval(l.tab,p);assert(l.dirs[0].get(pe)&&l.dirs[1].get(pe));common.erase(remove_if(common.begin(),common.end(),[&](int a){int q=qeval(l.tab,a);return !l.dirs[0].get(q)&&!l.dirs[1].get(q);}),common.end());if(common.empty()){out.state=4;return !all;}return false;};
 for(int a:opts[1])for(int b:opts[2]){int s=a^b;if(!ok[3][s])continue;int u=d[1]*32+a,v=d[2]*32+b;if(T){if(check(kfrom(u,v,T)))return true;}else for(int c:opts[4]){if(!ok[5][a^c]||!ok[6][b^c]||!ok[7][s^c])continue;if(check(kfrom(u,v,d[4]*32+c)))return true;}}return false;};
 for(auto&b:low3)if(run(b,0))return out;for(int T=1;T<32;T++)if(!(T>>__builtin_ctz(p)&1)&&!dif[T])for(auto&b:low2)if(run(b,T))return out;return out;}
// All normalized projected offsets.  High lift variables remain existentially quantified.
vector<bitset<126>> offset_solutions(Lin&ls,int p){int j0=__builtin_ctz(p);for(int i=0;i<5;i++){bitset<126> row;row.set(5*i+j0);assert(ls.add(row));}for(int i=0;i<6;i++)if(find(gauge.begin(),gauge.end(),i)==gauge.end()){bitset<126> row;row.set(25+5*i+j0);assert(ls.add(row));}vector<int> free;for(int i=0;i<55;i++)if(!ls.rows[i].any())free.push_back(i);assert(free.size()<=12);vector<bitset<126>>out;for(int m=0;m<(1<<(int)free.size());m++){bitset<126>z;z.set(125);for(size_t j=0;j<free.size();j++)if(m>>j&1)z.set(free[j]);for(int i=0;i<55;i++)if(ls.rows[i].any()&&(ls.rows[i]&z).count()%2)z.set(i);out.push_back(z);}return out;}
struct Solver{vector<array<int,3>> eg;long long nodes=0,leaves=0,period2=0,hull=0,tetra=0,sym=0,offsetfail=0,highfail=0,pairfail=0,lowfail=0,cosetfail=0,zero_shapes=0,survive=0;array<long long,5> zstate{};map<int,long long> zdim;
 const Shape& get(int v,int i){return (v<6?heavy:light)[i];}
 bool compat(int v,int i,int w,int j,int mask){auto&a=get(v,i);auto&b=get(w,j);for(int k=0;k<nt;k++)if((mask>>k&1)&&a.sig[k]!=b.sig[k])return false;return true;}
 bool filter(array<vector<int>,12>&D){bool changed=true;while(changed){changed=false;for(auto e:eg){int u=e[0],v=e[1],mask=e[2];auto signature=[&](int vert,int i){U64 z=0;for(int k=0;k<nt;k++)if(mask>>k&1)z=z*1000003+get(vert,i).sig[k];return z;};for(int rev=0;rev<2;rev++){unordered_map<U64,vector<int>> mp;for(int j:D[v])mp[signature(v,j)].push_back(j);size_t before=D[u].size();D[u].erase(remove_if(D[u].begin(),D[u].end(),[&](int i){auto it=mp.find(signature(u,i));if(it==mp.end())return true;for(int j:it->second)if(compat(u,i,v,j,mask))return false;return true;}),D[u].end());if(D[u].empty())return false;if(D[u].size()!=before)changed=true;swap(u,v);}}}return true;}
 void leaf(const array<vector<int>,12>&D){leaves++;array<U,12> m;U sp=1,period=~0u;
  for(int j=0;j<12;j++){auto&s=get(j,D[j][0]);m[j]=s.mask;sp|=s.span;period&=s.period;}
  if(__builtin_popcount(period)>=4){period2++;return;}
  int v=get(0,D[0][0]).sum;
  if(tetra3(m,v)){tetra++;return;}
  for(int i=1;i<32;i++)if(sp>>i&1)sp|=shift(sp,i);
  if(v&&__builtin_popcount(sp)<=16){hull++;return;}
  if(!canonical4(m)){sym++;return;}
  Lin ls;if(!high_offset(m,ls)){offsetfail++;return;}gauge_fix(ls);
  if(!v){assert(__builtin_popcount(period)==2);int p=__builtin_ctz(period&~1u);
    auto zs=offset_solutions(ls,p);zdim[__builtin_ctz(zs.size())]++;zero_shapes++;
    for(auto z:zs){auto r=zeroLow(getpts(m,z),p);assert(r.state>=1&&r.state<=4);zstate[r.state]++;if(r.state==4)survive++;}
    return;
  }
  assert(ls.rank==125);auto zs=solutions(ls);assert(zs.size()==1);auto z=zs[0];auto K=getKs(z);
  if(!highKok(K)){highfail++;return;}
  array<int,6> ds{};for(int i=1;i<6;i++)ds[i]=z5(z,5*(i-1));U iper=~0u;
  for(int a=0;a<12;a++)if(a%6<3){U ok=0;for(int w=0;w<32;w++)if(shift(m[a],w^ds[pairidx(a)])==m[partner(a)])ok|=1u<<w;iper&=ok;}
  if(iper&&pair2(m,v)){pairfail++;return;}
  auto pts=getpts(m,z);auto ks=lowKs(pts);if(ks.empty()){lowfail++;return;}
  if(!coset_tensor(ks,compactKs(K))){cosetfail++;return;}
  survive++;
 }
 void search(array<vector<int>,12> D){nodes++;if(!filter(D))return;int v=-1;for(int j=0;j<12;j++)if(D[j].size()>1&&(v<0||D[j].size()<D[v].size()))v=j;if(v>=0){auto opts=D[v];for(int i:opts){D[v]={i};search(D);}return;}leaf(D);}
};
void initlow(){set<vector<int>> u2,u3;for(int b:B)for(int c:B)if(b!=c&&(b^c)!=273){vector<int> v={0,b,c,b^c};sort(v.begin(),v.end());u2.insert(v);for(int a:A){vector<int> w=v;for(int x:v)w.push_back(x^a);sort(w.begin(),w.end());u3.insert(w);}}vector<int>w={0,273};for(int b:B)w.push_back(b);sort(w.begin(),w.end());u3.insert(w);assert(u2.size()==4&&u3.size()==25);for(auto u:u2)low2.push_back({u});for(auto u:u3)low3.push_back({u});}
void init(){for(int m=0;m<65536;m++){int b=m;for(int t=1;t<16;t++)b=min(b,(int)(shift(m,t)&65535));can16[m]=b;}for(int i=0;i<6;i++)for(int j=0;j<6;j++){int d=A[i]^B[j],m=0;for(int x=1;x<8;x++){if(!eval(d,x))m|=1<<(x-1);}if(m)edges.push_back({i,j+6,m,0});}
 for(int x=0;x<7;x++){set<int> ds;for(auto e:edges)if(e.mask>>x&1)ds.insert(A[e.l]^B[e.r-6]);assert(ds.size()==3);auto i=ds.begin();int a=*i++,b=*i++;assert(*i==(a^b));highbasis[x][0]=a;highbasis[x][1]=b;hcoeff[x][a]=1;hcoeff[x][b]=2;hcoeff[x][a^b]=3;}
 set<U> ss;for(int a=1;a<32;a++)for(int b=a+1;b<32;b++){U R=1u|(1u<<a)|(1u<<b)|(1u<<(a^b));for(int c=1;c<32;c++)if(!(R>>c&1))ss.insert(R|shift(R,c));}spaces3.assign(ss.begin(),ss.end());assert(spaces3.size()==155);
}
int main(int argc,char**argv){assert(argc>=2);init();initlow();initgauge();initH();ifstream in(argv[1]);assert(in);int r,n,pat=0;int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):65;
 while(in>>t[0]){for(int i=1;i<7;i++)in>>t[i];in>>r>>n;int id=pat++;if(id<start||id>=end)continue;assert(r==4);for(int x:t)assert(x>0&&x<16);nt=0;for(int x:t)if(find(ts,ts+nt,x)==ts+nt)ts[nt++]=x;assert(nt==n);fill(nbr,nbr+32,0);for(int i=0;i<32;i++)for(int j=0;j<nt;j++)nbr[i]|=1u<<(i^ts[j]);heavy.clear();light.clear();hinfocache.clear();
  rec(1,~(1u|nbr[0]),11,true);rec(1,~(1u|nbr[0]),3,false);Solver s[2];for(auto e:edges){int mask=0;for(int i=0;i<7;i++)if(e.mask>>i&1)mask|=1<<(find(ts,ts+nt,t[i])-ts);for(auto &a:s)a.eg.push_back({e.l,e.r,mask});}
  for(int sum=0;sum<32;sum++){array<vector<int>,12>D;for(int i=0;i<(int)heavy.size();i++)if(heavy[i].sum==sum)D[0].push_back(i);for(int i=1;i<6;i++)D[i]=D[0];for(int i=0;i<(int)light.size();i++)if(light[i].sum==sum)D[6].push_back(i);for(int i=7;i<12;i++)D[i]=D[6];if(D[0].empty()||D[6].empty())continue;s[!!sum].search(D);}
  for(int v=0;v<2;v++){auto&a=s[v];assert(a.leaves==a.period2+a.hull+a.tetra+a.sym+a.offsetfail+a.highfail+a.pairfail+a.lowfail+a.cosetfail+a.zero_shapes+(v?a.survive:0));
   cout<<id<<" "<<n<<" "<<v<<" leaves "<<a.leaves<<" period2 "<<a.period2<<" hull "<<a.hull<<" tetra "<<a.tetra<<" symmetry "<<a.sym<<" offsetfail "<<a.offsetfail<<" highfail "<<a.highfail<<" pairfail "<<a.pairfail<<" lowfail "<<a.lowfail<<" cosetfail "<<a.cosetfail<<" zero_shapes "<<a.zero_shapes<<" zero_second_period "<<a.zstate[1]<<" zero_no_kernel "<<a.zstate[2]<<" zero_fixed_line "<<a.zstate[3]<<" survive "<<a.survive<<"\n"<<flush;}
 }
}
