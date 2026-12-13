#include <array>
#include <vector>
#include <map>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <cassert>
#include <cstdint>
using namespace std;
using A=array<int,12>;using Pol=array<uint8_t,625>;
const int N=12,top=624;
int coords[625][4],degree[625],step[625][4],powers[6]={1,5,25,125,625,3125};
vector<int> mons[17];int good[28],ngood;
Pol L[15625],R[15625];
int ld[15625],rd[15625];
struct H {int key,deg;array<int,6> m;};vector<H> halves[14];
int delta[28][2];A y;int all=0,pass=0,tag,id;
void init(){for(int a=0;a<625;a++){for(int i=0,p=1;i<4;i++,p*=5){coords[a][i]=a/p%5;degree[a]+=coords[a][i];step[a][i]=coords[a][i]<4?a+p:-1;}mons[degree[a]].push_back(a);}
for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++)if((i/4==j/4&&j/4==k/4)||((i+4)^(j+4)^(k+4))==0){good[ngood]=(1<<i)|(1<<j)|(1<<k);for(int g:{i,j,k})delta[ngood][g/6]+=powers[g%6];ngood++;}assert(ngood==28);
for(int n=0;n<4096;n++){H h{};for(int g=0;g<6;g++){h.m[g]=(n>>(2*g))&3;h.key+=h.m[g]*powers[g];h.deg+=h.m[g];}if(h.deg<=13)halves[h.deg].push_back(h);}}
void build(int start,Pol* ps,int* ds){ps[0].fill(0);ps[0][0]=1;ds[0]=0;for(int n=1;n<15625;n++){int g=0;while(n/powers[g]%5==0)g++;int prev=n-powers[g],d=ds[prev];ds[n]=d+1;ps[n].fill(0);if(d>=16)continue;int v=y[start+g];for(int a:mons[d])if(ps[prev][a])for(int j=0;j<4;j++)if(coords[v][j]&&step[a][j]>=0){int b=step[a][j];ps[n][b]=(ps[n][b]+ps[prev][a]*coords[v][j])%5;}}}
int coeff(int a,int b,int g){int x=a+delta[g][0],z=b+delta[g][1],d=ld[x];assert(d+rd[z]==16);int s=0;for(int i:mons[d])s+=L[x][i]*R[z][top-i];return s%5;}
void run(){build(0,L,ld);build(6,R,rd);all=pass=0;for(int d=0;d<=13;d++)for(auto&a:halves[d])for(auto&b:halves[13-d]){all++;bool ok=true;for(int g=0;g<28;g++)if(coeff(a.key,b.key,g)!=3){ok=false;break;}if(!ok)continue;pass++;cout<<tag<<' '<<id;for(int m:a.m)cout<<' '<<m;for(int m:b.m)cout<<' '<<m;cout<<'\n';}assert(all==766272);}
int main(int argc,char**argv){init();assert(argc>=3);bool domains=string(argv[1])=="domains";assert(domains||string(argv[1])=="labels");for(tag=0;tag<argc-2;tag++){ifstream f(argv[tag+2]);assert(f);long long count=0,surv=0;id=0;while(f>>y[0]){for(int g=1;g<12;g++)f>>y[g];for(int v:y)assert(v>=0&&v<625);if(domains)for(int g=0;g<12;g++){int n,v;f>>n;assert(n>0&&n<=625);for(int k=0;k<n;k++)f>>v;}run();count+=all;surv+=pass;if(id%50==0)cerr<<tag<<' '<<id<<" pass "<<pass<<"\n";id++;}cerr<<"FILE "<<tag<<" cases "<<id<<" total "<<count<<" survivors "<<surv<<"\n";}}
