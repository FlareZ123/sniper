#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <cstring>
#include <sstream>
#include <cstdint>
#include <random>
#include <set>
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
struct Cert{A k;};
vector<Cert> certificates(A c){
 vector<Cert> ans;set<A> seen;mt19937 gen(131);
 for(int r=-1;r<P;r++){
  A x=c;if(r<0){if(!x[0])continue;--x[0];}else{if(x[r]<=M)continue;x[r]-=2;}
  bool suff[P+1][STATES]{};for(int k=0;k<=H;k++)suff[P][ix(0,0,k)]=1;
  for(int j=P-1;j>=0;j--)for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H;k++)
   for(auto o:opts[x[j]])if(o.k<=k&&suff[j+1][ix(max(0,a-o.a),max(0,b-o.b),k-o.k)]){suff[j][ix(a,b,k)]=1;break;}
  if(!suff[0][ix(H,H,H)])continue;
  for(int rep=0;rep<256;rep++){
   A k{};int a=H,b=H,h=H;
   for(int j=0;j<P;j++){
    const Opt* sel=nullptr;unsigned n=0;
    for(auto &o:opts[x[j]])if(o.k<=h&&suff[j+1][ix(max(0,a-o.a),max(0,b-o.b),h-o.k)]){++n;if(gen()%n==0)sel=&o;}
    if(!sel)abort();k[j]=sel->k;a=max(0,a-sel->a);b=max(0,b-sel->b);h-=sel->k;
   }
   if(r>=0)k[r]++;if(seen.insert(k).second)ans.push_back({k});
  }
 }
 return ans;
}
bool quick(const A&c,const vector<Cert>&v){
 array<pair<int,int>,P-1> p;for(int j=1;j<P;j++)p[j-1]={c[j],j};sort(p.begin(),p.end());
 A lab{};for(int j=1;j<P;j++)lab[j]=p[j-1].second;
 for(auto &z:v){int sum=0;for(int j=1;j<P;j++)sum+=lab[j]*z.k[j];if(sum%P==0)return true;}return false;
}
int ft[12][6]={{0}};
void initft(){for(int n=0;n<12;n++)for(int r=0;r<6;r++)ft[n][r]=11;
 ft[7][3]=9;ft[8][2]=9;ft[8][3]=6;ft[8][4]=5;
 ft[9][2]=7;ft[9][3]=3;ft[9][4]=1;
 ft[10][2]=5;ft[10][3]=ft[10][4]=ft[10][5]=0;
 ft[11][2]=3;ft[11][3]=ft[11][4]=ft[11][5]=0;}
bool freiman(A c){
 int lay[P][4]{};for(int j=0;j<P;j++)for(int l=0;l<M;l++)lay[j][l]=(c[j]+M-1-l)/M;
 for(int j=0;j<P;j++)for(int l=0;l<M;l++){
  int n=lay[j][l];if(n<7)continue;lay[j][l]=0;
  for(int r=2;r<=n/2;r++){int need=ft[n][r];if(need>H)continue;int K=P-r,target=(P-r*j%P)%P;
   int8_t old[P+1][P],next[P+1][P];memset(old,-1,sizeof old);old[0][0]=0;
   for(int a=0;a<P;a++)for(int b=0;b<M;b++)if(lay[a][b]){int s=lay[a][b];memset(next,-1,sizeof next);
    for(int k=0;k<=K;k++)for(int q=0;q<P;q++)if(old[k][q]>=0)for(int t=0;t<=s&&k+t<=K;t++){int qq=(q+t*a)%P;next[k+t][qq]=max<int>(next[k+t][qq],min(H,old[k][q]+t*(s-t)));}
    memcpy(old,next,sizeof old);
   }
   for(int k=0;k<=K;k++)if(old[k][target]>=need){lay[j][l]=n;return true;}
  }lay[j][l]=n;
 }return false;
}
int main(int argc,char**argv){M=argc>1?atoi(argv[1]):1;if(M<1||M>4)return 2;bool useF=argc<=2||atoi(argv[2]);init();initft();string row;long long n=0,fail=0,slow=0;while(getline(cin,row)){if(row.find(',')==string::npos)continue;for(char&x:row)if(x==',')x=' ';istringstream ss(row);A a;for(auto&x:a)if(!(ss>>x)||x<0||x>M*P)return 3;sort(a.begin()+1,a.end());auto cert=certificates(a);long long nn=0,ff=0,ns=0;do{if(!canonical(a))continue;++nn;if(quick(a,cert))continue;++ns;if(!test(a)&&(!useF||!freiman(a))){++ff;for(int x:a)cout<<x<<",";cout<<"\n";}}while(next_permutation(a.begin()+1,a.end()));n+=nn;fail+=ff;slow+=ns;cerr<<"hist labelings "<<nn<<" fail "<<ff<<" slow "<<ns<<" cert "<<cert.size()<<" total "<<n<<" / "<<fail<<"\n";}cerr<<"FINAL "<<n<<" / "<<fail<<" slow "<<slow<<"\n";}
