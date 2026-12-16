// Exact mod-p relaxed coset consistency, for four-type supports.
// Input: p E0 E1 E2 E3 number_of_cases; for each case four length-prefixed multisets.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Vec=vector<int>;
struct Profile { Vec q; vector<pair<int,int>> deg; };
struct Group {int i,t,n;};
struct Point {int e;Vec z;int y;};
static int p; static vector<int> inv;
static uint8_t submul[256][256][256]; // used only for p<=31; initialized below
int parity(int n){return __builtin_popcount(unsigned(n))&1;}
int mod(int n){n%=p;return n<0?n+p:n;}
vector<Profile> profiles(const Vec&E){
 Vec U;for(int g=4;g<16;g++)if(find(E.begin(),E.end(),g)==E.end())U.push_back(g);
 vector<Profile> out;set<vector<pair<int,int>>> seen;
 for(int r:{2,3})for(int mask=0;mask<256;mask++)if(__builtin_popcount(unsigned(mask))==r){
  bool ok=true;map<int,int> deg;Vec q;
  for(int j=0;j<8;j++)if(mask>>j&1)q.push_back(U[j]);
  for(int w=0;w<16;w++){
   int gap=0;for(int j=0;j<8;j++)if(parity(w&U[j]))gap+=1-2*(mask>>j&1);
   if(gap<0){ok=false;break;}
   int u=0;for(int j=0;j<4;j++)u|=parity(w&E[j])<<j;
   int d=4-r-gap;if(d>=0&&d%2!=(r+parity(u))%2)d--;
   if(d>=0){auto it=deg.find(u);if(it==deg.end()||it->second<d)deg[u]=d;}
  }
  if(ok){vector<pair<int,int>> ds(deg.begin(),deg.end());if(seen.insert(ds).second)out.push_back({q,ds});}
 }
 // Lexicographic profile order matches Python combinations, then r.
 sort(out.begin(),out.end(),[](auto&a,auto&b){if(a.q.size()!=b.q.size())return a.q.size()<b.q.size();return a.q<b.q;});
 return out;
}
vector<Group> groups(const vector<Vec>&f){
 vector<Group> a;
 for(int i=0;i<4;i++){
  map<int,int> c;for(int t:f[i])c[t]++;
  for(auto [t,n]:c){if(n>1&&(n%p==0||n%p==1)){int k=n%p==0?1:2;for(int j=0;j<k;j++)a.push_back({i,t,1});n-=k;}
   assert(n==1||(n%p!=0&&(n-1)%p!=0));a.push_back({i,t,n});}
 }
 return a;
}
void recpoints(vector<Point>&pts,const vector<Group>&a,int pivot,int j,int sum,int e,Vec&z,bool empty,bool full){
 if(j==int(a.size())){if(sum%p==0)pts.push_back({e,z,empty?1:full?-1:0});return;}
 auto [i,t,n]=a[j];
 for(int k=0;k<=n;k++){
  if(j!=pivot)z.push_back(mod(k-n*inv[2]));
  recpoints(pts,a,pivot,j+1,sum+t*k,e^((k&1)<<i),z,empty&&k==0,full&&k==n);
  if(j!=pivot)z.pop_back();
 }
}
vector<Point> points(const vector<Vec>&f){
 auto a=groups(f);int pivot=0;while(pivot<int(a.size())&&!a[pivot].t)pivot++;
 assert(pivot<int(a.size()));Vec z;vector<Point> pts;recpoints(pts,a,pivot,0,0,0,z,true,true);return pts;
}
// Row reduction in F_p. If an augmented row has zero LHS and nonzero RHS,
// the system is inconsistent. Integer lookup implements exact field arithmetic.
bool inconsistent(const vector<Point>&pts,const Profile&P){
 int v=pts[0].z.size();struct Mon{int u,i,j;};vector<Mon> ms;
 for(auto [u,d]:P.deg){if(d%2==0)ms.push_back({u,-1,-1});
  if(d==1)for(int i=0;i<v;i++)ms.push_back({u,i,-1});
  if(d==2)for(int i=0;i<v;i++)for(int j=i;j<v;j++)ms.push_back({u,i,j});}
 int n=ms.size();vector<vector<uint8_t>> B(n);vector<uint8_t> a(n+1);
 for(auto &pt:pts){
  for(int k=0;k<n;k++){auto [u,i,j]=ms[k];int c=i<0?1:j<0?pt.z[i]:pt.z[i]*pt.z[j]%p;
   a[k]=parity(u&pt.e)?(c?p-c:0):c;}
  a[n]=mod(P.q.size()%2?pt.y:abs(pt.y));
  int k=0;for(;k<n;k++)if(a[k]){
   if(B[k].empty()){int z=inv[a[k]];for(int l=k;l<=n;l++)a[l]=a[l]*z%p;B[k]=a;break;}
   auto& b=B[k];int z=a[k];a[k]=0;for(int l=k+1;l<=n;l++)a[l]=submul[z][b[l]][a[l]];
  }
  if(k==n&&a[n])return true;
 }
 return false;
}
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);Vec E(4);int N;
 if(!(cin>>p))return 1;for(int&x:E)cin>>x;cin>>N;
 assert(p>=5&&p<=31);inv.resize(p);for(int a=1;a<p;a++){for(int b=1;b<p;b++)if(a*b%p==1)inv[a]=b;assert(inv[a]);}
 for(int z=0;z<p;z++)for(int b=0;b<p;b++)for(int a=0;a<p;a++)submul[z][b][a]=mod(a-z*b);
 auto ps=profiles(E);map<Vec,int> wins;int failed=0;
 for(int it=0;it<N;it++){
  vector<Vec> f(4);for(auto&v:f){int n;cin>>n;v.resize(n);for(int&t:v)cin>>t;}assert(cin);
  auto pts=points(f);bool ok=false;
  for(auto&P:ps)if(inconsistent(pts,P)){wins[P.q]++;ok=true;break;}
  if(!ok){failed++;cout<<"survivor "<<it;for(auto&v:f){cout<<" [";for(int t:v)cout<<t<<",";cout<<"]";}cout<<"\n";}
  if((it+1)%5000==0)cerr<<"checked "<<it+1<<" survive "<<failed<<"\n";
 }
 cout<<"tested "<<N<<" survive "<<failed<<"\n";for(auto&[q,n]:wins){cout<<"Q";for(int x:q)cout<<" "<<x;cout<<": "<<n<<"\n";}
}
