#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <queue>
#include <vector>
using namespace std;
using U=uint32_t;struct Edge{U to; int8_t w;};
// A local half-plane certificate with first K rows charged, first K+1 rows constrained.
struct Engine{int K,H,B;U M;vector<size_t> off;vector<Edge> edges;vector<uint8_t> v3,v4;vector<int8_t> cost5;
 Engine(int k):K(k),H(k+2),B(1<<H),M(B-1){}
 U encode(int a,int b,int c,int d)const{return U(a)|(U(b)<<H)|(U(c)<<(2*H))|(U(d)<<(3*H));}
 bool bit(const array<U,5>& m,int x,int r)const{return x>=0&&x<5&&r>=0&&r<H&&(m[x]>>r&1);}
 U sig(const array<U,5>&m,int x,int r)const{U s=0;for(auto [dc,dr]:array<pair<int,int>,4>{{{-1,0},{1,0},{0,-1},{0,1}}}){int y=x+dc,t=r+dr;if(bit(m,y,t))s|=1u<<(y*H+t);}return s;}
 bool valid(const array<U,5>&m)const{array<U,32> used{};int cnt=0;for(int x=1;x<=3;++x)for(int r=0;r<H-1;++r)if(!bit(m,x,r)){U s=sig(m,x,r);if(!s)return false;for(int i=0;i<cnt;++i)if(used[i]==s)return false;used[cnt++]=s;}return true;}
 int defect(const array<U,5>&m)const{int sum=0;for(int r=0;r<K;++r)if(bit(m,2,r)){int share=12,adj=0,k=0;for(auto [dx,dy]:array<pair<int,int>,4>{{{-1,0},{1,0},{0,-1},{0,1}}}){int x=2+dx,y=r+dy;if(y<0)continue;assert(y<H);if(bit(m,x,y)){adj++;continue;}U s=sig(m,x,y);int cnt=__builtin_popcount(s);assert(cnt>=1&&cnt<=4);share+=12/cnt;if(cnt!=2)continue;
 int xx=2+2*dx,yy=r+2*dy;if(yy<=0||yy>=H||xx<0||xx>=5||!bit(m,xx,yy))continue; // a high donor must be interior, axial, and isolated
 bool isolated=true;for(auto [ax,ay]:array<pair<int,int>,4>{{{-1,0},{1,0},{0,-1},{0,1}}})if(bit(m,xx+ax,yy+ay))isolated=false;if(isolated)k++;
 }
 int d=adj?40-share-2*k:max(0,40-share);assert(d>=0);sum+=d;
 }return sum;}
 void build(int target){U S=1u<<(4*H);off.resize(S+1);for(U i=0;i<S;++i){off[i]=edges.size();array<U,5>m={i&M,(i>>H)&M,(i>>(2*H))&M,(i>>(3*H))&M,0};for(U e=0;e<=M;++e){m[4]=e;if(valid(m)){int d=defect(m)-target;assert(d>=-128&&d<=127);edges.push_back({encode(m[1],m[2],m[3],e),(int8_t)d});}}}off[S]=edges.size();cerr<<"K "<<K<<" states "<<S<<" edges "<<edges.size()<<"\n";}
 bool certify(int target,int cap){build(target);U S=off.size()-1;vector<int> v(S,0),z(S);for(int i=1;i<=cap;++i){z=v;int low=0;uint64_t changed=0;for(U s=0;s<S;++s){int a=v[s];for(size_t j=off[s];j<off[s+1];++j){auto e=edges[j];int x=a+e.w;if(x<z[e.to])z[e.to]=x;}}for(U j=0;j<S;++j){if(z[j]<v[j])++changed;low=min(low,z[j]);}cerr<<"iter "<<i<<" changed "<<changed<<" min "<<low<<"\n";if(!changed){cout<<"CERTIFIED K="<<K<<" target="<<target<<" potential min="<<low<<" max=0 iterations="<<i<<"\n";return true;}swap(v,z);}cout<<"NOT CERTIFIED\n";return false;}
};
int main(int argc,char**argv){if(argc<3)return 2;int k=stoi(argv[1]),target=stoi(argv[2]);assert(k>=1&&k<=3);Engine e(k);return e.certify(target,argc>3?stoi(argv[3]):100)?0:1;}
