#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int p=11,k=7;
using Mask=uint16_t;
using Points=array<int,k>;
using Key=__uint128_t;
int mod(int x){ x%=p;return x<0?x+p:x; }
int pw[p][10], inv[p], W[9][11][9];
int power(int x,int a){return pw[x][a];}
int makeMask(const Points&a){int m=0;for(int x:a)m|=1<<x;return m;}
vector<Points> reps;
vector<pair<int,int>> mon;
int midx[10][10];
int smalltab[14641][6];
void init(){
 for(int x=0;x<p;x++){pw[x][0]=1;for(int j=1;j<10;j++)pw[x][j]=pw[x][j-1]*x%p;if(x)for(int y=1;y<p;y++)if(x*y%p==1)inv[x]=y;}
 for(int a=0;a<10;a++)for(int b=0;b<10-a;b++){midx[a][b]=mon.size();mon.emplace_back(a,b);}
 for(int d=3;d<=8;d++)for(int t=d+2;t<=10;t++)for(int i=1;i<=d+1;i++){
  int x=1;for(int j=1;j<=d+1;j++)if(j!=i)x=x*mod(t-j)*inv[mod(i-j)]%p;W[d][t][i-1]=x;
 }
 for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++){
  int n=((a*p+b)*p+c)*p+d;for(int t=5;t<=10;t++)smalltab[n][t-5]=(a*W[3][t][0]+b*W[3][t][1]+c*W[3][t][2]+d*W[3][t][3])%p;
 }
 set<int> seen;
 for(int m=0;m<1<<p;m++)if(__builtin_popcount(m)==k&&!seen.count(m)){
  Points A;int i=0;for(int x=0;x<p;x++)if(m>>x&1)A[i++]=x;reps.push_back(A);
  for(int a=1;a<p;a++)for(int b=0;b<p;b++){int v=0;for(int x:A)v|=1<<((a*x+b)%p);seen.insert(v);}
 }
 assert(reps.size()==4&&seen.size()==330);
}
struct State{
 Points z;array<int,55> mom{};array<array<int,8>,9> mix{};array<Key,9> key{};
};
State makeState(const Points&X,const Points&Z){
 State a;a.z=Z;
 for(int i=0;i<55;i++){auto [u,v]=mon[i];for(int j=0;j<k;j++)a.mom[i]=(a.mom[i]+pw[X[j]][u]*pw[Z[j]][v])%p;}
 Key s=0;int shift=0;for(int d=3;d<=8;d++){for(int u=1;u<d;u++){a.mix[d][u]=a.mom[midx[u][d-u]];s|=Key(a.mix[d][u])<<shift;shift+=4;}a.key[d]=s;}
 return a;
}
struct Global{uint64_t classes=0,empty=0,nodes[11]{},assign=0,counts=0,central=0,cap=0;};Global total;
struct Solver{
 const Points& X;const Points& Y; vector<pair<int,Mask>> normals;vector<State> s; int n,depth0;
 int seq[10]{},occ[11][11]{};int pred[9][11][8]{};int shift[9][8]{};vector<pair<Key,int>> keys[9];set<vector<int>> seenCounts;
 int square[p];
 Solver(const Points&X_,const Points&Y_,const vector<pair<int,Mask>>&N,const vector<Points>&ss):X(X_),Y(Y_),normals(N){
  for(auto a:ss)s.push_back(makeState(X,a));n=s.size();depth0=3;
  int sh=0;for(int d=3;d<=8;d++){for(int u=1;u<d;u++){shift[d][u]=sh;sh+=4;}for(int i=0;i<n;i++)keys[d].emplace_back(s[i].key[d],i);sort(keys[d].begin(),keys[d].end());}
  fill(square,square+p,-1);for(int i=1;i<p;i++)square[i*i%p]=i;
 }
 bool checkCommon(){for(int j=0;j<k;j++){bool same=true;for(int i=1;i<n;i++)if(s[i].z[j]!=s[0].z[j])same=false;if(same)return true;}return false;}
 void predictions(int d){
  if(d==3){for(int u=1;u<3;u++){int v=0;for(int i=0;i<4;i++)v=v*p+s[seq[i]].mix[3][u];for(int t=5;t<=10;t++)pred[3][t][u]=smalltab[v][t-5];}return;}
  for(int t=d+2;t<=10;t++)for(int u=1;u<d;u++){int a=0;for(int i=0;i<d+1;i++)a+=W[d][t][i]*s[seq[i]].mix[d][u];pred[d][t][u]=a%p;}
 }
 bool linecap(const vector<pair<int,int>>&B){
  vector<array<int,3>> H;for(int t=1;t<=10;t++)for(int j=0;j<k;j++)H.push_back({t,X[j],s[seq[t-1]].z[j]});for(auto [y,z]:B)H.push_back({0,y,z});assert(H.size()==88);
  for(auto a:H){int cnt[1331]{};for(auto b:H){int dx=mod(b[0]-a[0]),dy=mod(b[1]-a[1]),dz=mod(b[2]-a[2]);if(!dx&&!dy&&!dz)continue;int c=inv[dx?dx:dy?dy:dz];int id=(dx*c%p)*121+(dy*c%p)*11+dz*c%p;if(++cnt[id]>7)return false;}}
  return true;
 }
 bool verifyCenter(const vector<pair<int,int>>&B,const vector<int>&counts){
  for(auto [a,m]:normals){int cc[p]{};for(auto [y,z]:B)cc[(y+a*z)%p]++;for(int i=0;i<p;i++)if(cc[i]!=1+((m>>i)&1))return false;}
  int cc[p]{};for(auto[y,z]:B)cc[z]++;int m=makeMask(Y);for(int i=0;i<p;i++)if(cc[i]!=1+((m>>i)&1))return false;
  for(int j=0;j<55;j++){auto[a,b]=mon[j];int v=0;for(auto[y,z]:B)v+=pw[y][a]*pw[z][b];for(int i=0;i<n;i++)v+=counts[i]*s[i].mom[j];if(v%p)return false;}
  return true;
 }
 void terminal(){
  total.assign++; vector<int> counts(n);for(int i:seq)counts[i]++;
  if(!seenCounts.insert(counts).second)return;total.counts++;
  // central row power sums minus the virtual mixture are L^j, j=1..3,
  // because there are four light rows on which a single point determines L.
  int mm[k][4]{};for(int j=0;j<k;j++)for(int r=1;r<=3;r++){int u=0;for(int i=0;i<n;i++)u+=counts[i]*pw[s[i].z[j]][r];mm[j][r]=mod(-u);}
  int Xmask=makeMask(X);
  for(int a=0;a<p;a++)for(int b=0;b<p;b++){
   vector<pair<int,int>> B;for(int x=0;x<p;x++)if(!(Xmask>>x&1))B.emplace_back(x,(a+b*x)%p);
   bool ok=true;for(int j=0;j<k;j++){
    int t=(a+b*X[j])%p,u=mod(mm[j][1]+t),v=mod(mm[j][2]+t*t),w=mod(mm[j][3]+t*t*t);int delta=mod(2*v-u*u);if(square[delta]<0){ok=false;break;}
    int z1=mod((u+square[delta])*6),z2=mod((u-square[delta])*6);if(mod(pw[z1][3]+pw[z2][3]-w)){ok=false;break;}B.emplace_back(X[j],z1);B.emplace_back(X[j],z2);
   }
   if(ok&&verifyCenter(B,counts)){total.central++;cout<<"CENTER count "<<total.central<<" class ";for(int x:X)cout<<x<<",";cout<<" / ";for(int y:Y)cout<<y<<",";cout<<" norms ";for(auto [a,m]:normals)cout<<a<<":"<<m<<",";cout<<" seq ";for(int i:seq)cout<<i<<",";cout<<" B ";for(auto [y,z]:B)cout<<y<<":"<<z<<",";cout<<"\n";
    if(linecap(B)){total.cap++;cout<<"LINECAP SURVIVOR\n";for(int t=1;t<=10;t++){for(int j=0;j<k;j++)cout<<t<<","<<X[j]<<","<<s[seq[t-1]].z[j]<<" ";cout<<"\n";}}cout<<flush;
   }
  }
 }
 void dfs(int len){
  total.nodes[len]++;
  if(len==10){terminal();return;}
  // Scaling the nonzero x-coordinate permits the least used state at x=1.
  int lo=len?seq[0]:0;
  auto go=[&](int i){if(i<lo)return;for(int j=0;j<k;j++)if(occ[X[j]][s[i].z[j]]>=8)return;seq[len]=i;for(int j=0;j<k;j++)occ[X[j]][s[i].z[j]]++;
   int d=len; // after choosing len+1 states, degree len is fixed
   if(d>=3&&d<=8)predictions(d);dfs(len+1);for(int j=0;j<k;j++)occ[X[j]][s[i].z[j]]--;
  };
  if(len<=3){for(int i=lo;i<n;i++)go(i);return;}
  int t=len+1,d=len-1;Key key=0;for(int j=3;j<=d;j++)for(int u=1;u<j;u++)key|=Key(pred[j][t][u])<<shift[j][u];
  auto a=lower_bound(keys[d].begin(),keys[d].end(),make_pair(key,0));for(;a!=keys[d].end()&&a->first==key;a++)go(a->second);
 }
};
int main(int argc,char**argv){init();int d=argc>1?atoi(argv[1]):3;assert(3<=d&&d<=5);auto start=chrono::steady_clock::now();
 for(auto&X:reps)for(auto&Y:reps){
  map<vector<pair<int,Mask>>,vector<Points>> groups;
  Points Z=Y;do{vector<pair<int,Mask>> good;for(int a=1;a<p;a++){int m=0;for(int j=0;j<k;j++)m|=1<<((X[j]+a*Z[j])%p);if(__builtin_popcount(m)==k)good.emplace_back(a,m);}
    if(d==3)for(auto x:good)groups[{x}].push_back(Z);
    if(d==4)for(int i=0;i<(int)good.size();i++)for(int j=i+1;j<(int)good.size();j++)groups[{good[i],good[j]}].push_back(Z);
    if(d==5)for(int i=0;i<(int)good.size();i++)for(int j=i+1;j<(int)good.size();j++)for(int l=j+1;l<(int)good.size();l++)groups[{good[i],good[j],good[l]}].push_back(Z);
  }while(next_permutation(Z.begin(),Z.end()));
  for(auto&[norms,ss]:groups){total.classes++;Solver solver(X,Y,norms,ss);if(solver.checkCommon())continue;total.empty++;solver.dfs(0);}
  cerr<<"pair "<<makeMask(X)<<","<<makeMask(Y)<<" classes="<<total.classes<<" empty="<<total.empty<<" nodes=";for(auto n:total.nodes)cerr<<n<<",";cerr<<" assign="<<total.assign<<" counts="<<total.counts<<" center="<<total.central<<" cap="<<total.cap<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
 cout<<"FINAL d="<<d<<" classes="<<total.classes<<" empty="<<total.empty<<" assignments="<<total.assign<<" multisets="<<total.counts<<" central="<<total.central<<" cap="<<total.cap<<"\n";
}
