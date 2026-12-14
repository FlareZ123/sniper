#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int p=7, types=p*(p-1)/2;
using Mask=uint64_t; using Key=uint64_t; using Widths=array<int8_t,p>;
struct State {Mask mask; Widths w;};
unordered_map<Key,State> dp;
int width[1<<p];
int count(Key k,int i){return (k>>(3*i))&7;}
Key unit(int i){return Key(1)<<(3*i);}
Mask add(Mask m,int type){int a=type/p+1,i=type%p,x=a*i%p,y=a;Mask n=m;for(int j=0;j<p;j++){Mask row=(m>>(j*p))&((1<<p)-1);row=((row<<x)|(row>>(p-x)))&((1<<p)-1);n|=row<<(((j+y)%p)*p);}return n;}
Widths base(Mask m){Widths w;for(int y=0;y<p;y++){int r=(m>>(y*p))&((1<<p)-1);w[y]=r?width[r]:-100;}return w;}
void splits(Key k,int n,int pos,int size,Key a,Widths&w,const vector<pair<int,int>>&v){
 if(pos==int(v.size())){if(!a||size>n/2)return;Key b=k-a;if(!b)return;const auto &u=dp.at(a).w,&z=dp.at(b).w;for(int i=0;i<p;i++)if(u[i]>=0)for(int j=0;j<p;j++)if(z[j]>=0)w[(i+j)%p]=max(int(w[(i+j)%p]),int(u[i])+z[j]);return;}
 auto [i,c]=v[pos];for(int t=0;t<=c&&size+t<=min(n/2,p-1);t++)splits(k,n,pos+1,size+t,a+Key(t)*unit(i),w,v);
}
int main(){
 for(int r=1;r<(1<<p);r++)for(int d=0;d<p;d++){bool ok=false;for(int s=0;s<p;s++){int m=0;for(int j=0;j<=d;j++)m|=1<<((s+j)%p);if((m&r)==r)ok=true;}if(ok){width[r]=d;break;}}
 const int expectedN[]={1,21,189,812,2121,4368,7917,12894,18270,22232,24066,24570,23156,19194,13461,8960,5880,3213,1169,0};
 const int expectedW[]={-100,-100,-100,-100,-100,-100,0,0,1,2,3,4,6,6,7,8,9,10,12};
 vector<Key> prev={0};dp.emplace(0,State{1,base(1)});uint64_t total=1;printf("0 1 -100\n");
 for(int n=1;n<=19;n++){
  unordered_set<Key> candidates;for(Key k:prev){array<int,p> lines{};for(int i=0;i<types;i++)lines[i%p]+=count(k,i);for(int i=0;i<types;i++)if(lines[i%p]<p-1)candidates.insert(k+unit(i));}
  vector<Key> next;int mn=100;
  for(Key k:candidates){bool goodfree=true;Mask mask=0;vector<pair<int,int>> v;
   for(int i=0;i<types;i++)if(int c=count(k,i)){v.emplace_back(i,c);auto it=dp.find(k-unit(i));if(it==dp.end()){goodfree=false;break;}if(!mask)mask=add(it->second.mask,i);}
   if(!goodfree)continue;
   Widths w=base(mask);
   // Every proper subprofile is already good-block-free; only this profile itself can be a new forbidden block.
   if(n<=p-1&&*max_element(w.begin(),w.end())>=n)continue;
   splits(k,n,0,0,0,w,v);int a=*min_element(w.begin(),w.end());mn=min(mn,a);if(n>=2*p-1)assert(a>=n-2*p+2);
   assert(dp.emplace(k,State{mask,w}).second);next.push_back(k);
  }
  assert(int(next.size())==expectedN[n]);if(n<19)assert(mn==expectedW[n]);total+=next.size();printf("%d %zu %d\n",n,next.size(),mn);prev.swap(next);
 }
 assert(prev.empty()&&total==192494);printf("total %llu\n",(unsigned long long)total);
}
