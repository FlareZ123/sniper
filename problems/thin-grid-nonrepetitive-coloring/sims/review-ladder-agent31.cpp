#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Adj=vector<vector<pair<int,int>>>;
const array<string,3> D={"0120212012102120210","1201020120210201021","2012101201021012102"};
const array<string,3> C={"01123024","02214213","30412443"};
string expand(const string& s){string t; for(char a:s)t+=D[a-'0'];return t;}
set<string> factors(int L){set<string> f;int n=19;int k=1;while(n<L){n*=19;++k;}for(char a='0';a<='2';a++)for(char b='0';b<='2';b++)if(a!=b){string s{a,b};for(int z=0;z<k;z++)s=expand(s);for(int j=0;j+L<=int(s.size());j++)f.insert(s.substr(j,L));}return f;}
struct Edge{int v,a,b;};
struct PairGraph{
 int n; vector<vector<Edge>> e; vector<int> col; vector<vector<int>> comps; vector<int> id;
 PairGraph(const Adj& g,const vector<int>& colors,bool diagonal):n(g.size()),e(n*n),col(colors),id(n*n,-1){
  for(int x=0;x<n;x++)for(int y=0;y<n;y++)if(valid(x,y,diagonal)){
   int s=x*n+y;for(auto [u,a]:g[x])for(auto [v,b]:g[y])if(valid(u,v,diagonal))e[s].push_back({u*n+v,a,b});
  }
  for(int s=0;s<n*n;s++)if(id[s]<0&&valid(s/n,s%n,diagonal)){
   int k=comps.size();comps.push_back({s});id[s]=k;
   for(size_t j=0;j<comps[k].size();j++)for(auto [v,a,b]:e[comps[k][j]])if(id[v]<0){id[v]=k;comps[k].push_back(v);}
  }
 }
 bool valid(int x,int y,bool diagonal){return col[x]>=0&&col[x]==col[y]&&(diagonal||x!=y);}
};
Adj strip(int h,int w){Adj g(h*w);for(int j=0;j<w;j++)for(int r=0;r<h;r++){int x=h*j+r; if(j>0)g[x].push_back({x-h,0});if(j+1<w)g[x].push_back({x+h,0});if(r>0)g[x].push_back({x-1,0});if(r+1<h)g[x].push_back({x+1,0});}return g;}
void contexts(){
 auto F=factors(7);vector<string> f(F.begin(),F.end());int m=f.size();assert(m==54);Adj g(8*m);vector<int> c(8*m);
 for(int j=0;j<m;j++)for(int p=0;p<8;p++){
  int x=8*j+p;c[x]=C[f[j][3]-'0'][p]-'0';g[x].push_back({8*j+(p^1),0});if(p>=2)g[x].push_back({x-2,0});if(p<6)g[x].push_back({x+2,0});
 }
 for(int j=0;j<m;j++)for(int k=0;k<m;k++)if(f[j].substr(1)==f[k].substr(0,6))for(int r=0;r<2;r++){int x=8*j+6+r,y=8*k+r;g[x].push_back({y,1});g[y].push_back({x,-1});}
 PairGraph G(g,c,true);int N=G.n;assert(G.comps.size()==5321);int total=0,bad=-1;vector<int> P(N*N,9999),I(N*N),J(N*N);
 for(int k=0;k<int(G.comps.size());k++){
  auto& v=G.comps[k];total+=v.size();P[v[0]]=0;bool drift=false;int imin=0,imax=0,jmin=0,jmax=0;
  for(int s:v)for(auto [t,a,b]:G.e[s]){
   if(P[t]==9999){P[t]=P[s]+b-a;I[t]=I[s]+a;J[t]=J[s]+b;imin=min(imin,I[t]);imax=max(imax,I[t]);jmin=min(jmin,J[t]);jmax=max(jmax,J[t]);}
   else{assert(P[t]==P[s]+b-a);if(I[t]!=I[s]+a||J[t]!=J[s]+b)drift=true;}
  }
  if(drift){assert(bad<0);bad=k;}else {assert(imax-imin<=4);assert(jmax-jmin<=4);}
 }
 assert(total==38232&&bad>=0);auto& v=G.comps[bad];assert(v.size()==12348);int root=-1;for(int s:v)if(s/N==s%N){root=s;break;}assert(root>=0);int p0=P[root];for(int s:v){P[s]-=p0;assert(abs(P[s])<=3);if(s/N==s%N)assert(P[s]==0);}
 // For each mismatched letter pair, flood the five-layer induced graph.
 int barriers=0;for(char x='0';x<='2';x++)for(char y='0';y<='2';y++)if(x!=y){
  auto good=[&](int h,int s){int k=h+P[s];return (abs(h)>3||f[(s/N)/8][3-h]==x)&&(abs(k)>3||f[(s%N)/8][3-k]==y);};
  vector<uint8_t> seen(5*N*N);vector<pair<int,int>> q;for(int s:v)if(good(-2,s)){seen[s]=1;q.push_back({-2,s});}
  for(size_t z=0;z<q.size();z++){auto [h,s]=q[z];assert(h!=2);for(auto [t,a,b]:G.e[s]){int l=h+a;if(l>=-2&&l<=2&&good(l,t)&&!seen[(l+2)*N*N+t]){seen[(l+2)*N*N+t]=1;q.push_back({l,t});}}}++barriers;
 }
 // Intersect context equality and exclude the actual diagonal.
 auto compatible=[&](int s){int a=s/N,b=s%N,p=P[s];if(p==0&&a%8==b%8)return false;const string&A=f[a/8],&B=f[b/8];for(int j=0;j<7;j++)if(j-p>=0&&j-p<7&&A[j]!=B[j-p])return false;return true;};
 vector<int> L(N*N,9999);int goodn=0,goodc=0;for(int s:v)if(compatible(s)){++goodn;if(L[s]!=9999)continue;++goodc;L[s]=0;vector<int> q{s};int mn=0,mx=0;for(size_t z=0;z<q.size();z++)for(auto [t,a,b]:G.e[q[z]])if(compatible(t)){if(L[t]==9999){L[t]=L[q[z]]+a;mn=min(mn,L[t]);mx=max(mx,L[t]);q.push_back(t);}else assert(L[t]==L[q[z]]+a);}assert(mx-mn<=2);}
 assert(goodn==1444&&goodc==306);cout<<"contexts PASS "<<total<<" states "<<G.comps.size()<<" components "<<barriers<<" barriers "<<goodn<<" compatible states "<<goodc<<" components\n";
}
// Finite certificate, independent direct pair-state path search.  Use the
// middle edge (a,b) to fix y_0=b and the last x=a, rather than choosing an
// entire pair of endpoints first.  Reverse flood marks possible completions
// avoiding b in the first coordinate and a in the second coordinate.
uint64_t nodes=0,components=0,active=0,starts=0;
bool repetition(const Adj& g,const vector<int>& c){
 PairGraph G(g,c,false);int n=G.n;components+=G.comps.size();vector<uint8_t> used(n),reach(n*n),inL(n),inR(n);vector<int> stamp(n*n);int serial=0;
 for(auto& v:G.comps){
  fill(inL.begin(),inL.end(),0);fill(inR.begin(),inR.end(),0);for(int s:v){inL[s/n]=1;inR[s%n]=1;}
  vector<pair<int,int>> middle;for(int a=0;a<n;a++)if(inL[a])for(auto [b,dd]:g[a])if(inR[b])middle.push_back({a,b});if(middle.empty())continue;++active;
  for(auto [a,b]:middle){
   ++serial;vector<int> q;for(int s:v)if(s/n==a&&s%n!=b){stamp[s]=serial;q.push_back(s);} // h>=2
   for(size_t z=0;z<q.size();z++)for(auto [t,aa,bb]:G.e[q[z]])if(stamp[t]!=serial&&t/n!=b&&t%n!=a&&t/n!=a){stamp[t]=serial;q.push_back(t);}
   // A proper coloring cannot have a one-state repetition.
   if(c[a]==c[b])return true;
   auto dfs=[&](auto&& self,int s)->bool{++nodes;int x=s/n,y=s%n;if(x==a)return true;for(auto [t,aa,bb]:G.e[s])if(stamp[t]==serial){int u=t/n,w=t%n;if(!used[u]&&!used[w]){used[u]=used[w]=1;if(self(self,t))return true;used[u]=used[w]=0;}}return false;};
   for(int s:v)if(s%n==b&&stamp[s]==serial&&s/n!=a){++starts;fill(used.begin(),used.end(),0);used[s/n]=used[b]=1;if(dfs(dfs,s))return true;}
  }
 }
 return false;
}
// The prefix graph is induced by the vertices already colored.  Using all
// possible canonical colors avoids any dependence on a fixed vertex color.
void lower(int n,int colors,int h=2){Adj g=strip(h,n/h);vector<int> c(n,-1);vector<uint64_t> counts(n+1);auto rec=[&](auto&& self,int k,int used)->void{++counts[k];if(k==n)return;for(int col=0;col<min(colors,used+1);col++){bool ok=true;for(auto [j,d]:g[k])if(c[j]==col)ok=false;if(!ok)continue;c[k]=col;if(!repetition(g,c))self(self,k+1,max(used,col+1));c[k]=-1;}};rec(rec,0,0);cout<<"lower "<<n<<" "<<colors<<":";for(auto z:counts)cout<<" "<<z;cout<<"\n";assert(counts.back()==0);}
void width_three(){
 lower(12,4,3);
 for(string s:{"010232101","012304121303412043231420104312041323134202341210423101424340"}){vector<int> c;for(char a:s)c.push_back(a-'0');assert(!repetition(strip(3,s.size()/3),c));}
 cout<<"width-three witnesses PASS: 3x3 four colors; 3x20 five colors\n";
 auto block=[](int a,int v){string b;for(int j=0;j<4;j++){b+=C[a][2*j];b+=C[a][2*j+1];b+=char('0'+v%6);v/=6;}return b;};
 auto check=[](const string& s){vector<int> c;for(char a:s)c.push_back(a-'0');return !repetition(strip(3,s.size()/3),c);};
 vector<string> opts[3];for(int a=0;a<3;a++)for(int v=0;v<1296;v++){auto b=block(a,v);if(check(b))opts[a].push_back(b);}
 assert(opts[0].size()==83&&opts[1].size()==72&&opts[2].size()==92);
 vector<vector<uint8_t>> ok[3][3];int expected[3][3]={{0,185,235},{0,0,145},{0,0,0}};
 for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){ok[a][b].assign(opts[a].size(),vector<uint8_t>(opts[b].size()));int good=0;for(int i=0;i<int(opts[a].size());i++)for(int j=0;j<int(opts[b].size());j++)if(check(opts[a][i]+opts[b][j])&&check(opts[b][j]+opts[a][i])){ok[a][b][i][j]=1;++good;}assert(good==expected[a][b]);}
 int triples=0,survivors=0;auto f=factors(3);for(int i=0;i<int(opts[0].size());i++)for(int j=0;j<int(opts[1].size());j++)if(ok[0][1][i][j])for(int k=0;k<int(opts[2].size());k++)if(ok[0][2][i][k]&&ok[1][2][j][k]){++triples;int t[3]={i,j,k};bool pass=true;for(auto w:f){string s;for(char a:w)s+=opts[a-'0'][t[a-'0']];if(!check(s)){pass=false;break;}}survivors+=pass;}
 assert(triples==2&&survivors==0);cout<<"six-color fixed lift: two pair-compatible triples, no triple-compatible map\n";
}
int main(int argc,char**argv){string mode=argc>1?argv[1]:"all";if(mode=="all"||mode=="context")contexts();if(mode=="all"||mode=="lower"){lower(6,3);lower(18,4);for(string s:{"0112","0112312003123110"}){vector<int> c;for(char a:s)c.push_back(a-'0');assert(!repetition(strip(2,s.size()/2),c));}cout<<"finite witnesses PASS\n";}if(mode=="all"||mode=="width3")width_three();if(mode=="all"||mode=="finite"){int L=argc>2?stoi(argv[2]):56;auto F=factors(L);assert(L!=56||F.size()==330);int k=0;for(auto& f:F){vector<int> c;for(char a:f)for(char b:C[a-'0'])c.push_back(b-'0');assert(!repetition(strip(2,c.size()/2),c));if(++k%20==0)cerr<<"factor "<<k<<"/"<<F.size()<<" nodes="<<nodes<<"\n";}cout<<"finite PASS factors="<<F.size()<<" components="<<components<<" active="<<active<<" starts="<<starts<<" nodes="<<nodes<<"\n";}return 0;}
