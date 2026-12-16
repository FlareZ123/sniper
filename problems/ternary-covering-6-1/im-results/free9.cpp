// Exact free-orbit covering search; GCC C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=__uint128_t;
constexpr int N=81,W=729;
constexpr U ALL=(U(1)<<N)-1;
U bit(int i){return U(1)<<i;}
int pop(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int first(U x){uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(x>>64));}
array<U,N> cover;
uint64_t nodes,limit;
vector<int> chosen;
vector<vector<int>> orbits;
bool cutoff;
bool search(U missing,U avail,int k){
 ++nodes;if(nodes>limit){cutoff=true;return false;}
 if(!missing)return true;
 if(k==0||!avail)return false;
 int need=pop(missing),hist[14]={};
 for(U a=avail;a;a&=a-1)++hist[pop(cover[first(a)]&missing)];
 int bound=0,left=k;for(int i=13;i>0&&left>0;--i){int z=min(left,hist[i]);bound+=z*i;left-=z;}
 if(bound<need)return false;
 U choices=0;int degree=100,pivot=-1;
 for(U p=missing;p;p&=p-1){int v=first(p);U q=cover[v]&avail;int d=pop(q);if(d<degree){degree=d;choices=q;pivot=v;if(d<=1)break;}}
 if(!degree)return false;
 U used=choices;int packing=1;
 for(U p=missing&~bit(pivot);p;p&=p-1){U q=cover[first(p)]&avail;if(!q)return false;if(!(q&used)){used|=q;if(++packing>k)return false;}}
 vector<pair<int,int>> order;for(U q=choices;q;q&=q-1){int v=first(q);order.emplace_back(-pop(cover[v]&missing),v);}sort(order.begin(),order.end());
 for(auto [gain,v]:order){avail&=~bit(v);chosen.push_back(v);if(search(missing&~cover[v],avail,k-1))return true;chosen.pop_back();if(cutoff)return false;}
 return false;
}
int p[6]={1,3,9,27,81,243};
// Kernel translation t=(c,c,c,u); generator g=(cycle(0,1,2),f).
struct Type{int c,w;array<int,3>f;};
vector<Type> types(){vector<Type> out;for(int c=0;c<=1;c++)for(int w=0;w<=3;w++){
 if(c==0&&w==0)continue;
 for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int d=0;d<3;d++){
  array<int,3> f={a,b,d};bool valid=true;for(int i=w;i<3;i++)if(f[i]>1)valid=false;
  if(!valid||!is_sorted(f.begin(),f.begin()+w)||!is_sorted(f.begin()+w,f.end()))continue;
  bool span=true;for(int i=w;i<3;i++)if(f[i]!=0)span=false;for(int i=1;i<w;i++)if(f[i]!=f[0])span=false;
  if(span)continue;
  array<int,3> can=f;for(int alpha=1;alpha<=2;alpha++)for(int beta=0;beta<3;beta++){
   auto g=f;for(int i=0;i<w;i++)g[i]=(alpha*g[i]+beta)%3;sort(g.begin(),g.begin()+w);if(g<can)can=g;
  }if(f!=can)continue;
  out.push_back({c,w,f});
 }
}assert(out.size()==17);return out;}
int transform(int x,Type t,int k,int l){int a[6],b[6];for(int i=0;i<6;i++)a[i]=x/p[i]%3;
 for(int i=0;i<3;i++)b[i]=(a[(i+3-k)%3]+l*t.c)%3;
 for(int i=3;i<6;i++)b[i]=(a[i]+k*t.f[i-3]+l*(i-3<t.w))%3;
 int y=0;for(int i=0;i<6;i++)y+=p[i]*b[i];return y;}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1;limit=argc>2?stoull(argv[2]):100000000;
 auto ts=types();for(int j=0;j<int(ts.size());j++){if(only>=0&&only!=j)continue;Type t=ts[j];array<int,W> idx;idx.fill(-1);orbits.clear();
 for(int x=0;x<W;x++)if(idx[x]<0){vector<int> orb;for(int k=0;k<3;k++)for(int l=0;l<3;l++){int y=transform(x,t,k,l);assert(idx[y]<0);idx[y]=orbits.size();orb.push_back(y);}assert(orb.size()==9);orbits.push_back(orb);}assert(orbits.size()==N);
 int minball=13,maxball=0;for(int v=0;v<N;v++){int x=orbits[v][0];cover[v]=bit(v);for(int q:p){int d=x/q%3;for(int e=0;e<3;e++)if(e!=d)cover[v]|=bit(idx[x+(e-d)*q]);}minball=min(minball,pop(cover[v]));maxball=max(maxball,pop(cover[v]));}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)assert(bool(cover[i]&bit(j))==bool(cover[j]&bit(i)));
 nodes=0;cutoff=false;chosen.clear();bool found=search(ALL,ALL,8);
 cout<<"type="<<j<<" c="<<t.c<<" w="<<t.w<<" f="<<t.f[0]<<t.f[1]<<t.f[2]<<" ball="<<minball<<".."<<maxball<<" nodes="<<nodes<<" cutoff="<<cutoff<<" found="<<found<<endl;
 if(found){vector<int> code;for(int j:chosen)for(int x:orbits[j])code.push_back(x);array<bool,W>covered{};for(int x:code){covered[x]=true;for(int q:p){int d=x/q%3;for(int e=0;e<3;e++)covered[x+(e-d)*q]=true;}}for(bool b:covered)assert(b);for(int x:code)cout<<x<<" ";cout<<endl;return 0;}
 }
}
