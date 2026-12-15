#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;constexpr int p=47,n=15;constexpr U ALL=(1ULL<<p)-1;int pc(U x){return __builtin_popcountll(x);}U rot(U x,int d){d=(d+p)%p;return d?((x<<d)|(x>>(p-d)))&ALL:x;}
U B,nb;int m,c,k;array<U,p> N;array<int,n> labels;vector<U> allowed;unordered_set<U> us,as;uint64_t anchorNodes=0,anchorLeaves=0,uniqueU=0,ubReject=0,aNodes=0,aleaves=0,exactPack=0,pass=0;
bool cheap(U u,int deficit){array<int,n+1> h{};for(int z=0;z<p;z++)h[max(0,pc(N[z]&u)-deficit)]++;int count=0,cost=0;for(int i=0;i<=n&&count<c;i++){int j=min(h[i],c-count);count+=j;cost+=i*j;}return count==c&&cost<=n;}
void anchors(U z,U u,int last,int depth){++anchorNodes;if(pc(u)<m)return;if(depth==k){++anchorLeaves; // choose one translation representative of the anchor set
 for(U x=z&~1ULL;x;x&=x-1)if(rot(z,-__builtin_ctzll(x))<z)return;
 if(!us.insert(u).second)return;++uniqueU;if(!cheap(u,pc(u)-m)){++ubReject;return;}allowed.push_back(u);return;}
 for(int a=last+1;a<=p-(k-depth);a++)anchors(z|(1ULL<<a),u&~N[a],a,depth+1);
}
bool pack(vector<int>&masks,int avail,int need){if(need<=0)return true;if(pc(avail)<2*need)return false;int bit=0,sz=1000;for(int v=avail;v;v&=v-1){int b=v&-v,t=0;for(int q:masks)if((q&b)&&((q&avail)==q))++t;if(t&&t<sz){sz=t;bit=b;}}if(!bit)return false;for(int q:masks)if((q&bit)&&((q&avail)==q))if(pack(masks,avail^q,need-1))return true;return pack(masks,avail^bit,need);}
bool check(U a){++aleaves;if(!as.insert(a).second)return false;if(!cheap(a,0))return false;int zeros=0,singles=0;vector<int> masks;for(int x=0;x<p;x++){U q=a&N[x];if(!q){++zeros;continue;}int mask=0;for(int i=0;i<n;i++)if(a>>( (x-labels[i]+p)%p)&1)mask|=1<<i;assert(pc(mask)==pc(q));if(pc(mask)==1)singles|=mask;else masks.push_back(mask);}int need=c-zeros-pc(singles);if(need<=0)return true;int avail=((1<<n)-1)^singles;if(pc(avail)<2*need)return false;sort(masks.begin(),masks.end());masks.erase(unique(masks.begin(),masks.end()),masks.end());++exactPack;return pack(masks,avail,need);}
// Enumerate every subset obtained by omitting exactly j points.
bool omit(U u,U choices,int j){++aNodes;if(!j)return check(u);if(pc(choices)<j)return false;for(U v=choices;v;v&=v-1){if(pc(v)<j)break;U bit=v&-v;if(omit(u^bit,v^bit,j-1))return true;}return false;}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);if(!in)return 2;int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):10000000;int flags,idx=0;while(in>>B>>flags){if(idx>=hi)break;int id=idx++;if(id<lo)continue;nb=0;int t=0;for(U v=B;v;v&=v-1){int b=__builtin_ctzll(v);labels[t++]=b;nb|=1ULL<<((p-b)%p);}assert(t==n);for(int x=0;x<p;x++)N[x]=rot(nb,x);
 for(m=15;m<=17;m++)if(flags>>(m-15)&1){c=36-m;k=c-n;us.clear();as.clear();allowed.clear();anchors(1,ALL^N[0],0,1);for(U u:allowed)if(omit(u,u,pc(u)-m)){cerr<<"WITNESS B="<<B<<" m="<<m<<"\n";return 1;}++pass;}
 if((id+1)%10==0)cerr<<"done "<<id+1<<" cases "<<pass<<" anchors "<<anchorNodes<<" leaves "<<anchorLeaves<<" uniqueU "<<uniqueU<<" boundRejected "<<ubReject<<" A nodes "<<aNodes<<" A leaves "<<aleaves<<" pack "<<exactPack<<"\n";
}if(hi<10000000&&idx!=hi)return 2;cout<<"PASS shapes "<<lo<<".."<<idx<<" cases "<<pass<<" anchor nodes "<<anchorNodes<<" leaves "<<anchorLeaves<<" uniqueU "<<uniqueU<<" boundRejected "<<ubReject<<" A nodes "<<aNodes<<" A leaves "<<aleaves<<" pack "<<exactPack<<"\n";}
