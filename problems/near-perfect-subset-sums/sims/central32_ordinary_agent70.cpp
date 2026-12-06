#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <numeric>
#include <cstdint>
#include <set>
#include <map>
#include <cassert>
using namespace std;
using Sig=array<int,10>;
const int z[10]={1,2,3,0,1,2,3,4,5,6};
int mod(int a,int p){a%=p;return a<0?a+p:a;}
vector<int> buckets[8][7];
Sig canon(const Sig& a){Sig best;best.fill(6);for(int u=1;u<7;u++)for(int j=0;j<7;j++)for(int t:{1,5}){
 Sig b{};for(int i=0;i<3;i++){int w=u*z[i]%7;int j2=w<=3?w:7-w;b[j2-1]=mod((w<=3?1:-1)*t*a[i],6);}
 for(int i=0;i<7;i++)b[3+mod(u*(i-j),7)]=mod(t*(a[3+i]-a[3+j]),6);
 best=min(best,b);
 }return best;}
struct Constraint{array<int,8> c;int r;bool operator<(const Constraint&b)const{return c!=b.c?c<b.c:r<b.r;}};
struct Solver{
 vector<Constraint> cs;vector<Constraint> groups[8];array<int,8> order{};int val[8]={};uint64_t nodes[9]={};int solutions=0;uint64_t sample=0;bool constant_bad=false;
 void add(const Sig&sig,bool elementary){
  vector<int> cls[7][6];for(int l=0;l<7;l++)for(int b:buckets[3][l]){int s=0;for(int j=0;j<10;j++)if(b>>j&1)s+=sig[j];cls[l][s%6].push_back(b);}
  set<Constraint> unique;
  for(int l=0;l<7;l++)for(int q=0;q<6;q++)for(int x:cls[l][q])for(int y:cls[l][q])if(x<y){
    Constraint con{};int low=0,j2=0;
    for(int j=0;j<10;j++){int d=(x>>j&1)-(y>>j&1);low+=d*z[j];if(j!=0 && j!=3)con.c[j2++]=d;}
    assert(low%7==0);con.r=elementary?0:mod(-low/7,7);
    // normalize first nonzero coefficient positive, for duplicate merging
    int p=0;while(p<8&&!con.c[p])p++;
    if(p==8){if(con.r==0)constant_bad=true;continue;}
    if(con.c[p]<0){for(int&v:con.c)v=-v;con.r=mod(-con.r,7);}
    unique.insert(con);
  }
  cs.assign(unique.begin(),unique.end());
 }
 void init(){
  // select variable permutation by maximizing cumulative completed constraint counts at early depths;
  // exact DP over subsets, prioritize earlier pruning by powers of 7 decreasing with depth.
  int count[256]={};for(auto &c:cs){int m=0;for(int j=0;j<8;j++)if(c.c[j])m|=1<<j;for(int s=0;s<256;s++)if((m&s)==m)count[s]++;}
  uint64_t dp[256]={};int prev[256]={};uint64_t w[9];w[8]=1;for(int j=7;j>=0;j--)w[j]=w[j+1]*7;
  for(int s=1;s<256;s++){int k=__builtin_popcount(s);bool first=true;for(int j=0;j<8;j++)if(s>>j&1){int u=s^(1<<j);uint64_t a=dp[u]+w[k]*count[s];if(first||a>dp[s]){dp[s]=a;prev[s]=j;first=false;}}}
  int s=255;for(int j=7;j>=0;j--){order[j]=prev[s];s^=1<<prev[s];}
  for(auto c:cs){Constraint a{};a.r=c.r;int k=-1;for(int j=0;j<8;j++){a.c[j]=c.c[order[j]];if(a.c[j])k=j;}assert(k>=0);if(a.c[k]<0){for(int&v:a.c)v=-v;a.r=mod(-a.r,7);}groups[k].push_back(a);}
 }
 void dfs(int depth){nodes[depth]++;if(depth==8){solutions++;return;}
  unsigned forbidden=0;for(auto &c:groups[depth]){int r=c.r;for(int j=0;j<depth;j++)r-=c.c[j]*val[j];forbidden|=1u<<mod(r,7);if(forbidden==127)return;}
  for(int x=0;x<7;x++)if(!(forbidden>>x&1)){val[depth]=x;dfs(depth+1);}
 }
};
int main(){
 for(int b=0;b<1024;b++){int s=0;for(int j=0;j<10;j++)if(b>>j&1)s+=z[j];buckets[__builtin_popcount(b>>3)][s%7].push_back(b);}
 vector<int> masks;for(int t=0;t<1024;t++)if(!(t&8)){bool ok=1;for(int k=0;k<=7;k++)for(int l=0;l<7;l++){int a[2]={};for(int b:buckets[k][l])a[__builtin_parity(b&t)]++;if(max(a[0],a[1])>21)ok=0;}if(ok)masks.push_back(t);}
 cerr<<"normalized parity masks "<<masks.size()<<"\n";assert(masks.size()==77);
 set<Sig> reps;int total=0;
 for(int t:masks){for(int u=0;u<19683;u++){
  Sig a{};int v=u;for(int j=0;j<10;j++)if(j!=3){int x=v%3;v/=3;a[j]=x+3*((x^(t>>j))&1);}
  int residue[1024]={};for(int b=1;b<1024;b++){int j=__builtin_ctz(b);residue[b]=(residue[b^(1<<j)]+a[j])%6;}
  bool ok=1;for(int k=2;k<=3 && ok;k++)for(int l=0;l<7 && ok;l++){int c[6]={};for(int b:buckets[k][l])if(++c[residue[b]]>7){ok=0;break;}}
  if(ok){total++;reps.insert(canon(a));}
 }}
 cerr<<"normalized C6 signatures "<<total<<", orbits "<<reps.size()<<"\n";assert(total==5754 && reps.size()==86);
 for(bool elementary:{false,true}){
 cerr<<(elementary?"C7 x C7":"C49")<<"\n";
 uint64_t nodes=0;int i=0,sol=0;map<int,int> hist;for(auto &a:reps){Solver s;s.add(a,elementary);if(!s.constant_bad){s.init();s.dfs(0);}i++;uint64_t n=accumulate(s.nodes,s.nodes+9,0ULL);nodes+=n;sol+=s.solutions;hist[s.cs.size()]++;if(i%10==0||s.solutions)cerr<<i<<"/"<<reps.size()<<" constraints="<<s.cs.size()<<" nodes="<<n<<" total_nodes="<<nodes<<" solutions="<<s.solutions<<"\n";if(s.solutions){cout<<"SURVIVOR";for(int x:a)cout<<" "<<x;cout<<" "<<s.solutions<<"\n";}}
 cerr<<"total nodes "<<nodes<<", solutions "<<sol<<"\n";
 assert(sol==0);assert(nodes==(elementary?1060748ULL:1055874ULL));
 }
 cerr<<"PASS\n";
}
