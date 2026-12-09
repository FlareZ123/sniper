// Verify minimal quotient-generating Frasnay charts in degrees 2,4,6,8.
// Rank maps are encoded by inverse chart words, as in Agent 79's verifier.
// Compile: g++ -std=c++17 -O3 quotient_minimal71.cpp -o check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using P=uint64_t;
int n,N,m;
int val(P p,int i){return (p>>(4*i))&15;}
P mul(P a,P b){P c=0;for(int i=0;i<n;++i)c|=(P)val(a,val(b,i))<<(4*i);return c;}
P inv(P a){P c=0;for(int i=0;i<n;++i)c|=(P)i<<(4*val(a,i));return c;}
struct DSU{int p[9],k;DSU():k(n){iota(p,p+n,0);}int f(int x){while(p[x]!=x)x=p[x];return x;}bool join(int a,int b){a=f(a);b=f(b);if(a==b)return false;p[a]=b;--k;return true;}};
pair<int,int> single_transposition_power(P p){int seen=0,u=-1,v=-1;for(int i=0;i<n;++i)if(!(seen>>i&1)){int j=i,len=0;do{seen|=1<<j;++len;j=val(p,j);}while(j!=i);if(len%2==0){if(len!=2||u>=0)return {-1,-1};u=i;v=val(p,i);}}return {u,v};}
bool closure(DSU& d,const vector<P>&g){bool changed=true;while(changed&&d.k>1){changed=false;for(P p:g)for(int a=0;a<n;++a)for(int b=a+1;b<n;++b)if(d.f(a)==d.f(b))changed|=d.join(val(p,a),val(p,b));}return d.k==1;}
bool full(const vector<P>&g){DSU orbit;for(P p:g)for(int i=0;i<n;++i)orbit.join(i,val(p,i));if(orbit.k!=1)return false;DSU d;auto test=[&](P p){auto [a,b]=single_transposition_power(p);return a>=0&&d.join(a,b)&&closure(d,g);};for(P p:g)if(test(p))return true;vector<P> gi=g;for(P p:g)gi.push_back(inv(p));for(P p:gi)for(P q:gi)if(test(mul(p,q)))return true;for(P p:g)for(P q:gi)for(P t:g)if(test(mul(p,mul(q,t))))return true;for(P p:g)for(P q:gi)for(P t:gi)for(P v:g)if(test(mul(p,mul(q,mul(t,v)))))return true;return false;}
int parity(const vector<int>&v){int p=0;for(int i=0;i<(int)v.size();++i)for(int j=i+1;j<(int)v.size();++j)p^=v[i]>v[j];return p;}
using Chart=vector<vector<int>>;
long long fact(int n){long long z=1;for(int i=2;i<=n;++i)z*=i;return z;}
bool verify(const Chart&c,bool verbose){int rho[9][9];for(int i=0;i<m;++i){assert((int)c[i].size()==n&&parity(c[i])==(i&1));bool seen[9]={};for(int j=0;j<n;++j){int x=c[i][j];assert(x>=0&&x<N&&x!=i&&!seen[x]);seen[x]=true;rho[i][x]=j;}}vector<int>theta(N);iota(theta.begin(),theta.end(),0);long long k=0;vector<P>q(m),g(m-1);do{for(int i=0;i<m;++i){P p=0;int t=0;for(int x:theta)if(x!=i)p|=(P)rho[i][x]<<(4*t++);q[i]=p;}P z=inv(q[0]);for(int i=1;i<m;++i)g[i-1]=mul(q[i],z);if(!full(g)){if(verbose){cerr<<"FAILED theta=";for(int x:theta)cerr<<x;cerr<<" at "<<k<<endl;}return false;}++k;}while(next_permutation(theta.begin(),theta.end()));assert(k==fact(N));cout<<"PASS degree="<<n<<" charts="<<m<<" checked="<<k<<" all transposition certificates\n";return true;}
void print(const Chart&c){for(auto&a:c){for(int x:a)cout<<x;cout<<" ";}cout<<endl;}
int main(int argc,char**argv){assert(argc>=3);n=stoi(argv[2]);assert(n==2||n==4||n==6||n==8);N=n+1;m=(N+1)/2+1;if(string(argv[1])=="search"){assert(argc==4);mt19937_64 rng(stoull(argv[3]));for(int a=1;;++a){Chart c(m);for(int i=0;i<m;++i){for(int j=0;j<N;++j)if(j!=i)c[i].push_back(j);shuffle(c[i].begin(),c[i].end(),rng);if(parity(c[i])!=(i&1))swap(c[i][0],c[i][1]);}if(verify(c,false)){cout<<"attempt="<<a<<" ";print(c);break;}if(a%10000==0)cerr<<"attempt "<<a<<endl;}}else{assert(string(argv[1])=="verify"&&argc==3+m);Chart c(m);for(int i=0;i<m;++i)for(char x:string(argv[3+i]))c[i].push_back(x-'0');if(!verify(c,true))return 2;}}
