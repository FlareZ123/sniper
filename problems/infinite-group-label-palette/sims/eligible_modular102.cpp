// A102, 2026-12-10. Exact finite closure for signed eligible 2-tree expansions.
// g++ -std=c++17 -O3 -Wall -Wextra eligible_modular102.cpp -o check && ./check
// All operations are finite Boolean relations; no random search is used.
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <set>
#include <string>
using U=std::uint64_t;
// Type 0=-1, 1=0, 2=+1. Sign reversal compresses nine ordered pairs to five.
constexpr int block[3][3]={{0,2,1},{3,4,3},{1,2,0}};
constexpr int left[5]={0,0,0,1,1},right[5]={0,2,1,0,1};
// State q+4*k: residue q, upper bound k on incident matched double pieces.
// Mask index 2*f+g: lower bounds f,g on existence of a free sign.
struct Rel {std::array<std::array<U,4>,5> b{};};
bool sub(const Rel&a,const Rel&b){
 for(int j=0;j<5;j++)for(int f=0;f<4;f++)if(a.b[j][f]&~b.b[j][f])return false;
 return true;
}
int mod4(int x){return ((x%4)+4)%4;}
void require(bool p,const char*s){if(!p){std::fprintf(stderr,"FAIL %s\n",s);std::exit(1);}}
Rel bundle(int m,int d){
 Rel z;
 for(int j=0;j<5;j++){
  int t=left[j],u=right[j];if(d&&t==u)continue;
  for(int k=0;k<=1;k++){
   if(k&&!(t+u==2&&t!=u))continue;
   int singles=m-k;
   for(int x=0;x<=singles;x++){
    int y=singles-x;
    // a=+1: active direct has head at left, cancels one right single;
    // a=-1: head at right; a=0: inactive (or absent) direct.
    for(int a=-1;a<=1;a++){
     if(a&&(!d||(a==1&&!y)||(a==-1&&!x)))continue;
     int p=mod4(x+k+(a!=0)),q=mod4(y+k+(a!=0));
     for(int i=k;i<=1;i++)for(int h=k;h<=1;h++)
      for(int f=0;f<=int(x+a>0);f++)for(int g=0;g<=int(y-a>0);g++)
       z.b[j][2*f+g]|=U(1)<<(8*(p+4*i)+q+4*h);
    }
   }
  }
 }
 return z;
}
// Accepted boundary residues after local r returning triangles and l direct leaves.
int allowed(int t,int r,int l,int f){
 int z=0;
 for(int R=r;R<=2*r;R++){
  z|=1<<mod4((t==1?2-l:1)-R);
  if(t!=1&&l&&(f||R<2*r))z|=1<<mod4(-R); // one opposite-sign extreme leaf
 }
 return z;
}
unsigned char compat[16][8],transf[16][256];
// Shift a 64-bit relation by a singleton, dropping cap sums greater than one.
U shift(U v,int p){
 int a=p/8,b=p%8;
 if(a&4)v=(v&0xffffffffULL)<<32;
 if(b&4)v=(v&0x0f0f0f0f0f0f0f0fULL)<<4;
 switch(a&3){
 case 1:v=((v&0x00ffffff00ffffffULL)<<8)|((v&0xff000000ff000000ULL)>>24);break;
 case 2:v=((v&0x0000ffff0000ffffULL)<<16)|((v&0xffff0000ffff0000ULL)>>16);break;
 case 3:v=((v&0x000000ff000000ffULL)<<24)|((v&0xffffff00ffffff00ULL)>>8);break;
 }
 switch(b&3){
 case 1:v=((v&0x7777777777777777ULL)<<1)|((v&0x8888888888888888ULL)>>3);break;
 case 2:v=((v&0x3333333333333333ULL)<<2)|((v&0xccccccccccccccccULL)>>2);break;
 case 3:v=((v&0x1111111111111111ULL)<<3)|((v&0xeeeeeeeeeeeeeeeeULL)>>1);break;
 }
 return v;
}
U conv(U a,U b){
 if(__builtin_popcountll(a)>__builtin_popcountll(b))std::swap(a,b);
 U out=0;while(a){int p=__builtin_ctzll(a);a&=a-1;out|=shift(b,p);if(out==~U(0))break;}
 return out;
}
Rel parallel(const Rel&a,const Rel&b){
 Rel z;
 for(int j=0;j<5;j++)for(int f=0;f<4;f++)for(int g=0;g<4;g++)
  if((f&g)==0)z.b[j][f|g]|=conv(a.b[j][f],b.b[j][g]);
 return z;
}
// Both inputs have the shared vertex as their RIGHT endpoint.
U ser(U x,U y,int allow){
 U z=0;if(!x||!y||!allow)return 0;
 for(int i=0;i<8;i++){
  int v=transf[allow][(x>>(8*i))&255];if(!v)continue;
  for(int k=0;k<8;k++)if(v&((y>>(8*k))&255))z|=U(1)<<(8*i+k);
 }
 return z;
}
Rel series(const Rel&a,const Rel&b,int r,int l){
 Rel z;
 for(int j=0;j<5;j++)for(int w=0;w<3;w++){
  auto x=a.b[block[left[j]][w]],y=b.b[block[right[j]][w]];
  int a0=allowed(w,r,l,0),a1=allowed(w,r,l,1)&~a0;
  for(int f=0;f<2;f++)for(int g=0;g<2;g++){
   z.b[j][2*f+g]|=ser(x[2*f],y[2*g],a0);
   if(a1)z.b[j][2*f+g]|=ser(x[2*f+1],y[2*g],a1)|ser(x[2*f],y[2*g+1],a1);
  }
 }
 return z;
}
bool accepts(const Rel&a,int r,int l,int s,int m){
 for(int j=0;j<5;j++)for(int f=0;f<4;f++){
  int x=allowed(left[j],r,l,f/2),y=allowed(right[j],s,m,f%2);x|=x<<4;y|=y<<4;
  for(int i=0;i<8;i++)if((x>>i&1)&&((a.b[j][f]>>(8*i))&y))return true;
 }
 return false;
}
bool root(const Rel&a){
 for(int r=0;r<=3;r++)for(int l=0;l<=4;l++)
  for(int s=0;s<=3;s++)for(int m=0;m<=4;m++)
   if((r>=2||s>=2)&&!accepts(a,r,l,s,m))return false;
 return true;
}
struct Entry{Rel a;int id;};
using Family=std::vector<Entry>;
int nextid=0;
bool covered(const Family&A,const Rel&a){for(const auto&e:A)if(sub(e.a,a))return true;return false;}
bool insert(Family&A,const Rel&a){
 if(covered(A,a))return false;
 A.erase(std::remove_if(A.begin(),A.end(),[&](const Entry&e){return sub(a,e.a);}),A.end());
 A.push_back({a,nextid++});return true;
}
int add(int a,int b){return a/4+b/4>1?-1:((a+b)&3)+4*(a/4+b/4);}
void local_checks(){
 for(int a=0;a<16;a++){
  for(int x=0;x<8;x++)for(int y=0;y<8;y++)
   if(x/4+y/4<=1&&(a>>((x+y)&3)&1))compat[a][x]|=1<<y;
  for(int m=0;m<256;m++)for(int x=0;x<8;x++)if(m>>x&1)transf[a][m]|=compat[a][x];
 }
 // Verify both union-bilinear bit operations on all singleton inputs.
 for(int p=0;p<64;p++)for(int q=0;q<64;q++){
  int x=add(p/8,q/8),y=add(p%8,q%8);
  U expect=x<0||y<0?0:U(1)<<(8*x+y);
  require(shift(U(1)<<q,p)==expect,"shift singleton");
  for(int a=0;a<16;a++){
   int inner=add(p%8,q%8);
   U ans=(inner>=0&&(a>>(inner&3)&1))?U(1)<<(8*(p/8)+q/8):0;
   require(ser(U(1)<<p,U(1)<<q,a)==ans,"series singleton");
  }
 }
 for(int t=0;t<3;t++)for(int l=0;l<=4;l++)for(int f=0;f<2;f++)
  require(allowed(t,3,l,f)==15,"large returns");
}
void dump(const char*name,const Family&A){
 std::printf("%s %zu\n",name,A.size());
 for(const auto&e:A){for(auto x:e.a.b)for(U v:x)std::printf("%016llx ",(unsigned long long)v);std::puts("");}
}
int main(int argc,char**argv){
 local_checks();Family E,P;
 for(int m=1;m<=4;m++)for(int d=0;d<2;d++)insert(E,bundle(m,d));
 std::set<std::pair<int,int>> se,pe;
 for(int it=0;;it++){
  bool changed=false;auto e=E;long long ns=0,np=0;
  for(const auto&a:e)for(const auto&b:e){
   if(!se.insert({a.id,b.id}).second)continue;
   for(int r=0;r<=3;r++)for(int l=0;l<=4;l++){
    changed|=insert(P,series(a.a,b.a,r,l));ns++;
   }
  }
  auto p=P;
  for(const auto&a:e)for(const auto&b:p){
   if(!pe.insert({a.id,b.id}).second)continue;
   auto z=parallel(a.a,b.a);require(root(z),"high-root acceptance");
   changed|=insert(E,z);np++;
  }
  std::printf("iteration %d: E %zu P %zu, checked %lld series %lld parallel\n",it,E.size(),P.size(),ns,np);std::fflush(stdout);
  if(!changed)break;
 }
 // Fresh complete finite-certificate replay, independent of discovery history.
 require(E.size()==829&&P.size()==840,"expected certificate size");
 for(int m=1;m<=4;m++)for(int d=0;d<2;d++)require(covered(E,bundle(m,d)),"base");
 long long ns=0,np=0;
 for(const auto&a:E)for(const auto&b:E)for(int r=0;r<=3;r++)for(int l=0;l<=4;l++){
  require(covered(P,series(a.a,b.a,r,l)),"series coverage");ns++;
 }
 for(const auto&a:E)for(const auto&b:P){
  auto z=parallel(a.a,b.a);require(covered(E,z),"parallel coverage");require(root(z),"root coverage");np++;
 }
 std::printf("PASS: 4096 shift and 65536 series singleton checks; 8 bases, %lld series, %lld parallel/high-root closure obligations\n",ns,np);
 if(argc==2&&std::string(argv[1])=="dump"){dump("E",E);dump("P",P);}
}
