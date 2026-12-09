// Exhaustive orderly enumeration of loopless connected 8-regular multigraphs
// on n<=8 vertices, checking even indegree orientations avoiding indegree 4.
// A binary robust partition of the (8,2)-biregular subdivision is then immediate.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=8, M=1<<N;
int n, a[N][N], residual[N], signature[N], cuts[M], pop[M];
uint64_t total=0, connected=0, failures=0, checked=0, hist[9]{};
struct Candidate {array<int8_t,M> sum; int doubles;};
vector<Candidate> cand;
array<int,N> z;
void makeCandidates(int i,int sum,int nd){
 if(i==n){
  if(sum)return;
  Candidate c{};c.doubles=nd;
  for(int m=1;m<(1<<n);m++){int b=__builtin_ctz((unsigned)m);c.sum[m]=c.sum[m&(m-1)]+z[b];}
  cand.push_back(c);return;
 }
 for(int x : {-2,-1,1,2}){
  if(i==0 && x<0)continue; // reverse orientation symmetry
  if(abs(sum+x)>2*(n-i-1))continue;
  z[i]=x;makeCandidates(i+1,sum+x,nd+(abs(x)==2));
 }
}
void testGraph(){
 ++total;
 // Check connectivity by one cut computation: cuts[m]=8*|m|-2*internal edges.
 const int all=(1<<n)-1;
 cuts[0]=0;
 vector<int> tight;
 for(int m=1;m<=all/2;m++){
  int x=__builtin_ctz((unsigned)m),rest=m&(m-1),inside=0;
  for(int b=rest;b;b&=b-1)inside+=a[x][__builtin_ctz((unsigned)b)];
  cuts[m]=cuts[rest]+8-2*inside;
  if(cuts[m]==0)return;
  // if any z with sum zero, |z(m)|<=2*min(|m|,|V-m|).
  if(cuts[m]<8*min(pop[m],n-pop[m]))tight.push_back(m);
 }
 ++connected;
 // Most restrictive cuts first; exact integer cut criterion for orientation.
 sort(tight.begin(),tight.end(),[](int x,int y){return cuts[x]<cuts[y];});
 for(auto const& c:cand){
  ++checked;bool good=true;
  for(int m:tight)if(4*abs((int)c.sum[m])>cuts[m]){good=false;break;}
  if(good){++hist[c.doubles];return;}
 }
 ++failures;cerr<<"FAIL n="<<n<<" matrix:"<<endl;
 for(int i=0;i<n;i++){for(int j=0;j<n;j++)cerr<<a[i][j]<<' ';cerr<<'\n';}
 exit(2);
}
void nextRow(int i);
void genRow(int i,int j,int left){
 if(j==n){if(left)return;nextRow(i+1);return;}
 int maxv=min(left,residual[j]);
 if(j>i+1 && signature[j]==signature[j-1])maxv=min(maxv,a[i][j-1]);
 int cap=0;for(int k=j+1;k<n;k++)cap+=residual[k];
 for(int w=max(0,left-cap);w<=maxv;w++){
  a[i][j]=a[j][i]=w;residual[j]-=w;
  genRow(i,j+1,left-w);
  residual[j]+=w;
 }
 a[i][j]=a[j][i]=0;
}
void nextRow(int i){
 if(i==n){testGraph();return;}
 // Canonical-within-signature sorting is enforced using previous rows only.
 // Before generating next row, append last row weight to each future signature.
 int old[N];
 if(i>0)for(int j=i;j<n;j++){old[j]=signature[j];signature[j]=signature[j]*9+a[i-1][j];}
 int sum=0,mx=0;for(int j=i;j<n;j++){sum+=residual[j];mx=max(mx,residual[j]);}
 if(sum%2==0 && 2*mx<=sum){
  int d=residual[i];residual[i]=0;genRow(i,i+1,d);residual[i]=d;
 }
 if(i>0)for(int j=i;j<n;j++)signature[j]=old[j];
}
int main(int argc,char**argv){
 int start=argc>1?atoi(argv[1]):2,end=argc>2?atoi(argv[2]):8;
 if(start<2 || end>N || start>end)return 3;
 for(n=start;n<=end;n++){
  fill(residual,residual+N,8);fill(signature,signature+N,0);total=connected=failures=checked=0;fill(hist,hist+9,0);cand.clear();
  for(int m=0;m<(1<<n);m++)pop[m]=__builtin_popcount((unsigned)m);
  makeCandidates(0,0,0);stable_sort(cand.begin(),cand.end(),[](auto const& x,auto const& y){return x.doubles<y.doubles;});
  nextRow(0);
  cout<<"n="<<n<<" candidates="<<cand.size()<<" total="<<total<<" connected="<<connected<<" failures="<<failures<<" tested_profiles="<<checked<<" doubles_hist=";
  for(int j=0;j<=n;j++)cout<<hist[j]<<(j==n?'\n':',');
  cout.flush();
 }
}
