// Exact ADE fifth log-moment collision enumeration, 2026-12-03.
// C++17; no solver, floating-point, probabilistic hashing, or external data.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using I=int64_t; using U=uint64_t; using W=__int128_t;
#ifndef RANK_LIMIT
#define RANK_LIMIT 81
#endif
constexpr int N=RANK_LIMIT;
static_assert(N<=85);
constexpr int ID_BITS=28;
constexpr int WINDOW=8*(N/4);
constexpr I Q0=I(1)<<44, C0=I(1)<<35;
constexpr U MASK17=(U(1)<<17)-1, IDMASK=(U(1)<<ID_BITS)-1;
using Vec=std::array<I,6>;
struct Type {int r,h;char f;I q;std::array<I,5> c;};
std::vector<Type> ts;
std::vector<std::array<U,N+1>> count;
struct Rec {U a,b; bool operator<(const Rec& o)const {return a<o.a || (a==o.a&&b<o.b);}};
static_assert(sizeof(Rec)==16);
std::vector<Rec> rows;
I exact(W x,I d){assert(x%d==0);W y=x/d;assert(y>=INT64_MIN&&y<=INT64_MAX);return I(y);}
Vec sig(int r,char f){
    I h=f=='A'?r+1:f=='D'?2*r-2:r==6?12:r==7?18:30;
    I d=f=='A'?0:f=='D'?10*I(r)*h*(h-4)*(h-2):I(r)*h*(r==6?1200:r==7?4800:25200);
    return {r,r*h,r*h*h,r*h*h*h,28*r*h*h*h*h-d,420*r*h*h*h*h*h+235*r*h*h*h*h-43*h*d};
}
constexpr std::array<I,6> qrow={-5805600,7853720,-3952420,915880,-3475,8};
constexpr I cr[5][5]={{5280,-5816,2372,-424,1},{-4320,5224,-2252,416,-1},{3840,-4808,2148,-408,1},{-3552,4520,-2060,400,-1},{3360,-4312,1988,-392,1}};
constexpr int ps[5]={2,1,1,2,8},pr[5]={1,2,3,4,4};
constexpr char pf[5]={'A','A','A','A','D'};
Type make(int r,char f){auto v=sig(r,f);W q=0;for(int j=0;j<6;++j)q+=W(qrow[j])*v[j];Type t{r,f=='A'?r+1:f=='D'?2*r-2:r==6?12:r==7?18:30,f,exact(q,2400),{}};for(int i=0;i<5;++i){W s=0;for(int j=0;j<5;++j)s+=W(cr[i][j])*v[j];t.c[i]=exact(s,96);}return t;}
void setup(){
 for(int i=0;i<5;++i){auto t=make(pr[i],pf[i]);assert(t.q==0);for(int j=0;j<5;++j)assert(t.c[j]==(i==j?ps[j]:0));}
 for(int r=5;r<=N;++r){ts.push_back(make(r,'A'));ts.push_back(make(r,'D'));if(r<=8&&r>=6)ts.push_back(make(r,'E'));}
 count.resize(ts.size()+1);count.back().fill(1);
 for(int i=int(ts.size())-1;i>=0;--i)for(int b=0;b<=N;++b)count[i][b]=count[i+1][b]+(b>=ts[i].r?count[i][b-ts[i].r]:0);
 assert(count[0][N]<=IDMASK+1);
 if(N==81)assert(count[0][N]==116814504);
}
Rec pack(I q,I c,int r,bool high,U id){assert(q>=-Q0&&q<Q0&&c>=-C0&&c<C0&&id<=IDMASK&&r>=0&&r<=N);U x=U(q+Q0),y=U(c+C0);return {(x<<19)|(y>>17),((y&MASK17)<<47)|(U(high)<<(ID_BITS+7))|(U(r)<<ID_BITS)|id};}
I getq(Rec x){return I(x.a>>19)-Q0;}
I getc(Rec x){return I(((x.a&((U(1)<<19)-1))<<17)|(x.b>>47))-C0;}
int getr(Rec x){return int((x.b>>ID_BITS)&127);}
bool high(Rec x){return (x.b>>(ID_BITS+7))&1;}
U getid(Rec x){return x.b&IDMASK;}
void enumerate(int i,int r,I q,I c,bool hi){
 rows.push_back(pack(q,c,r,hi,rows.size()));
 for(int j=i;j<(int)ts.size()&&r+ts[j].r<=N;++j){const auto& t=ts[j];enumerate(j,r+t.r,q+t.q,c+t.c[4],hi||t.r>=19);}
}
struct Dec {std::array<I,5> c{};int r=0;I q=0;bool hi=false;std::vector<int> types;};
Dec decode(U id){Dec d;int i=0,b=N;while(id){--id;bool found=false;for(int j=i;j<(int)ts.size()&&ts[j].r<=b;++j){const Type&t=ts[j];U n=count[j][b-t.r];if(id>=n){id-=n;continue;}d.types.push_back(j);d.r+=t.r;d.q+=t.q;d.hi|=t.r>=19;for(int k=0;k<5;++k)d.c[k]+=t.c[k];b-=t.r;i=j;found=true;break;}assert(found);}return d;}
Dec read(Rec x){auto d=decode(getid(x));assert(d.r==getr(x)&&d.hi==high(x)&&d.q==getq(x)&&d.c[4]==getc(x));return d;}
void print(const Dec& d,const std::array<I,5>& p){for(int i:d.types)std::cerr<<ts[i].f<<ts[i].r<<' ';for(int i=0;i<5;++i)if(p[i])std::cerr<<p[i]<<'*'<<pf[i]<<pr[i]<<' ';std::cerr<<'\n';}
int main(int argc,char**argv){bool only=argc>1&&std::string(argv[1])=="--high-only";setup();auto st=std::chrono::steady_clock::now();auto sec=[&](){return std::chrono::duration<double>(std::chrono::steady_clock::now()-st).count();};rows.reserve(count[0][N]);enumerate(0,0,0,0,false);assert(rows.size()==count[0][N]);std::cerr<<"enumerated "<<rows.size()<<" seconds "<<sec()<<'\n';std::sort(rows.begin(),rows.end());std::cerr<<"sorted seconds "<<sec()<<'\n';U n_high=0,near=0,rankpass=0,integral=0,exactpass=0,groups=0;size_t l=0;
 for(size_t j=0;j<rows.size();++j){Rec y=rows[j];n_high+=high(y);I q=getq(y),c=getc(y);if(j==0||q!=getq(rows[j-1]))++groups;while(l<j&&(getq(rows[l])!=q||c-getc(rows[l])>WINDOW))++l;
  bool loaded=false;Dec dy;
  for(size_t i=l;i<j;++i){Rec x=rows[i];if(only&&!high(x)&&!high(y))continue;++near;I diff=c-getc(x);assert(diff>=0&&diff<=WINDOW);if(diff%8||getr(x)+diff/2>N)continue;++rankpass;
   if(!loaded){dy=read(y);loaded=true;}auto dx=read(x);std::array<I,5> delta{},px{},py{};bool ok=true;
   int rx=dx.r,ry=dy.r;
   for(int k=0;k<5;++k){I z=dy.c[k]-dx.c[k];if(z%ps[k]){ok=false;break;}delta[k]=z/ps[k];if(delta[k]>0){px[k]=delta[k];if(delta[k]>N/pr[k]){ok=false;break;}rx+=int(delta[k])*pr[k];}else{py[k]=-delta[k];if(-delta[k]>N/pr[k]){ok=false;break;}ry+=int(-delta[k])*pr[k];}if(rx>N||ry>N){ok=false;break;}}
   if(!ok)continue;
   ++integral;assert(rx==ry);++exactpass;
   std::cerr<<"COLLISION rank "<<rx<<" ids "<<getid(x)<<' '<<getid(y)<<'\n';print(dx,px);print(dy,py);
  }
  if(j&&j%10000000==0)std::cerr<<"scanned "<<j<<" near "<<near<<" rankpass "<<rankpass<<" seconds "<<sec()<<'\n';
 }
 if(N==81)assert(n_high==44959850);
 std::cout<<"records "<<rows.size()<<" high "<<n_high<<" groups "<<groups<<" near "<<near<<" rankpass "<<rankpass<<" valid "<<exactpass<<" seconds "<<sec()<<'\n';return exactpass&&N==81?1:0;
}
