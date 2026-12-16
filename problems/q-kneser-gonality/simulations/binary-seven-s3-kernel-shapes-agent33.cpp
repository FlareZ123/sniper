// Exact abstract high-kernel classification for binary 16-point tiles.
// Standalone C++17. No external data or probabilistic search.
#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
using namespace std;

namespace orbit {
using u64=uint64_t;
const int N=11, MASK=(1<<N)-1;
using Rows=array<int,3>;
int lo(int x){return __builtin_ctz((unsigned)x);}
int wt(int x){return __builtin_popcount((unsigned)x);}
Rows rref(Rows a,int d){int i=0;for(int p=0;p<N&&i<d;p++){int j=i;while(j<d&&!(a[j]>>p&1))j++;if(j==d)continue;swap(a[i],a[j]);for(j=0;j<d;j++)if(j!=i&&(a[j]>>p&1))a[j]^=a[i];i++;}assert(i==d);return a;}
struct Ranker{
 int d;vector<u64> bits;array<u64,1<<N> offset{};array<array<int,3>,1<<N> widths{};vector<array<array<uint16_t,1<<N>,3>> pack;array<int,1<<N> idx{};u64 total=0;
 Ranker(int dd):d(dd){for(int p=0;p<=MASK;p++)if(wt(p)==d){idx[p]=pack.size();pack.emplace_back();offset[p]=total;int i=0,n=0;for(int j=0;j<N;j++)if(p>>j&1){int w=N-j-1-(d-i-1);widths[p][i]=w;for(int a=0;a<=MASK;a++){int b=0,k=0;for(int t=j+1;t<N;t++)if(!(p>>t&1)){b|=((a>>t)&1)<<k;k++;}pack.back()[i][a]=b;}n+=w;i++;}total+=u64(1)<<n;}bits.resize((total+63)/64);}
 u64 rank(Rows a){int p=0;for(int j=0;j<d;j++)p|=1<<lo(a[j]);u64 v=0;int shift=0;for(int j=0;j<d;j++){v|=u64(pack[idx[p]][j][a[j]])<<shift;shift+=widths[p][j];}return offset[p]+v;}
 bool mark(Rows a){u64 n=rank(a);assert(n<total);u64& w=bits[n>>6];u64 m=u64(1)<<(n&63);if(w&m)return false;w|=m;return true;}
};
int fun[1<<N];int norm(int f){int a=f&1;for(int i=0;i<4;i++)a|=(((f>>(1<<i))&1)^(f&1))<<(i+1);int b=0,k=0;for(int x=0;x<16;x++){int y=((f>>x)&1)^(a&1)^(wt((a>>1)&x)&1);if(x&&wt(x)>1)b|=y<<k++;else assert(!y);}assert(k==N);return b;}
int trans[3][1<<N];
void init(){for(int a=0;a<=MASK;a++){int f=0,k=0;for(int x=0;x<16;x++)if(wt(x)>1)f|=((a>>k++)&1)<<x;fun[a]=f;}
 // generators: cyclic rotate of 4 bits, one transvection, translation e0.
 for(int a=0;a<=MASK;a++)for(int t=0;t<3;t++){int f=0;for(int x=0;x<16;x++){int y=t==0?((x<<1)&15)|(x>>3):t==1?x^((x&1)<<1):x^1;f|=((fun[a]>>y)&1)<<x;}trans[t][a]=norm(f);}}
struct Orb{Rows a;u64 size;};
vector<Orb> level(int d,const vector<Orb>&prev){Ranker v(d);vector<Orb> reps;u64 count=0;for(auto old:prev){for(int a=1;a<=MASK;a++){Rows b=old.a;int q=a;for(int j=0;j<d-1;j++)if(q>>lo(b[j])&1)q^=b[j];if(!q)continue;b[d-1]=q;b=rref(b,d);if(!v.mark(b))continue;vector<Rows> stack{b};for(size_t i=0;i<stack.size();i++){auto c=stack[i];for(int t=0;t<3;t++){Rows e{};for(int j=0;j<d;j++)e[j]=trans[t][c[j]];e=rref(e,d);if(v.mark(e))stack.push_back(e);}}count+=stack.size();reps.push_back({b,stack.size()});}}
 cerr<<"dimension "<<d<<" orbits "<<reps.size()<<" total "<<count<<" expected "<<v.total<<"\n";assert(count==v.total);return reps;}
}

