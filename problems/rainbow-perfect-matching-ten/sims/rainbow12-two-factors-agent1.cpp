#include <array>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <chrono>
#include <vector>
#include <map>
using namespace std;
constexpr int N=12,C=9,A=(1<<C)-1,V=(1<<N)-1;
using U=uint16_t;
struct State{
 U dom[N][N]{}; U cov[N]{}; U adj[N]{}; int8_t col[N][N]{};
 State(){for(int a=0;a<N;a++)for(int b=0;b<N;b++){dom[a][b]=a==b?0:A;col[a][b]=-1;}}
};
uint64_t nodes=0,leaves=0,nhall=0,nunit=0,nprune=0;
inline int bit(int x){return __builtin_ctz((unsigned)x);}
inline int pop(int x){return __builtin_popcount((unsigned)x);}
void forbid(State& s,int rem,int frees,int used){
 if(!rem){if(pop(frees)==2){int a=bit(frees),b=bit(frees^(1<<a));s.dom[a][b]&=used;s.dom[b][a]=s.dom[a][b];}return;}
 int a=bit(rem);rem^=1<<a;
 if(pop(frees)<2)forbid(s,rem,frees|(1<<a),used);
 int z=rem&s.adj[a];while(z){int b=bit(z);z^=1<<b;int c=1<<s.col[a][b];if(!(used&c))forbid(s,rem^(1<<b),frees,used|c);}
}
bool add(State& s,int a,int b,int c){int cb=1<<c;if(!(s.dom[a][b]&cb))return false;s.dom[a][b]=s.dom[b][a]=0;s.col[a][b]=s.col[b][a]=c;s.adj[a]|=1<<b;s.adj[b]|=1<<a;s.cov[a]|=cb;s.cov[b]|=cb;forbid(s,V^(1<<a)^(1<<b),0,cb);return true;}
bool matchc(int c,const int* opts,int* owner,int& seen){int z=opts[c]&~seen;while(z){int b=bit(z);z^=1<<b;if(seen>>b&1)continue;seen|=1<<b;if(owner[b]<0||matchc(owner[b],opts,owner,seen)){owner[b]=c;return true;}}return false;}
// Filter edge-color domains by support in each vertex's system of distinct representatives.
bool propagate(State& s){bool changed=true;while(changed){changed=false;
 for(int a=0;a<N;a++){
  int need=A^s.cov[a];if(!need)continue;int opts[C]={},slots=0;for(int b=0;b<N;b++){int m=s.dom[a][b];if(!m)continue;slots|=1<<b;for(int z=m&need;z;z&=z-1)opts[bit(z)]|=1<<b;}
  if(pop(slots)<pop(need))return false;
  int order[C],k=0;for(int z=need;z;z&=z-1){int c=bit(z);if(!opts[c])return false;order[k++]=c;}sort(order,order+k,[&](int a,int b){return pop(opts[a])<pop(opts[b]);});
  int owner[N];fill(owner,owner+N,-1);for(int i=0;i<k;i++){int seen=0;if(!matchc(order[i],opts,owner,seen))return false;}
  int loc[C];fill(loc,loc+C,-1);int reach[N],free=0;for(int b=0;b<N;b++){reach[b]=1<<b;if(owner[b]>=0){loc[owner[b]]=b;reach[b]|=opts[owner[b]];}else if(slots>>b&1)free|=1<<b;}
  for(int j=0;j<N;j++)for(int b=0;b<N;b++)if(reach[b]>>j&1)reach[b]|=reach[j];
  for(int b=0;b<N;b++)if(s.dom[a][b]){int m=s.dom[a][b];if(!(reach[b]&free)){m&=need;for(int z=m;z;z&=z-1){int c=bit(z);if(!(reach[b]>>loc[c]&1))m^=1<<c;}}
   // An edge with color already present at both endpoints is never necessary.
   m&=~(s.cov[a]&s.cov[b]);if(m!=s.dom[a][b]){changed=true;s.dom[a][b]=s.dom[b][a]=m;}
  }
 }
}return true;}
void show(const State&s){cerr<<"COUNTEREXAMPLE\n";for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(s.col[a][b]>=0)cerr<<a<<" "<<b<<" "<<(int)s.col[a][b]<<"\n";}
bool solve(State s){nodes++;while(true){if(!propagate(s)){nhall++;return false;}int bestn=N+1,ba=-1,bc=-1,bz=0;for(int a=0;a<N;a++)for(int m=A^s.cov[a];m;m&=m-1){int c=bit(m),z=0;for(int b=0;b<N;b++)if(s.dom[a][b]>>c&1)z|=1<<b;int n=pop(z);if(!n){nprune++;return false;}if(n<bestn){bestn=n;ba=a;bc=c;bz=z;}}
 if(ba<0){leaves++;show(s);return true;}if(bestn==1){nunit++;bool ok=add(s,ba,bit(bz),bc);assert(ok);continue;}
 // Prefer partners already needing this color; either choice is valid.
 int z1=0,z2=0;for(int z=bz;z;z&=z-1){int b=bit(z);if(s.cov[b]>>bc&1)z2|=1<<b;else z1|=1<<b;}
 for(int z:{z1,z2})while(z){int b=bit(z);z^=1<<b;State t=s;bool ok=add(t,ba,b,bc);assert(ok);if(solve(t))return true;}
 return false;
}}
using Mask=__uint128_t;
const int X=10,Y=11, ALL=(1<<12)-1;
int edgeid[N][N];
struct PM{array<int,N> mate; Mask mask;};
vector<PM> P;
void gen(int rem,PM m){if(!rem){P.push_back(m);return;}int a=__builtin_ctz((unsigned)rem);rem^=1<<a;for(int b=a+1;b<N;b++)if((rem>>b&1)&&((a^1)!=b)){PM z=m;z.mate[a]=b;z.mate[b]=a;z.mask|=Mask(1)<<edgeid[a][b];gen(rem^(1<<b),z);}}

