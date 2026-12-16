// Exact F5 coset polynomial consistency for the five-exterior theorem.
// Agent 1, 2026-12-14. Adapted from Agent 103 (blob 47f988eb7356eb7a6dfefcbdbb1f75ff58847888).
// Dynamic support, arbitrary degree <=4, chunk averaging, and the correct
// complement parity for both marked masses 4 and 5 are implemented here.
// Input: p K (marked_mass-1) E0 ... E[K-1] number_of_cases;
// then K length-prefixed multisets per case.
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
static int p,degreebase; static vector<int> inv;
static uint8_t submul[5][5][5]; // exact F5 subtraction/multiplication lookup
int parity(int n){return __builtin_popcount(unsigned(n))&1;}
int mod(int n){n%=p;return n<0?n+p:n;}
vector<Profile> profiles(const Vec&E){
 Vec U;for(int g=4;g<16;g++)if(find(E.begin(),E.end(),g)==E.end())U.push_back(g);
 vector<Profile> out;set<vector<pair<int,int>>> seen;
 for(int r:{3,2,1,0})for(int mask=0;mask<(1<<U.size());mask++)if(__builtin_popcount(unsigned(mask))==r){
  bool ok=true;map<int,int> deg;Vec q;
  for(int j=0;j<int(U.size());j++)if(mask>>j&1)q.push_back(U[j]);
  for(int w=0;w<16;w++){
   int gap=0;for(int j=0;j<int(U.size());j++)if(parity(w&U[j]))gap+=1-2*(mask>>j&1);
   if(gap<0){ok=false;break;}
   int u=0;for(int j=0;j<int(E.size());j++)u|=parity(w&E[j])<<j;
   int d=degreebase-r-gap;if(d>=0&&d%2!=(degreebase+r+parity(u))%2)d--;
   if(d>=0){auto it=deg.find(u);if(it==deg.end()||it->second<d)deg[u]=d;}
  }
  if(ok){vector<pair<int,int>> ds(deg.begin(),deg.end());if(seen.insert(ds).second)out.push_back({q,ds});}
 }
 // Lexicographic profile order matches Python combinations, then r.
 sort(out.begin(),out.end(),[](auto&a,auto&b){if(a.q.size()!=b.q.size())return a.q.size()>b.q.size();return a.q<b.q;});
 return out;
}
vector<Group> groups(const vector<Vec>&f){
 vector<Group> a;
 for(int i=0;i<int(f.size());i++){
  map<int,int> c;for(int t:f[i])c[t]++;
  for(auto [t,n]:c){while(n>=p){a.push_back({i,t,p-1});n-=p-1;}if(n)a.push_back({i,t,n});}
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
void monomials(vector<Vec>&out,Vec&cur,int v,int degree,int low=0){
 if(degree==0){out.push_back(cur);return;}
 for(int i=low;i<v;i++){cur.push_back(i);monomials(out,cur,v,degree-1,i);cur.pop_back();}
}
bool inconsistent(const vector<Point>&pts,const Profile&P){
 int v=pts[0].z.size();struct Mon{int u;Vec inds;};vector<Mon> ms;
 for(auto [u,d]:P.deg){
  for(int k=d%2;k<=d;k+=2){vector<Vec> ans;Vec cur;monomials(ans,cur,v,k);for(auto z:ans)ms.push_back({u,z});}
 }
 int n=ms.size();vector<vector<uint8_t>> B(n);vector<uint8_t> a(n+1);
 for(auto &pt:pts){
  for(int k=0;k<n;k++){auto &M=ms[k];int c=1;for(int i:M.inds)c=c*pt.z[i]%p;
   a[k]=parity(M.u&pt.e)?(c?p-c:0):c;}
  a[n]=mod((degreebase+P.q.size())%2?pt.y:abs(pt.y));
  int k=0;for(;k<n;k++)if(a[k]){
   if(B[k].empty()){int z=inv[a[k]];for(int l=k;l<=n;l++)a[l]=a[l]*z%p;B[k]=a;break;}
   auto& b=B[k];int z=a[k];a[k]=0;for(int l=k+1;l<=n;l++)a[l]=submul[z][b[l]][a[l]];
  }
  if(k==n&&a[n])return true;
 }
 return false;
}
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);int K,N;
 if(!(cin>>p>>K>>degreebase))return 1;
 Vec E(K);for(int&x:E)cin>>x;cin>>N;
 assert(p==5);inv.resize(p);for(int a=1;a<p;a++){for(int b=1;b<p;b++)if(a*b%p==1)inv[a]=b;assert(inv[a]);}
 for(int z=0;z<p;z++)for(int b=0;b<p;b++)for(int a=0;a<p;a++)submul[z][b][a]=mod(a-z*b);
 auto ps=profiles(E);map<Vec,int> wins;int failed=0;
 for(int it=0;it<N;it++){
  vector<Vec> f(K);for(auto&v:f){int n;cin>>n;v.resize(n);for(int&t:v)cin>>t;}assert(cin);
  auto pts=points(f);bool ok=false;
  for(auto&P:ps)if(inconsistent(pts,P)){wins[P.q]++;ok=true;break;}
  if(!ok){failed++;cout<<"survivor "<<it;for(auto&v:f){cout<<" [";for(int t:v)cout<<t<<",";cout<<"]";}cout<<"\n";}
  if((it+1)%5000==0)cerr<<"checked "<<it+1<<" survive "<<failed<<"\n";
 }
 cout<<"tested "<<N<<" survive "<<failed<<"\n";for(auto&[q,n]:wins){cout<<"Q";for(int x:q)cout<<" "<<x;cout<<": "<<n<<"\n";}
}

