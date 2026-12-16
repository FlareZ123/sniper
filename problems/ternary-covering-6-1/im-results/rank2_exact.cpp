// Exact finite search for a rank-two translation-invariant ternary 72-cover.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=__uint128_t;
constexpr int N=81;
constexpr U ALL=(U(1)<<N)-1;
U bit(int i){return U(1)<<i;}
int pop(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int first(U x){uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(x>>64));}
int mod(int x){return (x%3+3)%3;}
array<U,N> cover;
uint64_t nodes;
vector<int> chosen;
// avail excludes previously rejected choices, so branches partition all completions.
bool search(U missing,U avail,int k){
 ++nodes;
 if(!missing)return true;
 if(k==0||pop(avail)<1)return false;
 int need=pop(missing), hist[14]={};
 for(U a=avail;a;a&=a-1)++hist[pop(cover[first(a)]&missing)];
 int bound=0,left=k;for(int i=13;i>0&&left>0;--i){int z=min(left,hist[i]);bound+=z*i;left-=z;}
 if(bound<need)return false;
 U choices=0; int degree=100; int pivot=-1;
 for(U p=missing;p;p&=p-1){int v=first(p);U q=cover[v]&avail;int d=pop(q);if(d<degree){degree=d;choices=q;pivot=v;if(d<=1)break;}}
 if(!degree)return false;
 // Greedily pack missing points whose available-center sets are disjoint.
 U used=choices;int packing=1;
 for(U p=missing&~bit(pivot);p;p&=p-1){U q=cover[first(p)]&avail;if(!q)return false;if(!(q&used)){used|=q;if(++packing>k)return false;}}
 vector<pair<int,int>> order;for(U q=choices;q;q&=q-1){int v=first(q);order.emplace_back(-pop(cover[v]&missing),v);}sort(order.begin(),order.end());
 for(auto [gain,v]:order){avail&=~bit(v);chosen.push_back(v);if(search(missing&~cover[v],avail,k-1))return true;chosen.pop_back();}
 return false;
}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1;int id=0;for(int a=1;a<=6;++a)for(int b=1;b<=a;++b)for(int c=0;c<=b;++c)for(int d=0;d<=c;++d){int z=6-a-b-c-d;if(z<0)continue;int thisid=id++;if(only>=0&&only!=thisid)continue;
 vector<array<int,2>> cols={{1,0},{0,1}};for(int j=0;j<z;++j)cols.push_back({0,0});for(int j=1;j<a;++j)cols.push_back({1,0});for(int j=1;j<b;++j)cols.push_back({0,1});for(int j=0;j<c;++j)cols.push_back({1,1});for(int j=0;j<d;++j)cols.push_back({1,2});assert(cols.size()==6);
 for(int x=0;x<N;++x){cover[x]=bit(x);for(int j=0;j<6;++j)for(int e=1;e<=2;++e){int y=0,p=1;for(int l=2;l<6;++l){int delta=j<2?-e*cols[l][j]:e*(j==l);y+=mod((x/p)%3+delta)*p;p*=3;}cover[x]|=bit(y);}}
 for(int x=0;x<N;++x)for(int y=0;y<N;++y)assert(bool(cover[x]&bit(y))==bool(cover[y]&bit(x)));
 nodes=0;chosen={0};bool found=search(ALL&~cover[0],ALL&~bit(0),7);
 cout<<thisid<<" class "<<z<<","<<a<<","<<b<<","<<c<<","<<d<<" ball="<<pop(cover[0])<<" nodes="<<nodes<<" found="<<found<<endl;
 if(found){for(int v:chosen)cout<<v<<" ";cout<<endl;return 1;}
 }if(only<0)assert(id==20);return 0;}