vector<array<int,N>> grp;
void group(){array<int,5> p={0,1,2,3,4};do{for(int f=0;f<64;f++){array<int,N> g;for(int i=0;i<6;i++)for(int j=0;j<2;j++)g[2*i+j]=2*(i==5?5:p[i])+(j^(f>>i&1));grp.push_back(g);}}while(next_permutation(p.begin(),p.end()));}
Mask permute(PM const&m,array<int,N>const&g){Mask z=0;for(int i=0;i<N;i++)if(i<m.mate[i])z|=Mask(1)<<edgeid[g[i]][g[m.mate[i]]];return z;}

uint64_t seeds=0,pass=0,test2=0,pass2=0,test3=0,pass3=0;
int K; int low=0,high=1000000;
bool seed(State s,int i,int c){for(int a=0;a<N;a++){int b=P[i].mate[a];if(a<b&&!add(s,a,b,c))return false;}return true;}
bool factor(State&s,int i,int c){for(int a=0;a<N;a++){int b=P[i].mate[a];if(a<b&&!add(s,a,b,c))return false;}return true;}
bool trial(State s){seeds++;if(!propagate(s))return false;pass++;if(solve(s))return true;if(seeds%10000==0)cerr<<"seeds="<<seeds<<" pass="<<pass<<" nodes="<<nodes<<"\n";return false;}
int main(int argc,char**argv){K=argc>1?atoi(argv[1]):3;int only=argc>2?atoi(argv[2]):-1;low=argc>3?atoi(argv[3]):0;high=argc>4?atoi(argv[4]):1000000;int j=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)edgeid[a][b]=edgeid[b][a]=j++;gen(ALL,PM{});group();map<Mask,int> ix;for(int i=0;i<(int)P.size();i++)ix[P[i].mask]=i;vector<int> orb(P.size(),-1);vector<vector<int>> stabs(P.size());for(int i=0;i<(int)P.size();i++)if(orb[i]<0){for(int g=0;g<(int)grp.size();g++){auto z=permute(P[i],grp[g]);orb[ix.at(z)]=i;if(z==P[i].mask)stabs[i].push_back(g);}}for(int i=0;i<(int)P.size();i++)if(orb[i]==i&&(only<0||only==i)){State s;for(int c=0;c<5;c++)assert(add(s,2*c,2*c+1,c));if(!factor(s,i,5)||!propagate(s))continue;cerr<<"first="<<i<<"\n";if(K==1){if(trial(s))return 1;continue;}vector<int> orb2(P.size(),-1);for(int j=0;j<(int)P.size();j++)if(orb[j]>=i&&!(P[j].mask&P[i].mask)&&orb2[j]<0){for(int g:stabs[i])orb2[ix.at(permute(P[j],grp[g]))]=j;}int rank=0;for(int j=0;j<(int)P.size();j++)if(orb2[j]==j){int idx=rank++;if(idx<low||idx>=high)continue;test2++;State t=s;if(!factor(t,j,6)||!propagate(t))continue;pass2++;if(K==2){if(trial(t))return 1;continue;}Mask m=P[i].mask|P[j].mask;for(int k=0;k<(int)P.size();k++)if(orb2[k]>=j&&!(P[k].mask&m)){test3++;State u=t;if(!factor(u,k,7)||!propagate(u))continue;pass3++;if(trial(u))return 1;}}}
cout<<"K="<<K<<" first="<<only<<" low="<<low<<" high="<<high<<" test2="<<test2<<" pass2="<<pass2<<" test3="<<test3<<" pass3="<<pass3<<" seeds="<<seeds<<" pass="<<pass<<" nodes="<<nodes<<" hall="<<nhall<<" unit="<<nunit<<" leaves="<<leaves<<" result=0\n";}
