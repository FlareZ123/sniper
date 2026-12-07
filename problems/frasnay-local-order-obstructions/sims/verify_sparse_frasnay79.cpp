#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using P=uint64_t;
int n,m,N;
P ident;
int at(P p,int i){return (p>>(4*i))&15;}
P compose(P a,P b){P c=0;for(int i=0;i<n;++i)c|=(P)at(a,at(b,i))<<(4*i);return c;}
P inverse(P a){P b=0;for(int i=0;i<n;++i)b|=(P)i<<(4*at(a,i));return b;}
pair<int,int> isolate(P a){int seen=0,u=-1,v=-1;for(int i=0;i<n;++i)if(!(seen>>i&1)){int j=i,len=0;do{seen|=1<<j;++len;j=at(a,j);}while(j!=i);if(len%2==0){if(len!=2||u>=0)return {-1,-1};u=i;v=at(a,i);}}return {u,v};}
struct DSU{int p[10],k;DSU(){iota(p,p+n,0);k=n;}int find(int x){while(x!=p[x])x=p[x];return x;}bool join(int a,int b){a=find(a);b=find(b);if(a==b)return false;p[a]=b;--k;return true;}};
bool close(DSU &d,const vector<P>&g){bool more=true;while(more&&d.k>1){more=false;for(P a:g)for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(d.find(i)==d.find(j))more|=d.join(at(a,i),at(a,j));}return d.k==1;}
long long exact_fallback=0,trans_checks=0;
// Exact stabilizer chain. At each level form orbit transversal and Schreier generators.
long long group_order(vector<P> g){long long ans=1;for(int b=0;b<n;++b){if(g.empty())break;P rep[10]={};bool seen[10]={};vector<int> orb{b};seen[b]=true;rep[b]=ident;for(size_t k=0;k<orb.size();++k)for(P a:g){int x=orb[k],y=at(a,x);if(!seen[y]){seen[y]=true;rep[y]=compose(a,rep[x]);orb.push_back(y);}}ans*=orb.size();unordered_set<P> st;P ri[10];for(int x:orb)ri[x]=inverse(rep[x]);for(int x:orb)for(P a:g){P t=compose(ri[at(a,x)],compose(a,rep[x]));if(t!=ident)st.insert(t);}g.assign(st.begin(),st.end());}return ans;}
long long fact(int n){long long x=1;for(int i=2;i<=n;++i)x*=i;return x;}
bool generates(const vector<P>&g){DSU orbit;for(P a:g)for(int i=0;i<n;++i)orbit.join(i,at(a,i));if(orbit.k!=1)return false;DSU d;auto test=[&](P a){auto [u,v]=isolate(a);return u>=0&&d.join(u,v)&&close(d,g);};for(P a:g)if(test(a)){++trans_checks;return true;}vector<P> gi=g;for(P a:g)gi.push_back(inverse(a));for(P a:gi)for(P b:gi)if(test(compose(a,b))){++trans_checks;return true;}for(P a:g)for(P b:gi)for(P c:g)if(test(compose(a,compose(b,c)))){++trans_checks;return true;}for(P a:g)for(P b:gi)for(P c:gi)for(P e:g)if(test(compose(a,compose(b,compose(c,e))))){++trans_checks;return true;}++exact_fallback;return group_order(g)==fact(n);}
using Chart=vector<vector<int>>;
int parity(const vector<int>&a){int s=0;for(int i=0;i<(int)a.size();++i)for(int j=i+1;j<(int)a.size();++j)s^=a[i]>a[j];return s;}
Chart random_charts(mt19937_64 &rng){Chart c(m);for(int i=0;i<m;++i){for(int j=0;j<N;++j)if(i!=j)c[i].push_back(j);shuffle(c[i].begin(),c[i].end(),rng);if(parity(c[i])!=(i&1))swap(c[i][0],c[i][1]);}return c;}
void print(const Chart&c){for(auto &a:c){for(int x:a)cout<<x;cout<<" ";}cout<<endl;}
bool verify(const Chart&c,bool progress=false,long long lo=0,long long hi=-1){int rank[10][10];for(int i=0;i<m;++i){assert((int)c[i].size()==n&&parity(c[i])==(i&1));bool seen[10]={};for(int j=0;j<n;++j){int x=c[i][j];assert(x>=0&&x<N&&x!=i&&!seen[x]);seen[x]=true;rank[i][x]=j;}}vector<int> theta(N);iota(theta.begin(),theta.end(),0);if(hi<0)hi=fact(N);assert(0<=lo&&lo<hi&&hi<=fact(N));long long t0=lo;vector<int> pool=theta;for(int j=0;j<N;++j){long long f=fact(N-j-1);int q=t0/f;t0%=f;theta[j]=pool[q];pool.erase(pool.begin()+q);}long long k=lo;vector<P> g(m);do{for(int i=0;i<m;++i){P p=0;int t=0;for(int x:theta)if(x!=i)p|=(P)rank[i][x]<<(4*t++);g[i]=p;}if(!generates(g)){if(progress){cout<<"FAILED theta=";for(int x:theta)cout<<x;cout<<" at "<<k<<endl;}return false;}++k;if(progress&&k%1000000==0)cerr<<"checked "<<k<<endl;}while(k<hi&&next_permutation(theta.begin(),theta.end()));assert(k==hi);cout<<"PASS n="<<n<<" m="<<m<<" range="<<lo<<":"<<hi<<" theta="<<k-lo<<" trans="<<trans_checks<<" fallback="<<exact_fallback<<endl;return true;}
int main(int argc,char **argv){if(argc<3)return 1;n=stoi(argv[2]);N=n+1;m=(N+1)/2+1;assert(n>=2&&n<=9&&m<=N);ident=0;for(int i=0;i<n;++i)ident|=(P)i<<(4*i);if(string(argv[1])=="search"){mt19937_64 rng(stoull(argv[3]));for(int a=1;;++a){Chart c=random_charts(rng);trans_checks=exact_fallback=0;if(verify(c)){cout<<"attempt "<<a<<endl;print(c);break;}if(a%10000==0)cerr<<"attempt "<<a<<endl;}}else{Chart c(m);assert(argc==3+m||argc==5+m);for(int i=0;i<m;++i)for(char x:string(argv[3+i]))c[i].push_back(x-'0');if(!verify(c,true,argc==5+m?stoll(argv[3+m]):0,argc==5+m?stoll(argv[4+m]):-1))return 2;} }
