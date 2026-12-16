#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;using H=array<int,6>;
vector<H> hs,ts;int ti[1771561]; // base 11^6
int enc(const H&h){int c=0;for(int x:h)c=c*11+x;return c;}
void comps(int k,int left,H&h,vector<H>&a){if(k==5){h[5]=left;a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
void sub(int k,int left,H&h,const H&cap,vector<int>&out){if(k==5){if(left<=cap[5]){h[5]=left;out.push_back(ti[enc(h)]);}return;}int s=0;for(int j=k+1;j<6;j++)s+=cap[j];for(int x=max(0,left-s);x<=min(left,cap[k]);x++){h[k]=x;sub(k+1,left-x,h,cap,out);}}
void mix(int b,int k,int left,H&h,vector<H>&a){if(k==6){if(!left)a.push_back(h);return;}if(k==b){mix(b,k+1,left,h,a);return;}for(int x=0;x<=min(3,left);x++){h[k]=x;mix(b,k+1,left-x,h,a);}}
int main(){H h{};comps(0,19,h,hs);comps(0,10,h,ts);for(int i=0;i<(int)ts.size();i++)ti[enc(ts[i])]=i;vector<int> idx,ptr{0};for(const H&x:hs){sub(0,10,h,x,idx);ptr.push_back(idx.size());}ofstream a("idx.bin",ios::binary),b("ptr.bin",ios::binary),c("masks.bin",ios::binary);a.write((char*)idx.data(),idx.size()*4);b.write((char*)ptr.data(),ptr.size()*4);for(int b=0;b<6;b++)for(int e=0;e<10;e++){vector<H> p;H g{};g[b]=13-e;mix(b,0,e,g,p);for(auto&q:p)q[0]+=6;for(const H&x:hs){bool ok=false;for(const H&q:p){int o=0;for(int z=0;z<6;z++)o+=min(x[z],q[z]);if(o>=1&&o<=9){ok=true;break;}}c.put(ok?1:0);}}cerr<<hs.size()<<' '<<ts.size()<<' '<<idx.size()<<'\n';}
