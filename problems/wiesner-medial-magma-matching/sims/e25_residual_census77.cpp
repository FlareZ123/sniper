#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <numeric>
#include <fstream>
using namespace std;
using H=array<int,6>;
using A=array<H,6>;
int ov(const H&a,const H&b){int z=0;for(int i=0;i<6;i++)z+=min(a[i],b[i]);return z;}
int C(int x){return x*(x-1)/2;}
int cost(const H&h){int s=0;for(int x:h)s+=C(x);return s;}
void opt(int b,int k,int r,H&h,vector<H>&out){if(k==6){if(r==0)out.push_back(h);return;}if(k==b){opt(b,k+1,r,h,out);return;}for(int x=0;x<=min(3,r);x++){h[k]=x;opt(b,k+1,r-x,h,out);}}
struct Search{
 H e; vector<H> opts[6]; vector<int> ord; vector<H> chosen; A a{};vector<H> perms; uint64_t nodes=0,raw=0,can=0; int cap;
 Search(H e):e(e){cap=e[0]>=6?347:350;for(int b=0;b<6;b++){H h{};h[b]=13-e[b];opt(b,0,e[b],h,opts[b]);}ord={0,1,2,3,4,5};sort(ord.begin(),ord.end(),[&](int a,int b){return opts[a].size()<opts[b].size();});H p{0,1,2,3,4,5};do{bool ok=true;for(int b=0;b<6;b++)if(e[p[b]]!=e[b])ok=false;if(ok)perms.push_back(p);}while(next_permutation(p.begin()+1,p.end()));}
 bool canonical(){for(auto&p:perms){for(int i=0;i<36;i++){int b=i/6,z=i%6;int d=a[p[b]][p[z]]-a[b][z];if(d<0)return false;if(d>0)break;}}return true;}
 void dfs(int depth,const array<vector<int>,6>&D,int mass){nodes++;if(depth==6){raw++;if(!canonical())return;can++;for(auto&h:a)for(int x:h)cout<<x<<' ';cout<<'\n';return;}
 int b=ord[depth];for(int idx:D[b]){auto&h=opts[b][idx];int cm=mass+cost(h);if(cm>cap)continue;a[b]=h;auto E=D;bool ok=true;int lo=0;for(int j=depth+1;j<6;j++){int c=ord[j];vector<int> v;int mn=10000;for(int k:D[c])if(ov(h,opts[c][k])<=3){v.push_back(k);mn=min(mn,cost(opts[c][k]));}if(v.empty()){ok=false;break;}E[c]=move(v);lo+=mn;}if(ok&&cm+lo<=cap)dfs(depth+1,E,cm);}}
 void run(){array<vector<int>,6>D;for(int b=0;b<6;b++){D[b].resize(opts[b].size());iota(D[b].begin(),D[b].end(),0);cerr<<opts[b].size()<<' ';}cerr<<'\n';dfs(0,D,0);cerr<<"NODES "<<nodes<<" RAW "<<raw<<" CAN "<<can<<'\n';}
};
int main(int argc,char**argv){H e{};if(argc!=7)return 1;for(int i=0;i<6;i++)e[i]=atoi(argv[i+1]);Search(e).run();}
