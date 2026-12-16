// Exact bounded endpoint repair for K_{4,4} P3; no SAT solver needed.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <climits>
#include <cstring>
#include <utility>
#include <unordered_map>
using namespace std;
using U=unsigned;using ll=long long;
const int seed[2][8]={{12579920,14675970,12049443,12013956,14615129,8914139,86747,1204817},{12055792,14641411,9597465,9588818,4391641,14442499,10743809,1332306}};
int T[128], allowed[128], pc[256];
int def[64]; ll nodes=0,prunes=0,maxdepth=0; int K;
int ix(int s,int b,int h){return s*64+b*8+h;}
struct View {int a,c,n,b[8],act[8],rem[8];};
View makeview(int a,int c){View v{a,c,0,{},{},{}}; for(int b=0;b<8;++b)if(b!=a&&b!=c){int j=v.n++;v.b[j]=b;for(int h=0;h<8;++h)if(h!=a&&h!=b&&h!=c){int l=ix(0,b,h),r=ix(1,b,h);if(T[l]!=a&&T[r]!=c){v.act[j]|=1<<h;if((allowed[l]>>a&1)||(allowed[r]>>c&1))v.rem[j]|=1<<h;}}}return v;}
// exact lower bound on local edits, ignoring damage to other views.
int deficit(const View&v,bool frozen){int best=99;int A[8],B[8],RA[8],RB[8],n=0;for(int j=0;j<v.n;++j)if((v.act[j]&15)&&(v.act[j]&240)){A[n]=v.act[j]&15;B[n]=v.act[j]&240;RA[n]=A[n]&~v.rem[j];RB[n]=B[n]&~v.rem[j];++n;}auto dfs=[&](auto&&self,int i,int used,int forced,int co)->void{if(co>=best)return;if(i==n){best=co;return;}int a=A[i],b=B[i],fa=RA[i],fb=RB[i];int ca=pc[a&used],cb=pc[b&used];if(ca>cb){swap(a,b);swap(fa,fb);swap(ca,cb);}if(!frozen||!(fa&forced))self(self,i+1,used|a,forced|fa,co+ca);if(!frozen||!(fb&forced))self(self,i+1,used|b,forced|fb,co+cb);};dfs(dfs,0,0,0,0);return best;}
// Core = two implication paths through clauses with selected shared hub.
vector<int> core(const View&v){int n=2*v.n,dist[16][16],next[16][16];vector<int> atoms[16][16];for(int i=0;i<n;++i)for(int j=0;j<n;++j){dist[i][j]=(i==j?0:9999);next[i][j]=-1;}
 for(int j=0;j<v.n;++j)for(int k=j+1;k<v.n;++k)for(int s=0;s<2;++s){int mask=v.act[j]&v.act[k]&(s?240:15);if(!mask)continue;int best=99;vector<int> ba;for(int h=0;h<8;++h)if(mask>>h&1){vector<int> aa;for(int b:{v.b[j],v.b[k]})for(int e=0;e<2;++e){int g=ix(e,b,h),x=e?v.c:v.a;if(allowed[g]>>x&1)aa.push_back(g*8+x);}if((int)aa.size()<best){best=aa.size();ba=aa;}}
 for(auto [p,q]:{pair{2*j+s,2*k+1-s},pair{2*k+s,2*j+1-s}}){dist[p][q]=1+best*16;next[p][q]=q;atoms[p][q]=ba;}}
 for(int k=0;k<n;++k)for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(dist[i][j]>dist[i][k]+dist[k][j]){dist[i][j]=dist[i][k]+dist[k][j];next[i][j]=next[i][k];}
 vector<int> best;bool found=false;for(int i=0;i<n;i+=2)if(next[i][i+1]>=0&&next[i+1][i]>=0){vector<int> a;for(auto [p,q]:{pair{i,i+1},pair{i+1,i}}){while(p!=q){int w=next[p][q];auto& r=atoms[p][w];a.insert(a.end(),r.begin(),r.end());p=w;}}sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());if(!found||a.size()<best.size()){best=a;found=true;}}if(!found){cerr<<"core missing\n";exit(3);}return best;
}
void recalc(){for(int a=0;a<8;++a)for(int c=0;c<8;++c)def[a*8+c]=deficit(makeview(a,c),false);}
// A future edit can hit only one row (left) or one column (right).
// Thus matching on currently bad views adds their local lower bounds.
bool matchprune(const int d[64],int rem){
 int masks[8]={}, ub[9]={}, rows[8],nr=0;
 for(int a=0;a<8;++a){int m=0;for(int c=0;c<8;++c)if(d[a*8+c]>0)m|=1<<c;if(m){masks[a]=m;rows[nr++]=a;}}
 for(int i=1;i<nr;++i)for(int j=i;j>0&&pc[masks[rows[j]]]<pc[masks[rows[j-1]]];--j)swap(rows[j],rows[j-1]);
 for(int i=nr-1;i>=0;--i){int a=rows[i],mx=0;for(int c=0;c<8;++c)mx=max(mx,d[a*8+c]);ub[i]=ub[i+1]+mx;}
 auto dfs=[&](auto&&self,int i,int used,int total)->bool{if(total>rem)return true;if(i==nr||total+ub[i]<=rem)return false;int a=rows[i],m=masks[a]&~used;while(m){int c=__builtin_ctz(m);m&=m-1;if(self(self,i+1,used|1<<c,total+d[a*8+c]))return true;}return self(self,i+1,used,total);};
 return dfs(dfs,0,0,0);
}
// A second lower bound: any completion must hit every selected core.
// Exact set-cover relaxation (ignore incompatible outputs of one endpoint entry).
bool coverprune(const vector<vector<int>>& cores,int rem){
 int n=cores.size(); if(n>64)return false;
 uint64_t full=n==64?~uint64_t(0):(uint64_t(1)<<n)-1;
 uint64_t atom[1024]={};for(int i=0;i<n;++i)for(int a:cores[i])atom[a]|=uint64_t(1)<<i;
 vector<uint64_t> masks;for(auto m:atom)if(m)masks.push_back(m);
 sort(masks.begin(),masks.end());masks.erase(unique(masks.begin(),masks.end()),masks.end());
 vector<uint64_t> mx;for(auto a:masks){bool sub=false;for(auto b:masks)if(a!=b&&(a&b)==a){sub=true;break;}if(!sub)mx.push_back(a);}
 vector<uint64_t> by[64];for(auto m:mx)for(int i=0;i<n;++i)if(m>>i&1)by[i].push_back(m);
 auto dfs=[&](auto&&self,uint64_t need,int k)->bool{
  if(!need)return true;if(!k)return false;
  int largest=0;for(auto m:mx)largest=max(largest,__builtin_popcountll(need&m));if(k*largest<__builtin_popcountll(need))return false;
  int best=-1;for(int i=0;i<n;++i)if(need>>i&1){if(best<0||by[i].size()<by[best].size())best=i;}
  for(auto m:by[best])if(self(self,need&~m,k-1))return true;
  return false;
 };
 return !dfs(dfs,full,rem);
}
void emit(){cout<<"SAT\n";for(int s=0;s<2;++s){for(int b=0;b<8;++b){int q=0;for(int h=0;h<8;++h)q+=T[ix(s,b,h)]<<(3*h);cout<<q<<" ";}cout<<"\n";}cout.flush();}
bool search(int rem){++nodes;maxdepth=max(maxdepth,(ll)K-rem);if(nodes%100000==0)cerr<<"nodes "<<nodes<<" prunes "<<prunes<<" depth "<<K-rem<<"\n";int d[64]={};vector<int> best;bool bad=false;int highest=0;for(int j=0;j<64;++j)if(def[j]){bad=true;auto v=makeview(j/8,j%8);d[j]=deficit(v,true);if(d[j]>rem){++prunes;return false;}}
 if(!bad){emit();return true;}if(matchprune(d,rem)){++prunes;return false;}
 vector<vector<int>> cores;
 for(int j=0;j<64;++j)if(d[j]){auto a=core(makeview(j/8,j%8));cores.push_back(a);if(a.empty()){++prunes;return false;}if(best.empty()||a.size()<best.size()||(a.size()==best.size()&&d[j]>highest)){best=a;highest=d[j];}}
 if(coverprune(cores,rem)){++prunes;return false;}
 int saved_def[64];copy(def,def+64,saved_def);
 for(int a:best){int g=a/8,x=a%8,y=T[g],sav=allowed[g];if(!(sav>>x&1)){cerr<<"bad branch\n";exit(4);}T[g]=x;allowed[g]=0;int s=g/64,b=g/8%8,h=g%8;for(int p=0;p<8;++p)if(p!=b&&p!=h){for(int v:{x,y}){int j=s?p*8+v:v*8+p;def[j]=deficit(makeview(j/8,j%8),false);}}
  if(search(rem-1))return true;
  T[g]=y;allowed[g]=sav&~(1<<x);copy(saved_def,saved_def+64,def);}
 for(int a:best)allowed[a/8]|=1<<(a%8);
 return false;
}
int main(int argc,char**argv){K=argc>1?atoi(argv[1]):6;for(int i=0;i<256;++i)pc[i]=__builtin_popcount(i);for(int s=0;s<2;++s)for(int b=0;b<8;++b)for(int h=0;h<8;++h){int g=ix(s,b,h);T[g]=seed[s][b]>>(3*h)&7;allowed[g]=h==b?0:255&~((1<<h)|(1<<b)|(1<<T[g]));}recalc();auto st=chrono::steady_clock::now();bool ok=search(K);cout<<"bound "<<K<<" result "<<(ok?"SAT":"UNSAT")<<" nodes "<<nodes<<" prunes "<<prunes<<" maxdepth "<<maxdepth<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";return ok?10:20;}
