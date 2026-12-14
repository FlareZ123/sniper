#include <array>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <cassert>
#include <iostream>
using namespace std;
using Key=array<int,7>;
const int I=33825;
int app(int a,int v){int z=0;for(int j=0;j<4;j++)if(v>>j&1)z^=(a>>(4*j))&15;return z;}
int mul(int a,int b){int z=0;for(int j=0;j<4;j++)z|=app(a,(b>>(4*j))&15)<<(4*j);return z;}
Key key(int a,int b,int c){Key k={a,b,c,a^b,a^c,b^c,a^b^c};sort(k.begin(),k.end());return k;}
int main(){vector<int> gl;bool ok[65536]={};int inv[65536]={};for(int m=0;m<65536;m++){int seen=0;for(int v=0;v<16;v++)seen|=1<<app(m,v);if(seen==65535){gl.push_back(m);ok[m]=1;for(int j=0;j<4;j++)for(int v=0;v<16;v++)if(app(m,v)==(1<<j))inv[m]|=v<<(4*j);}}
assert(gl.size()==20160);int ac[5]={14402,38978,63554,22594,51250};vector<set<Key>> eligible(5);set<Key> all;for(int j=0;j<5;j++)for(int c:gl)if(ok[c^I]&&ok[c^ac[j]]&&ok[c^ac[j]^I]){auto k=key(I,ac[j],c);eligible[j].insert(k);all.insert(k);}cout<<"normalized candidates";for(auto&s:eligible)cout<<" "<<s.size();cout<<" union "<<all.size()<<"\n";
int b[7][2]={{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}};map<Key,int> covered;for(int t=0;t<7;t++){auto orig=key(I,b[t][0],b[t][1]);for(int x:orig)assert(ok[x]);set<Key> orb;for(int m:orig){int a=mul(I,inv[m]),d=mul(b[t][0],inv[m]),c=mul(b[t][1],inv[m]);for(int l:gl){auto k=key(mul(mul(l,a),inv[l]),mul(mul(l,d),inv[l]),mul(mul(l,c),inv[l]));if(all.count(k))orb.insert(k);}}for(auto&k:orb)assert(covered.emplace(k,t).second);cout<<"type "<<t<<" "<<orb.size()<<"\n";}
assert(covered.size()==all.size());cout<<"PASS\n";}
