#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <bitset>
using namespace std;using U=uint32_t;using L=long long;constexpr int N=17,Q=81;
int bp[4][2]={{0,1},{2,2},{0,2},{1,1}};int add[Q][Q],neg[Q];int addcode(int x,int y){int z=0,m=1;for(int i=0;i<4;i++){z+=(x%3+y%3)%3*m;x/=3;y/=3;m*=3;}return z;}
struct Profile{array<int,15> g,b;};struct Case{int id;array<int,N> g,b,l,m;};struct Split{int g,x,y;};
int main(int argc,char**argv){assert(argc==5);for(int x=0;x<Q;x++){for(int y=0;y<Q;y++)add[x][y]=addcode(x,y);neg[x]=add[x][x];}ifstream in(argv[1]);vector<Profile> profiles;int g,h,j,u,p,q,r;string dummy;while(in>>g>>h>>j>>u>>p>>q>>r){getline(in,dummy);profiles.push_back({{3,5,7,8,10,12,14,16,17,g,g,h,h,j,j},{1,1,1,1,1,1,1,u,(4-u)%3,bp[p][0],bp[p][1],bp[q][0],bp[q][1],bp[r][0],bp[r][1]}});}assert(profiles.size()==31);ifstream iq(argv[2]);int id,k,cg,cx,cy;string l,m,tag;vector<Case> cases;while(iq>>tag){if(tag!="CASE"){getline(iq,dummy);continue;}iq>>id>>l>>m>>k>>cg>>cx>>cy;const auto& pr=profiles[id-1];if(k==5){swap(l,m);auto sw=[](int v){return 9*(v/9)+3*(v%3)+(v/3%3);};cx=sw(cx);cy=sw(cy);}Case c;c.id=id;for(int i=0;i<15;i++){c.g[i]=pr.g[i];c.b[i]=pr.b[i];c.l[i]=l[i]-'0';c.m[i]=m[i]-'0';}c.g[15]=c.g[16]=cg;c.b[15]=cx/9;c.b[16]=cy/9;c.l[15]=cx/3%3;c.l[16]=cy/3%3;c.m[15]=cx%3;c.m[16]=cy%3;cases.push_back(c);}assert(cases.size()==66);
// Four ternary digits: r, m, l, beta (r=e2 coordinate, m=coloop, l=2*(e2+e3)).
int B[3]={19,18,10};
array<vector<int>,8> sums;for(int I=0;I<8;I++){sums[I]={0};for(int i=0;i<3;i++)if(!(I>>i&1)){auto old=sums[I];for(int v:old)sums[I].push_back(add[v][B[i]]);}sort(sums[I].begin(),sums[I].end());sums[I].erase(unique(sums[I].begin(),sums[I].end()),sums[I].end());}
ifstream ir(argv[3]);ofstream out(argv[4]);int ci;string rs;L total=0,single=0,arc=0,triple=0,sols=0;while(ir>>ci>>rs){total++;auto& c=cases[ci-1];array<bitset<Q>,32> f{};f[0][0]=1;for(int i=0;i<N;i++){int v=(rs[i]-'0')+3*c.m[i]+9*c.l[i]+27*c.b[i];auto old=f;for(int g=0;g<32;g++)for(int x=0;x<Q;x++)if(old[g][x])f[g^c.g[i]][add[x][v]]=1;}
auto safe=[&](int I,int g,int x){for(int y:sums[I])if(f[g][neg[add[x][y]]])return false;return true;};array<vector<Split>,3> dom;bool ok=true;for(int i=0;i<3&&ok;i++){for(int g=1;g<32;g++)if((0xaa55u>>g&1)==0)for(int x=0;x<Q;x++){int y=add[B[i]][neg[x]];if(x<=y&&safe(1<<i,g,x)&&safe(1<<i,g,y))dom[i].push_back({g,x,y});}if(dom[i].empty())ok=false;}
if(!ok)continue;single++;auto compat=[&](int i,int j,Split a,Split b){int I=(1<<i)|(1<<j),g=a.g^b.g;return safe(I,g,add[a.x][b.x])&&safe(I,g,add[a.x][b.y])&&safe(I,g,add[a.y][b.x])&&safe(I,g,add[a.y][b.y]);};bool change=true;while(ok&&change){change=false;for(int i=0;i<3&&ok;i++)for(int j=0;j<3&&ok;j++)if(i!=j){auto& d=dom[i];auto e=remove_if(d.begin(),d.end(),[&](Split a){for(auto b:dom[j])if(compat(i,j,a,b))return false;return true;});if(e!=d.end()){change=true;d.erase(e,d.end());if(d.empty())ok=false;}}}if(!ok)continue;arc++;
L hits=0;for(auto a:dom[0])for(auto b:dom[1])if(compat(0,1,a,b))for(auto d:dom[2])if(compat(0,2,a,d)&&compat(1,2,b,d)){int g=a.g^b.g^d.g;bool safeall=true;for(int x:{a.x,a.y})for(int y:{b.x,b.y})for(int z:{d.x,d.y})if(!safe(7,g,add[add[x][y]][z]))safeall=false;if(safeall){hits++;out<<ci<<' '<<rs<<' '<<a.g<<' '<<a.x<<' '<<a.y<<' '<<b.g<<' '<<b.x<<' '<<b.y<<' '<<d.g<<' '<<d.x<<' '<<d.y<<'\n';}}if(hits){triple++;sols+=hits;}}
cout<<"r assignments "<<total<<" single "<<single<<" arc "<<arc<<" triple "<<triple<<" full projected split configurations "<<sols<<'\n';assert(total==12928&&single==0&&arc==0&&triple==0&&sols==0);}
