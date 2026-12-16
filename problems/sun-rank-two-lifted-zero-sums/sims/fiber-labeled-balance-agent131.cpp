#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <cstring>
#include <sstream>
#include <cstdint>
using namespace std;
constexpr int P=11,H=P-1,STATES=P*P*P;
using A=array<int,P>;
struct Opt{int a,b,k;};
vector<Opt> opts[4*P+1];int M=1;
int ix(int a,int b,int k){return (a*P+b)*P+k;}
void init(){for(int n=0;n<=M*P;n++){
 int old[STATES],next[STATES];fill(old,old+STATES,-1);old[0]=0;
 for(int l=0;l<M;l++){
  int s=(n+M-1-l)/M;vector<array<int,4>> op;
  for(int a=0;a<=s;a++)if(a!=1)for(int b=0;b<=s-a;b++)if(b!=1)
   for(int ra=(a>0);ra<=max(0,a-1);ra++)for(int rb=(b>0);rb<=max(0,b-1);rb++)if(ra+rb<=H)op.push_back({min(H,ra*(a-ra)),min(H,rb*(b-rb)),ra+rb,s-a-b});
  fill(next,next+STATES,-1);
  for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H;k++)if(old[ix(a,b,k)]>=0)
   for(auto o:op)if(k+o[2]<=H){int id=ix(min(H,a+o[0]),min(H,b+o[1]),k+o[2]);next[id]=max(next[id],old[ix(a,b,k)]+o[3]);}
  copy(next,next+STATES,old);
 }
 bool ok[STATES]{};for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H;k++)if(old[ix(a,b,k)]>=0)for(int t=0;t<=old[ix(a,b,k)]&&k+t<=H;t++)ok[ix(a,b,k+t)]=1;
 for(int k=0;k<=H;k++)for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)if(ok[ix(a,b,k)]){
  bool dom=false;for(int x=a;x<=H&&!dom;x++)for(int y=b;y<=H;y++)if((x!=a||y!=b)&&ok[ix(x,y,k)]){dom=true;break;}
  if(!dom)opts[n].push_back({a,b,k});
 }
}}
uint16_t rot(uint16_t x,int r){return ((x<<r)|(x>>(P-r)))&((1<<P)-1);}
bool dp(A c,int target){uint16_t old[STATES]{},next[STATES];old[0]=1;
 for(int j=0;j<P;j++){if(!c[j])continue;memset(next,0,sizeof next);
  for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H;k++)if(old[ix(a,b,k)]){
   auto mask=old[ix(a,b,k)];for(auto o:opts[c[j]])if(k+o.k<=H){int id=ix(min(H,a+o.a),min(H,b+o.b),k+o.k);next[id]|=rot(mask,j*o.k%P);}
  }
  for(int k=2;k<=H;k++)if(next[ix(H,H,k)]&(1<<target))return true;
  memcpy(old,next,sizeof old);
 }return false;}
bool test(A c){if(c[0]){c[0]--;if(dp(c,0))return true;c[0]++;}for(int j=0;j<P;j++)if(c[j]>M){c[j]-=2;if(dp(c,(P-j)%P))return true;c[j]+=2;}return false;}
bool canonical(const A&c){for(int u=2;u<P;u++){for(int j=1;j<P;j++){int x=c[(j*u)%P];if(x<c[j])return false;if(x>c[j])break;}}return true;}
int main(int argc,char**argv){M=argc>1?atoi(argv[1]):1;if(M<1||M>4)return 2;init();string row;long long n=0,fail=0;while(getline(cin,row)){if(row.find(',')==string::npos)continue;for(char&x:row)if(x==',')x=' ';istringstream ss(row);A a;for(auto&x:a)if(!(ss>>x)||x<0||x>M*P)return 3;sort(a.begin()+1,a.end());long long nn=0,ff=0;do{if(!canonical(a))continue;++nn;if(!test(a)){++ff;if(ff<=20){for(int x:a)cout<<x<<",";cout<<"\n";}}}while(next_permutation(a.begin()+1,a.end()));n+=nn;fail+=ff;cerr<<"hist labelings "<<nn<<" fail "<<ff<<" total "<<n<<" / "<<fail<<"\n";}cerr<<"FINAL "<<n<<" / "<<fail<<"\n";}