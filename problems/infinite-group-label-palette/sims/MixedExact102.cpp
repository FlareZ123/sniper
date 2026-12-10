// A102, 2026-12-10. Exact signed-sum truncated boundary closure for mixed
// eligible/ordinary L2 bundles on 2-tree supports with a high-return hub.
// Compile: g++ -std=c++17 -O3 -Wall -Wextra MixedExact102.cpp -o check
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <set>
#include <string>
#include <tuple>
#include <type_traits>
constexpr int K=2;
constexpr int N=2*(2*K+1), NN=N*N, M=(1<<N)-1;
static_assert(N<=10);
using B=std::conditional_t<(NN<=64),uint64_t,__uint128_t>;
struct Rel{std::array<B,5> b{};};
constexpr int blk[3][3]={{0,2,1},{3,4,3},{1,2,0}};
constexpr int left[5]={0,0,0,1,1},right[5]={0,2,1,0,1};
int v(int i){return i/2-K;}
int q(int i){return ((i&1)<<1)+(std::abs(v(i))&1);}
int idx(int v,int q){return v<-K||v>K?-1:2*(v+K)+((q>>1)&1);}
int add(int i,int j){return idx(v(i)+v(j),q(i)+q(j));}
int rev(int i){return idx(-v(i),q(i));}
int pop(B x){if constexpr(NN<=64)return __builtin_popcountll(x);else return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int ctz(B x){if constexpr(NN<=64)return __builtin_ctzll(x);else return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
constexpr B FULL=(B(1)<<NN)-1;
int rows(B x,int i){return int((x>>(N*i))&M);}
B bit(int i,int j){return B(1)<<(i*N+j);}
int st[N][M+1],rt[M+1],ct[3][4][5][M+1],am[3][4][5];
int plus[N][N];
bool sub(const Rel&a,const Rel&b){for(int j=0;j<5;j++)if(a.b[j]&~b.b[j])return false;return true;}
void require(bool p,const char*s){if(!p){std::fprintf(stderr,"FAIL %s\n",s);std::exit(1);}}
B shift(B b,int p){int i=p/N,j=p%N;B z=0;for(int a=0;a<N;a++){int u=plus[a][i];if(u>=0)z|=B(st[j][rows(b,a)])<<(N*u);}return z;}
B conv(B a,B b){if(pop(a)>pop(b))std::swap(a,b);B z=0;while(a){int p=ctz(a);a&=a-1;z|=shift(b,p);if(z==FULL)break;}return z;}
B reverse(B b){B z=0;for(int i=0;i<N;i++)z|=B(rt[rows(b,i)])<<(N*rev(i));return z;}
B get(const Rel&r,int a,int b){B z=r.b[blk[a][b]];return a==2||(a==1&&b==2)?reverse(z):z;}
bool safe(int t,int a,int b,int c=9){int d=std::abs(a+b+(c==9?0:c)-(t-1));
 int pm=(int(a==-1)+int(b==-1)+int(c==-1))&1,pp=(int(a==1)+int(b==1)+int(c==1))&1;
 return d==1||((d==2||d==4)&&(pm!=(t!=2)||pp!=(t!=0)));}
bool eligible(int t,int u,int a,int b){if(a==b)return false;for(int c=-1;c<=1;c++)if(safe(t,a,b,c)&&safe(u,a,b,c))return true;return false;}
// DP over literal port assignments. The state stores exact signed sums and residues.
using State=std::array<int,4>; // sums a,b, residues p,q
std::vector<State> adv(const std::vector<State>&x,int t,int u,int mode){
 std::set<State> z;for(auto w:x)for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++){
  if(mode==0&&!eligible(t,u,a,b))continue;
  if(mode==1&&!(safe(t,a,b)&&safe(u,a,b)))continue;
  if(mode==2&&a!=b)continue;
  z.insert({w[0]+a,w[1]+b,(w[2]+(a!=0))&3,(w[3]+(b!=0))&3});
 }return {z.begin(),z.end()};
}
Rel base[4][12][2];
void bases(){for(int j=0;j<5;j++){
 int t=left[j],u=right[j];std::vector<State> eg{{0,0,0,0}};
 for(int m=1;m<=4;m++){
  eg=adv(eg,t,u,0);auto x=eg;
  for(int n=0;n<12;n++){
   if(n)x=adv(x,t,u,1);
   for(int d=0;d<2;d++){
    if(d&&t==u)continue;
    auto y=d?adv(x,t,u,2):x;
    for(auto w:y){int a=idx(w[0],w[2]),b=idx(w[1],w[3]);if(a>=0&&b>=0)base[m-1][n][d].b[j]|=bit(a,b);}
   }
  }
 }
}}
// Decoration closes an exact partial contribution of signed sum h, residue p.
bool allowed(int t,int r,int l,int h,int p){
 for(int R=r;R<=2*r;R++)for(int a=0;a<=(t==1?0:l);a++){
  int F=2*r-R+(t==1?l:0),Q=(t==1?2:1),target=t-1-h+(t-1)*a;
  if(((p+R+(t==1?l:a))&3)!=Q)continue;
  if(std::abs(target)<=F&&((F-target)&1)==0)return true;
 }
 return false;
}
void init(){for(int i=0;i<N;i++)for(int j=0;j<N;j++)plus[i][j]=add(i,j);
 for(int m=0;m<=M;m++)for(int i=0;i<N;i++)if(m>>i&1){rt[m]|=1<<rev(i);for(int j=0;j<N;j++)if(plus[i][j]>=0)st[j][m]|=1<<plus[i][j];}
 for(int t=0;t<3;t++)for(int r=0;r<4;r++)for(int l=0;l<5;l++){
  int compat[N]={};for(int i=0;i<N;i++){
   if(allowed(t,r,l,v(i),q(i)))am[t][r][l]|=1<<i;
   for(int j=0;j<N;j++)if(allowed(t,r,l,v(i)+v(j),q(i)+q(j)))compat[i]|=1<<j;
  }
  for(int m=0;m<=M;m++)for(int i=0;i<N;i++)if(m>>i&1)ct[t][r][l][m]|=compat[i];
 }
}
Rel parallel(const Rel&a,const Rel&b){Rel z;for(int j=0;j<5;j++)z.b[j]=conv(a.b[j],b.b[j]);return z;}
B ser(B a,B b,const int *table){B z=0;for(int i=0;i<N;i++){int v=table[rows(a,i)];if(v)for(int j=0;j<N;j++)if(v&rows(b,j))z|=bit(i,j);}return z;}
Rel series(const Rel&a,const Rel&b,int r,int l){Rel z;for(int j=0;j<5;j++)for(int w=0;w<3;w++)z.b[j]|=ser(get(a,left[j],w),get(b,right[j],w),ct[w][r][l]);return z;}
bool accepts(const Rel&a,int r,int l,int s,int m){for(int j=0;j<5;j++){
 int x=am[left[j]][r][l],y=am[right[j]][s][m];for(int i=0;i<N;i++)if((x>>i&1)&&(rows(a.b[j],i)&y))return true;
 }return false;}
bool root(const Rel&a){for(int r=0;r<4;r++)for(int l=0;l<5;l++)for(int s=0;s<4;s++)for(int m=0;m<5;m++){
if(r<2&&s<2)continue;
 if(!accepts(a,r,l,s,m))return false;}return true;}
// Singleton checks validate the union-linear bitset operations against direct
// arithmetic; the full replay then checks every antichain obligation.
void local_checks(){
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){
  require(reverse(bit(i,j))==bit(rev(i),rev(j)),"reverse singleton");
  for(int a=0;a<N;a++)for(int b=0;b<N;b++){
   int x=add(i,a),y=add(j,b);
   require(shift(bit(i,j),a*N+b)==(x<0||y<0?B(0):bit(x,y)),"shift singleton");
   for(int t=0;t<3;t++)for(int r=0;r<4;r++)for(int l=0;l<5;l++)
    require(ser(bit(i,j),bit(a,b),ct[t][r][l])==(allowed(t,r,l,v(j)+v(b),q(j)+q(b))?bit(i,a):B(0)),"series singleton");
  }
 }
 for(int t=0;t<3;t++)for(int u=0;u<3;u++){
  require(eligible(t,u,-1,0)&&eligible(t,u,1,0),"eligible neutral group of four");
  if(t!=1&&u!=1)require(safe(t,0,0)&&safe(u,0,0),"ordinary extreme neutral");
  else if(t==1&&u==1)require(safe(t,-1,0)&&safe(t,1,0),"ordinary zero neutral");
  else {int s=(t==1?u:t)-1;
   require(safe(t,s,s)&&safe(u,s,s)&&safe(t,-s,0)&&safe(u,-s,0)&&safe(t,0,-s)&&safe(u,0,-s),"ordinary mixed neutral");
  }
 }
}
struct Entry{Rel a;int id;std::string desc;};using Family=std::vector<Entry>;int nextid=0;
bool covered(const Family&A,const Rel&a){for(const auto&e:A)if(sub(e.a,a))return true;return false;}
bool insert(Family&A,const Rel&a,const std::string&desc){if(covered(A,a))return false;A.erase(std::remove_if(A.begin(),A.end(),[&](const Entry&e){return sub(a,e.a);}),A.end());A.push_back({a,nextid++,desc});return true;}
int main(){init();local_checks();bases();Family E,P;std::set<std::pair<int,int>> se,pe;
 for(int m=1;m<=4;m++)for(int n=0;n<12;n++)for(int d=0;d<2;d++)insert(E,base[m-1][n][d],std::to_string(m)+","+std::to_string(n)+","+std::to_string(d));
 std::printf("base %zu K %d\n",E.size(),K);std::fflush(stdout);
 for(int it=0;;it++){
  bool changed=false;auto e=E;long long ns=0,np=0;
  for(const auto&a:e)for(const auto&b:e){if(!se.insert({a.id,b.id}).second)continue;
   for(int r=0;r<4;r++)for(int l=0;l<5;l++){
    auto z=series(a.a,b.a,r,l);if(insert(P,z,"S("+a.desc+";"+b.desc+";"+std::to_string(r)+","+std::to_string(l)+")"))changed=true;ns++;
   }
  }
  auto p=P;for(const auto&a:e)for(const auto&b:p){if(!pe.insert({a.id,b.id}).second)continue;
   auto z=parallel(a.a,b.a);if(!root(z)){
    std::printf("root failure %s | %s\n",a.desc.c_str(),b.desc.c_str());
    for(int r=0;r<4;r++)for(int l=0;l<5;l++)for(int s=0;s<4;s++)for(int m=0;m<5;m++){
if(r<2&&s<2)continue;
     if(!accepts(z,r,l,s,m))std::printf("r,l=%d,%d s,m=%d,%d\n",r,l,s,m);
    }return 1;
   }
   if(insert(E,z,"P("+a.desc+";"+b.desc+")"))changed=true;
   np++;
  }
  std::printf("iteration %d: E %zu P %zu checked %lld series %lld parallel\n",it,E.size(),P.size(),ns,np);std::fflush(stdout);if(!changed)break;
 }
 require(E.size()==259&&P.size()==191,"expected certificate size");
 for(int m=1;m<=4;m++)for(int n=0;n<12;n++)for(int d=0;d<2;d++)require(covered(E,base[m-1][n][d]),"base");
 long long ns=0,np=0;
 for(const auto&a:E)for(const auto&b:E)for(int r=0;r<4;r++)for(int l=0;l<5;l++){require(covered(P,series(a.a,b.a,r,l)),"series");ns++;}
 for(const auto&a:E)for(const auto&b:P){auto z=parallel(a.a,b.a);require(covered(E,z),"parallel");require(root(z),"root");np++;}
 std::printf("PASS 100 reversal, 10000 shift, 600000 series singleton checks; 96 bases, %lld series, %lld parallel/high-root obligations\n",ns,np);
}
