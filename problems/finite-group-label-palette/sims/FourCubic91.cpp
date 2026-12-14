// Four marked vertices, degrees 3,3,3,d: exhaustive thin exterior response.
// Compile C++20 with assertions; run without arguments for the complete table.
#include <array>
#include <bitset>
#include <cstdint>
#include <vector>
#include <iostream>
#include <fstream>
#include <map>
#include <algorithm>
#include <numeric>
#include <cassert>
using namespace std;
using R=array<int,4>; using E=array<int,6>; using B=bitset<256>;
const array<array<int,2>,6> ep={{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}};
vector<R> types, gs; E es{},ns{}; R deg; vector<int> gp;
B ml[4][4],mh[4][4];
long long shapes,profiles,fails,shapesBad,maskCounts[256];
ofstream fo;
int idx(R x){return x[0]+4*x[1]+16*x[2]+64*x[3];}
int sm(R x){return accumulate(x.begin(),x.end(),0);}
B sh(B a,R x){for(int i=0;i<4;i++){int v=x[i]&3;if(v)a=((a&ml[i][v])<<(v*(1<<(2*i))))|((a&mh[i][v])>>((4-v)*(1<<(2*i))));}return a;}
vector<R> groupOpt(R g,int p){vector<R> o;for(int a=0;a<=g[0];a++)for(int b=0;b<=g[1];b++)for(int c=0;c<=g[2];c++)for(int d=0;d<=g[3];d++)if((a+b+c+d)%2==p)o.push_back({a,b,c,d});return o;}
B cv(B a,const vector<R>& opt){B b;for(auto x:opt)b|=sh(a,x);return b;}
vector<R> edgeOpt(int e,int neg){vector<R> o;for(int a=0;a<=es[e]-neg;a++)for(int b=0;b<=neg;b++){R x{};x[ep[e][0]]=(a+b)%4;x[ep[e][1]]=(a+neg-b)%4;o.push_back(x);}return o;}
int response(B a){int r=0;for(int x=0;x<16;x++){R z{};for(int i=0;i<4;i++)z[i]=2*((x>>i)&1);if(a[idx(z)]){int s=(x>>1)^((x&1)?7:0);r|=1<<s;}}return r;}
void printBad(int mask){fo<<deg[3]<<'\t';for(int x:es)fo<<x;fo<<'\t';for(auto g:gs){for(int x:g)fo<<x;fo<<',';}fo<<'\t';for(int x:ns)fo<<x;fo<<'\t';for(int x:gp)fo<<x;fo<<'\t'<<mask<<'\n';}
bool badHere;
void recP(int j,int p,B a){if(j==(int)gs.size()){if(p)return;profiles++;int r=response(a);assert(r);if(r!=255){fails++;maskCounts[r]++;badHere=true;printBad(r);}return;}for(int k=0;k<2;k++){if(j==(int)gs.size()-1&&k!=p)continue;gp.push_back(k);recP(j+1,p^k,cv(a,groupOpt(gs[j],k)));gp.pop_back();}}
void recN(int j,int p,B a){if(j==6){recP(0,p,a);return;}for(int k=0;k<=es[j];k++){ns[j]=k;recN(j+1,p^(k&1),cv(a,edgeOpt(j,k)));}}
bool cutOK(){for(int s=1;s<8;s++){int c=0;for(int i=0;i<6;i++)if(((s>>ep[i][0])^(s>>ep[i][1]))&1)c+=es[i];for(auto g:gs){int k=0;for(int i=0;i<4;i++)if(s>>i&1)k+=g[i];c+=min(k,sm(g)-k);}if(c<3)return false;}return true;}
void shape(){if(!cutOK())return;shapes++;badHere=false;B base;base[0]=1;recN(0,0,base);shapesBad+=badHere;}
void recG(R r,int start){if(!sm(r)){shape();return;}if(sm(r)<3||r[3]>2*(r[0]+r[1]+r[2]))return;for(int i=start;i<(int)types.size();i++){auto g=types[i];bool ok=true;R z{};for(int j=0;j<4;j++){if(g[j]>r[j]){ok=false;break;}z[j]=r[j]-g[j];}if(!ok)continue;gs.push_back(g);recG(z,i);gs.pop_back();}}
void recE(int j,R r){if(j==6){recG(r,0);return;}int a=ep[j][0],b=ep[j][1];int m=min(r[a],r[b]);for(int k=0;k<=m;k++){es[j]=k;R z=r;z[a]-=k;z[b]-=k;recE(j+1,z);}}
int main(int argc,char**argv){for(int i=0;i<4;i++)for(int a=0;a<4;a++)for(int n=0;n<256;n++){if((n>>(2*i)&3)+a<4)ml[i][a][n]=1;else mh[i][a][n]=1;}for(int a=0;a<=2;a++)for(int b=0;b<=2;b++)for(int c=0;c<=2;c++)for(int d=0;d<=2;d++)if(a+b+c+d>=3)types.push_back({a,b,c,d});
 fo.open(argc>2?argv[2]:"bad4.tsv"); int lo=argc>1?stoi(argv[1]):3; int hi=argc>3?stoi(argv[3]):17;
 for(int d=lo;d<=hi;d+=2){deg={3,3,3,d};shapes=profiles=fails=shapesBad=0;fill(maskCounts,maskCounts+256,0);recE(0,deg);cerr<<d<<" shapes "<<shapes<<" profiles "<<profiles<<" badshapes "<<shapesBad<<" badprofiles "<<fails<<" maskpop ";map<int,long long> pop;for(int i=0;i<256;i++)if(maskCounts[i])pop[__builtin_popcount(i)]+=maskCounts[i];for(auto [k,v]:pop)cerr<<k<<":"<<v<<",";cerr<<"\n";if(d>=11&&d<=17)assert(fails==0);if(d>=3&&d<=17){const long long S[]={340,1454,2121,1548,658,178,31,3},P[]={2352,16042,37277,44698,32032,14800,4480,768},F[]={880,1287,384,40,0,0,0,0};int i=(d-3)/2;assert(shapes==S[i]&&profiles==P[i]&&fails==F[i]);}}
}
