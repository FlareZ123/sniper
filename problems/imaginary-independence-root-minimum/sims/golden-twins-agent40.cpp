#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Z=boost::multiprecision::cpp_int; using R=array<Z,4>;
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R mul(R a,R b){Z c[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)c[i+j]+=a[i]*b[j];for(int i=6;i>=4;i--){c[i-2]-=3*c[i];c[i-4]-=c[i];}return {c[0],c[1],c[2],c[3]};}
constexpr int P=65521,X=4412;int bound=26,K;int inv[P];
struct Weight {int size,type,v;R exact;}; vector<Weight> w;vector<int> byres[P];int pick[7];
uint64_t partial=0,modpass=0,exactpass=0,graphs=0;uint64_t tally[8]={};int chosen[7]={};vector<int> cl[4];vector<int> cliques;int skeleton;
int edge[7][7];int prod[64];
void verify(int j){pick[K-1]=j;int n=0;for(int i=0;i<K;i++)n+=w[pick[i]].size;assert(n<=bound);modpass++;R total{};for(int S:cliques){R t{1,0,0,0};for(int i=0;i<K;i++)if(S>>i&1)t=mul(t,w[pick[i]].exact);total=add(total,t);}if(total==R{}){exactpass++;cout<<"WITNESS n="<<n<<" k="<<K<<" graph="<<skeleton<<" weights=";for(int i=0;i<K;i++)cout<<w[pick[i]].size<<":"<<w[pick[i]].type<<",";cout<<endl;}}
void last(int a,int b,int remain){partial++;if(!b){if(!a)for(int j=0;j<(int)w.size()&&w[j].size<=remain;j++)verify(j);return;}int target=int((int64_t)(a?P-a:0)*inv[b]%P);for(int j:byres[target])if(w[j].size<=remain)verify(j);}
// After fixing K-2 module weights, the clique polynomial is a+b*u+c*v+d*u*v.
void visit(int pos,int remaining){if(pos==K-2){int vals[4]={};for(int i=0;i<4;i++){uint64_t s=0;for(int m:cl[i])s+=prod[m];vals[i]=s%P;}for(int j=0;j<(int)w.size()&&w[j].size<remaining;j++){pick[pos]=j;int u=w[j].v;last((vals[0]+(int64_t)vals[1]*u)%P,(vals[2]+(int64_t)vals[3]*u)%P,remaining-w[j].size);}return;}int prev=1<<pos;for(int j=0;j<(int)w.size()&&w[j].size<=remaining-(K-pos-1);j++){pick[pos]=j;for(int m=0;m<prev;m++)prod[m+prev]=(int64_t)prod[m]*w[j].v%P;visit(pos+1,remaining-w[j].size);}}
void run(int s){skeleton=s;graphs++;tally[K]++;for(auto &a:cl)a.clear();cliques.clear();for(int m=0;m<(1<<K);m++){bool ok=true;for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if((m>>i&1)&&(m>>j&1)&&!(s>>edge[i][j]&1))ok=false;if(ok){cliques.push_back(m);if(K>=2)cl[m>>(K-2)].push_back(m&((1<<(K-2))-1));}}
if(K==1){for(int j=0;j<(int)w.size();j++)if((w[j].v+1)%P==0)verify(j);}else {prod[0]=1;visit(0,bound);}}
int main(int argc,char**argv){if(argc>1)bound=stoi(argv[1]);int maxk=argc>2?stoi(argv[2]):6;int mink=argc>3?stoi(argv[3]):1, lo=argc>4?stoi(argv[4]):0, hi=argc>5?stoi(argv[5]):10000000;assert(bound>=1&&bound<=1000&&mink>=1&&mink<=maxk&&maxk<=7&&lo>=0&&hi>=lo); for(int p=2;p*p<=P;p++) assert(P%p);assert(((int64_t)X*X%P*X%P*X+3LL*X*X+1)%P==0);inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-(int64_t)(P/i)*inv[P%i]%P;int pow=1;R y{1,0,0,0};for(int s=1;s<=bound;s++){pow=(int64_t)pow*(1+X)%P;y=mul(y,{1,1,0,0});R c=y;c[0]--;w.push_back({s,1,(pow+P-1)%P,c});if(s>1)w.push_back({s,0,(s*X)%P,{0,s,0,0}});}for(int j=0;j<(int)w.size();j++)byres[w[j].v].push_back(j);
for(K=mink;K<=maxk;K++){int E=0;for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)edge[i][j]=edge[j][i]=E++;vector<bool> seen(1<<E);int ordinal=0;uint64_t oldp=partial,oldm=modpass,olde=exactpass;for(int s=0;s<(1<<E);s++){if(seen[s])continue;vector<int> p(K);for(int i=0;i<K;i++)p[i]=i;do{int t=0;for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if(s>>edge[i][j]&1)t|=1<<edge[p[i]][p[j]];seen[t]=true;}while(next_permutation(p.begin(),p.end()));if(ordinal>=lo&&ordinal<hi)run(s);ordinal++;}cout<<"k="<<K<<" all_skeletons="<<ordinal<<" skeletons="<<tally[K]<<" partial="<<partial-oldp<<" modular="<<modpass-oldm<<" exact="<<exactpass-olde<<endl;}}
