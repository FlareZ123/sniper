#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <limits>
using namespace std;
constexpr int p=7,types=p*(p-1)/2;
using Mask=uint64_t;
int width[1<<p];
Mask add(Mask m,int type){int a=type/p+1, i=type%p, x=a*i%p,y=a;Mask n=m;for(int j=0;j<p;j++){Mask row=(m>>(j*p))&((1<<p)-1);row=((row<<x)|(row>>(p-x)))&((1<<p)-1);n|=row<<(((j+y)%p)*p);}return n;}
int maxwidth(Mask m){int z=0;for(int y=0;y<p;y++)z=max(z,width[(m>>(y*p))&((1<<p)-1)]);return z;}
struct Block{array<int,types> c{};int k;};
vector<Block> minimal;
array<int,types> c{};
void blocks(int lo,int k,Mask m){if(k>=2&&maxwidth(m)>=k){for(auto &b:minimal){bool ok=true;for(int i=0;i<types;i++)if(b.c[i]>c[i]){ok=false;break;}if(ok)return;}minimal.push_back({c,k});return;}if(k==p-1)return;for(int i=lo;i<types;i++){c[i]++;blocks(i,k+1,add(m,i));c[i]--;}}
vector<vector<int>> supports;
void gen(int a,vector<int>&s){if(a==(p-1)/2){supports.push_back(s);return;}gen(a+1,s);for(int i=0;i<p;i++){s.push_back(a*p+i);gen(a+1,s);int inv=1;while(inv*(a+1)%p!=1)inv++;s.push_back(a*p+(i+inv)%p);gen(a+1,s);s.pop_back();s.pop_back();}}
uint64_t states=0,bad=0;int maxbad=0;array<int,p> line{};
using Key=uint64_t;using Widths=array<int8_t,p>;
struct State{Mask mask=0;Widths w;};
vector<Key> layer[p*(p-1)+1];
unordered_map<Key,State> dp;
void addstate(const vector<int>&s,const vector<int>&a,int n){Key k=0;for(int i=0;i<int(s.size());i++)k|=Key(a[i])<<(3*s[i]);layer[n].push_back(k);}

void test(const vector<int>&s,const vector<vector<int>>&forbid,vector<int>&a,int pos,int n){
 // all prefixes which avoid forbidden blocks; max count after full assignments
 if(pos==int(s.size())){states++;addstate(s,a,n);if(n>=13){bad++;if(n>maxbad){maxbad=n;cout<<"bad n="<<n<<" ";for(int i=0;i<pos;i++)cout<<s[i]<<":"<<a[i]<<" ";cout<<"\n";}}return;}
 int i=s[pos]%p;
 for(int x=1;x+line[i]<=p-1;x++){a[pos]=x;line[i]+=x;bool ok=true;for(auto&f:forbid){if(f[pos]==0)continue;bool has=true;for(int j=0;j<=pos;j++)if(a[j]<f[j]){has=false;break;}if(has){for(int j=pos+1;j<int(s.size());j++)if(f[j]){has=false;break;}}if(has){ok=false;break;}}
 if(ok)test(s,forbid,a,pos+1,n+x);
 line[i]-=x;
 }
 a[pos]=0;
}
void splits(Key k,int n,int pos,int size,Key a,Widths&w,const vector<pair<int,int>>&v){
 if(pos==int(v.size())){if(!a||size>n/2)return;Key b=k-a;if(!b)return;auto &u=dp.at(a).w,&z=dp.at(b).w;for(int i=0;i<p;i++)if(u[i]>=0)for(int j=0;j<p;j++)if(z[j]>=0)w[(i+j)%p]=max(int(w[(i+j)%p]),int(u[i])+z[j]);return;}
 auto [i,c]=v[pos];for(int t=0;t<=c&&size+t<=min(n/2,p-1);t++)splits(k,n,pos+1,size+t,a+(Key(t)<<(3*i)),w,v);
}
void finish(){const int expectedN[]={1,21,189,812,2121,4368,7917,12894,18270,22232,24066,24570,23156,19194,13461,8960,5880,3213,1169};const int expectedW[]={-100,-100,-100,-100,-100,-100,0,0,1,2,3,4,6,6,7,8,9,10,12};dp.reserve(states*2);uint64_t fails=0;for(int n=0;n<=maxbad;n++){int mn=100;for(Key k:layer[n]){State s;vector<pair<int,int>> v;for(int i=0;i<types;i++)if(int c=(k>>(3*i))&7)v.emplace_back(i,c);if(k){int i=v[0].first;Key prev=k-(Key(1)<<(3*i));s.mask=add(dp.at(prev).mask,i);}else s.mask=1;
 for(int y=0;y<p;y++){int r=(s.mask>>(y*p))&((1<<p)-1);s.w[y]=r?width[r]:-100;}splits(k,n,0,0,0,s.w,v);int a=*min_element(s.w.begin(),s.w.end());mn=min(mn,a);if(n>=13&&a<n-12){fails++;if(fails<10){cout<<"fail "<<n<<" "<<k<<" ";for(int x:s.w)cout<<x<<",";cout<<"\n";}}assert(dp.emplace(k,s).second);}
 assert(int(layer[n].size())==expectedN[n]&&mn==expectedW[n]);cout<<"layer "<<n<<" count "<<layer[n].size()<<" min "<<mn<<" fails "<<fails<<"\n";}assert(fails==0);cout<<"total failures "<<fails<<"\n";}
int main(){for(int r=1;r<(1<<p);r++)for(int d=0;d<p;d++){bool ok=false;for(int s=0;s<p;s++){int m=0;for(int j=0;j<=d;j++)m|=1<<((s+j)%p);if((m&r)==r)ok=true;}if(ok){width[r]=d;break;}}
blocks(0,0,1); // minimal may include supersets of blocks discovered later: harmless
cerr<<"forbidden blocks "<<minimal.size()<<"\n";
vector<int> s;gen(0,s);cerr<<"supports "<<supports.size()<<"\n";
for(auto &s:supports){vector<vector<int>> forbid;for(auto &b:minimal){int n=0;vector<int> f;for(int i:s){f.push_back(b.c[i]);n+=b.c[i];}if(n==b.k)forbid.push_back(f);}vector<int> a(s.size());test(s,forbid,a,0,0);}
assert(states==192494&&bad==51877&&maxbad==18);cout<<"states "<<states<<" bad "<<bad<<" maxbad "<<maxbad<<"\n";finish();}
