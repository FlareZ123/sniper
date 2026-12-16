#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int FAC[]={1,1,2,6,24,120,720,5040,40320,362880};
constexpr int OFF[]={0,0,4,20,116};
constexpr int PIV[]={0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30};
const int X[2][34]={{1,0,0,0,0,0,-2,0,3,-2,-2,-3,0,2,2,0,0,0,0,-1,0,2,-1,-2,-1,-1,0,0,0,0,-2,2,-1,0},{2,1,2,1,0,0,-1,2,3,-1,-3,-1,-1,2,2,1,0,1,0,1,0,0,1,-2,0,-1,0,0,0,0,-3,1,-1,0}};
int mak(const vector<int>&w){int m=0,n=w.size();for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){m++;for(int j=0;j<i;j++)m+=w[j]<w[i+1];for(int j=i+2;j<n;j++)m+=w[j]<w[i];}return m;}
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
array<int,50> ft(const vector<int>&w){array<int,50> f{};int n=w.size();auto add=[&](int o,int i,int j,int k){f[o+typ(w[i],w[j],w[k])]++;};add(0,0,1,2);add(6,n-3,n-2,n-1);for(int j=1;j<n-3;j++)add(12,j,j+1,j+2);for(int j=1;j<n-1;j++)add(18,0,j,n-1);for(int j=2;j<n;j++){add(24,0,1,j);add(30,0,j-1,j);}for(int j=0;j<n-2;j++){add(36,j,n-2,n-1);add(42,j,j+1,n-1);}f[48+(w[0]>w.back())]=1;return f;}
array<int,2> formula(const vector<int>&w){int n=w.size(),a=w.front(),d=w.back();vector<int>v(w.begin()+1,w.end()-1);int A=0,D=0,x=1,h=v[0]>d;for(int u:v){A+=u<a;D+=u<d;x+=u<v[0];}for(int i=0;i<(int)v.size()-1;i++)h+=v[i]<d&&v[i+1]>d;int e=a<d,I=v.front()<d,J=v.back()<d;int f=mak(v)+2*D+1-h-D*J-I+(A>=x?A:x-A-1)+e;return {f,f+(1-e)*(A-2*D)};}
struct Tup{vector<int> ix;int flags;};
vector<int> hist(int n){vector<int>h{1};for(int i=1;i<=n;i++){vector<int>t(h.size()+i-1);for(int j=0;j<(int)h.size();j++)for(int k=0;k<i;k++)t[j+k]+=h[j];h=t;}return h;}
int main(){const vector<pair<int,int>> certs[4]={{{9,1},{29,1},{41,1},{61,2},{85,1},{101,1},{160,1},{352,1},{544,1},{736,1}},{{9,1},{29,1},{41,1},{61,1},{64,1},{101,1},{112,1},{160,1},{197,1},{261,1},{352,1},{544,1},{736,1},{741,1},{805,1}},{{7,1},{26,1},{38,1},{50,1},{58,1},{74,1},{110,1},{197,1},{261,1},{265,1},{293,1},{457,1},{485,1},{581,1},{649,1},{773,1},{837,1},{841,1},{869,1}},{{7,1},{48,1},{50,1},{58,1},{61,1},{80,1},{110,1},{160,1},{261,1},{272,1},{293,1},{352,1},{453,1},{464,1},{485,1},{517,1},{544,1},{581,1},{656,1},{736,1},{837,1},{848,1},{869,1}}};
array<array<int,4>,884>C{};for(int i=0;i<4;i++)for(auto [j,k]:certs[i]){assert(j>=0&&j<884&&k>0);C[j][i]+=k;}
for(int n=4;n<=9;n++){int max=n*(n-1)/2;vector<Tup> tuples[5];for(int k=1;k<=4;k++)for(int mask=0;mask<(1<<n);mask++)if(__builtin_popcount((unsigned)mask)==k){vector<int> ix;for(int j=0;j<n;j++)if(mask>>j&1)ix.push_back(j);int f=0;for(int j=0;j<k-1;j++)if(ix[j+1]==ix[j]+1)f|=1<<j;if(ix.front()==0)f|=1<<(k-1);if(ix.back()==n-1)f|=1<<k;tuples[k].push_back({ix,f});}
vector<int> w(n);iota(w.begin(),w.end(),0);vector<int> h[4];for(auto&v:h)v.resize(max+1);int count=0;do{auto p=formula(w);auto wr=w;reverse(wr.begin(),wr.end());auto pr=formula(wr);array<int,4> f={p[0],p[1],max-pr[0],max-pr[1]},res{};auto a=ft(w);for(int i=0;i<2;i++){int u=mak(w);for(int j=0;j<34;j++)u+=a[PIV[j]]*X[i][j];assert(u==f[i]);}for(int k=1;k<=4;k++)for(auto&t:tuples[k]){int r=0;for(int j=0;j<k-1;j++){int b=0;for(int l=j+1;l<k;l++)b+=w[t.ix[j]]>w[t.ix[l]];r+=b*FAC[k-j-1];}int p0=OFF[k]+(r<<(k+1));for(int s=t.flags;;s=(s-1)&t.flags){for(int i=0;i<4;i++)res[i]+=C[p0+s][i];if(!s)break;}}assert(res==f);for(int i=0;i<4;i++){assert(f[i]>=0&&f[i]<=max);h[i][f[i]]++;}count++;}while(next_permutation(w.begin(),w.end()));assert(count==FAC[n]);for(auto&v:h)assert(v==hist(n));cout<<"n "<<n<<" exact literal comparisons "<<count*4<<" histograms 4 PASS"<<endl;}
}
