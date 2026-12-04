// Exact author-side test of the all-subset rank-defect theorem for PG(2,3).
// Also computes the Fano indicated-domination value directly by minimax.
// g++ -O3 -march=native -std=c++17 rank_defect_exhaustive_agent25.cpp -o check
// ./check
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr uint32_t MOD=1000000007;
constexpr int MAXD=14, MAXN=26;
int q,v,n,D; vector<array<int,3>> pts; array<Mask,MAXN>N;
int low(Mask x){return __builtin_ctz(x);} int count(Mask x){return __builtin_popcount(x);}
Mask bit(int i){return Mask(1)<<i;}
void plane(int order){q=order;pts.clear();for(int x=0;x<q;x++)for(int y=0;y<q;y++)for(int z=0;z<q;z++)if((x?x:y?y:z)==1)pts.push_back({x,y,z});v=pts.size();n=2*v;D=v+1;assert(D<=MAXD&&n<=MAXN);for(int i=0;i<n;i++)N[i]=bit(i);for(int i=0;i<v;i++)for(int j=0;j<v;j++){int s=0;for(int k=0;k<3;k++)s+=pts[i][k]*pts[j][k];if(s%q==0){N[i]|=bit(v+j);N[v+j]|=bit(i);}}for(int i=0;i<n;i++)assert(count(N[i])==q+2);}
// All real ranks equal these modular ranks: a nonzero minor of the 0/1
// coordinate representation, size <=14, has |det| <=14^7 < MOD (Hadamard).
using Vec=array<uint32_t,MAXD>;
array<Vec,MAXN> cols;
array<Vec,MAXD> basis;
vector<uint8_t> ranks;
int extend(Vec x){for(int i=0;i<D;i++)if(x[i]){if(!basis[i][i]){basis[i]=x;return i;}uint64_t a=basis[i][i],b=x[i];for(int j=i+1;j<D;j++)x[j]=(a*x[j]+uint64_t(MOD-b)*basis[i][j])%MOD;x[i]=0;}return -1;}
void allranks(int next,Mask m,int r){ranks[m]=r;if(r==D){ // every superset has full rank; fill this branch without elimination
 Mask rem=((bit(n)-1)^ (bit(next)-1));for(Mask s=rem;s;s=(s-1)&rem)ranks[m|s]=r;return;
 }for(int i=next;i<n;i++){int p=extend(cols[i]);allranks(i+1,m|bit(i),r+(p>=0));if(p>=0)basis[p].fill(0);}}
void initranks(){for(auto&c:cols)c.fill(0);for(auto&b:basis)b.fill(0);for(int i=0;i<v;i++)cols[i][i]=1;for(int j=0;j<v;j++){cols[v+j][v]=1;for(int i=0;i<v;i++)if(N[v+j]&bit(i))cols[v+j][i]=1;}ranks.assign(bit(n),0);allranks(0,0,0);assert(ranks.back()==D);}
vector<Mask> mincircuits(){vector<Mask>C;Mask pmask=bit(v)-1,lmask=(bit(n)-1)^pmask;for(int a=0;a<v;a++)for(int b=a+1;b<v;b++){C.push_back(bit(v+a)|bit(v+b)|((N[v+a]^N[v+b])&pmask));C.push_back(bit(a)|bit(b)|((N[a]^N[b])&lmask));}for(Mask c:C)assert(count(c)==2*q+2&&ranks[c]==2*q+1);return C;}
bool allsingleton(Mask u){Mask s=0;for(int j=0;j<n;j++){Mask w=u&N[j];if(w&&!(w&(w-1)))s|=w;}return s==u;}
void fano(){plane(2);vector<uint8_t>game(bit(n));for(Mask u=1;u<bit(n);u++){int best=n;for(Mask a=u;a;a&=a-1){int i=low(a),worst=0;for(Mask b=N[i];b;b&=b-1){int j=low(b);worst=max(worst,int(game[u&~N[j]]));}best=min(best,1+worst);}game[u]=best;}assert(game.back()==8);cout<<"Fano exact minimax: "<<game.size()<<" states, value "<<int(game.back())<<" PASS\n";}
void allq3(){plane(3);initranks();cerr<<"rank table ready\n";vector<uint8_t> ismin(bit(n)),save(bit(n));for(Mask c:mincircuits())ismin[c]=1;uint64_t dep=0,ind=0,depbad=0,indbad=1,minimum=0,trans=0;for(Mask u=1;u<bit(n);u++){int r=ranks[u],d=count(u)-r;assert(d>=0);Mask bad=0;for(int j=0;j<n;j++){Mask w=u&N[j];if(!w)continue;Mask z=u^w;assert(ranks[z]<r);trans++;if(ranks[z]==r-1&&!save[z])bad|=w;if(bad==u)break;}bool actual=bad!=u;bool expected=d? !ismin[u]: !allsingleton(u);if(actual!=expected){cerr<<"FAIL u="<<u<<" rank="<<r<<" defect="<<d<<" actual="<<actual<<" expected="<<expected<<'\n';exit(1);}save[u]=actual;if(d){dep++;depbad+=!actual;minimum+=ismin[u];}else{ind++;indbad+=!actual;}if((u&((1u<<22)-1))==0)cerr<<"states "<<u<<'\n';}assert(depbad==minimum);cout<<"PG(2,3) exact rank/save recurrence: "<<bit(n)<<" states; "<<dep<<" dependent, "<<depbad<<" dependent losing (all minimum circuits); "<<ind+1<<" independent, "<<indbad<<" independent losing including empty; "<<trans<<" checked reply transitions PASS\n";}
int main(){fano();allq3();}
