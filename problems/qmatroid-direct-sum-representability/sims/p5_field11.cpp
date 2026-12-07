// Literal field specialization sieve, independent from the polynomial partner DFS.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
constexpr int Q=177147, BITS=11, LM=(1<<BITS)-1, M=1<<(2*BITS);
int p3[15];
int digs[Q][11], packed[Q], neg[Q], degree[Q];
vector<int> monic[12], irreduc[12];
inline int addpack(int a,int b){int a1=a&LM,a2=a>>BITS,b1=b&LM,b2=b>>BITS;int a0=~(a1|a2),b0=~(b1|b2);int c1=(a1&b0)|(a0&b1)|(a2&b2),c2=(a2&b0)|(a0&b2)|(a1&b1);return c1|(c2<<BITS);}
inline int negpack(int a){return ((a&LM)<<BITS)|(a>>BITS);}
inline int normpack(int a){return (a&LM)>(a>>BITS)?a:negpack(a);}
int mul(int a,int b){int c[14]={};for(int i=0;i<=degree[a];i++)for(int j=0;j<=degree[b];j++)c[i+j]+=digs[a][i]*digs[b][j];int x=0;for(int i=0;i<14;i++)x+=(c[i]%3)*p3[i];return x;}
int rem(int a,int b){int d[12]={};int x=a,da=-1;while(x){d[++da]=x%3;x/=3;}int db=degree[b];assert(digs[b][db]==1);for(int i=da;i>=db;i--){int z=d[i];if(!z)continue;for(int j=0;j<=db;j++)d[i-db+j]=(d[i-db+j]+6-z*digs[b][j])%3;}int r=0;for(int i=0;i<db;i++)r+=d[i]*p3[i];return r;}
struct Mod {int f;array<int,27> r;};
vector<Mod> mods;
void setup(){p3[0]=1;for(int i=1;i<15;i++)p3[i]=p3[i-1]*3;
 for(int x=0;x<Q;x++){int z=x,d=-1,a1=0,a2=0,n=0;for(int i=0;i<11;i++){int c=z%3;z/=3;digs[x][i]=c;if(c){d=i;n+=(3-c)*p3[i];if(c==1)a1|=1<<i;else a2|=1<<i;}}degree[x]=d;packed[x]=a1|(a2<<BITS);neg[x]=n;if(x&&digs[x][d]==1)monic[d].push_back(x);}
 vector<int> small;
 for(int n=1;n<=5;n++)for(int f:monic[n]){bool good=true;for(int g:small)if(degree[g]*2<=n&&rem(f,g)==0){good=false;break;}if(good){irreduc[n].push_back(f);small.push_back(f);}}
 assert(small.size()==80);
 for(int low=0;low<Q;low++){
   int f=Q+low;bool good=true;for(int g:small)if(rem(f,g)==0){good=false;break;}if(!good)continue;
   Mod m;m.f=f;int r[3];r[0]=packed[neg[low]];
   auto shift=[&](int a){int top1=((a&LM)>>(BITS-1))&1,top2=(a>>(2*BITS-1))&1;int t=(((a&LM)<<1)&LM)|((((a>>BITS)<<1)&LM)<<BITS);if(top1)t=addpack(t,r[0]);if(top2)t=addpack(t,negpack(r[0]));return t;};
   r[1]=shift(r[0]);r[2]=shift(r[1]);
   for(int hi=0;hi<27;hi++){int z=hi,v=0;for(int i=0;i<3;i++){int c=z%3;z/=3;if(c)v=addpack(v,c==1?r[i]:negpack(r[i]));}m.r[hi]=v;}
   mods.push_back(m);
 }
 assert(mods.size()==16104);
}
vector<int> points(const array<int,5>&r){vector<int>v{0},pts;for(int x:r){int t=v.size();for(int i=0;i<t;i++){int a=v[i],s=0,w=0;for(int j=0;j<11;j++){s+=((digs[a][j]+digs[x][j])%3)*p3[j];w+=((digs[a][j]+2*digs[x][j])%3)*p3[j];}pts.push_back(s);v.push_back(s);v.push_back(w);}}assert(pts.size()==121);return pts;}
vector<uint32_t> seen(M);vector<uint8_t> lowset(M);
uint32_t stamp=0;
uint64_t cases=0,visits=0,maxvisit=0,fieldgood=0;
void check(int l,const array<int,5>&r){
 vector<int>A;for(int d=0;d<=5;d++)for(int x:monic[d]){int z=0;for(int j=0;j<6;j++)z+=digs[l][j]*digs[x][j];if(z%3==0)A.push_back(x);}assert(A.size()==121);
 vector<int>B=points(r),P;P.reserve(14641);for(int a:A)for(int b:B)P.push_back(mul(a,b));sort(P.begin(),P.end());assert(P.size()==14641&&adjacent_find(P.begin(),P.end())==P.end());
 fill(lowset.begin(),lowset.end(),0);
 vector<pair<int,int>> hi;
 for(int p:P){if(p<Q){int a=packed[p];assert(normpack(a)==a);lowset[a]=1;}else{hi.emplace_back(packed[p%Q],p/Q);}}
 // Higher-degree residues only. Every low-low pair is already distinct and remains so.
 for(const auto&m:mods){cases++;stamp++;assert(stamp);uint64_t k=0;bool good=true;for(auto [lo,h]:hi){k++;int a=normpack(addpack(lo,m.r[h]));assert(a);if(lowset[a]||seen[a]==stamp){good=false;break;}seen[a]=stamp;}
 visits+=k;maxvisit=max(maxvisit,k);
 if(good){fieldgood++;cout<<"WITNESS l="<<l<<" f="<<m.f<<" B=";for(int x:r)cout<<x<<' ';cout<<endl;}
 }
}
int main(int argc,char**argv){setup();vector<int>ls={1,3,9,10,11,30,31,33,36,37,38,82,83,85,86,91,92,95,100,104,247,254,277};if(argc>1)ls={atoi(argv[1])};for(int l:ls){auto st=chrono::steady_clock::now();cases=visits=maxvisit=fieldgood=0;ifstream in("p5_solutions_"+to_string(l)+".txt");assert(in);array<int,5> r;int rows=0;while(in>>r[0]>>r[1]>>r[2]>>r[3]>>r[4]){rows++;check(l,r);}cout<<"l="<<l<<" rows="<<rows<<" cases="<<cases<<" visits="<<visits<<" maxvisit="<<maxvisit<<" survivors="<<fieldgood<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;}}
