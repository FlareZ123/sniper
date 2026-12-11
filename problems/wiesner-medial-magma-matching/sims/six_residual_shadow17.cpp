#include <array>
#include <vector>
#include <fstream>
#include <iostream>
#include <algorithm>
using namespace std; using H=array<int,6>;
vector<H> hs,ts;int idxmap[1771561];
int enc(const H&h){int t=0;for(int x:h)t=t*11+x;return t;}
void comps(int k,int left,H&h,vector<H>&a){if(k==5){h[5]=left;a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
void sub(int k,int left,H&h,const H&cap,int r,int l,int hits,vector<int>&out){if(k==5){if(left<=cap[5]&&hits+(cap[5]-left>=l)>=r){h[5]=left;out.push_back(idxmap[enc(h)]);}return;}int s=0;for(int j=k+1;j<6;j++)s+=cap[j];for(int x=max(0,left-s);x<=min(left,cap[k]);x++){h[k]=x;int hit=hits+(cap[k]-x>=l);if(hit+5-k>=r)sub(k+1,left-x,h,cap,r,l,hit,out);}}
void mix(int b,int k,int left,H&h,vector<H>&a){if(k==6){if(!left)a.push_back(h);return;}if(k==b){mix(b,k+1,left,h,a);return;}for(int x=0;x<=min(3,left);x++){h[k]=x;mix(b,k+1,left-x,h,a);}}
int main(){H h{};comps(0,19,h,hs);vector<array<int,3>> fam={{10,0,0},{8,4,1},{6,4,2},{4,4,3},{2,4,4},{6,5,1},{2,5,2},{0,5,3},{4,6,1},{0,6,2}};for(auto f:fam){int s=f[0],r=f[1],l=f[2];ts.clear();comps(0,s,h,ts);for(int i=0;i<(int)ts.size();i++)idxmap[enc(ts[i])]=i;vector<int> idx,ptr{0};for(const H&x:hs){sub(0,s,h,x,r,l,0,idx);ptr.push_back(idx.size());}string p=to_string(s)+"_"+to_string(r)+"_"+to_string(l);ofstream a(p+".idx",ios::binary),b(p+".ptr",ios::binary);a.write((char*)idx.data(),idx.size()*4);b.write((char*)ptr.data(),ptr.size()*4);cerr<<p<<' '<<ts.size()<<' '<<idx.size()<<'\n';}ofstream c("masks.bin",ios::binary);for(int b=0;b<6;b++)for(int e=0;e<10;e++){vector<H> p;H g{};g[b]=13-e;mix(b,0,e,g,p);for(auto&q:p)q[0]+=6;for(const H&x:hs){bool ok=false;for(const H&q:p){int o=0;for(int z=0;z<6;z++)o+=min(x[z],q[z]);if(o>=1&&o<=9){ok=true;break;}}c.put(ok?1:0);}}}
