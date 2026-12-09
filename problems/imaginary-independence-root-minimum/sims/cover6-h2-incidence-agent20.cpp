#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using I=int64_t;using Z=__int128_t;
constexpr int K=6,N=1<<K,D=44,MAXJ=80;constexpr I SCALE=1LL<<35,INF=1LL<<58;
int pc(int x){return __builtin_popcount((unsigned)x);}int ct(int x){return __builtin_ctz((unsigned)x);}
struct Part{int mask,n;bool anchor;};
struct Vec{Z a,b;};
struct Search{
 vector<pair<int,int>>dirs;I w[K+1][D+1][MAXJ]{},low[K+1][D+1][D+1][MAXJ]{};
 uint16_t support[K+1][D+1][D+1]{};uint16_t add[16][16]{};int res[K+1][D+1]{};
 Vec exact[K+1][D+1]{};Z denominator;
 array<int,K>d{},row{};int F,A,asz;vector<int>cliques,anchors;array<int,N>ds{},forbid{};
 long long nodes=0,leaves=0,branches=0,keys=0,modprunes=0,dirprunes=0,parprunes=0;
 Search(){for(int u=-5;u<=5;++u)for(int v=-5;v<=5;++v)if(gcd(abs(u),abs(v))==1)dirs.emplace_back(u,v);assert(dirs.size()<=MAXJ);
  Z pow3[D+1];pow3[0]=1;for(int a=1;a<=D;++a)pow3[a]=3*pow3[a-1];denominator=(1LL<<(K/2))*pow3[D];
  auto floor_div=[](Z a,Z b){Z q=a/b;if(a<0&&a%b)--q;assert(q<INF&&q>-INF);return I(q);};
  // x^s/(1+x)^a = (A+B*x)/(2^floor(s/2)*3^a).
  auto mul4=[](pair<int,int> x,pair<int,int> y){return pair<int,int>{(x.first*y.first+2*x.second*y.second)&3,(x.first*y.second+x.second*y.first)&3};};
  pair<int,int> p{1,0},z{0,1},ww{1,3};
  for(int s=0;s<=K;++s){Z A=0,B=0;if(s&1)B=((s/2)&1)?-1:1;else A=((s/2)&1)?-1:1;for(int a=0;a<=D;++a){Z den=(1LL<<(s/2))*pow3[a];exact[s][a]={A*(denominator/den),B*(denominator/den)};for(int j=0;j<(int)dirs.size();++j){auto[u,v]=dirs[j];w[s][a][j]=floor_div((u*A+v*B)*SCALE,den);}Z aa=2*A+B,bb=2*(B-A);A=aa;B=bb;}
   auto q=p;for(int a=s;a<=D;++a){res[s][a]=q.first*4+q.second;q=mul4(q,z);}p=mul4(p,ww);
  }
  for(int s=1;s<=K;++s)for(int a=s;a<=D;++a)for(int b=a;b<=D;++b){if(b==a){copy(w[s][a],w[s][a]+dirs.size(),low[s][a][b]);support[s][a][b]=1<<res[s][a];}else{for(int j=0;j<(int)dirs.size();++j)low[s][a][b][j]=min(low[s][a][b-1][j],w[s][b][j]);support[s][a][b]=support[s][a][b-1]|(1<<res[s][b]);}}
  for(int x=0;x<16;++x)for(int y=0;y<16;++y)add[x][y]=1<<(((x/4+y/4)&3)*4+((x%4+y%4)&3));
 }
 uint16_t addset(uint16_t a,uint16_t b){uint16_t z=0;while(b){int t=ct(b);b&=b-1;uint16_t aa=a;while(aa){int j=ct(aa);aa&=aa-1;z|=add[t][j];}if(z==65535)break;}return z;}
 bool bound(int assigned,const vector<Part>&parts){
  int remain=(N-1)^assigned;int uni[N]{},ub[N]{};for(auto p:parts)if(p.mask)for(int S=1;S<N;++S)if(p.mask&S){uni[S]+=p.n;if(p.anchor)ub[S]+=p.n;}
  if(ub[A]+ds[A&remain]<asz)return false;
  int lo[N]{},hi[N]{};int forced=1,possible=1;
  for(int S:cliques){int s=pc(S),p=uni[S],pb=ub[S],un=S&remain,a=p,b=p+min(asz-pb,ds[un&A])+ds[un&~A];
   for(int T=un;T;T&=T-1){int i=ct(T);a=max(a,(A>>i&1)?p+max(0,d[i]-pb):max(p,d[i]));}
   a=max(a,s+forbid[S]);if((S&A)==A)a=max(a,p-pb+asz);if((S&A)==S)b=min(b,asz);
   if(S==A){a=max(a,asz);b=min(b,asz);}
   if(a>b||b>D)return false;lo[S]=a;hi[S]=b;
   if(a==s){++possible;if(b==s)++forced;}
  }
  if(forced==possible&&(forced&1)){++parprunes;return false;}
  array<I,MAXJ>sum{};for(int j=0;j<(int)dirs.size();++j)sum[j]=dirs[j].first*SCALE;
  for(int S:cliques){auto q=low[pc(S)][lo[S]][hi[S]];for(int j=0;j<(int)dirs.size();++j)sum[j]+=q[j];}
  for(int j=0;j<(int)dirs.size();++j)if(sum[j]>0){++dirprunes;return false;}
  uint16_t reach=1<<4;for(int S:cliques){if(reach==65535)break;reach=addset(reach,support[pc(S)][lo[S]][hi[S]]);}
  if(!(reach&1)){++modprunes;return false;}
  // Residue-conditioned lower bounds in the three strongest directions.
  array<int,MAXJ>order{};iota(order.begin(),order.begin()+dirs.size(),0);partial_sort(order.begin(),order.begin()+3,order.begin()+dirs.size(),[&](int a,int b){return sum[a]>sum[b];});
  for(int jj=0;jj<3;++jj){int j=order[jj];I dp[16],ndp[16];fill(dp,dp+16,INF);dp[4]=dirs[j].first*SCALE;
   for(int S:cliques){I cs[16];fill(cs,cs+16,INF);for(int a=lo[S];a<=hi[S];++a)cs[res[pc(S)][a]]=min(cs[res[pc(S)][a]],w[pc(S)][a][j]);fill(ndp,ndp+16,INF);for(int t=0;t<16;++t)if(cs[t]!=INF)for(int z=0;z<16;++z)if(dp[z]!=INF){int v=ct(add[t][z]);ndp[v]=min(ndp[v],dp[z]+cs[t]);}copy(ndp,ndp+16,dp);}
   if(dp[0]>0){++modprunes;return false;}
  }
  return true;
 }
 void walk(int depth,int assigned,const vector<Part>&parts){++nodes;if(!bound(assigned,parts))return;if(depth==K){++leaves;Vec z{denominator,0};for(int S:cliques){int u=0;for(auto p:parts)if(p.mask&S)u+=p.n;auto x=exact[pc(S)][u];z.a+=x.a;z.b+=x.b;}if(!z.a&&!z.b){cerr<<"WITNESS F="<<F<<" degrees=";for(int x:d)cerr<<x<<' ';cerr<<" parts=";for(auto p:parts)cerr<<'('<<p.mask<<','<<p.n<<')';cerr<<'\n';exit(1);}return;}
  int i=row[depth];bool anchored=A>>i&1;int bit=1<<i;vector<int>take(parts.size()),suffix(parts.size()+1);
  for(int j=(int)parts.size()-1;j>=0;--j)suffix[j]=suffix[j+1]+((!anchored||parts[j].anchor)?parts[j].n:0);
  auto rec=[&](auto&&self,int j,int left)->void{
   if(j==(int)parts.size()){if(anchored&&left)return;vector<Part>next;for(int k=0;k<(int)parts.size();++k){auto p=parts[k];if(take[k])next.push_back({p.mask|bit,take[k],p.anchor});if(p.n>take[k])next.push_back({p.mask,p.n-take[k],p.anchor});}if(left)next.push_back({bit,left,false});walk(depth+1,assigned|bit,next);return;}
   int hi=(!anchored||parts[j].anchor)?min(left,parts[j].n):0;int lo=anchored?max(0,left-suffix[j+1]):0;for(int t=lo;t<=hi;++t){take[j]=t;self(self,j+1,left-t);}
  };rec(rec,0,d[i]);
 }
 void key(int f){F=f;++keys;cliques.clear();anchors.clear();for(int S=1;S<N;++S){ds[S]=ds[S^(S&-S)]+d[ct(S)];bool ok=true;int e=0;for(int i=0;i<K;++i)for(int j=i+1;j<K;++j,++e)if((S>>i&1)&&(S>>j&1)&&!(F>>e&1))ok=false;if(ok){cliques.push_back(S);int mx=0;for(int i=0;i<K;++i)if(S>>i&1)mx=max(mx,d[i]);if(mx<=pc(S)&&ds[S]>=pc(S))anchors.push_back(S);}}
  auto score=[&](int S){int s=pc(S),z=0;for(int i=0;i<K;++i)if((S>>i&1)&&d[i]==s)++z;return 100*z+s;};sort(anchors.begin(),anchors.end(),[&](int a,int b){return score(a)!=score(b)?score(a)>score(b):a<b;});forbid.fill(0);
  for(int a:anchors){A=a;asz=pc(a);++branches;iota(row.begin(),row.end(),0);sort(row.begin(),row.end(),[&](int i,int j){bool ai=A>>i&1,aj=A>>j&1;if(ai!=aj)return ai>aj;int xi=ai?min(d[i],asz-d[i]):d[i],xj=aj?min(d[j],asz-d[j]):d[j];return xi!=xj?xi<xj:i<j;});walk(0,0,{{0,asz,true}});forbid[a]=1;}
 }
};
int main(int argc,char**argv){static Search z;ifstream in(argv[1]);int F,idx=0,start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):INT32_MAX;while(in>>z.d[0]){for(int i=1;i<K;++i)in>>z.d[i];in>>F;assert(in);assert(accumulate(z.d.begin(),z.d.end(),0)<=D);if(idx>=start&&idx<end)z.key(F);++idx;if(idx%50==0&&idx>start&&idx<=end)cerr<<"index "<<idx<<" nodes "<<z.nodes<<" leaves "<<z.leaves<<" branches "<<z.branches<<" dirprunes "<<z.dirprunes<<" modprunes "<<z.modprunes<<'\n';}cerr<<"PASS keys "<<z.keys<<" nodes "<<z.nodes<<" leaves "<<z.leaves<<" branches "<<z.branches<<" dirprunes "<<z.dirprunes<<" modprunes "<<z.modprunes<<" parityprunes "<<z.parprunes<<'\n';}
