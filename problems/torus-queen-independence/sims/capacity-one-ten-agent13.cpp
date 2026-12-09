// Exact cost-six modular meet-in-the-middle certificate.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using U=uint64_t;
struct Rec { U key,code; bool operator<(const Rec& b)const{return key<b.key||(key==b.key&&code<b.code);} };
vector<Rec> T; vector<int>w;vector<U> v;U target;
constexpr U mask3=(1ULL<<4)|(1ULL<<7)|(1ULL<<10), mask5=0x111111111111ULL<<13;
U add(U a,U b){
 U s=(a&~15ULL)+(b&~15ULL); U h3=((s+mask3)>>2)&mask3;
 U h5=((s+3*mask5)>>3)&mask5;
 return (s-3*h3-5*h5)|((a^b)&15ULL);
}
U neg(U a){U t=a&15;for(int j=0;j<3;j++){int pos=4+3*j;U x=(a>>pos)&7;t|=((3-x)%3)<<pos;}for(int j=0;j<12;j++){int pos=13+4*j;U x=(a>>pos)&15;t|=((5-x)%5)<<pos;}return t;}
void dfs(int start,int cost,U key,U code){if(cost==6){T.push_back({key,code});return;}for(int i=start;i<(int)w.size();i++)if(cost+w[i]<=6)dfs(i,cost+w[i],add(key,v[i]),(code<<7)|(i+1));}
int main(){int n;cin>>n>>target;w.resize(n);v.resize(n);for(int i=0;i<n;i++)cin>>w[i]>>v[i];
 // Independently verify the packed arithmetic for all column pairs against per-field arithmetic.
 for(U a:v)for(U b:v){U c=(a^b)&15;for(int j=0;j<3;j++){int p=4+3*j;c|=((((a>>p)&7)+((b>>p)&7))%3)<<p;}for(int j=0;j<12;j++){int p=13+4*j;c|=((((a>>p)&15)+((b>>p)&15))%5)<<p;}if(add(a,b)!=c)return 2;}
 T.reserve(30000000);dfs(0,0,0,0);cerr<<"PARTIALS "<<T.size()<<endl;sort(T.begin(),T.end());cerr<<"SORTED"<<endl;
 uint64_t pairs=0;vector<array<int,12>> out;
 for(size_t i=0;i<T.size();){size_t j=i+1;while(j<T.size()&&T[j].key==T[i].key)++j;U need=add(target,neg(T[i].key));if(need>=T[i].key){auto lo=lower_bound(T.begin()+i,T.end(),Rec{need,0});auto hi=upper_bound(lo,T.end(),Rec{need,~0ULL});for(size_t k=i;k<j;k++)for(auto it=lo;it!=hi;it++){if(need==T[i].key&&it->code<T[k].code)continue;++pairs;array<int,12>a{};int h=0;for(U c:{T[k].code,it->code})while(c){a[h++]=(c&127);c>>=7;}sort(a.begin(),a.end());out.push_back(a);}}i=j;}
 sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());cerr<<"PAIRS "<<pairs<<" SOLUTIONS "<<out.size()<<endl;for(auto a:out){for(int x:a)if(x)cout<<x-1<<' ';cout<<'\n';}
}
