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
int permute(int x,int type){int a[6],b[6];for(int i=0;i<6;i++)a[i]=x/p[i]%3;
 b[0]=(a[2]+1)%3;b[1]=a[0];b[2]=a[1];
 if(type<=3){for(int j=3;j<6;j++)b[j]=(a[j]+(j<3+type))%3;}
 else{b[3]=(a[5]+(type==5))%3;b[4]=a[3];b[5]=a[4];}
 int y=0;for(int i=0;i<6;i++)y+=p[i]*b[i];return y;}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1;limit=argc>2?stoull(argv[2]):100000000;
 for(int t=0;t<6;t++){if(only>=0&&only!=t)continue;array<int,W> idx;idx.fill(-1);orbits.clear();
 for(int x=0;x<W;x++)if(idx[x]<0){int y=x;vector<int> orb;do{assert(idx[y]<0);idx[y]=orbits.size();orb.push_back(y);y=permute(y,t);}while(y!=x);assert(orb.size()==9);orbits.push_back(orb);}assert(orbits.size()==N);
 int minball=13,maxball=0;for(int v=0;v<N;v++){int x=orbits[v][0];cover[v]=bit(v);for(int q:p){int d=x/q%3;for(int e=0;e<3;e++)if(e!=d)cover[v]|=bit(idx[x+(e-d)*q]);}minball=min(minball,pop(cover[v]));maxball=max(maxball,pop(cover[v]));}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)assert(bool(cover[i]&bit(j))==bool(cover[j]&bit(i)));
 nodes=0;cutoff=false;chosen.clear();bool found=search(ALL,ALL,8);
 cout<<"type="<<t<<" ball="<<minball<<".."<<maxball<<" nodes="<<nodes<<" cutoff="<<cutoff<<" found="<<found<<endl;
 if(found){vector<int> code;for(int j:chosen)for(int x:orbits[j])code.push_back(x);array<bool,W>covered{};for(int x:code){covered[x]=true;for(int q:p){int d=x/q%3;for(int e=0;e<3;e++)covered[x+(e-d)*q]=true;}}for(bool b:covered)assert(b);for(int x:code)cout<<x<<" ";cout<<endl;return 0;}
 }
}
