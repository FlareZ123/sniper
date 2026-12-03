// Exact, standalone certificate for index seven at total 457 (Agent30).
// No numerical LP, random search, or external data is used in this verifier.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;
constexpr int D=7,LIM=6;
using V=array<int,D>;
const V weights={21,27,62,64,74,75,134};
vector<V> fiber(const V&w,int d){int n=accumulate(w.begin(),w.begin()+d,0);vector<V>Z;V z{};auto rec=[&](auto&&self,int i,int rem)->void{if(i==d-1){if(rem%w[i])return;z[i]=rem/w[i]-1;bool nonzero=false;int dot=0;for(int j=0;j<d;j++){nonzero|=z[j]!=0;dot+=w[j]*z[j];}assert(dot==0);if(nonzero)Z.push_back(z);return;}for(int c=0;c*w[i]<=rem;c++){z[i]=c-1;self(self,i+1,rem-c*w[i]);}};rec(rec,0,n);return Z;}
W absw(W a){if(a>=0)return a;W b;assert(!__builtin_sub_overflow((W)0,a,&b));return b;}
W gcdw(W a,W b){a=absw(a);b=absw(b);while(b){W r=a%b;a=b;b=r;}return a;}
I narrow(W a){assert(a>=numeric_limits<I>::min()&&a<=numeric_limits<I>::max());return (I)a;}
// Every proper subset of a shortest positive circuit is independent. A shortest
// circuit with minimum sum of primitive positive coefficients has pair sums
// infeasible. See proof; this permits retaining only compatible pairs.
struct Search{
 const vector<V>&Z;vector<int>mask,cover;vector<vector<bool>>compatible;
 array<array<I,2*D>,LIM>basis{};array<int,LIM>pivot{};vector<int>stack;
 I nodes=0,dependent=0;static constexpr int all=(1<<(2*D))-1;
 Search(const vector<V>&z):Z(z){for(auto&a:Z){int m=0;for(int j=0;j<D;j++){if(a[j]>0)m|=1<<j;if(a[j]<0)m|=1<<(D+j);}mask.push_back(m);}compatible.assign(Z.size(),vector<bool>(Z.size()));for(int a=0;a<(int)Z.size();a++)for(int b=a+1;b<(int)Z.size();b++){bool ok=false;for(int j=0;j<D;j++)ok|=Z[a][j]+Z[b][j]<-1;compatible[a][b]=compatible[b][a]=ok;}
 vector<int>M=mask;sort(M.begin(),M.end());M.erase(unique(M.begin(),M.end()),M.end());cover.assign(all+1,100);cover[0]=0;for(int s=1;s<=all;s++)for(int m:M)if(m&s)cover[s]=min(cover[s],1+cover[s&~m]);}
 bool dfs(int depth,int present,const vector<int>&R){int missing=all&~present;if(depth+cover[missing]>LIM)return false;int bit=0,rare=1000000;if(missing){for(int j=0;j<2*D;j++)if(missing>>j&1){int c=0;for(int a:R)c+=!!(mask[a]&(1<<j));if(c<rare){rare=c;bit=1<<j;}}if(!rare)return false;}
 for(int at=0;at<(int)R.size();at++){int id=R[at];if(bit&&!(mask[id]&bit))continue;int now=present|mask[id];if(depth+1+cover[all&~now]>LIM)continue;++nodes;
 // Project to first six coordinates: the last weight is nonzero.
 array<I,2*D>row{};for(int j=0;j<D-1;j++)row[j]=Z[id][j];row[D-1+depth]=1;
 for(int t=0;t<depth;t++){I a=basis[t][pivot[t]],b=row[pivot[t]];if(!b)continue;array<W,2*D>tmp{};W g=0;for(int j=0;j<D-1+LIM;j++){W p=(W)a*row[j],q=(W)b*basis[t][j];assert(!__builtin_sub_overflow(p,q,&tmp[j]));g=gcdw(g,tmp[j]);}assert(g>0);for(int j=0;j<D-1+LIM;j++)row[j]=narrow(tmp[j]/g);}
 int j=0;while(j<D-1&&!row[j])j++;if(j==D-1){++dependent;bool good=row[D-1+depth]!=0;for(int t=0;t<depth;t++)good&=row[D-1+t]!=0&&((row[D-1+t]>0)==(row[D-1+depth]>0));if(good){for(int c=0;c<D;c++){W z=(W)row[D-1+depth]*Z[id][c];for(int t=0;t<depth;t++)z+=(W)row[D-1+t]*Z[stack[t]][c];assert(!z);}return true;}continue;}
 if(depth+1==LIM)continue;basis[depth]=row;pivot[depth]=j;vector<int>rest;for(int k=0;k<(int)R.size();k++)if(compatible[id][R[k]]&&(k>at||(k<at&&bit&&!(mask[R[k]]&bit))))rest.push_back(R[k]);stack.push_back(id);if(dfs(depth+1,now,rest))return true;stack.pop_back();}
 return false;}
 bool test(){vector<int>R(Z.size());iota(R.begin(),R.end(),0);return dfs(0,0,R);}
};
int main(){const int n=accumulate(weights.begin(),weights.end(),0);assert(n==457);
 const array<int,7>c={8,7,9,5,1,5,9};const array<V,7>Y={V{1,0,1,0,1,4,0},V{0,0,1,5,0,1,0},V{0,1,0,0,4,0,1},V{0,0,4,0,0,1,1},V{9,0,0,0,0,0,2},V{0,7,0,0,0,0,2},V{3,0,1,1,0,0,2}};
 int C=accumulate(c.begin(),c.end(),0);assert(C==44);for(int i=0;i<7;i++){assert(c[i]>0);int wt=0;for(int j=0;j<D;j++){assert(Y[i][j]>=0);wt+=weights[j]*Y[i][j];}assert(wt==n);for(int j=0;j<i;j++)assert(Y[i]!=Y[j]);assert(Y[i]!=(V{1,1,1,1,1,1,1}));}for(int j=0;j<D;j++){int s=0;for(int i=0;i<7;i++)s+=c[i]*Y[i][j];assert(s==C);}
 // All 128 bounded subset sums are different, excluding index two.
 vector<int>B{0};for(int w:weights){auto old=B;for(int x:old)B.push_back(x+w);sort(B.begin(),B.end());assert(adjacent_find(B.begin(),B.end())==B.end());}assert(B.size()==128);
 const array<V,D>sep={V{3,13,4,9,5,-16,0},V{16,4,3,11,-12,-5,0},V{16,10,6,-7,7,-8,0},V{16,7,3,11,-7,-8,0},V{11,10,12,4,8,-16,0},V{8,3,16,6,7,-16,0},V{11,2,11,-3,6,-16,0}};
 for(int i=0;i<D;i++){V w{};for(int j=0,t=0;j<D;j++)if(i!=j)w[t++]=weights[j];auto A=fiber(w,D-1);for(auto&z:A){int v=0;for(int j=0;j<D-1;j++)v+=sep[i][j]*z[j];assert(v>0);}cout<<"delete "<<weights[i]<<" alternatives "<<A.size()<<" strict separator PASS\n";}
 // Since every deletion is a vertex, all coordinates must take both signs in
 // a positive representation. Together with reduced pair compatibility this
 // restricts the complete depth-six search without losing a shortest circuit.
 auto Z=fiber(weights,D);assert(Z.size()==72);Search S(Z);assert(!S.test());cout<<"index 7 total "<<n<<" alternatives "<<Z.size()<<" exact nodes "<<S.nodes<<" dependent "<<S.dependent<<" PASS\n";
}
