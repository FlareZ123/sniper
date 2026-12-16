#include <array>
#include <map>
#include <set>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using Key=array<int,9>;
struct Info {int count=0;set<pair<int,int>> ab;set<int> ratios;vector<array<int,5>> profiles;};
map<Key,Info> M;
int p=17,mu[4]={1,4,13,16}, m4[64][5],m8[64][9],inv[17];int cnt[17];array<int,5> s;uint64_t total=0,valid=0;
void rec(int depth,int start,array<int,5> h){if(depth==5){++total;if(h[1]||h[2]||h[3]||!h[0]||!h[4])return;++valid;int A=h[0],B=h[4];Key k{};for(int id:s)for(int j=0;j<9;++j)k[j]=(k[j]+m8[id][j])%17;k[0]=(k[0]-A*A%17+17)%17;k[4]=(k[4]-A*B%17+17)%17;k[8]=(k[8]-B*B%17+17)%17;for(int &x:k)x=x*inv[A*B%17]%17;auto &v=M[k];v.count++;v.ab.emplace(A,B);v.ratios.insert(A*inv[B]%17);v.profiles.push_back(s);return;}for(int id=start;id<=64-(5-depth);++id){int t=id/4+1;if(cnt[t]==3)continue;++cnt[t];s[depth]=id;auto h2=h;for(int j=0;j<5;++j)h2[j]=(h2[j]+m4[id][j])%17;rec(depth+1,id+1,h2);--cnt[t];}}
int main(){for(int a=1;a<17;++a)for(int b=1;b<17;++b)if(a*b%17==1)inv[a]=b;for(int id=0;id<64;++id){int t=id/4+1,c=mu[id%4],z=1;for(int j=0;j<9;++j){if(j<5)m4[id][j]=c*z%17;m8[id][j]=c*c*z%17;z=z*t%17;}}
rec(0,0,{});map<int,int> h,h2,h3;for(auto &[k,v]:M){h[v.count]++;h2[v.ab.size()]++;h3[v.ratios.size()]++;}cout<<"total "<<total<<" valid "<<valid<<" Q classes "<<M.size()<<"\n";for(auto [a,b]:h)cout<<"profiles "<<a<<":"<<b<<"\n";for(auto [a,b]:h2)cout<<"AB "<<a<<":"<<b<<"\n";for(auto [a,b]:h3)cout<<"ratios "<<a<<":"<<b<<"\n";for(auto &[k,v]:M){if(v.ratios.size()>1){for(int x:k)cout<<x<<",";cout<<" ratios ";for(int x:v.ratios)cout<<x<<",";cout<<"\n";}}

assert(total==7623552&&valid==896&&M.size()==224);for(auto &[k,v]:M)assert(v.count==4&&v.ab.size()==4&&v.ratios.size()==1);
set<array<int,20>> lines;
for(auto a=M.begin();a!=M.end();++a)for(auto b=next(a);b!=M.end();++b){array<int,20> r{};r[0]=1;Key v{};int pivot=-1;for(int j=0;j<9;++j){v[j]=(b->first[j]-a->first[j]+17)%17;if(v[j]&&pivot<0)pivot=j;}assert(pivot>=0);int scale=inv[v[pivot]];for(int &x:v)x=x*scale%17;for(int j=0;j<9;++j){r[1+j]=(a->first[j]-a->first[pivot]*v[j]%17+17)%17;r[11+j]=v[j];}assert(lines.insert(r).second);}
assert(lines.size()==24976);cout<<"affine lines "<<lines.size()<<"; no collinear triple\n";
}
