// Exhaustive rank-four distinguished-centre maximal-star exclusion, Agent44.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=uint32_t;using M=uint16_t;
const M I=0x8421;
uint8_t mv[65536][16],rk[65536],normal[65536][16];M inv[65536];uint16_t outside[65536];vector<M> goodB;
int parity(int x){return popcount((U)x)&1;}
int mul8(int a,int b){int x=0;for(;b;b>>=1){if(b&1)x^=a;a<<=1;if(a&8)a^=11;}return x;}
int inv8(int a){for(int b=1;b<8;b++)if(mul8(a,b)==1)return b;return 0;}
M make(array<int,4>a){return a[0]|(a[1]<<4)|(a[2]<<8)|(a[3]<<12);}
M prod(M a,M b){return mv[a][b&15]|(mv[a][(b>>4)&15]<<4)|(mv[a][(b>>8)&15]<<8)|(mv[a][b>>12]<<12);}
void setup(){uint16_t eq[16]={};for(int m=0;m<16;m++)for(int p=0;p<16;p++)if(parity(m&p))eq[m]|=1<<p;outside[0]=65534;for(int m=1;m<65536;m++)outside[m]=outside[m&(m-1)]&eq[countr_zero((U)m)];for(int a=0;a<65536;a++){U vals=1;for(int x=1;x<16;x++){int b=countr_zero((U)x);mv[a][x]=mv[a][x&(x-1)]^((a>>(4*b))&15);vals|=1u<<mv[a][x];}rk[a]=countr_zero((U)popcount(vals));if(rk[a]==4){int v[16];for(int x=0;x<16;x++)v[mv[a][x]]=x;inv[a]=make({v[1],v[2],v[4],v[8]});}if(rk[a]>=3)for(int h=1;h<16;h++){U vals=0;for(int x=0;x<16;x++)if(!parity(x&h))vals|=1u<<mv[a][x];if(popcount(vals)!=8)continue;for(int p=1;p<16;p++)if(!(vals&eq[p])){normal[a][h]=p;break;}assert(normal[a][h]);}}for(int a=0;a<65536;a++)if(rk[a]==4&&rk[a^I]==4)goodB.push_back(a);cout<<"goodB "<<goodB.size()<<endl;assert(goodB.size()==5824);}
uint16_t local(M a,M b,M c){M m[7]={a,b,(M)(a^b),c,(M)(a^c),(M)(b^c),(M)(a^b^c)};for(M x:m)if(rk[x]<3)return 0;uint16_t hmask=0;for(int h=1;h<16;h++){int s=0;for(M x:m){int n=normal[x][h];if(!n){s=1;break;}s|=1<<n;}if(outside[s])hmask|=1<<h;}return hmask;}
M fieldExt(int a,int v,int b){int c=1^parity(b&mul8(inv8(a),v));return make({mul8(a,1)|((b&1)<<3),mul8(a,2)|((b&2)<<2),mul8(a,4)|((b&4)<<1),v|(c<<3)});}
vector<M> semi;
void setupSemi(){for(int a=1;a<8;a++)for(int f=0;f<3;f++){array<int,4> v{};for(int i=0;i<3;i++){int x=1<<i;for(int k=0;k<f;k++)x=mul8(x,x);v[i]=mul8(a,x);}v[3]=8;semi.push_back(make(v));}}
uint32_t canon(M a,M b){M m[4]={I,a,b,(M)(I^a^b)};uint32_t best=~0u;for(int i=0;i<4;i++){M L=inv[m[i]],S=make({1,2,4,mv[L][8]});assert(rk[S]==4);M Q=prod(inv[S],L),n[4];for(int j=0;j<4;j++)n[j]=prod(prod(Q,m[j]),S);assert(n[i]==I);for(M f:semi){M x[4];for(int j=0;j<4;j++)x[j]=prod(prod(inv[f],n[j]),f);for(int j=0;j<4;j++)if(j!=i)for(int k=0;k<4;k++)if(k!=i&&k!=j)best=min(best,(U(x[j])<<16)|x[k]);}}return best;}
vector<pair<M,M>> cases;
void setupCases(){setupSemi();set<U>s;int n=0;for(int a:{2,3})for(int b=1;b<8;b++)if(b!=1&&b!=a&&b!=(a^1))for(int x=0;x<8;x++)for(int y=0;y<8;y++)for(int u=0;u<8;u++)for(int v=0;v<8;v++){M A=fieldExt(a,x,y),B=fieldExt(b,u,v);assert(rk[A]==4&&rk[B]==4);if(rk[I^A^B]!=4)continue;assert(local(I,A,B)&(1<<8));n++;s.insert(canon(A,B));}cout<<"raw "<<n<<" canonical "<<s.size()<<endl;assert(n==16640&&s.size()==106);for(U x:s)cases.emplace_back(x>>16,x&65535);}
struct G{M b,p;};
vector<G> makeG(M a,M b){vector<G> g;for(M x:goodB){M p=a^prod(b,x);if(rk[p]==4&&rk[p^I]==4&&rk[p^x]==4)g.push_back({x,p});}return g;}
using Arc=array<array<int,4>,6>;
struct Basis{int b[12]={},r=0;void add(int x){while(x){int k=31-countl_zero((U)x);if(b[k])x^=b[k];else{b[k]=x;r++;return;}}}int comp(int x)const{for(int j=11;j>=0;j--)if(b[j]&&(x>>j&1))x^=b[j];int y=0,k=0;for(int j=0;j<12;j++)if(!b[j])y|=((x>>j)&1)<<k++;return y;}};
struct Test{uint16_t hmask;int fix,mu[16],nu[16];};
Arc makeArc(G b,G d){Arc a{};for(int j=0;j<4;j++){a[0][j]=1<<j;a[1][j]=16<<j;a[2][j]=256<<j;a[3][j]=273<<j;a[4][j]=mv[b.p][1<<j]|(16<<j)|(mv[b.b][1<<j]<<8);a[5][j]=mv[d.p][1<<j]|(16<<j)|(mv[d.b][1<<j]<<8);}return a;}
Test makeTest(const Arc&a,int i,int j){int R[4],n=0;for(int k=0;k<6;k++)if(k!=i&&k!=j)R[n++]=k;Basis B;for(int k:{i,j})for(int x:a[k])B.add(x);assert(B.r==8);int piv[12]={},ms[12]={},ker[4],nk=0;for(int r=0;r<4;r++)for(int k=0;k<4;k++){int x=a[R[r]][k],m=1<<(4*r+k);while(x){int b=31-countl_zero((U)x);if(piv[b]){x^=piv[b];m^=ms[b];}else{piv[b]=x;ms[b]=m;break;}}if(!x){assert(nk<4);ker[nk++]=m;}}assert(nk==4);M z[4]={};int km[6][4]={};for(int r=0;r<4;r++)for(int k=0;k<4;k++){int m=ker[k]>>(4*r)&15,x=0;km[R[r]][k]=m;for(int b=0;b<4;b++)if(m>>b&1)x^=a[R[r]][b];z[r]|=B.comp(x)<<(4*k);}for(M m:z)assert(rk[m]==4);assert(!(z[0]^z[1]^z[2]^z[3]));Test t{};t.hmask=local(z[0],z[1],z[2]);if(!t.hmask)return t;for(int k=0;k<4;k++)t.fix|=parity(km[3][k]&8)<<k;for(int m=0;m<16;m++)for(int k=0;k<4;k++){t.mu[m]|=parity(km[4][k]&m)<<k;t.nu[m]|=parity(km[5][k]&m)<<k;}return t;}
uint64_t totalPairs=0,totalLift=0,basePass=0,surv=0;uint64_t stage[15]={};
void checkArc(G b,G d){totalPairs++;Arc a=makeArc(b,d);vector<int> lifts;for(int m=0;m<256;m++)lifts.push_back(m);int s=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){if(i==4&&j==5)continue;auto t=makeTest(a,i,j);if(!t.hmask)return;stage[s]++;s++;int n=0;for(int m:lifts)if(t.hmask>>(t.fix^t.mu[m&15]^t.nu[m>>4])&1)lifts[n++]=m;lifts.resize(n);if(!n)return;}basePass++;totalLift+=lifts.size();for(int m:lifts){surv++;cout<<"SURV "<<b.b<<" "<<b.p<<" "<<d.b<<" "<<d.p<<" lifts "<<(m&15)<<" "<<(m>>4)<<endl;}}
int main(){setup();setupCases();int n=0;uint64_t total=0,pairs=0;for(auto [a,b]:cases){auto g=makeG(a,b);total+=g.size();uint64_t p=0;for(int i=0;i<(int)g.size();i++)for(int j=0;j<i;j++)if(rk[g[i].b^g[j].b]==4){p++;checkArc(g[i],g[j]);}pairs+=p;cout<<n++<<" A "<<a<<" B "<<b<<" G "<<g.size()<<" pairs "<<p<<" cumulative "<<surv<<endl;}cout<<"total "<<total<<" pairs "<<pairs<<" basePass "<<basePass<<" totalLift "<<totalLift<<" survivors "<<surv<<endl;for(int i=0;i<14;i++)cout<<"stage "<<i<<" "<<stage[i]<<endl;assert(total==10864&&pairs==121364&&totalPairs==pairs&&surv==0&&basePass==0&&stage[0]==34816&&stage[1]==10411&&stage[2]==3072&&stage[3]==64&&stage[4]==0);}
