// Exact restriction-count screen for uniform Whittle lifts of RS codes.
// Replay: g++ -O3 -std=c++17 whittle_mds_screen_agent61.cpp -o /tmp/mds
// /tmp/mds 14 15 61 8
// Small-screen limits n<=20, q<=1000 keep integer encodings and products in range.
#include <bits/stdc++.h>
using namespace std;using ll=long long;using i128=__int128_t;using ull=unsigned long long;
ll C(int n,int k){if(k<0||k>n)return 0;ll r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
vector<int> masks(int n,int k){vector<int>a;if(k==0)return {0};for(unsigned x=(1u<<k)-1;x<(1u<<n);){a.push_back(x);unsigned u=x&-x,v=x+u;x=v+(((v^x)/u)>>2);}return a;}
int inv(int a,int p){int b=p-2,r=1;while(b){if(b&1)r=(ll)r*a%p;a=(ll)a*a%p;b>>=1;}return r;}
vector<ll> profile(vector<int> X,int d,int q){int n=X.size(),r=n-d,R=r+1,mid=R/2;vector<ll> h(R+1,1);h[1]=h[R-1]=(ll)q*n+1;vector<int> Zi=masks(n,d-1);vector<array<unsigned short,24>> vals(Zi.size());vector<int> id(1<<n,-1);vector<int> iv(q);for(int a=1;a<q;a++)iv[a]=inv(a,q);
 for(int l=0;l<(int)Zi.size();l++){int Z=Zi[l];id[Z]=l;for(int i=0;i<n;i++){int v=1;for(int z=Z;z;z&=z-1){int a=__builtin_ctz((unsigned)z);v=(ll)v*((X[i]-X[a]+q)%q)%q;}vals[l][i]=v;}}
 for(int k=2;k<=mid;k++){ll L=0;if(k>=d)L=C(n,k)*C(n-k,d-1);else{auto Is=masks(n,k),zz=masks(n-k,d-1);for(int I:Is){array<int,24> lab{},comp{};int a=0,b=0;for(int i=0;i<n;i++){if(I>>i&1)lab[a++]=i;else comp[b++]=i;}unordered_set<ull> S;S.reserve(zz.size()*1.3+1);for(int z0:zz){int Z=0;for(int z=z0;z;z&=z-1)Z|=1<<comp[__builtin_ctz((unsigned)z)];auto &v=vals[id[Z]];int t=iv[v[lab[0]]];ull key=0;for(int j=1;j<k;j++){assert(key<=(ULLONG_MAX-(ll)v[lab[j]]*t%q)/q);key=key*q+(ll)v[lab[j]]*t%q;}S.insert(key);}L+=S.size();}}h[k]=h[R-k]=(1LL+k*(q-1))*C(n,k)+C(n,k-1)+(ll)(q-1)*L;}
 return h;}
bool prime(int x){for(int i=2;i*i<=x;i++)if(x%i==0)return false;return true;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):14,trials=argc>2?atoi(argv[2]):20,seed=argc>3?atoi(argv[3]):61,minn=argc>4?atoi(argv[4]):8;assert(maxn<=20);mt19937 rng(seed);double best=1e9;long long cnt=0;for(int n=minn;n<=maxn;n++){for(int d=3;d<=n-3;d++){int R=n-d+1;if(R<6)continue;for(int t=0;t<trials;t++){int q=n;int mode=t%5;if(mode==1)q=n*2;if(mode==2)q=n*3;if(mode==3)q=n*5;if(mode==4)q=n*10;while(!prime(q))q++;vector<int>X(q);iota(X.begin(),X.end(),0);if(t>=5)shuffle(X.begin(),X.end(),rng);X.resize(n);auto h=profile(X,d,q);cnt++;for(int i=1;i+1<(int)h.size();i++){double rat=(double)h[i]*h[i]/((double)h[i-1]*h[i+1]);if(rat<best){best=rat;cerr<<"best "<<setprecision(9)<<best<<" n="<<n<<" d="<<d<<" q="<<q<<" k="<<i<<" X=";for(int x:X)cerr<<x<<",";cerr<<" h=";for(auto x:h)cerr<<x<<",";cerr<<" count="<<cnt<<endl;}if((i128)h[i]*h[i]<(i128)h[i-1]*h[i+1]){cout<<"COUNTEREXAMPLE n="<<n<<" d="<<d<<" q="<<q<<" k="<<i<<" X=";for(int x:X)cout<<x<<",";cout<<" h=";for(auto x:h)cout<<x<<",";cout<<endl;return 0;}}}}cerr<<"n="<<n<<" count="<<cnt<<" best="<<best<<endl;}cout<<"PASS "<<cnt<<" best "<<best<<endl;}
