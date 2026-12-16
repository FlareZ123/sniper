#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <vector>
using namespace std;
constexpr int FAC[]={1,1,2,6,24,120,720,5040,40320,362880};
constexpr int OFF[]={0,0,4,20,116};
constexpr int PIV[]={0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30};
int mak(const vector<int>&w){int m=0,n=w.size();for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){m++;for(int j=0;j<i;j++)m+=w[j]<w[i+1];for(int j=i+2;j<n;j++)m+=w[j]<w[i];}return m;}
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
array<int,50> ft(const vector<int>&w){array<int,50> f{};int n=w.size();auto add=[&](int o,int i,int j,int k){f[o+typ(w[i],w[j],w[k])]++;};add(0,0,1,2);add(6,n-3,n-2,n-1);for(int j=1;j<n-3;j++)add(12,j,j+1,j+2);for(int j=1;j<n-1;j++)add(18,0,j,n-1);for(int j=2;j<n;j++){add(24,0,1,j);add(30,0,j-1,j);}for(int j=0;j<n-2;j++){add(36,j,n-2,n-1);add(42,j,j+1,n-1);}f[48+(w[0]>w.back())]=1;return f;}
struct Law{int q,a,b,c,rev;array<int,34>x;};
array<Law,24>L;
array<int,12> formula(const vector<int>&w){int n=w.size(),a=w.front(),d=w.back();vector<int>v(w.begin()+1,w.end()-1);int m=v.size(),A=0,D=0,h=v[0]>d;for(int u:v){A+=u<a;D+=u<d;}for(int i=0;i<m-1;i++)h+=v[i]<d&&v[i+1]>d;int e=a<d,Ia=v.front()<a,Id=v.front()<d,J=v.back()<d;int base=mak(v)+1-h-D*J+(1-e)*(1-Ia-Id);array<int,12>f{};for(int i=0;i<12;i++){auto&l=L[i];int t=l.rev?D-A:A;f[i]=base+D+(e?l.a*(m-D)+l.b*(D-t)+l.c*t:l.a*(m-A)+l.b*(A-D)+l.c*D);}return f;}
struct Tup{vector<int> ix;int flags;};
vector<int> hist(int n){vector<int>h{1};for(int i=1;i<=n;i++){vector<int>t(h.size()+i-1);for(int j=0;j<(int)h.size();j++)for(int k=0;k<i;k++)t[j+k]+=h[j];h=t;}return h;}
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);assert(in);array<vector<pair<int,int>>,884>C;string s;for(int i=0;i<24;i++){assert(getline(in,s));auto bar=s.find('|');assert(bar!=string::npos);istringstream a(s.substr(0,bar)),b(s.substr(bar+1));int j;auto&l=L[i];a>>j>>l.q>>l.a>>l.b>>l.c>>l.rev;assert(j==i&&l.rev>=0&&l.rev<=1);auto t=array<int,3>{l.a,l.b,l.c};sort(t.begin(),t.end());assert((t==array<int,3>{0,1,2}));for(int&x:l.x)a>>x;assert(a);string z;while(b>>z){auto k=z.find(':');assert(k!=string::npos);int p=stoi(z.substr(0,k)),c=stoi(z.substr(k+1));assert(p>=0&&p<884&&c>0);C[p].push_back({i,c});}if(i>=12)assert(l.a==L[i-12].a&&l.b==L[i-12].b&&l.c==L[i-12].c&&l.rev==L[i-12].rev);}assert(!getline(in,s));
for(int n=4;n<=9;n++){int max=n*(n-1)/2;vector<Tup> tuples[5];for(int k=1;k<=4;k++)for(int mask=0;mask<(1<<n);mask++)if(__builtin_popcount((unsigned)mask)==k){vector<int> ix;for(int j=0;j<n;j++)if(mask>>j&1)ix.push_back(j);int f=0;for(int j=0;j<k-1;j++)if(ix[j+1]==ix[j]+1)f|=1<<j;if(ix.front()==0)f|=1<<(k-1);if(ix.back()==n-1)f|=1<<k;tuples[k].push_back({ix,f});}
vector<int> w(n);iota(w.begin(),w.end(),0);vector<int> h[24];for(auto&v:h)v.resize(max+1);int count=0;do{auto p=formula(w);auto wr=w;reverse(wr.begin(),wr.end());auto pr=formula(wr);array<int,24> f{},res{};for(int i=0;i<12;i++){f[i]=p[i];f[i+12]=max-pr[i];}auto a=ft(w);int M=mak(w);for(int i=0;i<24;i++){int u=M;for(int j=0;j<34;j++)u+=a[PIV[j]]*L[i].x[j];assert(u==f[i]);}for(int k=1;k<=4;k++)for(auto&t:tuples[k]){int r=0;for(int j=0;j<k-1;j++){int b=0;for(int l=j+1;l<k;l++)b+=w[t.ix[j]]>w[t.ix[l]];r+=b*FAC[k-j-1];}int p0=OFF[k]+(r<<(k+1));for(int s=t.flags;;s=(s-1)&t.flags){for(auto [i,c]:C[p0+s])res[i]+=c;if(!s)break;}}assert(res==f);for(int i=0;i<24;i++){assert(f[i]>=0&&f[i]<=max);h[i][f[i]]++;}count++;}while(next_permutation(w.begin(),w.end()));assert(count==FAC[n]);for(auto&v:h)assert(v==hist(n));cout<<"n "<<n<<" exact literal comparisons "<<count*24<<" histograms 24 PASS"<<endl;}
}
