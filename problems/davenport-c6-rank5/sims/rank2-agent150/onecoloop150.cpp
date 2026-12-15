#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <cstdint>
using namespace std; using U=uint32_t;using L=long long;
constexpr int N=15; int P[4]={1,3,9,27},bp[4][2]={{0,1},{2,2},{0,2},{1,1}};int A[81][81],add[27][27],neg[27];int dot(int x,int y){int s=0;for(int p:P)s+=(x/p%3)*(y/p%3);return s%3;}int addcode(int x,int y,int n){int z=0,m=1;for(int i=0;i<n;i++){z+=(x%3+y%3)%3*m;x/=3;y/=3;m*=3;}return z;}
struct Profile{array<int,N> g,b;};struct Orbit{array<int,6> B,p;array<U,64> full{};};
void prep(){for(int x=0;x<81;x++)for(int y=0;y<81;y++)A[x][y]=addcode(x,y,4);for(int x=0;x<27;x++){for(int y=0;y<27;y++)add[x][y]=addcode(x,y,3);neg[x]=add[x][x];}}
U shift(U b,int v){U r=0;while(b){int s=__builtin_ctz(b);b&=b-1;r|=1u<<add[s][v];}return r;}
vector<Orbit> loadOrbits(const char*path){ifstream in(path);vector<Orbit> O;array<int,6> B;int l,m;while(in>>B[0]>>B[1]>>B[2]>>B[3]>>B[4]>>B[5]>>l>>m)for(int sw=0;sw<2;sw++){if(sw)swap(l,m);Orbit o;o.B=B;for(int i=0;i<6;i++)o.p[i]=dot(l,B[i])*3+dot(m,B[i]);for(int I=0;I<64;I++){array<bool,81> s{};s[0]=1;for(int i=0;i<6;i++)if(!(I>>i&1)){auto old=s;for(int x=0;x<81;x++)if(old[x])s[A[x][B[i]]]=1;}int c[9]={};for(int x=0;x<81;x++)if(s[x])c[3*dot(l,x)+dot(m,x)]++;for(int q=0;q<9;q++)if(c[q]==9)o.full[I]|=1u<<q;}O.push_back(o);}assert(O.size()==20);return O;}
struct Split{int g,x,y;};
bool safe(U fiber,U full,int v){return [&](){while(full){int q=__builtin_ctz(full);full&=full-1;int need=add[neg[q]][neg[v]];if(fiber>>need&1)return false;}return true;}();}
int main(int argc,char**argv){assert(argc==4);prep();auto orbs=loadOrbits(argv[3]);ifstream in(argv[1]);vector<Profile> profiles;int g,h,j,u,p,q,r;string dummy;while(in>>g>>h>>j>>u>>p>>q>>r){getline(in,dummy);profiles.push_back({{3,5,7,8,10,12,14,16,17,g,g,h,h,j,j},{1,1,1,1,1,1,1,u,(4-u)%3,bp[p][0],bp[p][1],bp[q][0],bp[q][1],bp[r][0],bp[r][1]}});}assert(profiles.size()==31);ifstream iq(argv[2]);int id;string l,m;L total=0;array<L,20> good{},goodB{};L hasAny=0;array<L,31> hist{};
while(iq>>id>>l>>m){total++;const auto& pr=profiles[id-1];array<U,32> f{};f[0]=1;for(int i=0;i<N;i++){int v=9*pr.b[i]+3*(l[i]-'0')+(m[i]-'0');auto old=f;for(int g=0;g<32;g++)f[g^pr.g[i]]|=shift(old[g],v);}bool any=false;for(int k=0;k<20;k++){auto& o=orbs[k];bool ok=true;for(int i=0;i<6&&ok;i++){if(!o.full[1<<i])continue;bool has=false;for(int g=1;g<32&&!has;g++)if((0xaa55u>>g&1)==0)for(int x=0;x<27&&!has;x++){int y=add[o.p[i]][neg[x]];if(safe(f[g],o.full[1<<i],x)&&safe(f[g],o.full[1<<i],y))has=true;}if(!has)ok=false;}if(ok){any=true;good[k]++;if(k==4||k==5){int i=0;while(!o.full[1<<i])i++;for(int g=1;g<32;g++)if((0xaa55u>>g&1)==0)for(int x=0;x<27;x++){int y=add[o.p[i]][neg[x]];if(x<=y&&safe(f[g],o.full[1<<i],x)&&safe(f[g],o.full[1<<i],y))cout<<"CASE "<<id<<' '<<l<<' '<<m<<' '<<k<<' '<<g<<' '<<x<<' '<<y<<'\n';}}}}
if(any){hasAny++;hist[id-1]++;}}
cout<<"assignments "<<total<<" with any single-pair full-fiber survivor "<<hasAny<<'\n';for(int k=0;k<20;k++)cout<<"orbit "<<k/2+1<<" orientation "<<k%2<<" survivors "<<good[k]<<" full-single ",cout<<[&](){int c=0;for(int i=0;i<6;i++)c+=(orbs[k].full[1<<i]!=0);return c;}()<<'\n';for(int i=0;i<31;i++)if(hist[i])cout<<"profile "<<i+1<<" survivors "<<hist[i]<<'\n';}
