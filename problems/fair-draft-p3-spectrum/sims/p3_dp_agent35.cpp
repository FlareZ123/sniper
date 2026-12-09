#include <array>
#include <vector>
#include <unordered_map>
#include <string>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <climits>
#include <chrono>
#include <cassert>
using namespace std;
using Key=array<int,5>;using V=array<int,4>;
struct Hash { size_t operator()(Key const& a) const {size_t h=0;for(int x:a)h=h*131+x;return h;} };
using Map=unordered_map<Key,vector<V>,Hash>;
constexpr int I[4]={0,1,1,2},J[4]={1,0,2,1};
bool dom(const V&a,const V&b){for(int i=0;i<4;i++)if(a[i]>b[i])return false;return true;}
void skyline(vector<V>&v){
 sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());
 size_t n=v.size(),kept=0;
 if(n<100){for(size_t i=0;i<n;i++){bool bad=false;for(size_t j=0;j<kept;j++)if(dom(v[j],v[i])){bad=true;break;}if(!bad)v[kept++]=v[i];}v.resize(kept);return;}
 vector<int>x;for(auto a:v)x.push_back(a[1]);sort(x.begin(),x.end());x.erase(unique(x.begin(),x.end()),x.end());int nx=x.size();
 vector<vector<int>>y(nx+1),bit(nx+1);
 for(auto a:v){int j=lower_bound(x.begin(),x.end(),a[1])-x.begin()+1;for(int k=j;k<=nx;k+=k&-k)y[k].push_back(a[2]);}
 for(int j=1;j<=nx;j++){auto&z=y[j];sort(z.begin(),z.end());z.erase(unique(z.begin(),z.end()),z.end());bit[j].assign(z.size()+1,INT_MAX);}
 for(size_t i=0;i<n;i++){auto a=v[i];int j=lower_bound(x.begin(),x.end(),a[1])-x.begin()+1;int best=INT_MAX;
  for(int k=j;k>0;k-=k&-k){int l=upper_bound(y[k].begin(),y[k].end(),a[2])-y[k].begin();for(;l>0;l-=l&-l)best=min(best,bit[k][l]);}
  if(best<=a[3])continue;
  v[kept++]=a;
  for(int k=j;k<=nx;k+=k&-k){int l=lower_bound(y[k].begin(),y[k].end(),a[2])-y[k].begin()+1;for(;l<(int)bit[k].size();l+=l&-l)bit[k][l]=min(bit[k][l],a[3]);}
 }
 v.resize(kept);
}
void save(const Map&cur,int k,string path){ofstream o(path+".tmp",ios::binary);assert(o);size_t n=cur.size();o.write((char*)&k,sizeof(k));o.write((char*)&n,sizeof(n));for(auto const&[key,vec]:cur){o.write((char*)key.data(),sizeof(Key));size_t m=vec.size();o.write((char*)&m,sizeof(m));o.write((char*)vec.data(),m*sizeof(V));}o.close();assert(o);assert(rename((path+".tmp").c_str(),path.c_str())==0);}
int load(Map&cur,string path){ifstream i(path,ios::binary);if(!i){cur[Key{}].push_back(V{});return 0;}int k;size_t n;i.read((char*)&k,sizeof(k));i.read((char*)&n,sizeof(n));for(size_t j=0;j<n;j++){Key key;size_t m;i.read((char*)key.data(),sizeof(Key));i.read((char*)&m,sizeof(m));auto&vec=cur[key];vec.resize(m);i.read((char*)vec.data(),m*sizeof(V));}assert(i);return k;}
int main(int argc,char**argv){int maxm=argc>1?stoi(argv[1]):69;string path=argc>2?argv[2]:"p3dp.checkpoint";Map cur,next;int start=load(cur,path);auto t0=chrono::steady_clock::now();
for(int k=start+1;k<=maxm;k++){
 next.clear();
 for(auto const&[key,vec]:cur)for(int a=0;a<3;a++){
  if(a==2&&!(key[0]&1))continue;
  Key nk=key;nk[0]|=1<<a;V shift{};
  for(int z=0;z<4;z++){
   if(a==I[z]){shift[z]=-k;nk[z+1]=max(0,key[z+1]-1);}
   else if(a==J[z]){if(key[0]&(1<<a)){shift[z]=k;nk[z+1]++;}}
   else shift[z]=key[z+1];
  }
  auto&out=next[nk];
  for(auto const&v:vec){V d;for(int z=0;z<4;z++)d[z]=v[z]+shift[z];
    if((nk[0]&3)==3&&d[0]+d[1]>0)continue;
    if((nk[0]&6)==6&&d[2]+d[3]>0)continue;
    out.push_back(d);
  }
 }
 cur.clear();for(auto it=next.begin();it!=next.end();){if(it->second.empty())it=next.erase(it);else{skyline(it->second);++it;}}
 cur.swap(next);size_t cnt=0,all=0,maxg=0;bool wit=false;
 for(auto const&[key,vec]:cur){cnt+=vec.size();maxg=max(maxg,vec.size());if(key[0]==7)all+=vec.size();for(auto const&v:vec){bool good=true;for(int z=0;z<4;z++)if((key[0]&(1<<J[z]))&&v[z]>0){good=false;break;}if(good)wit=true;}}
 cout<<k<<" groups "<<cur.size()<<" states "<<cnt<<" all "<<all<<" maxg "<<maxg<<" possible "<<wit<<endl;
 save(cur,k,path);
 if(chrono::duration<double>(chrono::steady_clock::now()-t0).count()>25)break;
}
}
