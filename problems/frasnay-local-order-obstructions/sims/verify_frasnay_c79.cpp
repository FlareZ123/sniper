#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using P = array<unsigned char,10>;

int M;
P id(){P p{}; for(int i=0;i<M;i++)p[i]=i;return p;}
P mul(const P&a,const P&b){P c{};for(int i=0;i<M;i++)c[i]=a[b[i]];return c;}
int parity(const P&p,int n){int e=0;for(int i=0;i<n;i++)for(int j=0;j<i;j++)e^=p[j]>p[i];return e;}
pair<int,int> swapPower(const P&p){int seen=0,u=-1,v=-1;for(int i=0;i<M;i++)if(!(seen>>i&1)){int j=i,len=0;do{seen|=1<<j; j=p[j];len++;}while(j!=i);if(len%2==0){if(len!=2||u>=0)return {-1,-1};u=i;v=p[i];}}return {u,v};}
// All conjugate transpositions of one known transposition form a graph.
// A connected graph generates S_m.
bool connectedClosure(const vector<P>&g,int u,int v){if(u<0)return false; bool seen[10][10]{}; pair<int,int> queue[45];int h=0,t=0; auto add=[&](int a,int b){if(a>b)swap(a,b);if(!seen[a][b]){seen[a][b]=true;queue[t++]={a,b};}};add(u,v);int par[10];iota(par,par+M,0);auto root=[&](int a){while(par[a]!=a)a=par[a];return a;};int c=M;while(h<t){auto[a,b]=queue[h++];int x=root(a),y=root(b);if(x!=y){par[x]=y;if(--c==1)return true;}for(const auto&p:g)add(p[a],p[b]);}return false;}
// A witness word of length at most three suffices on every frozen case.
bool full(const vector<P>&g,uint64_t &longwords){
    auto works=[&](const P&p){auto[u,v]=swapPower(p);return u>=0&&connectedClosure(g,u,v);};
    for(const auto&p:g)if(works(p))return true;
    for(const auto&p:g)for(const auto&q:g)if(works(mul(p,q)))return true;
    longwords++;
    for(const auto&p:g)for(const auto&q:g)for(const auto&r:g)if(works(mul(p,mul(q,r))))return true;
    return false;
}
vector<P> candidate(){
    const vector<vector<string>> literal={
      {"12","20","01"},
      {"123","320","130","021"},
      {"2143","0324","1430","0214","2301"},
      {"25413","24350","01453","05241","35120","23410"},
      {"613524","604352","401365","510462","231506","216304","135402"},
      {"2134657","5240673","1046573","4170526","6523107","2643701","5324170","2465103"},
      {"46852713","68057234","05187346","08254176","06182573","03678241","38201475","54301628","12307645"},
      {"573618924","645927803","049351786","460871952","296710835","267903418","972413085","384620519","361409257","807536241"}
    };
    vector<P>a(M+1);for(int i=0;i<=M;i++){assert((int)literal[M-2][i].size()==M);int seen=0;for(int j=0;j<M;j++){int x=literal[M-2][i][j]-'0';assert(0<=x&&x<=M&&x!=i&&!(seen>>x&1));seen|=1<<x;a[i][j]=x;}assert(parity(a[i],M)==(i&1));}return a;
}
uint64_t check(const vector<P>&a,uint64_t&fallback){int N=M+1;array<array<unsigned char,10>,11> inv{};for(int i=0;i<N;i++)for(int j=0;j<M;j++)inv[i][a[i][j]]=j;P theta{};iota(theta.begin(),theta.begin()+N,0);vector<P>g(N);uint64_t count=0;do{for(int i=0;i<N;i++){int j=0;for(int k=0;k<N;k++)if(theta[k]!=i)g[i][j++]=inv[i][theta[k]];}if(!full(g,fallback))return count;count++;}while(next_permutation(theta.begin(),theta.begin()+N));return count;}
int main(){for(M=2;M<=9;M++){uint64_t total=1;for(int i=2;i<=M+1;i++)total*=i;auto a=candidate();uint64_t longwords=0;auto n=check(a,longwords);if(n!=total){cerr<<"FAIL m="<<M<<" after "<<n<<" orders\n";return 1;}cout<<"m="<<M<<" global_orders="<<n<<" length3="<<longwords<<" PASS"<<endl;}}
