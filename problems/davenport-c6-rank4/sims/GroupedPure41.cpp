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
const int top=624;
int coords[625][4],degree[625],step[625][4],powers[7]={1,5,25,125,625,3125,15625};
vector<int> mons[17];vector<array<int,3>> good;
Pol L[15625],R[15625];int ld[15625],rd[15625];
using Key=array<int,2>;vector<int> halves[2][14];
void init(){for(int a=0;a<625;a++){for(int i=0,p=1;i<4;i++,p*=5){coords[a][i]=a/p%5;degree[a]+=coords[a][i];step[a][i]=coords[a][i]<4?a+p:-1;}mons[degree[a]].push_back(a);}for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++)if((i/4==j/4&&j/4==k/4)||((i+4)^(j+4)^(k+4))==0)good.push_back({i,j,k});assert(good.size()==28);}
void build(const vector<int>&y,Pol*ps,int*ds){ps[0].fill(0);ps[0][0]=1;ds[0]=0;for(int n=1;n<powers[y.size()];n++){int g=0;while(n/powers[g]%5==0)g++;int prev=n-powers[g],d=ds[prev];ds[n]=d+1;ps[n].fill(0);if(d>=16)continue;int v=y[g];for(int a:mons[d])if(ps[prev][a])for(int j=0;j<4;j++)if(coords[v][j]&&step[a][j]>=0){int b=step[a][j];ps[n][b]=(ps[n][b]+ps[prev][a]*coords[v][j])%5;}}}
void gen(int side,const vector<int>&caps,int i,int deg,int key){if(deg>13)return;if(i==(int)caps.size()){halves[side][deg].push_back(key);return;}for(int k=0;k<=caps[i];k++)gen(side,caps,i+1,deg+k,key+k*powers[i]);}
int coeff(int a,int b,Key w){int x=a+w[0],z=b+w[1],d=ld[x];assert(d+rd[z]==16);int s=0;for(int i:mons[d])s+=L[x][i]*R[z][top-i];return s%5;}
long long tested=0,surv=0;void run(const A&y,int id){vector<int> vs,n;array<int,12>g;for(int i=0;i<12;i++){auto it=find(vs.begin(),vs.end(),y[i]);if(it==vs.end()){g[i]=vs.size();vs.push_back(y[i]);n.push_back(1);}else{g[i]=it-vs.begin();n[g[i]]++;}}for(int m:n)assert(m==1||m==2);int cut=vs.size()/2;vector<int> vl(vs.begin(),vs.begin()+cut),vr(vs.begin()+cut,vs.end()),cl,cr;for(int i=0;i<(int)vs.size();i++)(i<cut?cl:cr).push_back(n[i]==2?2:3);build(vl,L,ld);build(vr,R,rd);for(auto&side:halves)for(auto&v:side)v.clear();gen(0,cl,0,0,0);gen(1,cr,0,0,0);
 vector<Key> ds;for(auto t:good){Key d{};for(int i:t){int q=g[i];d[q>=cut]+=powers[q<cut?q:q-cut];}if(find(ds.begin(),ds.end(),d)==ds.end())ds.push_back(d);}long long all=0,pass=0;for(int d=0;d<=13;d++)for(int a:halves[0][d])for(int b:halves[1][13-d]){all++;bool ok=true;for(auto w:ds)if(coeff(a,b,w)!=3){ok=false;break;}if(!ok)continue;pass++;cout<<id<<' '<<a<<' '<<b<<'\n';}tested+=all;surv+=pass;}
int main(int argc,char**argv){init();assert(argc==2||argc==4);ifstream f(argv[1]);assert(f);int lo=argc==4?atoi(argv[2]):0,hi=argc==4?atoi(argv[3]):1000000000;int id=0;A y;while(f>>y[0]){for(int g=1;g<12;g++)f>>y[g];if(id>=lo&&id<hi){run(y,id);if(id%100==0)cerr<<id<<" tested "<<tested<<" survivors "<<surv<<"\n";}id++;}cerr<<"FILE "<<argv[1]<<" count "<<id<<" range "<<lo<<' '<<min(hi,id)<<" profiles "<<tested<<" survivors "<<surv<<"\n";return surv!=0;}
