#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <numeric>
#include <cstdint>
#include <cstdlib>
#include <cassert>
using namespace std;
using A=array<int,3>; using V=vector<A>;using P=array<array<int,12>,3>;
struct Solver{
 int n=12, e=22, m=1, k=0,z=0, budget=11; A kinds{3,3,3}; array<A,3> sizes; bool matching=true; V g; vector<A> types[2];
 long long nt=0,nf=0,ng=0,np=0,ns=0,nsg=0; int maxsurv=20;long long start=0, stop=0;
 int lo[12],hi[12],d[12],zd[12],L[12][3];uint16_t adj[12];
 vector<int> zmasks; vector<pair<int,int>> zpair; int rdeg[12][3];int minsum[12][12];
 bool allowed[12][12];
 vector<P> opts[3];
 int mintr[12][12][12];
 void setup(){budget=2*e-33;matching=find(kinds.begin(),kinds.end(),3)!=kinds.end();for(int j=0;j<3;j++)sizes[j]=kinds[j]==3?A{2,2,2}:kinds[j]==4?A{2,4,0}:A{6,0,0};for(int parity=0;parity<2;parity++)for(int x=parity;x<=budget;x+=2)for(int y=parity;y<=budget;y+=2)for(int w=parity;w<=budget;w+=2)if(x+y+w)types[parity].push_back({x,y,w});}
 void generate(A rem,int count,int parity,int from){
  if(parity&&count==0){generate(rem,0,0,0);return;}
  if(!parity&&rem==A{0,0,0}){++nt;if(nt>start){if(stop&&nt>stop){report();exit(0);}testtype();}return;}
  if(g.size()>=12)return;
  for(int j=from;j<(int)types[parity].size();j++){
   auto a=types[parity][j];if(a[0]>rem[0])break;if(a[1]>rem[1]||a[2]>rem[2])continue;
   if(parity&& (rem[0]-a[0]<count-1||rem[1]-a[1]<count-1||rem[2]-a[2]<count-1))continue;
   g.push_back(a);generate({rem[0]-a[0],rem[1]-a[1],rem[2]-a[2]},count-1,parity,j);g.pop_back();
  }
 }
 void report(){cout<<"m="<<m<<" types="<<nt<<" filtered="<<nf<<" graphs="<<ng<<" graphsWithPorts="<<nsg<<" ports="<<np<<" survivors="<<ns<<endl;}
 void testtype(){
  k=g.size();z=12-k;
  if(nt%50000==0)report();
  for(int j=0;j<3;j++){int s=0,h=0;for(auto a:g){s+=min(2,a[j]/2);h+=a[j]>=3;}if(kinds[j]<=4&&s<3)return;}
  for(int i=0;i<k;i++){
   int s=g[i][0]+g[i][1]+g[i][2];lo[i]=2;hi[i]=11;for(int j=0;j<3;j++){L[i][j]=2+(s-g[i][j])/2;lo[i]=max(lo[i],L[i][j]);int a=min(2,g[i][j]/2);int cap=kinds[j]==3?3*a:kinds[j]==4?4+a:6;hi[i]=min(hi[i],L[i][j]+cap);}
   if(lo[i]>hi[i])return;
  }
  if(accumulate(lo,lo+k,0)>2*e-2*z)return;
  V full=g;full.resize(12,A{0,0,0});zmasks.clear();zpair.clear();
  for(int i=0;i<12;i++)for(int j=0;j<12;j++){
   minsum[i][j]=min({full[i][0]+full[j][0],full[i][1]+full[j][1],full[i][2]+full[j][2]});allowed[i][j]=(i!=j&&minsum[i][j]>=1);
   for(int w=0;w<12;w++)mintr[i][j][w]=min({full[i][0]+full[j][0]+full[w][0],full[i][1]+full[j][1]+full[w][1],full[i][2]+full[j][2]+full[w][2]});
  }
  int always=0;if(z)for(int i=0;i<k;i++)if(allowed[i][k])always|=1<<i;
  if(z)for(int mask=always;mask;mask=(mask-1)&always){int sz=__builtin_popcount((unsigned)mask);if(sz<2||sz>(matching?2:6))continue;bool ok=true;for(int u=0;u<k;u++)if(mask>>u&1)for(int v=u+1;v<k;v++)if((mask>>v&1)&&minsum[u][v]<3)ok=false;if(ok)zmasks.push_back(mask);}
  if(z&&zmasks.empty())return;
  sort(zmasks.begin(),zmasks.end());
  int na=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)na+=allowed[i][j];if(e-2*z<0||(matching&&e-2*z>na))return;
  for(int i=0;i<k;i++){
   int a=0;for(int j=0;j<k;j++)a+=allowed[i][j];int mz=(min({g[i][0],g[i][1],g[i][2]})>=3)?z:1;
   if(!z||!allowed[i][k])mz=0;
   if(a+mz<lo[i])return;
  }
  for(int i=k;i<12;i++){lo[i]=2;hi[i]=matching?2:6;for(int j=0;j<3;j++)L[i][j]=2;}
  ++nf;fill(d,d+12,0);fill(zd,zd+12,0);fill(adj,adj+12,0);zerorec(0,z,e);
 }
 bool canadd(int u,int v){if(!allowed[u][v]||(adj[u]>>v&1))return false;for(int w=0;w<12;w++)if(w!=u&&w!=v){int c=(adj[u]>>w&1)+(adj[v]>>w&1);if(c&&mintr[u][v][w]<2*c+1)return false;}return true;}
 void add(int u,int v){adj[u]|=1<<v;adj[v]|=1<<u;++d[u];++d[v];}
 void del(int u,int v){adj[u]^=1<<v;adj[v]^=1<<u;--d[u];--d[v];}
 void zerorec(int pos,int left,int edges){
  if(edges<2*left)return;
  if(!left){core((1<<k)-1,edges);return;}
  int w=12-left;
  for(int j=pos;j<(int)zmasks.size();j++){
   int mask=zmasks[j],sz=__builtin_popcount((unsigned)mask);if(edges-sz<2*(left-1))continue;
   bool ok=true;vector<int> added;
   for(int u=0;u<k;u++)if(mask>>u&1){if(d[u]>=hi[u]||!canadd(u,w)){ok=false;break;}add(u,w);added.push_back(u);}
   if(ok){if(matching)zpair.push_back({added[0],added[1]});zerorec(j,left-1,edges-sz);if(matching)zpair.pop_back();}
   for(int u:added)del(u,w);
  }
 }
 void core(int remaining,int edges){
  if(edges<0)return;if(!remaining){if(!edges)terminal();return;}
  int u=-1,bscore=1000000,lowSum=0,highSum=0;vector<int> chosen;
  for(int v=0;v<k;v++)if(remaining>>v&1){
   vector<int> can;for(int w=0;w<k;w++)if(w!=v&&(remaining>>w&1)&&d[w]<hi[w]&&canadd(v,w))can.push_back(w);
   int low=max(0,lo[v]-d[v]),high=min((int)can.size(),hi[v]-d[v]);if(low>high)return;
   lowSum+=low;highSum+=high;int score=(high-low)*20+(int)can.size();if(score<bscore){u=v;bscore=score;chosen=can;}
  }
  if(lowSum>2*edges||highSum<2*edges)return;
  if(u<0)return;int low=max(0,lo[u]-d[u]),high=min({(int)chosen.size(),hi[u]-d[u],edges});
  auto rec=[&](auto&& self,int pos,int count)->void{
   if(count>high||count+(int)chosen.size()-pos<low)return;
   if(pos==(int)chosen.size()){if(count>=low)core(remaining^(1<<u),edges-count);return;}
   int v=chosen[pos];if(count<high&&d[v]<hi[v]&&canadd(u,v)){add(u,v);self(self,pos+1,count+1);del(u,v);}self(self,pos+1,count);
  };rec(rec,0,0);
 }
 void getopts(int j){
  opts[j].clear();P p{};int sums[3]={};int caps[3];for(int t=0;t<3;t++)caps[t]=sizes[j][t]*3/2;
  auto rec=[&](auto&& self,int i)->void{
   if(i==12){if(sums[0]==caps[0]&&sums[1]==caps[1]&&sums[2]==caps[2]&&(kinds[j]!=3||(p[0]<=p[1]&&p[1]<=p[2])))opts[j].push_back(p);return;}
   int r=d[i]-L[i][j],a[3];for(int t=0;t<3;t++)a[t]=sizes[j][t]==2?min(2,i<k?g[i][j]/2:0):sizes[j][t];
   for(int x=0;x<=a[0]&&x<=r&&sums[0]+x<=caps[0];x++)for(int y=0;y<=a[1]&&x+y<=r&&sums[1]+y<=caps[1];y++){int w=r-x-y;if(w<0||w>a[2]||sums[2]+w>caps[2])continue;p[0][i]=x;p[1][i]=y;p[2][i]=w;sums[0]+=x;sums[1]+=y;sums[2]+=w;self(self,i+1);sums[0]-=x;sums[1]-=y;sums[2]-=w;}
  };rec(rec,0);
 }
 void terminal(){
  ++ng;for(int j=0;j<3;j++){getopts(j);if(opts[j].empty())return;}++nsg;
  // Cut profiles for nonzero-core subsets and selected number of zero vertices.
  struct Profile{int mask,c,b;A r;};vector<Profile> profiles;
  for(int mask=1;mask<(1<<(matching?k:12));mask++){
   int b=0,nr=__builtin_popcount((unsigned)mask);A r{0,0,0};
   for(int i=0;i<12;i++)if(mask>>i&1){b+=__builtin_popcount((unsigned)(adj[i]&~mask));for(int j=0;j<3;j++)r[j]+=d[i]-L[i][j];}
   if(matching){vector<int> dz;for(auto [u,v]:zpair)dz.push_back(2-2*((mask>>u&1)+(mask>>v&1)));sort(dz.begin(),dz.end());for(int q=0;q<=z;q++){if(q)b+=dz[q-1];profiles.push_back({mask,nr+q,b,r});}}
   else profiles.push_back({mask,nr,b,r});
  }
  for(auto &a:opts[0])for(auto &b:opts[1])for(auto &c:opts[2]){
   ++np;const P* ps[3]={&a,&b,&c};bool ok=true;
   int last=0,best[3][7]{};
   for(auto &p:profiles){
    if(p.mask!=last){last=p.mask;int v[3][3]{};for(int j=0;j<3;j++)for(int t=0;t<3;t++)for(int i=0;i<12;i++)if(last>>i&1)v[j][t]+=(*ps[j])[t][i];for(int l=0;l<3;l++){fill(best[l],best[l]+7,0);for(int j=0;j<3;j++)if(j!=l)for(int t=0;t<3;t++){int w=sizes[j][t]/2;if(w)for(int u=6;u>=w;u--)best[l][u]=max(best[l][u],best[l][u-w]+v[j][t]);}}}
    int r=p.r[0]+p.r[1]+p.r[2];for(int l=0;l<3;l++){if(2*(p.b+r-2*best[l][min(6,(15-p.c)/2)])<3*p.c||(p.c<=9&&2*(p.b+r-2*p.r[l]-2*best[l][(9-p.c)/2])<3*p.c)){ok=false;break;}}
    if(!ok)break;
   }
   if(ok){++ns;cout<<"SURVIVOR m="<<m<<" g=";for(auto a:g)cout<<"("<<a[0]<<","<<a[1]<<","<<a[2]<<")";cout<<" E=";for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)if(adj[i]>>j&1)cout<<"("<<i<<","<<j<<")";cout<<" ports=";for(int j=0;j<3;j++){cout<<"[";for(int t=0;t<3;t++){cout<<"(";for(int i=0;i<12;i++)cout<<(*ps[j])[t][i]<<",";cout<<")";}cout<<"]";}cout<<endl;if(ns>=maxsurv){report();exit(2);}}
  }
 }
};
int main(int argc,char**argv){Solver s;if(argc<6){cerr<<"usage: pcell E q0 q1 q2 odd_support [maxsurv] [start] [stop]\n";return 1;}s.e=atoi(argv[1]);for(int j=0;j<3;j++)s.kinds[j]=atoi(argv[j+2]);s.m=atoi(argv[5]);if(argc>6)s.maxsurv=atoi(argv[6]);if(argc>7)s.start=atoll(argv[7]);if(argc>8)s.stop=atoll(argv[8]);s.setup();s.generate({s.budget,s.budget,s.budget},s.m,1,0);s.report();}
