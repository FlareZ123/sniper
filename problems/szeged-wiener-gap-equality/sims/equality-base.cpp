// Standalone exact base computation for Zhang-Li Problem 7.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
struct Graph {int n; array<unsigned,10> A{}; Graph(int k):n(k){}; void edge(int i,int j){A[i]|=1u<<j; A[j]|=1u<<i;}};
Graph decode(int n,U x){Graph G(n);for(int j=1;j<n;j++)for(int i=0;i<j;i++,x>>=1)if(x&1)G.edge(i,j);return G;}
U encode(const Graph &G,const vector<int>&p){U key=0;int b=0;for(int j=1;j<G.n;j++)for(int i=0;i<j;i++,b++)if(G.A[p[i]]>>p[j]&1u)key|=U(1)<<b;return key;}
// Canonical coloring by degrees and iterated counts to color classes.
U canon(const Graph&G){int n=G.n;vector<int> c(n),v(n);iota(v.begin(),v.end(),0);for(int i=0;i<n;i++)c[i]=__builtin_popcount(G.A[i]);
 for(;;){vector<vector<int>> s(n,vector<int>(n+1));for(int i=0;i<n;i++){s[i][0]=c[i];for(int j=0;j<n;j++)if(G.A[i]>>j&1u)s[i][1+c[j]]++;}sort(v.begin(),v.end(),[&](int a,int b){return s[a]<s[b];});vector<int>d(n);int k=0;for(int i=0;i<n;i++){if(i&&s[v[i]]!=s[v[i-1]])k++;d[v[i]]=k;}if(d==c)break;c=d;}
 sort(v.begin(),v.end(),[&](int a,int b){return c[a]!=c[b]?c[a]<c[b]:a<b;});vector<pair<int,int>> cells;for(int i=0,j;i<n;i=j){for(j=i+1;j<n&&c[v[i]]==c[v[j]];j++);cells.push_back({i,j});}U best=~U(0);auto visit=[&](auto&&self,int k)->void{if(k==(int)cells.size()){best=min(best,encode(G,v));return;}auto [a,b]=cells[k];do self(self,k+1);while(next_permutation(v.begin()+a,v.begin()+b));};visit(visit,0);return best;}
Graph add(const Graph&G,unsigned mask){Graph H=G;int u=H.n++;for(int i=0;i<u;i++)if(mask>>i&1u)H.edge(i,u);return H;}
bool connected_after(const Graph&G,int omit){unsigned full=(1u<<G.n)-1u;if(omit>=0)full^=1u<<omit;unsigned seen=full&-full,front=seen;while(front){unsigned nxt=0;for(unsigned f=front;f;f&=f-1)nxt|=G.A[__builtin_ctz(f)];front=nxt&full&~seen;seen|=front;}return seen==full;}
bool biconn(const Graph&G){for(int i=0;i<G.n;i++)if(__builtin_popcount(G.A[i])<2)return false;for(int i=0;i<G.n;i++)if(!connected_after(G,i))return false;return true;}
int eta(const Graph&G){int n=G.n;int D[10][10]{};int W=0,sz=0;unsigned full=(1u<<n)-1;for(int x=0;x<n;x++){unsigned seen=1u<<x,front=seen;int d=0;while(seen!=full){unsigned nxt=0;for(unsigned f=front;f;f&=f-1)nxt|=G.A[__builtin_ctz(f)];front=nxt&~seen;assert(front);seen|=front;d++;for(unsigned f=front;f;f&=f-1)D[x][__builtin_ctz(f)]=d;W+=d*__builtin_popcount(front);}}assert(!(W&1));for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(G.A[j]>>i&1u){int a=0,b=0;for(int x=0;x<n;x++){a+=D[x][i]<D[x][j];b+=D[x][i]>D[x][j];}sz+=a*b;}return sz-W/2;}
string graph6(const Graph&G){string s(1,char(63+G.n));int k=0,w=0;for(int j=1;j<G.n;j++)for(int i=0;i<j;i++){w=2*w+((G.A[i]>>j)&1u);if(++k==6){s+=char(w+63);k=w=0;}}if(k)s+=char((w<<(6-k))+63);return s;}
bool dominated_extension(const Graph&G,unsigned mask){if(__builtin_popcount(mask)<2)return false;for(unsigned f=mask;f;f&=f-1){int v=__builtin_ctz(f);if((mask&~(G.A[v]|(1u<<v)))==0)return true;}return false;}
int main(){set<U> prev{0};for(int n=2;n<=8;n++){set<U> next;for(U x:prev){auto G=decode(n-1,x);for(unsigned m=0;m<(1u<<(n-1));m++)next.insert(canon(add(G,m)));}prev.swap(next);cout<<"unlabeled "<<n<<" "<<prev.size()<<endl;}
 set<U> H9;uint64_t candidates=0,bic=0,small=0;map<int,int> histogram;for(U x:prev){Graph G=decode(8,x);for(unsigned m=0;m<256;m++){candidates++;auto H=add(G,m);if(!biconn(H))continue;bic++;if(eta(H)>18)continue;small++;H9.insert(canon(H));}}for(U x:H9)histogram[eta(decode(9,x))]++;cout<<"n9 candidates "<<candidates<<" biconnected "<<bic<<" eta<=18 "<<small<<" distinct "<<H9.size()<<endl;for(auto [e,k]:histogram)cout<<"eta9 "<<e<<" "<<k<<endl;
 set<U> eq;uint64_t tested=0,hit=0;for(U x:H9){Graph G=decode(9,x);for(unsigned m=0;m<512;m++)if(dominated_extension(G,m)){tested++;auto H=add(G,m);if(eta(H)==20){hit++;eq.insert(canon(H));}}}cout<<"n10 extensions "<<tested<<" hits "<<hit<<" distinct "<<eq.size()<<endl;for(U x:eq){auto G=decode(10,x);cout<<"eq10 "<<graph6(G)<<" key "<<x<<" edges "<<accumulate(G.A.begin(),G.A.end(),0,[](int s,unsigned m){return s+__builtin_popcount(m);})/2<<endl;}
}
