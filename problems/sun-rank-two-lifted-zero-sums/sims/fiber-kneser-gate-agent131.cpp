#include <array>
#include <vector>
#include <iostream>
#include <cstring>
#include <sstream>
#include <algorithm>
#include <cstdint>
using namespace std;
constexpr int P=11,H=10,AA=11,BB=10,K=11,ST=(AA+1)*(BB+1)*(K+1);
using A=array<int,P>;
struct O{int a,b,k;};vector<O> opts[4*P+1];int M=1;
int ix(int a,int b,int k){return (a*(BB+1)+b)*(K+1)+k;}
void init(){for(int n=0;n<=M*P;n++){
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
 for(int k=0;k<=K;k++)for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)if(ok[ix(a,b,k)]){bool dom=false;for(int x=a;x<=AA&&!dom;x++)for(int y=b;y<=BB;y++)if((x!=a||y!=b)&&ok[ix(x,y,k)]){dom=true;break;}if(!dom)opts[n].push_back({a,b,k});}
}}
uint16_t rot(uint16_t x,int r){return ((x<<r)|(x>>(P-r)))&((1<<P)-1);}
bool kneser(A c){uint16_t old[ST]{},next[ST];old[0]=1;for(int j=0;j<P;j++){if(!c[j])continue;memset(next,0,sizeof next);for(int a=0;a<=AA;a++)for(int b=0;b<=BB;b++)for(int k=0;k<=K;k++)if(old[ix(a,b,k)]){auto mask=old[ix(a,b,k)];for(auto o:opts[c[j]])if(k+o.k<=K){int id=ix(min(AA,a+o.a),min(BB,b+o.b),k+o.k);next[id]|=rot(mask,j*o.k%P);}}for(int k=2;k<=K;k++)if(next[ix(AA,BB,k)]&1)return true;memcpy(old,next,sizeof old);}return false;}
int main(int argc,char**argv){M=argc>1?atoi(argv[1]):1;if(M<1||M>4)return 2;init();string row;long long n=0,f=0;while(getline(cin,row)){if(row.find(',')==string::npos)continue;for(char&x:row)if(x==',')x=' ';istringstream ss(row);A a;for(auto&x:a)if(!(ss>>x)||x<0||x>M*P)return 3;++n;if(!kneser(a)){++f;for(int x:a)cout<<x<<",";cout<<"\n";}}cerr<<"FINAL "<<n<<" / "<<f<<"\n";}