namespace kernel {
using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
int wt(int x){return __builtin_popcount((unsigned)x);}
using Bs=array<int,3>;using T=array<int,7>;
struct K{U m;Bs b;};
vector<K> allk;U K0;int N=7,R=3;
void init(){allk.clear();map<U,Bs> mp;int lim=1<<N;if(R==1){for(int a=1;a<lim;a++)mp.emplace(U(1)<<a,Bs{a,0,0});}else if(R==2){for(int a=1;a<lim;a++)for(int b=a+1;b<lim;b++)mp.emplace((U(1)<<a)|(U(1)<<b)|(U(1)<<(a^b)),Bs{a,b,0});}else{for(int a=1;a<lim;a++)for(int b=a+1;b<lim;b++)for(int c=b+1;c<lim;c++){U m=(U(1)<<a)|(U(1)<<b)|(U(1)<<c)|(U(1)<<(a^b))|(U(1)<<(a^c))|(U(1)<<(b^c))|(U(1)<<(a^b^c));if(pc(m)==7)mp.emplace(m,Bs{a,b,c});}}assert(mp.size()==(R==1?31:R==2?651:11811));for(auto [m,b]:mp)allk.push_back({m,b});K0=0;for(int t=1;t<(1<<R);t++)K0|=U(1)<<(16*t);}
U diff(Bs b){array<int,16>C{};int k=0;for(int u=0;u<16;u++){C[u]=u;if(wt(u)>1){for(int j=0;j<3;j++)C[u]|=((b[j]>>k)&1)<<(4+j);k++;}}U m=0;for(int x:C)for(int y:C)if(x!=y)m|=U(1)<<(x^y);return m;}
struct Lin{array<int,21>b{};int n=0;int red(int v)const{for(int j=3*N-1;j>=0;j--)if(v>>j&1)v^=b[j];return v;}bool add(int v){for(int j=3*N-1;j>=0;j--)if(v>>j&1){if(b[j])v^=b[j];else{b[j]=v;n++;return true;}}return false;}};
int tensor(int x,int v){int a=0;for(int i=0;i<3;i++)if(x>>i&1)a|=v<<(N*i);return a;}
void addK(Lin&l,int x,const K&k){for(int t:k.b)l.add(tensor(x,t));}
int quotcoord(int v,const Lin&l){v=l.red(v);int z=0,k=0;for(int j=0;j<3*N;j++)if(!l.b[j])z|=((v>>j)&1)<<k++;return z;}
bool completeN(const vector<bool>&bad,vector<int>&S,int n,int need,int start){if(!need)return true;int sz=S.size();for(int v=start;v<n;v++){if(find(S.begin(),S.end(),v)!=S.end())continue;bool ok=true;for(int s:S)if(bad[v^s]){ok=false;break;}if(!ok)continue;for(int i=0;i<sz;i++)S.push_back(v^S[i]);if(completeN(bad,S,n,need-1,v+1))return true;S.resize(sz);}return false;}
struct Solver{vector<K> ks;int a;vector<vector<vector<int>>> tr;int target;long long leaves=0;T result{};map<int,long long> ranks;bool collect=false;map<U,long long> unions;long long ok=0;
 Solver(U D){for(auto k:allk)if(!(k.m&D))ks.push_back(k);a=-1;for(int i=0;i<(int)ks.size();i++)if(ks[i].m==K0)a=i;assert(a>=0);int n=ks.size();tr.resize(n,vector<vector<int>>(n));for(int i=0;i<n;i++)for(int j=0;j<i;j++){U J=ks[i].m&ks[j].m;for(int k=0;k<n;k++)if(k!=i&&k!=j&&(ks[i].m&ks[k].m)==J&&(ks[j].m&ks[k].m)==J){tr[i][j].push_back(k);tr[j][i].push_back(k);}}}
 bool valid(T t,Lin l){leaves++;int d=3*N-l.n;if(d<4)return false;vector<bool>bad(1<<d);for(int x=1;x<8;x++){int cnt=0;for(int v=1;v<(1<<N);v++){int z=quotcoord(tensor(x,v),l);if(!z){cnt++;if(!(ks[t[x-1]].m>>v&1))return false;}else bad[z]=true;}if(cnt!=(1<<R)-1)return false;}ranks[d]++;vector<int>S{0};if(!completeN(bad,S,1<<d,d-4,1))return false;result=t;if(collect){ok++;U u=0;for(int a:t)u|=ks[a].m;unions[u]++;return false;}return true;}
 bool rec5(vector<int>&vec,int start,U J,Lin l){if(vec.size()==4){T t{a,a,a,vec[0],vec[1],vec[2],vec[3]};return valid(t,l);}int x=4+vec.size();for(int b=start;b<(int)ks.size();b++){if(b==a||(ks[b].m&K0)!=J)continue;bool ok=true;for(int c:vec)if((ks[b].m&ks[c].m)!=J){ok=false;break;}if(!ok)continue;Lin m=l;addK(m,x,ks[b]);if(m.n>3*N-4)continue;vec.push_back(b);if(rec5(vec,b+1,J,m))return true;vec.pop_back();}return false;}
 bool case5(int j){Lin l;for(int x=1;x<=3;x++)addK(l,x,ks[a]);set<U>js;for(auto k:ks)if(k.m!=K0&&pc(k.m&K0)==((1<<j)-1))js.insert(k.m&K0);for(U J:js){vector<int>v;if(rec5(v,0,J,l))return true;}return false;}
 bool case7(int j){int n=ks.size();if(n<7)return false;Lin la;addK(la,1,ks[a]);for(int b=0;b<n;b++)if(b!=a){Lin lb=la;addK(lb,2,ks[b]);for(int c:tr[a][b])if(c>b){Lin lc=lb;addK(lc,3,ks[c]);for(int d=b+1;d<n;d++)if(d!=a&&d!=c){Lin ld=lc;addK(ld,4,ks[d]);U J=K0&ks[b].m&ks[c].m&ks[d].m;if(pc(J)<((1<<j)-1))continue;for(int e:tr[a][d])if(e>d&&e!=b&&e!=c){Lin le=ld;addK(le,5,ks[e]);if(le.n>3*N-4)continue;for(int f:tr[b][d])if(f>d&&f!=a&&f!=c&&f!=e&&binary_search(tr[c][e].begin(),tr[c][e].end(),f)){Lin lf=le;addK(lf,6,ks[f]);if(lf.n>3*N-4)continue;for(int g:tr[c][d])if(g>d&&g!=a&&g!=b&&g!=e&&g!=f&&binary_search(tr[b][e].begin(),tr[b][e].end(),g)&&binary_search(tr[a][f].begin(),tr[a][f].end(),g)){U JJ=J&ks[e].m&ks[f].m&ks[g].m;if(pc(JJ)!=((1<<j)-1))continue;Lin lg=lf;addK(lg,7,ks[g]);if(lg.n>3*N-4)continue;T t{a,b,c,d,e,f,g};if(valid(t,lg))return true;}}}}}}return false;}
};
}

