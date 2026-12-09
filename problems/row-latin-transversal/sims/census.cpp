#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using P=array<int,8>;
int n,k,full; vector<P> perms; vector<int> reps; P rows[8]; uint64_t E; uint64_t nodes=0; bool stop; uint64_t all; uint64_t hist[65]={}, minext[9]={}; int maxbad=0;
uint64_t rect[256][256];
bool hall(uint64_t e){
    unsigned nbr[8]; for(int i=0;i<n;i++)nbr[i]=full ^ ((e>>(i*n))&full);
    for(int i=0;i<n;i++)if(!nbr[i])return true;
    for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(__builtin_popcount(nbr[i]|nbr[j])<2)return true;
    for(int s=1;s<=full;s++){if(__builtin_popcount((unsigned)s)<3)continue;unsigned m=0;for(int a=s;a;a&=a-1)m|=nbr[__builtin_ctz((unsigned)a)];if(__builtin_popcount(m)<__builtin_popcount((unsigned)s))return true;}
    return false;
}
void dfs(int d,int c,int s){++nodes;if(d==k){auto e=E|rect[full^c][full^s];if(e!=E){E=e;if(E==all)stop=true;}return;}
    for(int a=full^c;a && !stop;a&=a-1){int i=__builtin_ctz((unsigned)a),b=1<<rows[d][i];if(!(s&b))dfs(d+1,c|(1<<i),s|b);}
}
int maxmatch(uint64_t e){int mt[8];fill(mt,mt+8,-1);int result=0;for(int u=0;u<n;u++){int seen=0;auto aug=[&](auto&& self,int i)->bool{unsigned b=(full^((e>>(i*n))&full))&~seen;while(b){int j=__builtin_ctz(b);b&=b-1;if(seen>>j&1)continue;seen|=1<<j;if(mt[j]<0||self(self,mt[j])){mt[j]=i;return true;}}return false;};result+=aug(aug,u);}return result;}
uint64_t cases=0,fail=0;void enumerate(int d,int first){if(d==k){++cases;E=0;stop=false;dfs(0,0,0);hist[__builtin_popcountll(E)]++;int bad=maxmatch(E);minext[n-bad]++;if(bad>maxbad){maxbad=bad;cerr<<"worst "<<n-bad<<" ";for(int i=0;i<k;i++){for(int j=0;j<n;j++)cerr<<rows[i][j];cerr<<" ";}cerr<<" E="<<E<<"\n";}if(!hall(E)){++fail;cerr<<"FAIL ";for(int i=0;i<k;i++){for(int j=0;j<n;j++)cerr<<rows[i][j];cerr<<" ";}cerr<<"\n";exit(1);}return;}for(int p=first;p<(int)perms.size();p++){rows[d]=perms[p];enumerate(d+1,p);}}
vector<int> cycle(P p){vector<int> a;int seen=0;for(int i=0;i<n;i++)if(!(seen>>i&1)){int len=0,j=i;do{seen|=1<<j;++len;j=p[j];}while(j!=i);a.push_back(len);}sort(a.begin(),a.end());return a;}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):6;assert(n>=3&&n<=8);k=n-2;full=(1<<n)-1;all=n==8?~0ULL:((1ULL<<(n*n))-1);P p{};for(int i=0;i<n;i++)p[i]=i;do{perms.push_back(p);}while(next_permutation(p.begin(),p.begin()+n));vector<vector<int>> seen;for(int i=0;i<(int)perms.size();i++){auto a=cycle(perms[i]);if(find(seen.begin(),seen.end(),a)==seen.end()){seen.push_back(a);reps.push_back(i);}}
for(int c=0;c<=full;c++)for(int s=0;s<=full;s++){uint64_t e=0;for(int i=0;i<n;i++)if(c>>i&1)e|=uint64_t(s)<<(n*i);rect[c][s]=e;}
rows[0]=perms[0];if(k==1)enumerate(1,0);else for(int r:reps){rows[1]=perms[r];enumerate(2,0);}cout<<"n="<<n<<" reps="<<reps.size()<<" prefixes="<<cases<<" nodes="<<nodes<<" failures="<<fail<<"\n";for(int i=0;i<=n*n;i++)if(hist[i])cout<<i<<":"<<hist[i]<<" ";cout<<"\n";for(int i=0;i<=n;i++)if(minext[i])cout<<i<<":"<<minext[i]<<" ";cout<<"\n";}
