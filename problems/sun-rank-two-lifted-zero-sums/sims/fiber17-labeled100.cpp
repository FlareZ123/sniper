// Label-dependent Kneser pool certificate, p17. Adapted from A131's p13 DP.
#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <cstring>
#include <sstream>
#include <cstdint>
#include <random>
#include <set>
#include <cstdlib>
using namespace std;
constexpr int P=17,H=P-1,AA=P,BB=H,K=P,ST=(AA+1)*(BB+1)*(K+1);constexpr uint32_t ALL=(1u<<P)-1;
using A=array<int,P>;
struct Opt{int a,b,k;};
vector<Opt> opts[2*P+1];int M=1;
int ix(int a,int b,int k){return (a*(BB+1)+b)*(K+1)+k;}
void init(){for(int n=0;n<=P+1;n++){
 int old[ST],next[ST];fill(old,old+ST,-1);old[0]=0;
 for(int l=0;l<M;l++){
  int s=(n+M-1-l)/M;vector<array<int,4>> op;
  for(int a=0;a<=s;a++)if(a!=1)for(int b=0;b<=s-a;b++)if(b!=1)
   for(int ra=(a>0);ra<=max(0,a-1);ra++)for(int rb=(b>0);rb<=max(0,b-1);rb++)if(ra+rb<=K)op.push_back({min(H,ra*(a-ra)),min(H,rb*(b-rb)),ra+rb,s-a-b});
  fill(next,next+ST,-1);
  for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)for(int k=0;k<=K;k++)if(old[ix(a,b,k)]>=0)
   for(auto o:op)if(k+o[2]<=K){int id=ix(min(AA,a+o[0]),min(BB,b+o[1]),k+o[2]);next[id]=max(next[id],old[ix(a,b,k)]+o[3]);}
  copy(next,next+ST,old);
 }
 bool ok[ST]{};for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)for(int k=0;k<=K;k++)if(old[ix(a,b,k)]>=0)for(int t=0;t<=old[ix(a,b,k)]&&k+t<=K;t++)ok[ix(a,b,k+t)]=1;
 for(int k=0;k<=K;k++)for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)if(ok[ix(a,b,k)]){
  bool dom=false;for(int x=a;x<=AA&&!dom;x++)for(int y=b;y<=BB;y++)if((x!=a||y!=b)&&ok[ix(x,y,k)]){dom=true;break;}
  if(!dom)opts[n].push_back({a,b,k});
 }
}}
uint32_t rot(uint32_t x,int r){return ((x<<r)|(x>>(P-r)))&ALL;}
bool dp(const A&c){uint32_t old[ST]{},next[ST];old[0]=1;
 for(int j=0;j<P;j++){if(!c[j])continue;memset(next,0,sizeof next);
  for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)for(int k=0;k<=K;k++)if(old[ix(a,b,k)]){
   auto mask=old[ix(a,b,k)];for(auto o:opts[c[j]])if(k+o.k<=K){int id=ix(min(AA,a+o.a),min(BB,b+o.b),k+o.k);next[id]|=rot(mask,j*o.k%P);}
  }
  for(int k=2;k<=K;k++)if(next[ix(AA,BB,k)]&1)return true;
  memcpy(old,next,sizeof old);
 }return false;}
bool canonical(const A&c){for(int u=2;u<P;u++){for(int j=1;j<P;j++){int x=c[(j*u)%P];if(x<c[j])return false;if(x>c[j])break;}}return true;}
vector<A> certificates(const A&c){vector<A> ans;set<A> seen;mt19937 gen(100);
 bool suff[P+1][ST]{};for(int k=0;k<=K;k++)suff[P][ix(0,0,k)]=1;
 for(int j=P-1;j>=0;j--)for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)for(int k=0;k<=K;k++)
   for(auto o:opts[c[j]])if(o.k<=k&&suff[j+1][ix(max(0,a-o.a),max(0,b-o.b),k-o.k)]){suff[j][ix(a,b,k)]=1;break;}
 if(!suff[0][ix(AA,BB,K)])return ans;
 for(int rep=0;rep<2048;rep++){
  A k{};int a=AA,b=BB,h=K;
  for(int j=0;j<P;j++){
   const Opt* sel=nullptr;unsigned n=0;
   for(auto &o:opts[c[j]])if(o.k<=h&&suff[j+1][ix(max(0,a-o.a),max(0,b-o.b),h-o.k)]){++n;if(gen()%n==0)sel=&o;}
   if(!sel)abort();k[j]=sel->k;a=max(0,a-sel->a);b=max(0,b-sel->b);h-=sel->k;
  }
  if(seen.insert(k).second)ans.push_back(k);
 }
 return ans;
}
bool quick(const A&c,const vector<A>&v){array<pair<int,int>,P-1> p;for(int j=1;j<P;j++)p[j-1]={c[j],j};sort(p.begin(),p.end());A lab{};for(int j=1;j<P;j++)lab[j]=p[j-1].second;
 for(auto &z:v){int sum=0;for(int j=1;j<P;j++)sum+=lab[j]*z[j];if(sum%P==0)return true;}return false;}
int main(int argc,char**argv){M=argc>1?atoi(argv[1]):1;if(M<1||M>2)return 2;init();string row;uint64_t n=0,fail=0,slow=0;while(getline(cin,row)){if(row.find(',')==string::npos)continue;for(char&x:row)if(x==',')x=' ';istringstream ss(row);A a;for(auto&x:a)if(!(ss>>x)||x<0||x>P+1)return 3;sort(a.begin()+1,a.end());auto cert=certificates(a);uint64_t nn=0,ff=0,ns=0;do{if(!canonical(a))continue;++nn;if(quick(a,cert))continue;++ns;if(!dp(a)){++ff;for(int x:a)cout<<x<<",";cout<<"\n";}}while(next_permutation(a.begin()+1,a.end()));n+=nn;fail+=ff;slow+=ns;cerr<<"hist labelings "<<nn<<" fail "<<ff<<" slow "<<ns<<" cert "<<cert.size()<<" total "<<n<<" / "<<fail<<"\n";}cerr<<"FINAL "<<n<<" / "<<fail<<" slow "<<slow<<"\n";return fail?1:0;}