namespace packing {
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
struct Csp{array<int,16>forbid{};array<int,16>f{};U gen;long long nodes=0,sol=0;map<pair<int,int>,long long>hist;U common=~U(0);set<U> periods;set<array<int,16>> solutions;Csp(U g):gen(g){for(int u=0;u<16;u++)for(int z=0;z<4;z++)if(g>>(u|(z<<4))&1)forbid[u]|=1<<z;f.fill(-1);}
 void record(){sol++;solutions.insert(f);U C=0;for(int u=0;u<16;u++)C|=U(1)<<(u|(f[u]<<4));U P=0;for(int p=1;p<64;p++){bool ok=true;for(int u=0;u<16;u++){int v=u^(p&15);if(f[u]^(p>>4)^f[v]){ok=false;break;}}if(ok)P|=U(1)<<p;}common&=P;periods.insert(P);array<int,6>bs{};int r=0;for(int u=1;u<16;u++){int a=u|(f[u]<<4);for(int j=5;j>=0;j--)if(a>>j&1){if(bs[j])a^=bs[j];else{bs[j]=a;r++;break;}}}hist[{r,pc(P)}]++;}
 void go(array<int,16>d,int rem){nodes++;if(!rem){record();return;}int u=-1;for(int i=0;i<16;i++)if(f[i]<0&&(u<0||pc(d[i])<pc(d[u])))u=i;assert(u>=0&&d[u]);for(int z=0;z<4;z++)if(d[u]>>z&1){f[u]=z;auto e=d;bool ok=true;for(int v=0;v<16;v++)if(f[v]<0){int bad=0;for(int q=0;q<4;q++)if(forbid[u^v]>>q&1)bad|=1<<(q^z);e[v]&=~bad;if(!e[v]){ok=false;break;}}if(ok)go(e,rem-1);f[u]=-1;}}
 void run(){array<int,16>d;d.fill(15);d[0]=1;go(d,16);assert(sol==16&&common==(U(1)<<12));cerr<<"sol "<<sol<<" nodes "<<nodes<<" common "<<common<<" periods "<<periods.size()<<" hist";for(auto [k,v]:hist)cerr<<" ("<<k.first<<","<<k.second<<"):"<<v;cerr<<"\n";}};
}

