#include <array>
#include <algorithm>
#include <unordered_map>
#include <iostream>
#include <vector>
#include <cstdint>
#include <numeric>
#include <cassert>
using namespace std;
using ll=long long;
using Arr=array<int,5>;
const int target4[7]={1,3,5,6,5,3,1};
const int target5[11]={1,4,9,15,20,22,20,15,9,4,1};
struct Row {vector<pair<int,int>> p;Arr u; int c,s;};
struct Group {Arr u;vector<int> rows;};
struct Bounds {int lo,hi;};
vector<Row> rows; vector<Group> groups; int meanp[15],meanc,dsum;
ll joins=0,congruence=0,groupPass=0,nodes=0,leaves=0,solutions=0;
int p[15],off[120];vector<Bounds> bounds;
int divfloor(int a,int b){assert(b>0);int q=a/b;if(a%b<0)--q;return q;}
int divceil(int a,int b){return -divfloor(-a,b);}
void dfs(Arr lo,Arr hi){
 ++nodes;
 bool change=true;
 while(change){change=false;
  for(int k=0;k<(int)groups.size();k++){
   auto&u=groups[k].u;int m=0,M=0;
   for(int j=0;j<5;j++){if(u[j]>0){m+=u[j]*lo[j];M+=u[j]*hi[j];}else{m+=u[j]*hi[j];M+=u[j]*lo[j];}}
   if(m>bounds[k].hi||M<bounds[k].lo)return;
   for(int j=0;j<5;j++)if(u[j]){
    int a=u[j],v,w;
    if(a>0){v=divceil(bounds[k].lo-(M-a*hi[j]),a);w=divfloor(bounds[k].hi-(m-a*lo[j]),a);}
    else{v=divceil((m-a*hi[j])-bounds[k].hi,-a);w=divfloor((M-a*lo[j])-bounds[k].lo,-a);}
    if(v>hi[j]||w<lo[j]||v>w)return;
    if(v>lo[j]){lo[j]=v;change=true;}
    if(w<hi[j]){hi[j]=w;change=true;}
    // m and M from prior bounds are still valid (possibly weaker).
   }
  }
 }
 int v=-1;for(int j=0;j<5;j++)if(lo[j]<hi[j]&&(v==-1||hi[j]-lo[j]<hi[v]-lo[v]))v=j;
 if(v<0){++leaves;int h[11]={};for(auto&g:groups){int t=inner_product(g.u.begin(),g.u.end(),lo.begin(),0);for(int i:g.rows){int f=off[i]+t;assert(0<=f&&f<=10);if(++h[f]>target5[f])return;}}
  ++solutions;for(int x:p)cout<<x<<' ';for(int x:lo)cout<<x<<' ';cout<<dsum-lo[2]<<'\n';return;}
 for(int x=lo[v];x<=hi[v];x++){Arr l=lo,h=hi;l[v]=h[v]=x;dfs(l,h);}
}
void check(){
 int t=1200-meanc-inner_product(p,p+15,meanp,0);if(t%120||t<0||t>2400)return;dsum=t/120;++congruence;
 for(int i=0;i<120;i++){auto&r=rows[i];int z=r.c;for(auto [j,a]:r.p)z+=a*p[j];if(z%2)return;off[i]=z/2+r.s*dsum;}
 Arr lo={0,0,max(0,dsum-10),0,0},hi={10,10,min(10,dsum),10,10};
 for(int k=0;k<(int)groups.size();k++){
  auto&g=groups[k];int mn=10000,mx=-10000;for(int i:g.rows){mn=min(mn,off[i]);mx=max(mx,off[i]);}if(mx-mn>10)return;
  int low=10000,high=-10000;
  for(int s=-mn;s<=10-mx;s++){int h[11]={};bool ok=true;for(int i:g.rows)if(++h[off[i]+s]>target5[off[i]+s]){ok=false;break;}if(ok){low=min(low,s);high=max(high,s);}}
  if(low>high)return;bounds[k]={low,high};
 }
 ++groupPass;dfs(lo,hi);
}
int main(int argc,char**argv){
 int part=argc>1?atoi(argv[1]):0,parts=argc>2?atoi(argv[2]):1;
 for(int&v:meanp)cin>>v;cin>>meanc;rows.resize(120);
 for(int i=0;i<120;i++){
  for(int j=0;j<15;j++){int a;cin>>a;if(a)rows[i].p.emplace_back(j,a);}for(int&v:rows[i].u){cin>>v;assert(v%2==0);v/=2;}cin>>rows[i].s>>rows[i].c;assert(rows[i].s%2==0);rows[i].s/=2;
  rows[i].u[2]-=rows[i].s;int k=0;while(k<(int)groups.size()&&groups[k].u!=rows[i].u)++k;if(k==(int)groups.size())groups.push_back({rows[i].u,{}});groups[k].rows.push_back(i);
 }bounds.resize(groups.size());cerr<<"groups "<<groups.size()<<'\n';
 int p0[9],h[7];unordered_map<uint64_t,vector<int>> g;ll n=0;
 for(int code=0;code<40353607;code++){int c=code;for(int &x:p0){x=c%7;c/=7;}int f[]={p0[0],p0[1],p0[2],p0[3],p0[4],p0[5],p0[6],p0[1]-p0[0]+p0[6],p0[7],p0[8],p0[4]-p0[2]+p0[7],p0[5]-p0[3]+p0[8]};fill(h,h+7,0);bool ok=true;for(int x:f)if(x<0||x>6||++h[x]>target4[x]){ok=false;break;}if(!ok)continue;int A=p0[0]-p0[1]+p0[2]+p0[3]-p0[4]-p0[6]-p0[7]-p0[8],B=p0[2]+p0[3]-p0[5]-p0[6]-p0[7]-p0[8],C=p0[0]-p0[6]-p0[7]-p0[8];assert(A>=-32&&A<32&&B>=-32&&B<32&&C>=-32&&C<32);uint64_t k=(A+32)*4096+(B+32)*64+(C+32);for(int i=0;i<7;i++)k=k*7+(target4[i]-h[i]);g[k].push_back(code);n++;}
 cerr<<"first profiles "<<n<<" distinct keys "<<g.size()<<'\n';unordered_map<int,ll> abc;for(auto &[k,v]:g)abc[k/823543]+=v.size();cerr<<"distinct abc "<<abc.size()<<'\n';
 int progress=0,allprogress=0;for(auto [ab,num]:abc){if((allprogress++)%parts!=part)continue;int A=(ab>>12)-32,B=((ab>>6)&63)-32,C=(ab&63)-32;for(int c=0;c<117649;c++){int v=c,q[6];for(int&x:q){x=v%7;v/=7;}int f[]={q[0],q[1],q[2],q[3],q[4],q[5],A+q[0]+q[1]+q[4],B+q[0]+q[1]+q[5],A+q[1]+q[2]+q[4],B+q[0]+q[3]+q[5],C+q[2]+q[3]+q[4],C+q[2]+q[3]+q[5]};fill(h,h+7,0);bool ok=true;for(int x:f)if(x<0||x>6||++h[x]>target4[x]){ok=false;break;}if(!ok)continue;uint64_t k=ab;for(int i=0;i<7;i++)k=k*7+h[i];auto j=g.find(k);if(j==g.end())continue;joins+=j->second.size();copy(q,q+6,p+9);int tq=1200-meanc-inner_product(p+9,p+15,meanp+9,0);
 for(int z:j->second){for(int i=0;i<9;i++){p[i]=z%7;z/=7;}if((tq-inner_product(p,p+9,meanp,0))%120==0)check();}
 }if(++progress%200==0)cerr<<"progress "<<progress<<" joins "<<joins<<" congruence "<<congruence<<" groupPass "<<groupPass<<" nodes "<<nodes<<" leaves "<<leaves<<" solutions "<<solutions<<'\n';}
 cerr<<"DONE joins "<<joins<<" congruence "<<congruence<<" groupPass "<<groupPass<<" nodes "<<nodes<<" leaves "<<leaves<<" solutions "<<solutions<<'\n';
}
