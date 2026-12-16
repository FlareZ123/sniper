#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
constexpr int MAXN=9,P=10007;
int n; array<int,MAXN> adj,deg; int inv[P];
uint64_t total,connected_count,inconsistent_count,weight=1;
map<uint64_t,uint64_t> examples;

bool connected(){int seen=1,front=1;while(front){int v=__builtin_ctz(front);front&=front-1;int fresh=adj[v]&~seen;seen|=fresh;front|=fresh;}return seen==(1<<n)-1;}
bool consistent(){
 int a[MAXN][MAXN+1]={};for(int i=0;i<n;++i){for(int j=0;j<n;++j)a[i][j]=(i==j)||((adj[i]>>j)&1);a[i][n]=1;}
 int k=0;for(int j=0;j<n;++j){int p=k;while(p<n&&!a[p][j])++p;if(p==n)continue;for(int l=j;l<=n;++l)swap(a[k][l],a[p][l]);int v=inv[a[k][j]];for(int l=j;l<=n;++l)a[k][l]=a[k][l]*v%P;for(int i=k+1;i<n;++i)if(a[i][j]){int c=a[i][j];for(int l=j+1;l<=n;++l)a[i][l]=(a[i][l]+P-c*a[k][l]%P)%P;a[i][j]=0;}++k;}
 for(int i=k;i<n;++i)if(a[i][n])return false;return true;
}
uint64_t canonical(){vector<int> perm(n);iota(perm.begin(),perm.end(),0);sort(perm.begin(),perm.end(),[](int a,int b){return deg[a]<deg[b]||(deg[a]==deg[b]&&a<b);});vector<int> degree_order(n);for(int i=0;i<n;++i)degree_order[i]=deg[perm[i]];uint64_t best=~uint64_t(0);auto rec=[&](auto&&self,int start)->void{if(start==n){uint64_t c=0;int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if((adj[perm[i]]>>perm[j])&1)c|=uint64_t(1)<<b;best=min(best,c);return;}int end=start+1;while(end<n&&degree_order[end]==degree_order[start])end++;sort(perm.begin()+start,perm.begin()+end);do{self(self,end);}while(next_permutation(perm.begin()+start,perm.begin()+end));};rec(rec,0);return best;}
void handle(){total+=weight;if(!connected())return;connected_count+=weight;if(consistent())return;inconsistent_count+=weight;examples[canonical()]+=weight;}
void generate(int v){if(v==n){handle();return;} // no edges from v to any lower-numbered vertex remain undecided
 if(deg[v]==0&&v==n-1&&n>1)return;
 int available=0;for(int j=v+1;j<n;++j)if(deg[j]<3)available|=1<<j;
 for(int sub=available;;sub=(sub-1)&available){int k=__builtin_popcount(sub);if(k+deg[v]<=3&&(k+deg[v]>0||n==1)){adj[v]|=sub;deg[v]+=k;for(int bits=sub;bits;bits&=bits-1){int j=__builtin_ctz(bits);adj[j]|=1<<v;deg[j]++;}generate(v+1);for(int bits=sub;bits;bits&=bits-1){int j=__builtin_ctz(bits);adj[j]&=~(1<<v);deg[j]--;}adj[v]&=~sub;deg[v]-=k;}if(!sub)break;}
}
int main(){inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-(P/i)*inv[P%i]%P;for(n=1;n<=MAXN;++n){adj.fill(0);deg.fill(0);total=connected_count=inconsistent_count=0;examples.clear(); if(n==1){weight=1;generate(0);}else for(int d=1;d<=min(3,n-1);++d){weight=1;for(int i=1;i<=d;i++)weight=weight*(n-i)/i;adj.fill(0);deg.fill(0);deg[0]=d;for(int j=1;j<=d;j++){adj[0]|=1<<j;adj[j]=1;deg[j]=1;}generate(1);}cout<<"n="<<n<<" connected="<<connected_count<<" inconsistent="<<inconsistent_count<<" classes="<<examples.size()<<endl;for(auto [c,m]:examples){cout<<"  labelled="<<m<<" edges=";int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if((c>>b)&1)cout<<i<<j<<",";cout<<endl;}}}
