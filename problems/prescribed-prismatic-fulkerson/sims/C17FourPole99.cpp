// Exact compressed 17-label non-Tait catalogue from the smaller catalogues.
// A common block has a four-edge cut. Enumerate equality states of its four
// boundary edge colours, then join exactly iff the state masks intersect.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using P=vector<int>;using U=uint32_t;using L=uint64_t;using Key=__uint128_t;
int states(const P&B){int n=B.size();int all=0;int a[17];for(U bits=0;bits<(1u<<n);bits++){int r=0;for(int j=0;j<n;j++){int s=(r+1+int(bits>>j&1))%3;a[j]=3-r-s;r=s;}for(int b=0;b<3;b++){int s=b;bool ok=true;for(int v:B){if(s==a[v]){ok=false;break;}s=3-s-a[v];}if(!ok)continue;int z=-1;if(r==0&&s==b)z=b==0?0:1;else if(r!=0&&s!=b){if(b==0&&s==r)z=2;else if(s==0&&b==r)z=3;}assert(z>=0);all|=1<<z;}if(all==15)return all;}return all;}
bool commonPath(const P&B){for(int i=1;i<(int)B.size();i++)if(abs(B[i]-B[i-1])==1)return true;return false;}
struct Block{P b;int state;};
vector<Block> blocks(int n){P B(n);iota(B.begin(),B.end(),0);vector<Block> out;array<int,16>count{};do{if(commonPath(B))continue;int s=states(B);count[s]++;out.push_back({B,s});}while(next_permutation(B.begin(),B.end()));cerr<<"block "<<n<<" no shared path edge "<<out.size()<<" states";for(int i=0;i<16;i++)if(count[i])cerr<<' '<<i<<':'<<count[i];cerr<<'\n';return out;}
Key canonical(const P&B){int n=B.size();Key best=~Key(0);int pos[17];for(int i=0;i<n;i++)pos[B[i]]=i;for(int z=0;z<n;z++)for(int s:{1,-1})for(int d:{1,-1}){Key v=0;int at=pos[z];for(int i=0;i<n;i++){int a=s*(B[at]-z);if(a<0)a+=n;v=(v<<5)|a;at+=d;if(at<0)at+=n;if(at>=n)at-=n;}best=min(best,v);}return best;}
P decode(Key v,int n){P a(n);for(int i=n-1;i>=0;i--){a[i]=v&31;v>>=5;}assert(!v);return a;}
vector<P> read(const string&name,int n){ifstream f(name);assert(f);vector<P>out;P a(n);while(f>>a[0]){for(int j=1;j<n;j++)assert(bool(f>>a[j]));out.push_back(a);}return out;}
void print(const P&a,ostream&f){for(int v:a)f<<v<<' ';f<<'\n';}
bool commonCycle(const P&B){int n=B.size();for(int i=0;i<n;i++){int d=abs(B[i]-B[(i+1)%n]);if(d==1||d==n-1)return true;}return false;}
void evenExpand(const vector<P>&base,int k,const vector<Block>&in,set<Key>&out){int m=base[0].size();L cases=0,unique0=out.size(),cut=0,skip=0;array<L,16> hist{};for(auto&B:base)for(int a=0;a<m;a++)for(int j=0;j<m;j++){P b(m);for(int i=0;i<m;i++)b[i]=(B[(j+i)%m]-a+m)%m;int s=states(b);hist[s]++;assert(!(s&3));cut++;for(auto&I:in){if(s&I.state){skip++;continue;}P p=I.b;for(int v:b)p.push_back(v+k);assert(!commonCycle(p));cases++;out.insert(canonical(p));}}cerr<<"even "<<k<<" from "<<m<<" cuts "<<cut<<" compatible "<<skip<<" incompatible "<<cases<<" new canonical "<<out.size()-unique0<<" states";for(int i=0;i<16;i++)if(hist[i])cerr<<' '<<i<<':'<<hist[i];cerr<<'\n';}
void oddExpand(const vector<P>&base,int k,const vector<Block>&in,set<Key>&out){int m=base[0].size();L cases=0,unique0=out.size(),cut=0,skip=0;array<L,16>hist{};for(auto&B:base)for(int a=0;a<m;a++){int j=find(B.begin(),B.end(),a)-B.begin();P b;for(int i=1;i<m;i++)b.push_back((B[(j+i)%m]-a+m)%m-1);int s=states(b);hist[s]++;assert(!(s&12));cut++;for(auto&I:in){if(s&I.state){skip++;continue;}P p=I.b;for(int v:b)p.push_back(v+k);assert(!commonCycle(p));cases++;out.insert(canonical(p));}}cerr<<"odd "<<k<<" from "<<m<<" cuts "<<cut<<" compatible "<<skip<<" incompatible "<<cases<<" new canonical "<<out.size()-unique0<<" states";for(int i=0;i<16;i++)if(hist[i])cerr<<' '<<i<<':'<<hist[i];cerr<<'\n';}
int main(int argc,char**argv){assert(argc==5);auto C9=read(argv[1],9),C13=read(argv[2],13),C17=read(argv[3],17);assert(C9.size()==5&&C13.size()==344&&C17.size()==24);set<Key>out;for(auto&p:C17){assert(!commonCycle(p));out.insert(canonical(p));}cerr<<"irreducible "<<out.size()<<'\n';auto a=blocks(4),b=blocks(5),c=blocks(8);evenExpand(C13,4,a,out);oddExpand(C13,5,b,out);evenExpand(C9,8,c,out);ofstream f(argv[4]);for(Key v:out)print(decode(v,17),f);cerr<<"TOTAL canonical "<<out.size()<<'\n';}
