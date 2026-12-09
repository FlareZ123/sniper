#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <numeric>
using namespace std;
using U=uint64_t;
int n;using P=array<int,16>;U fac[16];
P trans(P p,int t,int d,bool rev){P q{};for(int i=0;i<n;i++)q[i]=(d*(p[rev?n-1-i:i]-t)+n)%n;return q;}
P canon(P p){P a=trans(p,p[0],1,false),b=trans(p,p[0],-1,false),c=trans(p,p[n-1],1,true),d=trans(p,p[n-1],-1,true);return min(min(a,b),min(c,d));}
U rankp(P p){U r=0;unsigned seen=1;for(int i=1;i<n;i++){int v=p[i];int small=v-__builtin_popcount(seen&((1u<<v)-1));r+=U(small)*fac[n-1-i];seen|=1u<<v;}return r;}
P unrank(U r){P p{};unsigned unused=((1u<<n)-1)^1u;for(int i=1;i<n;i++){int k=r/fac[n-1-i];r%=fac[n-1-i];unsigned t=unused;while(k--)t&=t-1;int v=__builtin_ctz(t);p[i]=v;unused^=1u<<v;}return p;}
bool good(int a,int b){return abs(a-b)==1||abs(a-b)==n-1;}
void printp(P p){for(int i=0;i<n;i++)cout<<p[i]<<(i+1==n?'\n':' ');}
int main(int argc,char**argv){assert(argc==2);n=atoi(argv[1]);assert(n>=3&&n<=13);fac[0]=1;for(int i=1;i<=n;i++)fac[i]=fac[i-1]*i;U size=fac[n-1];vector<bool> seen(size);vector<uint32_t> q;assert(size<=UINT32_MAX);P start{};iota(start.begin(),start.begin()+n,0);auto add=[&](P p){U r=rankp(canon(p));if(!seen[r])seen[r]=true,q.push_back(r);};add(start);for(size_t z=0;z<q.size();z++){P p=unrank(q[z]);for(int dir=0;dir<2;dir++){for(int i=2;i<n;i++)if(good(p[i-1],p[i])){reverse(p.begin(),p.begin()+i);add(p);reverse(p.begin(),p.begin()+i);}reverse(p.begin(),p.begin()+n);}if(z%1000000==0&&z)cerr<<"BFS "<<z<<" / "<<q.size()<<endl;}
U total=0,bad=0;for(U r=0;r<size;r++){P p=unrank(r);if(canon(p)!=p)continue;total++;if(!seen[r]){bad++;printp(p);}}
cerr<<"n="<<n<<" reached_orbits="<<q.size()<<" total_orbits="<<total<<" bad_orbits="<<bad<<endl;
}
