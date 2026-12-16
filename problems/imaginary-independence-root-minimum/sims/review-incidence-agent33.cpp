#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <map>
#include <vector>
using namespace std;
using A=array<int,14>;
int C[14][14];
int inv[2004],p;
void init(int prime){p=prime;inv[1]=1;for(int i=2;i<p;i++)inv[i]=(p-(long long)(p/i)*inv[p%i]%p)%p;}
int gcddeg(const A &c,int r){
 int a[8]={},b[8]={};int da=r/2,db=(r-1)/2;
 for(int j=0;j<=da;j++)a[j]=c[2*j]%p;
 for(int j=0;j<=db;j++)b[j]=c[2*j+1]%p;
 while(da>=0&&a[da]==0)da--;
 while(db>=0&&b[db]==0)db--;
 if(da<db){swap(a,b);swap(da,db);}
 while(db>=0){
  int iv=inv[b[db]];
  for(int j=da;j>=db;j--){int f=a[j]*iv%p;if(f)for(int k=0;k<=db;k++){int &v=a[j-db+k];v=(v+p*p-f*b[k])%p;}}
  while(da>=0&&a[da]==0)da--;
  swap(a,b);swap(da,db);
 }
 return da;
}
struct Census {
 int n,r,m,full;
 vector<vector<int>> cliques;
 array<int,16> count{},d{};
 set<A> unique,survivors;
 long long cases=0,valid=0,modpass=0;
 bool save_all;
 Census(int n,int r):n(n),r(r),m(n-r),full(1<<m),save_all(n==12){}
 void check(){
  // Boolean lattice superset zeta transform: d[T] counts common core neighbors.
  d=count;for(int j=0;j<m;j++)for(int s=0;s<full;s++)if(!(s>>j&1))d[s]+=d[s|1<<j];
  for(auto &J:cliques){
   cases++;
   bool ok=true;for(int t:J)if(d[t]+__builtin_popcount((unsigned)t)>r){ok=false;break;}
   if(!ok)continue;
   valid++;
   A c{};for(int j=0;j<=r;j++)c[j]=C[r][j];
   for(int t:J){int k=__builtin_popcount((unsigned)t);for(int j=0;j<=d[t];j++)c[k+j]+=C[d[t]][j];}
   if(save_all&&!unique.insert(c).second)continue;
   if(gcddeg(c,r)>0){modpass++;survivors.insert(c);}
  }
 }
 void enumerate(int s,int remaining){if(s==full-1){count[s]=remaining;check();return;}for(int k=0;k<=remaining;k++){count[s]=k;enumerate(s+1,remaining-k);}}
 void run(){
  // Enumerate all labeled outside graphs for n=12, or one representative
  // per isomorphism class for n=13. Canonicalization uses all permutations.
  vector<pair<int,int>>edges;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)edges.push_back({i,j});
  int bit[4][4]={};for(int i=0;i<int(edges.size());i++){auto[a,b]=edges[i];bit[a][b]=bit[b][a]=1<<i;}
  for(int g=0;g<(1<<edges.size());g++){
   if(n==13){vector<int>perm(m);iota(perm.begin(),perm.end(),0);int least=g;do{int h=0;for(int i=0;i<int(edges.size());i++)if(g>>i&1){auto[a,b]=edges[i];h|=bit[perm[a]][perm[b]];}least=min(least,h);}while(next_permutation(perm.begin(),perm.end()));if(g!=least)continue;}
   vector<int>J;for(int t=1;t<full;t++){bool ok=true;for(int i=0;i<int(edges.size());i++){auto[a,b]=edges[i];if((t>>a&1)&&(t>>b&1)&&!(g>>i&1))ok=false;}if(ok)J.push_back(t);}cliques.push_back(move(J));
  }
  enumerate(0,r);
  cout<<"n="<<n<<" r="<<r<<" outside types="<<cliques.size()<<" cases="<<cases<<" valid="<<valid<<" distinct="<<unique.size()<<" mod survivors="<<survivors.size()<<" (raw "<<modpass<<")\n";
  for(auto c:survivors){for(int j=0;j<=r;j++)cout<<c[j]<<",";cout<<"\n";}
 }
};
int main(int argc,char **argv){int n=argc>1?atoi(argv[1]):12;assert(n==12||n==13);C[0][0]=1;for(int i=1;i<=13;i++){C[i][0]=1;for(int j=1;j<=i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}init(n==12?1009:2003);for(int r=9;r<=n;r++){Census(n,r).run();cout.flush();}}
