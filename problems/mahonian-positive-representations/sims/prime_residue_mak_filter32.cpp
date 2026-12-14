#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
static int type3(int a,int b,int c){int x=(a>b)+(a>c),y=(b>a)+(b>c);if(x==0)return y==1?0:1;if(x==1)return y==0?2:3;return y==0?4:5;}
static vector<long long> raw(const vector<int>&w){int n=w.size(),a=w[0],b=w[1],c=w[n-2],d=w[n-1];vector<long long>r(50);auto add=[&](int k,int x,int y,int z){++r[6*k+type3(x,y,z)];};add(0,w[0],w[1],w[2]);add(1,w[n-3],w[n-2],w[n-1]);for(int i=1;i<n-3;i++)add(2,w[i],w[i+1],w[i+2]);for(int j=1;j<n-1;j++)add(3,a,w[j],d);for(int j=2;j<n;j++){add(4,a,b,w[j]);add(5,a,w[j-1],w[j]);}for(int j=0;j<n-2;j++){add(6,w[j],c,d);add(7,w[j],w[j+1],d);}r[48]=a<d;r[49]=a>d;return r;}
static long long mak(const vector<int>&w){long long z=0;int n=w.size();for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){int u=w[i],v=w[i+1];z+=v+1;for(int j=i+2;j<n;j++)if(v<w[j]&&w[j]<u)++z;}return z;}
static vector<int> pivots(){vector<int>p;vector<vector<long long>>e;for(int n=4;n<=6;n++){vector<int>w(n);iota(w.begin(),w.end(),0);do{auto r=raw(w);for(size_t j=0;j<p.size();j++){auto a=r[p[j]];if(a)for(int k=0;k<50;k++)r[k]-=a*e[j][k];}int k=-1;for(int i=0;i<50;i++)if(r[i]==1||r[i]==-1){k=i;break;}if(k>=0){auto s=r[k];for(auto&x:r)x*=s;p.push_back(k);e.push_back(move(r));}}while(next_permutation(w.begin(),w.end()));}if(p.size()!=34){cerr<<"rank != 34\n";exit(2);}return p;}
static int modp(long long x,int p){int z=x%p;return z<0?z+p:z;}
static bool check(const vector<int>&p,const vector<long long>&c,int prime,int n){vector<uint64_t>h(prime);vector<int>w(n);iota(w.begin(),w.end(),0);do{auto f=raw(w);int s=modp(mak(w),prime);for(int j=0;j<34;j++)s=(s+modp(c[j],prime)*modp(f[p[j]],prime))%prime;++h[s];}while(next_permutation(w.begin(),w.end()));uint64_t q=1;for(int i=2;i<=n;i++)q*=i;q/=prime;bool ok=true;cout<<"S"<<n<<" mod "<<prime<<":";for(auto x:h){cout<<" "<<x;if(x!=q)ok=false;}cout<<" expected "<<q<<" each "<<(ok?"PASS":"FAIL")<<"\n";return ok;}
int main(int argc,char**argv){auto p=pivots();cout<<"pivots:";for(auto x:p)cout<<" "<<x;cout<<"\n";vector<long long>c(34);if(argc>1&&string(argv[1])=="--self-test"){bool ok=true;for(int n=7;n<=10;n++)ok=check(p,c,7,n)&&ok;ok=check(p,c,11,11)&&ok;fill(c.begin(),c.end(),1);bool bad=false;for(int n=7;n<=10;n++)bad=(!check(p,c,7,n))||bad;bad=(!check(p,c,11,11))||bad;cout<<"nonzero correction rejection "<<(bad?"PASS":"FAIL")<<"\n";return ok&&bad?0:1;}for(auto&x:c)if(!(cin>>x)){cerr<<"expected 34 integer coefficients\n";return 2;}bool ok=true;for(int n=7;n<=10;n++)ok=check(p,c,7,n)&&ok;ok=check(p,c,11,11)&&ok;return ok?0:1;}
