// Deterministic exact Delta interval search for profiles having no finite
// nontrivial atoms. Four sampling modes, args: trials mode conductor-cap.
// Build g++ -O3 -std=c++17 search_trivial_exact.cpp -o search_trivial_exact
// Run modes 0..3, each 2500000  MODE  400. Each distinct profile is tested
// once per mode. Nonqualifying profiles and X>200000 are rejected.
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <random>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
const int INF=100000000;
struct Col{vector<int> h; int F,H,m; int at(int p) const{return p<=0?0:p>F?INF:h[p];}};
struct Result{int maxgap;vector<int>gaps;vector<tuple<int,int,int>>wit;int X;};
Result exact(const Col&C){
 int c=C.F+1,m=C.m;vector<int>A;for(int p=m;p<c+m;p++)if(C.at(p))A.push_back(p);
 vector<int>R(2*c,-1);R[0]=0;for(int x=1;x<2*c;x++)for(int p:A){if(p>x)break;if(R[x-p]>=0)R[x]=max(R[x],R[x-p]+1);}
 vector<pair<int,int>> V;
 for(int x=m;x<2*c;x++)if(C.at(x)==INF){bool minJ=true;for(int p:A){if(p>=x)break;if(C.at(x-p)==INF){minJ=false;break;}}if(minJ)V.push_back({x,R[x]+1});}
 for(int x=m;x<c;x++)if(C.at(x)<INF&&C.at(x)>0&&C.at(x)!=R[x])return {-1,{},{},0};
 if(V.empty())abort();
 vector<pair<int,int>>E(m,{INF,INF});E[0]={0,0};using T=tuple<int,int,int>;priority_queue<T,vector<T>,greater<T>>Q;Q.push({0,0,0});
 vector<int>w(m,INF);for(int p:A)if(p>m)w[p%m]=min(w[p%m],p-m);
 while(!Q.empty()){auto[e,k,r]=Q.top();Q.pop();if(E[r]!=make_pair(e,k))continue;for(int i=1;i<m;i++)if(w[i]<INF){int nr=(r+i)%m;pair<int,int>v={e+w[i],k+1};if(v<E[nr]){E[nr]=v;Q.push({v.first,v.second,nr});}}}
 int X0=0,emax=0,pmax=0,bmin=INF;for(auto[e,k]:E){if(e==INF)abort();X0=max(X0,e+m*k);emax=max(emax,e);}for(auto[p,b]:V){pmax=max(pmax,p);bmin=min(bmin,b);}
 int X=max({X0+pmax+m,c+pmax,m*(bmin+1)+emax})+m;
 if(X>200000)return {-2,{},{},X};
 R.resize(X+1,-1);for(int x=2*c;x<=X;x++)for(int p:A){if(p>x)break;if(R[x-p]>=0)R[x]=max(R[x],R[x-p]+1);}
 vector<int>D(2);vector<T>W(2,{0,0,0});D[1]=1;int M=1;
 for(int x=m;x<=X;x++)if(R[x]>=3){int b0=INF,v=-1,n=R[x];for(auto[p,b]:V)if(x>p&&R[x-p]>=1){b0=min(b0,b);v=max(v,min(R[x-p]+1,n-b+1));}if(b0==INF||n<b0+1)continue;int lo=b0-1,hi=n-v;M=max(M,hi);if(hi>=(int)D.size()){D.resize(hi+1);W.resize(hi+1);}for(int d=lo;d<=hi;d++)if(!D[d]){D[d]=1;W[d]={x,n,v};}}
 // W records the interval's upper endpoint, not necessarily a witness
 // for every d in that interval; Python implementation extracts witnesses.
 return {M,D,W,X};
}
int main(int argc,char**argv){int tries=argc>1?atoi(argv[1]):1000000,mode=argc>2?atoi(argv[2]):0,cap=argc>3?atoi(argv[3]):400;mt19937_64 rng(901342+mode);auto start=chrono::steady_clock::now();int done=0,top=0,rejected=0,high=0;set<vector<int>> seen;
 for(int it=0;it<tries;it++){
  vector<int>g;int s=0;vector<int>reach(cap+101);int c=-1;
  if(mode==0){int k=2+rng()%6;for(int j=0;j<k;j++)g.push_back(4+rng()%47);s=1+rng()%50;}
  else if(mode==1){int a=4+rng()%45,d=1+rng()%15,h=1+rng()%4,k=1+rng()%min(8,a-1);g.push_back(a);for(int j=1;j<=k;j++)if(rng()%5)g.push_back(a*h+j*d);int extra=1+rng()%4;for(int j=0;j<extra;j++)g.push_back(a+rng()%(5*a+30));s=(rng()%3==0)?1+rng()%max(2,d*3):d;}
  else if(mode==2){int a=4+rng()%60,d=1+rng()%8;g={a,a+d};int extra=1+rng()%5;for(int j=0;j<extra;j++)g.push_back(a+rng()%(4*a));s=(rng()%2)?d:1+rng()%a;}
  else {int a=4+rng()%45;int k=3+rng()%8;g.push_back(a);for(int j=0;j<k;j++)g.push_back(a+rng()%(3*a));s=1+rng()%a;}
  sort(g.begin(),g.end());g.erase(unique(g.begin(),g.end()),g.end());int gd=0;for(int a:g)gd=gcd(gd,a);if(gd!=1||s>cap||s<=0)continue;
  reach[0]=1;int run=1;for(int x=1;x<(int)reach.size();x++){for(int a:g)if(x>=a&&reach[x-a]){reach[x]=1;break;}run=reach[x]?run+1:0;if(run==g[0]){c=x-g[0]+1;break;}}
  if(c<1||c>cap||s>=c||reach[s])continue;Col C;C.h.resize(c);C.F=c-1;C.H=0;C.m=c;
  for(int x=1;x<c;x++)if(reach[x]){int q=1;while(x+q*s<c&&reach[x+q*s])q++;C.h[x]=(x+q*s>=c?INF:q-1);if(C.h[x]>0)C.m=min(C.m,x);if(C.h[x]<INF)C.H=max(C.H,C.h[x]);}
  if(C.H<=1)continue;
  if(!seen.insert(C.h).second)continue;
  auto res=exact(C);if(res.maxgap<0){rejected++;continue;}done++;if(res.maxgap>=3)high++;
  if(res.maxgap>top){top=res.maxgap;cout<<"new max "<<top<<" g";for(int a:g)cout<<" "<<a;cout<<" s "<<s<<" F "<<C.F<<" H "<<C.H<<" X "<<res.X<<endl;}
  bool hole=false;for(int i=1;i<=res.maxgap;i++)if(!res.gaps[i])hole=true;
  if(hole){cout<<"EXACT HOLE g";for(int a:g)cout<<" "<<a;cout<<" s "<<s<<" F "<<C.F<<" H "<<C.H<<" X "<<res.X<<" D";for(int i=1;i<=res.maxgap;i++)if(res.gaps[i]){auto[x,n,v]=res.wit[i];cout<<" "<<i<<"@"<<x<<","<<n<<","<<v;}cout<<" count "<<done<<endl;return 0;}
  if(done%10000==0)cout<<"done "<<done<<" high "<<high<<" rejected "<<rejected<<" iterations "<<it<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 cout<<"DONE "<<done<<" high "<<high<<" rejected "<<rejected<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
