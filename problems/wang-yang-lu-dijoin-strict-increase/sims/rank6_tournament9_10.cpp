#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <unordered_set>
#include <map>
#include <fstream>
using namespace std;
using U=uint64_t;
inline int pos(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
inline bool backward(U m,int i,int j){return (m>>pos(i,j))&1;}
inline bool arc(U m,int i,int j){return i<j?!backward(m,i,j):backward(m,i,j);}
U clique(int subset,int n){U m=0;for(int j=1;j<n;j++)if((subset>>j)&1)for(int i=0;i<j;i++)if((subset>>i)&1)m|=1ull<<pos(i,j);return m;}
U src_residual(U mask,int v,int n,bool sink=false){
 int in=0;for(int i=0;i<n;i++)if(i!=v&&(arc(mask,i,v)^sink))in|=1<<i;
 mask^=clique(in,n);
 U m=0;int b=0;for(int j=1;j<n;j++)if(j!=v)for(int i=0;i<j;i++)if(i!=v){m|=((mask>>pos(i,j))&1ull)<<b++;}return m;
}
inline U xor_perm64(U x,int s){
 if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);
 if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);
 if(s&4)x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);
 if(s&8)x=((x&0x00ff00ff00ff00ffULL)<<8)|((x>>8)&0x00ff00ff00ff00ffULL);
 if(s&16)x=((x&0x0000ffff0000ffffULL)<<16)|((x>>16)&0x0000ffff0000ffffULL);
 if(s&32)x=(x<<32)|(x>>32);
 return x;
}
vector<U> inv2table8(){const int n=8;const int N=1<<22;vector<U>a(N,0),b(N,0);array<int,n>p;iota(p.begin(),p.end(),0);do{U x=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(p[i]>p[j])x|=1ull<<pos(i,j);a[x>>6]|=1ull<<(x&63);}while(next_permutation(p.begin(),p.end()));vector<U>cl;for(int i=0;i<(1<<n);i++)cl.push_back(clique(i,n));sort(cl.begin(),cl.end());cl.erase(unique(cl.begin(),cl.end()),cl.end());
 for(int r=0;r<2;r++){fill(b.begin(),b.end(),0);for(U c:cl){int hi=c>>6,lo=c&63;for(int i=0;i<N;i++)b[i^hi]|=xor_perm64(a[i],lo);}swap(a,b);U ct=0;for(auto x:a)ct+=__builtin_popcountll(x);cerr<<"8: inv<="<<r+1<<" count "<<ct<<"/"<<(1ull<<28)<<"\n";}
 return a;
}
inline bool getbit(const vector<U>&a,U m){return (a[m>>6]>>(m&63))&1;}
U canon(U m,int n){
 vector<vector<int>> colors(1);for(int i=0;i<n;i++)colors[0].push_back(i);
 for(;;){vector<vector<int>> newc;for(auto &cell:colors){map<vector<int>,vector<int>> groups;for(int v:cell){vector<int> sig;for(auto& part:colors){int a=0;for(int w:part)if(v!=w&&arc(m,v,w))a++;sig.push_back(a);}groups[sig].push_back(v);}for(auto&kv:groups)newc.push_back(kv.second);}if(newc.size()==colors.size())break;colors.swap(newc);}
 U best=~0ull;vector<int> p;
 auto rec=[&](auto&&self,int k)->void{if(k==(int)colors.size()){U z=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(arc(m,p[j],p[i]))z|=1ull<<pos(i,j);best=min(best,z);return;}auto cell=colors[k];sort(cell.begin(),cell.end());int old=p.size();do{p.insert(p.end(),cell.begin(),cell.end());self(self,k+1);p.resize(old);}while(next_permutation(cell.begin(),cell.end()));};rec(rec,0);return best;
}
vector<U> reps(int n){vector<U>a={0};for(int d=2;d<=n;d++){unordered_set<U> b;int sh=(d-1)*(d-2)/2;for(U m:a)for(int j=0;j<(1<<(d-1));j++)b.insert(canon(m|(U(j)<<sh),d));a.assign(b.begin(),b.end());sort(a.begin(),a.end());cerr<<"reps "<<d<<" "<<a.size()<<"\n";}return a;}
inline bool easy9(const vector<U>&a,U m){for(int v=0;v<9;v++)for(int s=0;s<2;s++)if(getbit(a,src_residual(m,v,9,s)))return true;return false;}
U wedge9(int x,int y,int n){U z=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if((((x>>i)&1)*((y>>j)&1))^(((x>>j)&1)*((y>>i)&1)))z|=1ull<<pos(i,j);return z;}
bool single_cover(const vector<U>&a,U m,int x,int n){int all=(1<<n)-1;U c=clique(x,n),sw=wedge9(x,all,n);for(int j=0;j<4;j++){U z=m^((j&1)?c:0)^((j&2)?sw:0);if(easy9(a,z))return true;}
 // Place extra immediately before last vertex or immediately after first vertex.
 for(int v=0;v<n;v++){U w=wedge9(x,1<<v,n);for(int j=0;j<4;j++){U z=m^w^((j&1)?c:0)^((j&2)?sw:0);bool sink=!(j&2);if(getbit(a,src_residual(z,v,n,sink)))return true;}}
 return false;
}
int main(){
 auto a=inv2table8();auto r8=reps(8);unordered_set<U> hardset;U count=0;
 for(U m:r8)for(int j=0;j<256;j++){U z=m|(U(j)<<28);if(!easy9(a,z)){hardset.insert(canon(z,9));count++;}}
 cerr<<"hard 9 extensions "<<count<<", representatives "<<hardset.size()<<"\n";
 vector<U>hard(hardset.begin(),hardset.end());sort(hard.begin(),hard.end());U cases=0,fail=0;
 for(U m:hard)for(int j=0;j<512;j++){U z=m^clique(511^j,9)^(U(j)<<36);cases++;bool ok=false;for(int v=0;v<10&&!ok;v++)for(int s=0;s<2&&!ok;s++)if(easy9(a,src_residual(z,v,10,s)))ok=true;if(!ok){cerr<<"fail 10 mask "<<z<<"\n";fail++;}}
 cerr<<"10 cases "<<cases<<", failures "<<fail<<"\n";
 U good[10]={},bad[10]={};for(U m:hard)for(int x=1;x<512;x++){int h=__builtin_popcount(x);if(single_cover(a,m,x,9))good[h]++;else bad[h]++;}
 for(int h=1;h<=9;h++)cout<<h<<" good "<<good[h]<<" bad "<<bad[h]<<"\n";
 for(int h=1;h<=8;h++)fail+=bad[h];return fail!=0;
}
