#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;constexpr int p=47,n=15,INF=1000000;constexpr U ALL=(1ULL<<p)-1;int pc(U x){return __builtin_popcountll(x);}U rot(U x,int d){d=(d+p)%p;return d?((x<<d)|(x>>(p-d)))&ALL:x;}
int f(int w){int ans=0;for(int t=1;t<=w;t++)ans=max(ans,w+2-t-2*w/t);return ans;}
bool gapPossible(int g,int k,const vector<int>&F){array<int,p> dp,nd;dp.fill(INF);dp[0]=0;for(int j=0;j<k;j++){nd=dp;for(int i=0;i<=g;i++)if(dp[i]<=390)for(int a=1;a<(int)F.size()&&a+i<=g;a++)nd[i+a]=min(nd[i+a],dp[i]+F[a]);dp=nd;if(dp[g]<=390)return true;}return false;}
int main(int argc,char**argv){if(argc!=2)return 2;ifstream in(argv[1]);if(!in)return 2;U B;int flags;int cases=0,shapes=0,tot=0;while(in>>B>>flags){++tot;for(int e=1;e<=23&&flags;e++){int inv=1;while(inv*e%p!=1)++inv;U b=0;vector<int> v;for(U u=B;u;u&=u-1){int x=__builtin_ctzll(u)*inv%p;b|=1ULL<<x;v.push_back(x);}sort(v.begin(),v.end());int gmax=v[0]+p-v.back();for(int i=1;i<n;i++)gmax=max(gmax,v[i]-v[i-1]);int span=p-gmax,w=pc(b&rot(b,1));vector<int> F(span);for(int g=1;g<span;g++)for(int u=1;u<=g;u++)F[g]+=pc(b&(rot(b,-u)|rot(b,g+1-u)));int lim=w?13-f(w):47;for(int m=15;m<=17;m++)if(flags>>(m-15)&1){int c=36-m;if(!gapPossible(p-m,min(m,lim),F)||!gapPossible(p-c,min(c,lim),F))flags&=~(1<<(m-15));}}if(flags){++shapes;cases+=pc(flags);cout<<B<<" "<<flags<<"\n";}}cerr<<"gap input "<<tot<<" survivors "<<shapes<<" cases "<<cases<<"\n";}
