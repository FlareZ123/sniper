// A92, 2026-12-10. Exact signed-sum finite certificate for mixed eligible/ordinary L2 supports.
// g++ -std=c++17 -O3 signed_hybrid92.cpp -o check && ./check
// Assertions required. No random choices or external input.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_set>
#include <cassert>
#include <bitset>
#include <cstring>
using namespace std;
constexpr int K=2;
constexpr int N=2*(2*K+1), NN=N*N;
using U=__uint128_t;
struct Rel{array<U,9>b{}; bool operator==(const Rel&o)const{return b==o.b;}};
struct Hash{size_t operator()(const Rel&r)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(U v:r.b){h^=uint64_t(v)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);h^=uint64_t(v>>64)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
static_assert(NN<=128);
int mod(int x,int q){return (x%q+q)%q;}
int ss(int a){return a/2-K;}
int qq(int a){return mod(ss(a),2)+2*(a%2);}
int idx(int s,int q){if(abs(s)>K||mod(s-q,2))return -1;return 2*(s+K)+mod(q,4)/2;}
int add(int a,int b){return idx(ss(a)+ss(b),qq(a)+qq(b));}
int parity(int t){return t==0?3:t==-1?1:2;}
bool safe(int t, const vector<int>&w){int s=0,p=0;for(int a:w){s+=a;if(a)p^=a==-1?1:2;}int d=abs(s-t);return d==1||((d==2||d==4)&&p!=parity(t));}
bool elig(int t,int u,int a,int b){if(a==b)return false;bool x=false,y=false;for(int c=-1;c<=1;c++){x|=safe(t,{a,c})&&safe(u,{b,c});y|=safe(t,{a,b,c})&&safe(u,{a,b,c});}return x&&y;}
// DP on exact signed sums and active residues: no clipping until a whole bundle is built.
constexpr int B=14,W=2*B+1, D=W*4;
using DP=bitset<D*D>;
int di(int s,int q){return 4*(s+B)+q;}
DP advance(const DP&dp,const vector<pair<int,int>>&colors,int extent){DP out;for(int s=-extent;s<=extent;s++)for(int t=-extent;t<=extent;t++)for(int q=0;q<4;q++)for(int r=0;r<4;r++)if(dp[di(s,q)*D+di(t,r)])for(auto[a,b]:colors){out.set(di(s+a,mod(q+abs(a),4))*D+di(t+b,mod(r+abs(b),4)));}return out;}
Rel bundle(int m,int n,int d){Rel r;for(int t=-1;t<=1;t++)for(int u=-1;u<=1;u++){if(d&&t==u)continue;DP a;a.set(di(0,0)*D+di(0,0));int e=0;vector<pair<int,int>>el,ol;for(int x=-1;x<=1;x++)for(int y=-1;y<=1;y++){if(elig(t,u,x,y))el.emplace_back(x,y);if(safe(t,{x,y})&&safe(u,{x,y}))ol.emplace_back(x,y);}for(int i=0;i<m;i++)a=advance(a,el,e++);for(int i=0;i<n;i++)a=advance(a,ol,e++);if(d)a=advance(a,{{-1,-1},{0,0},{1,1}},e++);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(a[di(ss(i),qq(i))*D+di(ss(j),qq(j))])r.b[3*(t+1)+u+1]|=U(1)<<(i*N+j);}return r;}
using Compat=array<array<uint16_t,N>,3>;
using Root=array<uint16_t,3>;
vector<Compat> compat;vector<Root> roots;
struct Decoration { int r,l; Compat c; Root root; };
vector<Decoration> decorations;
void init_decs(){for(int r=0;r<6;r++)for(int l=0;l<6;l++){array<array<uint16_t,N>,3>c{};array<uint16_t,3>rt{};for(int t=-1;t<=1;t++){
 // signed sums of returning triangles (ports distinct); and safe leaf colors.
 bool a[W][4]={};a[B][0]=1;int e=0;for(int j=0;j<r+l;j++){bool b[W][4]={};vector<pair<int,int>> choices;if(j<r){for(int x=-1;x<=1;x++)for(int y=x+1;y<=1;y++)choices.emplace_back(x+y,abs(x)+abs(y));}else for(int x=-1;x<=1;x++)if(safe(t,{x}))choices.emplace_back(x,abs(x));for(int s=-e;s<=e;s++)for(int q=0;q<4;q++)if(a[s+B][q])for(auto[x,z]:choices)b[s+x+B][mod(q+z,4)]=1;memcpy(a,b,sizeof a);e++;}
 int goalQ=t==0?2:1;for(int i=0;i<N;i++){int q=mod(goalQ-qq(i),4),s=t-ss(i);if(abs(s)<=B&&a[s+B][q])rt[t+1]|=1<<i;for(int j=0;j<N;j++){int q=mod(goalQ-qq(i)-qq(j),4),s=t-ss(i)-ss(j);if(abs(s)<=B&&a[s+B][q])c[t+1][i]|=1<<j;}}}
 if(find(compat.begin(),compat.end(),c)==compat.end())compat.push_back(c);
 if(find(roots.begin(),roots.end(),rt)==roots.end())roots.push_back(rt);
 decorations.push_back({r,l,c,rt});
 }printf("decor labels %zu root labels %zu\n",compat.size(),roots.size());}
U mask=(U(1)<<N)-1;
U shifts[NN][NN];int adds[N][N];
void init_ops(){for(int a=0;a<N;a++)for(int b=0;b<N;b++)adds[a][b]=add(a,b);for(int p=0;p<NN;p++)for(int q=0;q<NN;q++){int i=adds[p/N][q/N],j=adds[p%N][q%N];shifts[p][q]=i<0||j<0?0:U(1)<<(i*N+j);}}
int tz(U a){uint64_t l=uint64_t(a);return l?__builtin_ctzll(l):64+__builtin_ctzll(uint64_t(a>>64));}
int pop(U a){return __builtin_popcountll(uint64_t(a))+__builtin_popcountll(uint64_t(a>>64));}
U conv(U a,U b){if(pop(a)>pop(b))swap(a,b);U z=0;for(;a;a&=a-1){int i=tz(a);for(U x=b;x;x&=x-1)z|=shifts[i][tz(x)];}return z;}
Rel parallel(const Rel&a,const Rel&b){Rel z;for(int i=0;i<9;i++)z.b[i]=conv(a.b[i],b.b[i]);return z;}
Rel series(const Rel&a,const Rel&b,const array<array<uint16_t,N>,3>&c){Rel z;for(int t=0;t<3;t++)for(int u=0;u<3;u++)for(int w=0;w<3;w++){U x=a.b[3*t+w],y=b.b[3*u+w];if(!x||!y)continue;for(int i=0;i<N;i++){uint16_t v=uint16_t((x>>(i*N))&mask),m=0;for(;v;v&=v-1)m|=c[w][__builtin_ctz(v)];if(m)for(int j=0;j<N;j++)if(m&(y>>(j*N))&mask)z.b[3*t+u]|=U(1)<<(i*N+j);}}return z;}
bool accept(const Rel&a,const array<uint16_t,3>&r,const array<uint16_t,3>&s){for(int t=0;t<3;t++)for(int u=0;u<3;u++)for(uint16_t m=r[t];m;m&=m-1)if((a.b[3*t+u]>>(__builtin_ctz(m)*N))&s[u])return true;return false;}
bool root(const Rel&a){for(const auto&x:roots)for(const auto&y:roots)if(!accept(a,x,y))return false;return true;}
bool strongroot(const Rel&a){for(const auto&x:decorations)for(const auto&y:decorations){
 // Actual labels may be represented by positive/high representatives, see proof.
 bool good=x.r>=2 || y.r>=2 || (x.r==1&&x.l>=1) || (y.r==1&&y.l>=1) || (x.r>=1&&y.r>=1);
 if(good&&!accept(a,x.root,y.root)){printf("ROOT FAIL (%d,%d),(%d,%d)\n",x.r,x.l,y.r,y.l);return false;}}
 return true;}
bool sub(const Rel&a,const Rel&b){for(int i=0;i<9;i++)if(a.b[i]&~b.b[i])return false;return true;}
struct Entry{Rel r;int id;};using Family=vector<Entry>;int nextid=0;unordered_set<Rel,Hash> seenE,seenP;
bool insert(Family&f,unordered_set<Rel,Hash>&seen,const Rel&r){if(!seen.insert(r).second)return false;for(auto&a:f)if(sub(a.r,r))return false;f.erase(remove_if(f.begin(),f.end(),[&](const Entry&a){return sub(r,a.r);}),f.end());f.push_back({r,nextid++});return true;}
void print(const Rel&r){for(int i=0;i<9;i++){printf("%016llx",(unsigned long long)r.b[i]);printf("%016llx",(unsigned long long)(r.b[i]>>64));printf(" ");}puts("");}
bool covered(const Family&F,const Rel&r){return any_of(F.begin(),F.end(),[&](const Entry&e){return sub(e.r,r);});}
void neutral_padding(){
 int z=idx(0,0);U target=U(1)<<(z*N+z);
 auto a=bundle(4,0,0),b=bundle(0,6,0);
 for(int j=0;j<9;j++){assert(a.b[j]&target);assert(b.b[j]&target);}
 // Four returning triangles with one active port, two of each sign, and
 // four leaf/branch proxy ports (two of each sign for zero type, zero for extremes).
 for(int t=-1;t<=1;t++){
  assert(safe(t,{0})||t==0);if(t==0){assert(safe(t,{-1}));assert(safe(t,{1}));}
  for(int a=-1;a<=1;a++){int n=0;for(int b=-1;b<=1;b++)n+=safe(t,{a,b});assert(n>=2);}
  for(int a=-1;a<=1;a++)for(int b=a+1;b<=1;b++){bool ok=false;for(int c=-1;c<=1;c++)ok|=safe(t,{a,c})&&safe(t,{b,c});assert(ok);}
 }
 puts("PASS all 18 neutral bundle padding tests, local leaf and return fills");
}
int main(){setvbuf(stdout,nullptr,_IOLBF,0);init_decs();init_ops();neutral_padding();
 Family E,P,M,Q;unordered_set<Rel,Hash> seenM,seenQ;
 for(int m=1;m<=5;m++)for(int n=0;n<=6;n++)for(int d=0;d<2;d++)insert(E,seenE,bundle(m,n,d));
 printf("base E %zu\n",E.size());unordered_set<uint64_t>se,pe;
 for(int it=0;;it++){
  bool ch=false;auto e=E;long long ns=0,np=0;
  for(auto&a:e)for(auto&b:e){if(!se.insert((uint64_t(a.id)<<32)|b.id).second)continue;for(auto&c:compat){ch|=insert(P,seenP,series(a.r,b.r,c));ns++;}}
  auto p=P;for(auto&a:e)for(auto&b:p){if(!pe.insert((uint64_t(a.id)<<32)|b.id).second)continue;Rel z=parallel(a.r,b.r);ch|=insert(E,seenE,z);np++;}
  printf("iteration %d: E %zu P %zu (%lld series %lld parallel)\n",it,E.size(),P.size(),ns,np);if(!ch)break;
 }
 // M: a root support edge with a rich base (m>=2 or n>=1) and arbitrary attached P's.
 for(int m=1;m<=5;m++)for(int n=0;n<=6;n++)for(int d=0;d<2;d++)if(m>=2||n>=1)insert(M,seenM,bundle(m,n,d));
 unordered_set<uint64_t>mp;
 for(int it=0;;it++){auto old=M;bool ch=false;long long np=0;for(auto&a:old)for(auto&b:P){if(!mp.insert((uint64_t(a.id)<<32)|b.id).second)continue;ch|=insert(M,seenM,parallel(a.r,b.r));np++;}printf("rich iteration %d: M %zu (%lld parallel)\n",it,M.size(),np);if(!ch)break;}
 // A root triangle with all three edges rich: close its middle hub in series first.
 for(auto&a:M)for(auto&b:M)for(auto&c:compat)insert(Q,seenQ,series(a.r,b.r,c));
 printf("families E %zu P %zu M %zu Q %zu\n",E.size(),P.size(),M.size(),Q.size());
 // Fresh complete finite-certificate replay. Discovery is not used as a correctness premise.
 long long nb=0,nmb=0,ns=0,np=0,nmp=0,nq=0,nr=0;
 for(int m=1;m<=5;m++)for(int n=0;n<=6;n++)for(int d=0;d<2;d++){auto z=bundle(m,n,d);assert(covered(E,z));nb++;if(m>=2||n>=1){assert(covered(M,z));nmb++;}}
 for(auto&a:E)for(auto&b:E)for(auto&c:compat){assert(covered(P,series(a.r,b.r,c)));ns++;}
 for(auto&a:E)for(auto&b:P){auto z=parallel(a.r,b.r);assert(covered(E,z));assert(strongroot(z));np++;}
 for(auto&a:M)for(auto&b:P){assert(covered(M,parallel(a.r,b.r)));nmp++;}
 for(auto&a:M)for(auto&b:M)for(auto&c:compat){assert(covered(Q,series(a.r,b.r,c)));nq++;}
 for(auto&a:M)for(auto&b:Q){assert(root(parallel(a.r,b.r)));nr++;}
 printf("PASS %lld base %lld rich base %lld series %lld parallel/strong root %lld rich parallel %lld rich series %lld rich triangle root\n",nb,nmb,ns,np,nmp,nq,nr);
}