int main(){
 orbit::init();vector<orbit::Orb> prev{{{},1}};array<vector<orbit::Orb>,4> levels;
 for(int r=1;r<=3;r++){prev=orbit::level(r,prev);levels[r]=prev;}
 assert(levels[1].size()==7&&levels[2].size()==49&&levels[3].size()==494);
 for(int r=2;r<=3;r++){
  kernel::R=r;kernel::N=4+r;kernel::init();map<pair<int,int>,int> counts;
  for(auto o:levels[r]){
   auto D=kernel::diff(o.a);int n=0;for(auto k:kernel::allk)if(!(k.m&D))n++;
   if(n<5){counts[{0,0}]++;continue;}
   kernel::Solver s(D);int mask5=0,mask7=0;
   for(int j=0;j<r-1;j++){if(s.case5(j))mask5|=1<<j;if(s.case7(j))mask7|=1<<j;}
   counts[{mask5,mask7}]++;
   if(mask5||mask7){cerr<<"rank "<<4+r<<" shape "<<o.a[0]<<" "<<o.a[1]<<" "<<o.a[2]<<" K "<<n<<" flags "<<mask5<<" "<<mask7<<"\n";
    if(r==2)assert((o.a==orbit::Rows{90,108,0}));
    if(r==3&&((mask5|mask7)&1))assert((o.a==orbit::Rows{1097,90,108}));
   }
  }
  map<pair<int,int>,int> expected=r==2?map<pair<int,int>,int>{{{0,0},48},{{0,1},1}}:map<pair<int,int>,int>{{{0,0},477},{{0,2},16},{{1,3},1}};
  assert(counts==expected);
 }
 // Enumerate every high family (modulo the stabilizer of x=1) for the
 // unique nonconstant rank-six shape. All its possible singular unions
 // have exactly the same 16 normalized transversals.
 kernel::R=2;kernel::N=6;kernel::init();kernel::Solver s(kernel::diff({90,108,0}));s.collect=true;s.case7(0);
 assert(s.ok==49&&s.unions.size()==15);
 set<array<int,16>> expected;
 for(int s0=0;s0<2;s0++)for(int s1=0;s1<2;s1++)for(int z=0;z<4;z++){
  array<int,16> f{};for(int u=0;u<16;u++){int a=__builtin_parity(u&12),b=u&3;f[u]=(a?z:0)^((a?s1:s0)?b:0);}expected.insert(f);
 }
 assert(expected.size()==16);
 for(auto [u,n]:s.unions){assert(kernel::pc(u)==15);packing::Csp c((uint64_t)u);c.run();assert(c.solutions==expected);}
 cerr<<"PASS: abstract high-kernel classifications and all 15 union tile families.\n";
}
