#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstdint>
#include <algorithm>
#include <bitset>
#include <cassert>
using namespace std;
using B=bitset<8192>;
struct Search{
 int h,b,t; vector<int> optional, chosen; B fringe; uint64_t nodes=0;
 B reach(const vector<int>& a){B s; s[0]=1;for(int i=0;i<h;i++){B z;for(int x:a)z|=s<<x;s=z;}return s;}
 bool dfs(int k){++nodes; B s=reach(chosen);if(s[t])return false;if((s&fringe)==fringe)return true;if(k==(int)optional.size())return false;vector<int> maxset=chosen;maxset.insert(maxset.end(),optional.begin()+k,optional.end());if((reach(maxset)&fringe)!=fringe)return false; chosen.push_back(optional[k]);if(dfs(k+1))return true;chosen.pop_back();return dfs(k+1);}
 bool solve(int hh,int bb,int tt){h=hh;b=bb;t=tt;optional.clear();chosen={0,1,b-1,b};fringe.reset();for(int x=0;x<=b;x++)fringe[x]=fringe[(h-1)*b+x]=1;B E=reach(chosen);if(E[t])return false;
 for(int a=2;a<=b-2;a++){chosen.push_back(a);if(!reach(chosen)[t])optional.push_back(a);chosen.pop_back();}
 return dfs(0);}
};
int main(){
 const int expected[]={17,22,32,39,46,53,60};
 Search S;for(int h=3;h<=9;h++){int found=0;S.nodes=0;
 for(int b=h+3;b<=expected[h-3]&&!found;b++){assert(h*b<8192);for(int t=b+1;t<=h*b/2;t++){if(S.solve(h,b,t)){found=b;printf("h=%d b=%d t=%d A=",h,b,t);sort(S.chosen.begin(),S.chosen.end());for(int a:S.chosen)printf("%d,",a);printf(" nodes=%llu\n",(unsigned long long)S.nodes);fflush(stdout);break;}}}
 assert(found==expected[h-3]);}
 puts("All seven exact minima passed.");
}
