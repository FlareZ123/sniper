#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using I=__int128_t;
using Pat=array<int,4>;
struct Move {uint32_t next; int tag;};
string dec(I x){if(x==0)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
uint32_t suf(int x,int y,int z){return x|(y<<5)|(z<<10);}
int main(){Pat a{0,1,2,3};constexpr int h=20,D=h+5;do{Pat ac;for(int i=0;i<4;i++)ac[i]=3-a[i];if(a>ac)continue;Pat b{a[3],a[0],a[1],a[2]};unordered_map<uint32_t,I> cur,next;cur[suf(a[1],a[2],a[3])|(1u<<17)]=1;cur[suf(b[1],b[2],b[3])|(1u<<17)]=1;for(int x:a)cout<<x;cout<<" 0 -2 0\n";for(int d=1;d<=D;d++){int n=d+3;vector<vector<Move>> cache(32768);I c=0,u=0,rh=0;next.clear();next.reserve(cur.size()*2);for(auto [key,count]:cur){int s=key&32767,gap=(key>>15)&3,bits=key>>17;int old=bits&1,reset=(bits>>3)&1,shift=(bits<<1)&15;auto &trans=cache[s];if(trans.empty()){int x=s&31,y=(s>>5)&31,z=s>>10;for(int r=0;r<=n;r++){Pat v{x+(x>=r),y+(y>=r),z+(z>=r),r},p{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)p[i]+=v[j]<v[i];int tag=p==a?1:p==b?-1:0;trans.push_back({suf(v[1],v[2],v[3]),tag});}}for(auto [ns,tag]:trans){if(tag){int w=old-reset;c+=count*w*tag;u+=count*w;if(d>=h && d-1-gap<h)rh+=count;next[ns|((shift|reset)<<17)]+=count;}else if(gap<2){next[ns|((gap+1)<<15)|((shift|old)<<17)]+=count;}}}for(int x:a)cout<<x;cout<<" "<<dec(c)<<" "<<dec(u)<<" "<<dec(rh)<<"\n";cur.swap(next);}}while(next_permutation(a.begin(),a.end()));}
