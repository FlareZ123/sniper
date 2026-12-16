// Independent enumeration of affine-normalized subsets, using incremental pair counts.
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <vector>
using namespace std;
int r,n,universe,best=0;uint64_t leaves=0;vector<int> s,cand;array<unsigned char,64> count{};
void search(int i,int rem,int nDiff){
 if(!rem){++leaves;if(nDiff>best)best=nDiff;return;}
 for(int j=i;j<=(int)cand.size()-rem;++j){int v=cand[j],added=0;for(int u:s)added+=count[u^v]++==0;s.push_back(v);search(j+1,rem-1,nDiff+added);s.pop_back();for(int u:s)--count[u^v];}
}
void run(int rr,int nn,int target,uint64_t total){r=rr;n=nn;universe=1<<r;best=0;leaves=0;count.fill(0);s={0};cand.clear();for(int i=0;i<r;++i)s.push_back(1<<i);for(int i=1;i<universe;++i)if(i&(i-1))cand.push_back(i);int d=0;for(int i=0;i<(int)s.size();++i)for(int j=0;j<i;++j)d+=count[s[i]^s[j]]++==0;search(0,n-s.size(),d);printf("r=%d n=%d max=%d leaves=%llu\n",r,n,best,(unsigned long long)leaves);assert(best==target&&leaves==total);}
int main(){run(5,9,28,2600);run(6,12,57,4187106);run(6,13,62,36288252);}
