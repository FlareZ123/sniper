#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
#include <tuple>
#include <cstdint>
using namespace std;using U=__uint128_t;
constexpr int Q=127;constexpr U ALL=(U(1)<<127)-1;
U bit(int i){return U(1)<<i;}int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int first(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
int norm(int x){x%=Q;return x<0?x+Q:x;}int inv(int x){for(int i=1;i<Q;i++)if(i*x%Q==1)return i;abort();}
vector<array<int,3>> cubes(){set<array<int,3>> st;for(int a=2;a<=63;a++)for(int b=a+1;b<=63;b++){
 array<int,3>d={1,a,b};set<int> J;for(int k=0;k<8;k++){int s=0;for(int i=0;i<3;i++)if(k>>i&1)s+=d[i];J.insert(s%Q);}if(J.size()!=8)continue;
 array<int,3> c=d;for(int k=0;k<3;k++){array<int,3> z;int t=inv(d[k]);for(int i=0;i<3;i++){int x=d[i]*t%Q;z[i]=min(x,Q-x);}sort(z.begin(),z.end());c=min(c,z);}st.insert(c);
 }return {st.begin(),st.end()};}
array<U,Q> Jshift,coverers,block;array<int,8> J;
vector<int> chosen;long long nodes=0,cap=0,sols=0,limit=0;bool capped=false;
void init(array<int,3> d){for(int k=0;k<8;k++){J[k]=0;for(int i=0;i<3;i++)if(k>>i&1)J[k]+=d[i];J[k]%=Q;}sort(J.begin(),J.end());Jshift.fill(0);coverers.fill(0);block.fill(0);for(int s=0;s<Q;s++)for(int j:J){int x=(s+j)%Q;Jshift[s]|=bit(x);coverers[x]|=bit(s);}for(int s=0;s<Q;s++)for(int t=0;t<Q;t++)if(Jshift[s]&Jshift[t])block[s]|=bit(t);}
bool dfs(U free,U allowed,U holes){
 if(++nodes>cap&&cap){capped=true;return true;}
 int k=15-chosen.size(),h=7-pc(holes);if(!k){if(pc(free)!=h)abort();++sols;cout<<"PACK";for(int s:chosen)cout<<" "<<s;cout<<" R";U r=free|holes;while(r){int x=first(r);r^=bit(x);cout<<" "<<x;}cout<<"\n";return limit&&sols>=limit;}
 if(pc(allowed)<k)return false;
 int mn=9,x=-1;U cand=0;
 U rem=free;while(rem){int i=first(rem);rem^=bit(i);U c=coverers[i]&allowed;int n=pc(c);if(n<mn){mn=n;x=i;cand=c;if(!n)break;}}
 if(x<0)abort();
 while(cand){int s=first(cand);cand^=bit(s);chosen.push_back(s);if(dfs(free&~Jshift[s],allowed&~block[s],holes))return true;chosen.pop_back();}
 if(h>0&&dfs(free^bit(x),allowed&~coverers[x],holes|bit(x)))return true;
 return false;
}
int main(int argc,char**argv){auto ds=cubes();cerr<<"cubes="<<ds.size()<<"\n";int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):ds.size();cap=argc>3?atoll(argv[3]):1000000;limit=argc>4?atoll(argv[4]):1;
 for(int i=start;i<end;i++){auto d=ds[i];init(d);nodes=sols=0;capped=false;chosen={0};cout<<"CUBE "<<i<<" "<<d[0]<<" "<<d[1]<<" "<<d[2]<<"\n";dfs(ALL&~Jshift[0],ALL&~block[0],0);cout<<"END "<<i<<" "<<nodes<<" "<<sols<<" "<<capped<<"\n";cout.flush();}
}
