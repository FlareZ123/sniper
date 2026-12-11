#include <array>
#include <vector>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <string>
using namespace std; using H=array<int,6>;
vector<H> hs,ts;int idxmap[1771561];
int enc(const H&h){int t=0;for(int x:h)t=t*11+x;return t;}
void comps(int k,int left,H&h,vector<H>&a){if(k==5){h[5]=left;a.push_back(h);return;}for(int x=0;x<=left;x++){h[k]=x;comps(k+1,left-x,h,a);}}
void sub(int k,int left,H&h,const H&cap,const H&need,vector<int>&out){if(k==5){if(left<=cap[5]){h[5]=left;H v;for(int j=0;j<6;j++)v[j]=cap[j]-h[j];sort(v.begin(),v.end());for(int j=0;j<6;j++)if(v[j]<need[j])return;out.push_back(idxmap[enc(h)]);}return;}int s=0;for(int j=k+1;j<6;j++)s+=cap[j];for(int x=max(0,left-s);x<=min(left,cap[k]);x++){h[k]=x;sub(k+1,left-x,h,cap,need,out);}}
void mix(int b,int k,int left,H&h,vector<H>&a){if(k==6){if(!left)a.push_back(h);return;}if(k==b){mix(b,k+1,left,h,a);return;}for(int x=0;x<=min(3,left);x++){h[k]=x;mix(b,k+1,left-x,h,a);}}
int main(){H h{};comps(0,19,h,hs);ofstream mf("families.txt");for(int s=0;s<=10;s+=2){int k=(10-s)/2;for(int a=0;a<=k;a++)for(int b=a;b<=k;b++){int c=k-a-b;if(c<b||a+b+4*c>19-s)continue;H need{a,b,c,c,c,c};mf<<s;string p=to_string(s);for(int x:need){mf<<' '<<x;p+="_"+to_string(x);}mf<<'\n';ts.clear();comps(0,s,h,ts);for(int i=0;i<(int)ts.size();i++)idxmap[enc(ts[i])]=i;vector<int> idx,ptr{0};for(const H&x:hs){sub(0,s,h,x,need,idx);ptr.push_back(idx.size());}ofstream aout(p+".idx",ios::binary),bout(p+".ptr",ios::binary);aout.write((char*)idx.data(),idx.size()*4);bout.write((char*)ptr.data(),ptr.size()*4);cerr<<p<<' '<<ts.size()<<' '<<idx.size()<<'\n';}}ofstream f("masks.bin",ios::binary);for(int b=0;b<6;b++)for(int e=0;e<10;e++){vector<H> p;H g{};g[b]=13-e;mix(b,0,e,g,p);for(auto&q:p)q[0]+=6;for(const H&x:hs){bool ok=false;for(const H&q:p){int o=0;for(int z=0;z<6;z++)o+=min(x[z],q[z]);if(o>=1&&o<=9){ok=true;break;}}f.put(ok?1:0);}}}
