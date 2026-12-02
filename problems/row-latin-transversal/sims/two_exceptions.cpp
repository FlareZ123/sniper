#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <numeric>
#include <omp.h>
using namespace std;
constexpr int MAXN=9;
int N=8,F;using P=array<uint8_t,MAXN>;vector<P> perms,invs;
int fact[MAXN+1],pop[1<<MAXN],lowbit[1<<MAXN];
int id(P const&p){int seen=0,x=0;for(int i=0;i<N;i++){x+=pop[((1<<p[i])-1)&~seen]*fact[N-1-i];seen|=1<<p[i];}return x;}
int cycode(P const&p){int seen=0,freq[MAXN+1]={};for(int i=0;i<N;i++)if(!(seen>>i&1)){int j=i,len=0;do{seen|=1<<j;j=p[j];len++;}while(j!=i);freq[len]++;}int code=0;for(int i=1;i<=N;i++)code=10*code+freq[i];return -code;}
P compose(P const&a,P const&b){P p{};for(int i=0;i<N;i++)p[i]=a[b[i]];return p;}
P conj(int p,int g){return compose(compose(perms[g],perms[p]),invs[g]);}
vector<pair<int,int>> tasks;
void init(){F=(1<<N)-1;fact[0]=1;for(int i=1;i<=N;i++)fact[i]=i*fact[i-1];for(int i=0;i<=F;i++){pop[i]=__builtin_popcount(i);if(i)lowbit[i]=__builtin_ctz(i);}
 P p{};iota(p.begin(),p.begin()+N,0);do{perms.push_back(p);}while(next_permutation(p.begin(),p.begin()+N));int M=perms.size();assert(M==fact[N]);
 vector<int> types,rep;
 for(int i=0;i<M;i++){P inv{};for(int j=0;j<N;j++)inv[perms[i][j]]=j;invs.push_back(inv);int code=cycode(perms[i]);if(find(types.begin(),types.end(),code)==types.end()){types.push_back(code);rep.push_back(i);}}
 for(int r:rep){vector<int> g;for(int i=0;i<M;i++)if(compose(perms[i],perms[r])==compose(perms[r],perms[i]))g.push_back(i);vector<char> seen(M);for(int p=0;p<M;p++)if(!seen[p]){tasks.emplace_back(r,p);for(int i:g)seen[id(conj(p,i))]=1;}}
}
int deficiency(int*E){int maxdef=0;for(int a=1;a<=F;a++){int inter=F;for(int b=a;b;b&=b-1)inter&=E[lowbit[b]];maxdef=max(maxdef,pop[a]+pop[inter]-N);}return maxdef;}
int solve(P const&B,P const&C){int E[9]={};int FB=0,FC=0;
 for(int i=0;i<N;i++){if(B[i]==i)FB|=1<<i;if(C[i]==i)FC|=1<<i;}
 for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(x!=y&&B[x]!=C[y]){
   int tail=(1<<x)|(1<<y),head=(1<<B[x])|(1<<C[y]),support=tail|head;
   for(int a=F^tail;a;a&=a-1){int c=a&-a,z=support|c;int eligible=pop[z]<=3?F:z;E[lowbit[c]]|=eligible&~head;}
 }
 int H=FB&FC;
 for(int c=0;c<N;c++)for(int s=0;s<N;s++)if(!(E[c]>>s&1)){
    bool allowed=false;
    if(pop[H]>=4)allowed=false;
    else if(pop[H]>=2)allowed=(H>>c&1)&&(H>>s&1);
    else if(pop[H]==1)allowed=(H>>c&1)||(H>>s&1);
    else allowed=(pop[FB]==3&&FC==0&&(FB>>c&1)&&(FB>>s&1))||(pop[FC]==3&&FB==0&&(FC>>c&1)&&(FC>>s&1));
    if(!allowed||c==s)return -1;
 }
 return deficiency(E);
}
int main(int argc,char**argv){if(argc>1)N=atoi(argv[1]);assert(N>=5&&N<=9);init();int minGood=N;long long fail=0,hist[10]={};
 #pragma omp parallel for schedule(dynamic,128) reduction(min:minGood) reduction(+:fail,hist[:10])
 for(size_t i=0;i<tasks.size();i++){auto [b,c]=tasks[i];int v=solve(perms[b],perms[c]);if(v<0){++fail;
   #pragma omp critical
   {cerr<<"classification failure: ";for(int j=0;j<N;j++)cerr<<int(perms[b][j]);cerr<<" ";for(int j=0;j<N;j++)cerr<<int(perms[c][j]);cerr<<"\n";}
 }else{minGood=min(minGood,v);++hist[v];}}
 cout<<"n="<<N<<" tasks="<<tasks.size()<<" fail="<<fail<<" min_good="<<minGood<<" hist=";for(int i=0;i<=N;i++)if(hist[i])cout<<i<<":"<<hist[i]<<",";cout<<"\n";return fail?1:0;}
