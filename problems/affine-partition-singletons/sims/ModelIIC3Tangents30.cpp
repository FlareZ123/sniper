// Exact GF(16) order-three multiplier obstruction for the model-II hole set.
// g++ -O3 -std=c++20 ModelIIC3Tangents30.cpp -o c3 && ./c3
// Optional half-open case-index interval [lo,hi) permits parallel replay.
// No search cutoff. All masks encode z=8+i, i=0,...,7.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int M[16][16],sq[16],inv[16],T[16],sh[256][16];
vector<int> G, reps, masks;
struct Opt {int A,B,D;};
vector<Opt> opts;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&16)a^=19;}return c;}
void init(){
 for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);
 for(int a=0;a<16;a++)sq[a]=M[a][a];
 for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(M[a][b]==1)inv[a]=b;
 for(int a=0;a<16;a++){int x=a;for(int j=0;j<4;j++){T[a]^=x;x=sq[x];}if(a&&M[a][sq[a]]==1)G.push_back(a);}
 assert((G==vector<int>{1,6,7}));
 for(int x=0;x<16;x++)assert(T[x]==(x>=8));
 for(int x=1;x<16;x++)assert(M[x][inv[x]]==1);
 for(int x=1;x<16;x++){int r=16;for(int a:G)r=min(r,M[a][x]);if(r==x)reps.push_back(x);}
 for(int d=0;d<256;d++)for(int z=0;z<8;z++)for(int i=0;i<8;i++)if(d>>i&1)sh[d][z]|=1<<(i^z);
 bool seen[256]={};
 for(int d=1;d<255;d++)if(!seen[d]){masks.push_back(d);int e=d;for(int h=0;h<4;h++){for(int z=0;z<8;z++)seen[sh[e][z]]=1;int f=0;for(int x=8;x<16;x++)if(e>>(x-8)&1)f|=1<<(sq[x]-8);e=f;}}
 assert(reps.size()==5 && masks.size()==20);
}
bool allowed(int d0,Opt o){
 if(!T[o.A]&&sh[o.D][o.A]!=d0)return false;
 if(!T[o.B]&&sh[d0][o.B]!=o.D)return false;
 for(int g:G)if(g!=1){int z=M[o.A^o.B][g^1];if(!T[z]&&sh[o.D][z]!=o.D)return false;}
 return true;
}
bool comp1(Opt a,Opt b,int r){
 for(int g:G){int u=M[g][r];int z=M[a.A][u^1]^M[b.B][sq[inv[u]]^1];if(!T[z]&&sh[a.D][z]!=b.D)return false;}
 return true;
}
bool compatible(Opt a,Opt b,int r){return comp1(a,b,r)&&comp1(b,a,inv[r]);}
vector<U> ed[5][5];
int nw,n;
// Each mixed base-line orbit is represented by (a,b), a one of the five
// nonzero multiplier coset representatives, Tr(b/a^2)=1. Its possible
// spatial slopes c are nonzero: a horizontal block off the axes is impossible.
struct Mixed {int a,b,c,e;};
using Bits=array<U,4>;
struct Bundle {int a,b;vector<Mixed> rows;};
vector<Bundle> bundles;
vector<array<Bits,40>> fit[5];
U leaves=0,nodes[6]={},survivors=0,first_fail[40]={};
int choice[5];
int emask(int z){return T[z] ? 1<<(z-8) : 0;}
void prepare_mixed(int d0){
 bundles.clear();
 for(int a:reps)for(int b=0;b<16;b++)if(T[M[b][sq[inv[a]]]]){
  Bundle B{a,b,{}};
  for(int c=1;c<16;c++)for(int e=0;e<16;e++){
   if(emask(e)&(255^d0))continue; // at x=0, y=b
   if(emask(M[c][M[b][inv[a]]]^e)&d0)continue; // at y=0
   B.rows.push_back({a,b,c,e});
  }
  bundles.push_back(B);
 }
 assert(bundles.size()==40);
 for(int i=0;i<5;i++){
  fit[i].assign(n,{});
  for(int b=0;b<40;b++)for(int j=0;j<(int)bundles[b].rows.size();j++){
   Mixed l=bundles[b].rows[j];int forb[16]={},req[16]={};
   for(int g:G){int t=M[g][reps[i]];int x=M[sq[t]^l.b][inv[l.a]];int y=M[l.a][t]^l.b;
    int zx=M[l.c][x]^l.e,zy=M[l.c][t]^l.e;
    for(int v=1;v<16;v++){
     forb[v]|=emask(zx^M[M[v][inv[t]]][x^t]);
     req[v]|=emask(zy^M[M[v][sq[inv[t]]]][y^sq[t]]);
    }
   }
   for(int u=0;u<n;u++){Opt o=opts[u];if(!(forb[o.A]&o.D)&&!(req[o.B]&(255^o.D)))fit[i][u][b][j/64]|=U(1)<<(j%64);}
  }
 }
}
void test_leaf(){
 for(int b=0;b<40;b++){
  U sum=0;for(int k=0;k<4;k++)sum|=fit[0][choice[0]][b][k]&fit[1][choice[1]][b][k]&fit[2][choice[2]][b][k]&fit[3][choice[3]][b][k]&fit[4][choice[4]][b][k];
  if(!sum){++first_fail[b];return;}
 }
 ++survivors;
 if(survivors<=10){cerr<<"mixed local survivor ";for(int i:choice)cerr<<opts[i].A<<","<<opts[i].B<<","<<opts[i].D<<" ";cerr<<endl;}
}
void dfs(int k,const array<vector<U>,5>&dom){
 nodes[k]++;
 if(k==5){++leaves;test_leaf();return;}
 int i=k; // fixed orbit order
 for(int w=0;w<nw;w++){U v=dom[i][w];while(v){int j=w*64+countr_zero(v);v&=v-1;choice[i]=j;
  array<vector<U>,5> next;bool ok=true;
  for(int l=k+1;l<5;l++){next[l].resize(nw);U sum=0;const U* p=ed[i][l].data()+size_t(j)*nw;for(int t=0;t<nw;t++){next[l][t]=dom[l][t]&p[t];sum|=next[l][t];}if(!sum){ok=false;break;}}
  if(ok)dfs(k+1,next);
 }}
}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):20;
 assert(0<=lo && lo<=hi && hi<=20);
 const U expected[20]={200,1420,1840,1400,278524,1420,1400,273744,1400,273744,1400,290254,1400,1420,278924,273744,1400,1840,1420,200};
 U total=0;
 for(int z=lo;z<hi;z++){int d0=masks[z];opts.clear();for(int D=1;D<255;D++)if(popcount(unsigned(D))==popcount(unsigned(d0)))for(int a=1;a<16;a++)for(int b=1;b<16;b++){Opt o{a,b,D};if(allowed(d0,o))opts.push_back(o);}
  n=opts.size();nw=(n+63)/64;cout<<"case "<<z<<" D0 "<<d0<<" options "<<n<<flush;
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){ed[i][j].assign(size_t(n)*nw,0);int r=M[reps[j]][inv[reps[i]]];for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(compatible(opts[a],opts[b],r))ed[i][j][size_t(a)*nw+b/64]|=U(1)<<(b%64);}
  prepare_mixed(d0);cout<<" built"<<flush;leaves=survivors=0;fill(first_fail,first_fail+40,0);fill(nodes,nodes+6,0);array<vector<U>,5>d;for(auto&v:d){v.assign(nw,~U(0));if(n%64)v.back()=(U(1)<<(n%64))-1;}
  dfs(0,d);cout<<" pure leaves "<<leaves<<" mixed-local survivors "<<survivors<<" nodes ";for(U x:nodes)cout<<x<<",";cout<<" first-empty ";for(int b=0;b<40;b++)if(first_fail[b])cout<<b<<":"<<first_fail[b]<<",";cout<<endl;
  assert(leaves==expected[z] && survivors==0);total+=leaves;
 }
 if(lo==0&&hi==20)assert(total==1687094);
 cout<<"PASS cases "<<lo<<".."<<hi<<" pure leaves "<<total<<" no mixed-local survivors\n";
}
