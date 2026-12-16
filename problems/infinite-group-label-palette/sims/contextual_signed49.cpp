// Agent 49: contextual signed lower-cover certificate. K=2.
// g++ -std=c++17 -O3 -Wall -Wextra -Werror contextual_signed49.cpp -o check
// Assertions required (do not compile with -DNDEBUG).
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_set>
#include <cassert>
#include <bitset>
#include <map>
#include <tuple>
#include <string>
using namespace std;
constexpr int K=2,N=2*(2*K+1),NN=N*N;
using U=__uint128_t;
struct Rel{array<U,9>b{}; bool operator==(const Rel&o)const{return b==o.b;}};
struct Hash{size_t operator()(const Rel&r)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(U v:r.b){h^=uint64_t(v)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);h^=uint64_t(v>>64)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
int mod(int x,int q){return (x%q+q)%q;}
int ss(int a){return a/2-K;}
int qq(int a){return mod(ss(a),2)+2*(a%2);}
int idx(int s,int q){if(abs(s)>K||mod(s-q,2))return -1;return 2*(s+K)+mod(q,4)/2;}
int add(int a,int b){return idx(ss(a)+ss(b),qq(a)+qq(b));}
int parity(int t){return t==0?3:t==-1?1:2;}
bool safe(int t, const vector<int>&w){int s=0,p=0;for(int a:w){s+=a;if(a)p^=a==-1?1:2;}int d=abs(s-t);return d==1||((d==2||d==4)&&p!=parity(t));}
bool elig(int t,int u,int a,int b){if(a==b)return false;bool x=false,y=false;for(int c=-1;c<=1;c++){x|=safe(t,{a,c})&&safe(u,{b,c});y|=safe(t,{a,b,c})&&safe(u,{a,b,c});}return x&&y;}
// DP on exact signed sums and active residues. One representative per neutral residue.
constexpr int B=14,W=2*B+1,D=W*4;
using DP=bitset<D*D>;
int di(int s,int q){return 4*(s+B)+q;}
DP advance(const DP&dp,const vector<pair<int,int>>&colors,int extent){DP out;for(int s=-extent;s<=extent;s++)for(int t=-extent;t<=extent;t++)for(int q=0;q<4;q++)for(int r=0;r<4;r++)if(dp[di(s,q)*D+di(t,r)])for(auto[a,b]:colors){out.set(di(s+a,mod(q+abs(a),4))*D+di(t+b,mod(r+abs(b),4)));}return out;}
Rel bundle(int m,int n,int d){Rel r;for(int t=-1;t<=1;t++)for(int u=-1;u<=1;u++){if(d&&t==u)continue;DP a;a.set(di(0,0)*D+di(0,0));int e=0;vector<pair<int,int>>el,ol;for(int x=-1;x<=1;x++)for(int y=-1;y<=1;y++){if(elig(t,u,x,y))el.emplace_back(x,y);if(safe(t,{x,y})&&safe(u,{x,y}))ol.emplace_back(x,y);}for(int i=0;i<m;i++)a=advance(a,el,e++);for(int i=0;i<n;i++)a=advance(a,ol,e++);if(d)a=advance(a,{{-1,-1},{0,0},{1,1}},e++);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(a[di(ss(i),qq(i))*D+di(ss(j),qq(j))])r.b[3*(t+1)+(u+1)]|=U(1)<<(i*N+j); }return r;}
using Comp=array<array<uint16_t,N>,3>;
using Root=array<uint16_t,3>;
struct Dec {int r,l;Comp c{};Root rt{};};
vector<Dec> decs[2];
void init_decs(){for(int r=0;r<=1;r++)for(int l=0;l<=(r?0:4);l++){Dec d{r,l};for(int t=-1;t<=1;t++){bool a[2*B+1][4]{};a[B][0]=true;int e=0;for(int j=0;j<r+l;j++){bool b[2*B+1][4]{};vector<pair<int,int>>choices;if(j<r){for(int x=-1;x<=1;x++)for(int y=x+1;y<=1;y++)choices.emplace_back(x+y,abs(x)+abs(y));}else for(int x=-1;x<=1;x++)if(safe(t,{x}))choices.emplace_back(x,abs(x));for(int s=-e;s<=e;s++)for(int q=0;q<4;q++)if(a[s+B][q])for(auto[x,z]:choices)b[s+x+B][mod(q+z,4)]=true;for(int i=0;i<2*B+1;i++)for(int q=0;q<4;q++)a[i][q]=b[i][q];e++;}int goalQ=t==0?2:1;for(int i=0;i<N;i++){int q=mod(goalQ-qq(i),4),s=t-ss(i);if(abs(s)<=B&&a[s+B][q])d.rt[t+1]|=1<<i;for(int j=0;j<N;j++){q=mod(goalQ-qq(i)-qq(j),4);s=t-ss(i)-ss(j);if(abs(s)<=B&&a[s+B][q])d.c[t+1][i]|=1<<j;}}}decs[r].push_back(d);}}
U mask=(U(1)<<N)-1,shifts[NN][NN];int adds[N][N];
void init_ops(){for(int a=0;a<N;a++)for(int b=0;b<N;b++)adds[a][b]=add(a,b);for(int p=0;p<NN;p++)for(int q=0;q<NN;q++){int i=adds[p/N][q/N],j=adds[p%N][q%N];shifts[p][q]=i<0||j<0?0:U(1)<<(i*N+j);}}
int tz(U a){uint64_t l=uint64_t(a);return l?__builtin_ctzll(l):64+__builtin_ctzll(uint64_t(a>>64));}
int pop(U a){return __builtin_popcountll(uint64_t(a))+__builtin_popcountll(uint64_t(a>>64));}
U conv(U a,U b){if(pop(a)>pop(b))swap(a,b);U z=0;for(;a;a&=a-1){int i=tz(a);for(U x=b;x;x&=x-1)z|=shifts[i][tz(x)];}return z;}
Rel parallel(const Rel&a,const Rel&b){Rel z;for(int i=0;i<9;i++)z.b[i]=conv(a.b[i],b.b[i]);return z;}
Rel series(const Rel&a,const Rel&b,const Comp&c){Rel z;for(int t=0;t<3;t++)for(int u=0;u<3;u++)for(int w=0;w<3;w++){U x=a.b[3*t+w],y=b.b[3*u+w];if(!x||!y)continue;for(int i=0;i<N;i++){uint16_t v=uint16_t((x>>(i*N))&mask),m=0;for(;v;v&=v-1)m|=c[w][__builtin_ctz(v)];if(m)for(int j=0;j<N;j++)if(m&(y>>(j*N))&mask)z.b[3*t+u]|=U(1)<<(i*N+j);}}return z;}
bool accept(const Rel&a,const Root&r,const Root&s){for(int t=0;t<3;t++)for(int u=0;u<3;u++)for(uint16_t m=r[t];m;m&=m-1)if((a.b[3*t+u]>>(__builtin_ctz(m)*N))&s[u])return true;return false;}
// Root terminals may be closed directly, without clipping the last sum.
bool accept2(const Rel&a,const Rel&b,const Comp&c,const Comp&d){
 for(int t=0;t<3;t++)for(int u=0;u<3;u++){
 U x=a.b[3*t+u],y=b.b[3*t+u];if(!x||!y)continue;
 for(int i=0;i<N;i++){
 uint16_t ar=uint16_t((x>>(i*N))&mask);if(!ar)continue;
 uint16_t m=0;for(;ar;ar&=ar-1)m|=d[u][__builtin_ctz(ar)];
 for(uint16_t j=c[t][i];j;j&=j-1)if((y>>(__builtin_ctz(j)*N))&m)return true;
 }
 }return false;
}
bool sub(const Rel&a,const Rel&b){for(int i=0;i<9;i++)if(a.b[i]&~b.b[i])return false;return true;}
struct Entry{Rel r;int id;string desc;};
struct Family{vector<Entry> v;unordered_set<Rel,Hash> seen;};
int nextid=0;
bool insert(Family&f,const Rel&r,string desc=""){if(!f.seen.insert(r).second)return false;for(auto&a:f.v)if(sub(a.r,r))return false;f.v.erase(remove_if(f.v.begin(),f.v.end(),[&](const Entry&a){return sub(r,a.r);}),f.v.end());f.v.push_back({r,nextid++,desc.substr(0,512)});return true;}
bool covered(const Family&F,const Rel&r){return any_of(F.v.begin(),F.v.end(),[&](const Entry&e){return sub(e.r,r);});}
void print(const Rel&r){for(int i=0;i<9;i++){printf("%016llx%016llx ",(unsigned long long)(r.b[i]>>64),(unsigned long long)(r.b[i]));}puts("");}
// labels: endpoint return flags 00,01,10; base class 0=sparse,1=rich.
Family E[2][3],P[2][3];
int label(int x,int y){assert(!(x&&y));return 2*x+y;}
void local_checks(){
 for(int t=-1;t<=1;t++){
  for(int a=-1;a<=1;a++){int n=0;for(int b=-1;b<=1;b++)n+=safe(t,{a,b});assert(n>=2);}
  if(t==0){assert(safe(t,{-1})&&safe(t,{1}));}else assert(safe(t,{0})&&safe(t,{-t}));
  for(int u=-1;u<=1;u++){
   assert(elig(t,u,-1,0)&&elig(t,u,1,0));
   vector<pair<int,int>> ports;
   if(t&&u)ports.assign(6,{0,0});
   else if(!t&&!u)ports={{1,1},{-1,-1},{1,0},{-1,0},{0,1},{0,-1}};
   else {int s=t?t:u;ports={{s,s},{s,s},{-s,0},{-s,0},{0,-s},{0,-s}};}
   int a=0,b=0,c=0,d=0;
   for(auto[x,y]:ports){assert(safe(t,{x,y})&&safe(u,{x,y}));a+=x;b+=abs(x);c+=y;d+=abs(y);}
   assert(!a&&!c&&b%4==0&&d%4==0);
  }
 }
 puts("PASS local inward, branch proxy and neutral padding checks");
}
int main(){setvbuf(stdout,nullptr,_IOLBF,0);init_decs();init_ops();local_checks();
 map<tuple<int,int,int>,Rel> base;
 for(int m=1;m<=5;m++)for(int n=0;n<=6;n++)for(int d=0;d<2;d++){
  auto z=bundle(m,n,d);base[{m,n,d}]=z;int c=(m>1||n>0);for(int f=0;f<3;f++)insert(E[c][f],z,"B"+to_string(m)+","+to_string(n)+","+to_string(d));}
 unordered_set<uint64_t>se[2][3],pe[2][3];
 for(int it=0;;it++){
  bool changed=false;long long ns=0,np=0;
  for(int c=0;c<2;c++)for(int f=0;f<3;f++){
   int x=f/2,y=f%2;
   for(int w=0;w<=1;w++){if(w&&(x||y))continue;for(int a=0;a<2;a++)for(int b=0;b<2;b++){if(c&&a&&b)continue;for(auto&A:E[a][label(x,w)].v)for(auto&B:E[b][label(y,w)].v){if(!se[c][f].insert((uint64_t(A.id)<<32)|B.id).second)continue;for(auto&d:decs[w]){auto z=series(A.r,B.r,d.c);changed|=insert(P[c][f],z,"S("+A.desc+";"+B.desc+";"+to_string(w)+","+to_string(d.l)+")");ns++;}}}}
  }
  for(int c=0;c<2;c++)for(int f=0;f<3;f++){auto old=E[c][f].v;for(auto&A:old)for(auto&B:P[c][f].v){if(!pe[c][f].insert((uint64_t(A.id)<<32)|B.id).second)continue;auto z=parallel(A.r,B.r);changed|=insert(E[c][f],z,"P("+A.desc+";"+B.desc+")");np++;}}
  printf("iteration %d, %lld series %lld parallel: ",it,ns,np);for(int c=0;c<2;c++)for(int f=0;f<3;f++)printf(" E%d%d=%zu/P%d%d=%zu",c,f,E[c][f].v.size(),c,f,P[c][f].v.size());puts("");if(!changed)break;
 }



 // Fresh replay of the contextual grammar.
 long long nb=0,ns=0,np=0,rr=0;
 for(auto&kv:base){auto [m,n,d]=kv.first;for(int f=0;f<3;f++){assert(covered(E[m>1||n>0][f],kv.second));nb++;}}
 for(int c=0;c<2;c++)for(int f=0;f<3;f++){
 int x=f/2,y=f%2;
 for(auto&A:E[c][f].v)for(auto&B:P[c][f].v){assert(covered(E[c][f],parallel(A.r,B.r)));np++;if(c&&f)for(auto&d:decs[x])for(auto&e:decs[y]){assert(accept2(A.r,B.r,d.c,e.c));rr++;}}
 for(int w=0;w<=1;w++){if(w&&(x||y))continue;for(int a=0;a<2;a++)for(int b=0;b<2;b++){
 if(c&&a&&b)continue;
 int j=label(x,w),k=label(y,w);
 for(auto&A:E[a][j].v)for(auto&B:E[b][k].v)for(auto&d:decs[w]){
  assert(covered(P[c][f],series(A.r,B.r,d.c)));ns++;
 }
 }}
 }
 printf("PASS contextual replay: %lld base %lld series %lld parallel; %lld rich-return root\n",nb,ns,np,rr);
 base[{6,0,0}]=bundle(6,0,0);base[{1,7,0}]=bundle(1,7,0);
 // Marked nonexceptional root base, with arbitrary attachments.
 for(int f=0;f<3;f++){
 auto select=[](int m,int n,int d){return !(m==1&&n==0)&&!(m==1&&n==1&&d==0)&&!(m==2&&n==0&&d==0);};
 Family T;for(auto&kv:base){auto [m,n,d]=kv.first;if(select(m,n,d))insert(T,kv.second,"B"+to_string(m)+","+to_string(n)+","+to_string(d));}
 unordered_set<uint64_t> seen;
 for(;;){bool ch=false;auto old=T.v;for(auto&A:old)for(auto&B:P[1][f].v){if(!seen.insert((uint64_t(A.id)<<32)|B.id).second)continue;ch|=insert(T,parallel(A.r,B.r),"P("+A.desc+";"+B.desc+")");}if(!ch)break;}
 long long bcount=0,pcount=0;
 for(auto&kv:base){auto[m,n,d]=kv.first;if(select(m,n,d)){assert(covered(T,kv.second));bcount++;}}
 for(auto&A:T.v)for(auto&B:P[1][f].v){assert(covered(T,parallel(A.r,B.r)));pcount++;}
 auto& F=P[1][f];long long bad=0,all=0;
 for(auto&A:T.v)for(auto&B:F.v)for(auto&x:decs[f/2])for(auto&y:decs[f%2]){all++;if(!accept2(A.r,B.r,x.c,y.c)){bad++;printf("FAIL MARK f%d leaves %d,%d A=%s B=%s\n",f,x.l,y.l,A.desc.c_str(),B.desc.c_str());}}
 printf("MARK f%d T%zu P%zu: %lld base %lld parallel; %lld/%lld failed root tests\n",f,T.v.size(),F.v.size(),bcount,pcount,bad,all);assert(!bad);
 }
 puts("PASS all root closure tests");
}
