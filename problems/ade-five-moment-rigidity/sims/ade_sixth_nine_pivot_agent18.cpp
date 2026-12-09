#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <filesystem>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std; using I=__int128_t; using L=int64_t; using U=uint64_t;
#ifndef N_LIMIT
#define N_LIMIT 120
#endif
constexpr int N=N_LIMIT, W=128, BS=N/6, BT=N/5, BX=18, BY=25, B=BX*BY, OFF=100000;
static_assert(N>=8 && N<=120);
constexpr array<L,7> Q={9352396800LL,-5508528864LL,-376131696,32032288,6737760,379110,7055};
constexpr L QS=460800;
constexpr array<L,6> D={2709120,1354560,270912,2709120,2709120,5418240};
constexpr array<array<L,6>,6> C={{
 {16444800,-7359576,-186684,34462,2535,50},
 {-2899200,1309208,-140668,-40106,-2535,-50},
 {-774720,519288,82316,9150,507,10},
 {7937280,-5034648,-626052,-51394,-2535,-50},
 {4644480,-2878456,-311740,-17770,-485,-4},
 {-16934400,10537488,1171392,72944,2480,35}
}};
struct Type {char kind;int r;U q;array<I,6> c;array<I,7> v;uint16_t h;};
constexpr array<int,9> PR={1,2,3,4,5,4,5,6,6};
vector<Type> types;array<Type,9> piv;vector<array<U,N+1>> M;
I falling(int r,int j){if(j>r)return 0;I v=1;for(int a=0;a<j;++a)v*=r-a;return v;}
I fact(int j){I v=1;for(int a=1;a<=j;++a)v*=a;return v;}
I binom(int r,int j){return j<0||j>r?0:falling(r,j)/fact(j);}
array<I,7> frame(char k,int r){
 array<I,7>a{};a[0]=1;
 if(k=='A')for(int j=1;j<=6;++j)a[j]=falling(r+1,2*j)/fact(j);
 else if(k=='D'){
  auto b=frame('A',r-1);
  for(int j=1;j<=6;++j)for(int i=(j+1)/2;i<=j;++i)a[j]+=b[i]*(1<<i)*binom(i,j-i);
 }else{
  assert(k=='E'&&(r==6||r==7||r==8));
  auto b=r==6?frame('A',5):r==7?frame('D',6):frame('E',7);
  int root=r==6?72:r==7?126:240;
  for(int j=1;j<=6;++j){assert((root*b[j-1])%j==0);a[j]=root*b[j-1]/j;}
 }
 return a;
}
Type make(char k,int r){
 Type t{k,r,0,{},{},0};auto a=frame(k,r);t.v[0]=r;
 for(int j=1;j<=6;++j){t.v[j]=j*a[j];for(int i=1;i<j;++i)t.v[j]-=t.v[i]*a[j-i];}
 I q=0;for(int i=0;i<7;++i)q-=I(Q[i])*t.v[i];assert(q%QS==0 && q>=0 && q/QS<=numeric_limits<U>::max());t.q=U(q/QS);
 for(int j=0;j<6;++j)for(int i=0;i<6;++i)t.c[j]+=I(C[j][i])*t.v[i];
 I h=t.c[4]-I(86400)*t.q;assert(h%D[4]==0);t.h=uint16_t(h/D[4]);
 return t;
}
U modQ,aQ,bQ,invA,maxq=0;
void setup(){
 for(int j=0;j<5;++j)piv[j]=make('A',j+1);
 piv[5]=make('D',4);piv[6]=make('D',5);piv[7]=make('A',6);piv[8]=make('D',6);
 for(int i=0;i<6;++i){assert(piv[i].q==0);for(int j=0;j<6;++j)assert(piv[i].c[j]==(i==j?D[j]:0));}
 modQ=piv[6].q;aQ=piv[7].q;bQ=piv[8].q;invA=1133507;assert(modQ==1240469 && aQ==346237 && bQ==19935790 && aQ*invA%modQ==1);
 assert(909*1301+263*220==int(modQ));assert((I(aQ)*909-I(bQ)*263)%modQ==0&&(I(aQ)*220+I(bQ)*1301)%modQ==0);assert(2*BS*1521<int(modQ));
 for(int r=6;r<=N;++r){if(r>=7){types.push_back(make('A',r));types.push_back(make('D',r));}if(r<=8)types.push_back(make('E',r));}
 for(auto&t:types){I x=I(N)*t.q/t.r;assert(x<=numeric_limits<U>::max());maxq=max(maxq,U(x));}
 assert(maxq<=U(numeric_limits<L>::max()));assert(W+BS<256 && (I(maxq)/modQ+2*OFF+1)*256*256*128<=numeric_limits<U>::max());
 M.resize(types.size()+1);M.back().fill(1);
 for(int i=int(types.size())-1;i>=0;--i)for(int b=0;b<=N;++b){int r=types[i].r;M[i][b]=M[i+1][b]+(b>=r?M[i][b-r]:0);}
 assert(M[0][N]<numeric_limits<uint32_t>::max());
}
// q = aQ*x+bQ*y+modQ*t. The congruence lattice L has columns
// (909,-263),(220,1301), with adjugate J=(1301,-220;263,909).
// Canonical u=J*(invA*q mod modQ,0) mod modQ, x,y=L*u/modQ.
// Lift each u coordinate by modQ near its lower boundary, then tile x,y.
#pragma pack(push,1)
struct Record {U key;uint32_t code;uint16_t h;};
#pragma pack(pop)
static_assert(sizeof(Record)==14);
array<vector<Record>,B> buf;array<FILE*,B> files;array<U,B> sizes{};U idx=0;
string directory;int shard=0,shards=1;U emitted=0;
string path(int k){return directory+"/"+to_string(k)+".bin";}
void flush(int k){auto&v=buf[k];if(!v.empty()){assert(fwrite(v.data(),sizeof(Record),v.size(),files[k])==v.size());v.clear();}}
void emit(int i,int j,L x,L y,L t,int rank,uint32_t code,uint16_t h){
 int tile=i*BY+j;if(tile%shards!=shard)return;
 L lx=x-i*W,ly=y+526-j*W;assert(i>=0&&i<BX&&j>=0&&j<BY&&lx>=0&&lx<256&&ly>=0&&ly<256&&t>=-OFF);
 U key=((U(t+OFF)*256+lx)*256+ly)*128+rank;
 auto&v=buf[tile];v.push_back({key,code,h});++sizes[tile];++emitted;if(v.size()==4096)flush(tile);
}
void place(L x,L y,L t,int rank,uint32_t code,uint16_t h0){
 assert(x>=0&&x<BX*W&&y+526>=0&&y+526<BY*W);
 uint16_t h=uint16_t(U(h0)-U(t)*piv[6].h-U(x)*piv[7].h-U(y)*piv[8].h);
 int i=x/W,j=(y+526)/W;int di=(i>0&&x%W<BS),dj=(j>0&&(y+526)%W<BS);
 for(int a=0;a<=di;++a)for(int b=0;b<=dj;++b)emit(i-a,j-b,x,y,t,rank,code,h);
}
void enumerate(int i0,int b,U q,uint16_t h0){
 uint32_t code=uint32_t(idx++);U s=(q%modQ)*invA%modQ;
 L u1=L((1301*s)%modQ),u2=L((263*s)%modQ);
 L nx=909*u1+220*u2,ny=-263*u1+1301*u2;assert(nx%L(modQ)==0&&ny%L(modQ)==0);
 L x=nx/L(modQ),y=ny/L(modQ);L num=L(q)-L(aQ)*x-L(bQ)*y;assert(num%L(modQ)==0);L t=num/L(modQ);
 // If |J*z| is within these bounds, either canonical or low-boundary lifted pairs cover it.
 int du1=(u1<1521*BS),du2=(u2<1172*BS);
 for(int i=0;i<=du1;++i)for(int j=0;j<=du2;++j)place(x+909*i+220*j,y-263*i+1301*j,t+3973*i-20970*j,N-b,code,h0);
 for(int i=i0;i<int(types.size());++i){auto&t2=types[i];if(t2.r>b)break;enumerate(i,b-t2.r,q+t2.q,uint16_t(h0+t2.h));}
}
struct Dec {int rank=0;U q=0;array<I,6> c{};vector<int> ts;};
Dec decode(U code){
 Dec a;int i0=0,b=N;
 while(code){--code;bool found=false;for(int i=i0;i<int(types.size());++i){auto&t=types[i];if(t.r>b)break;U block=M[i][b-t.r];if(code>=block){code-=block;continue;}a.rank+=t.r;a.q+=t.q;for(int j=0;j<6;++j)a.c[j]+=t.c[j];a.ts.push_back(i);i0=i;b-=t.r;found=true;break;}assert(found);}
 return a;
}
struct Counts{U records=0,window=0,rankpass=0,modpass=0,integral=0,valid=0;int minimum=N+1;};
void compare(const Dec&a,const Dec&b,L dx,L dy,L dt,int ra,int rb,Counts&counts){
 assert(dt>=0&&dt<=BT&&dx>=-BS&&dx<=BS&&dy>=-BS&&dy<=BS);array<I,9> z{};z[6]=dt;z[7]=dx;z[8]=dy;
 assert(I(b.q)-I(a.q)==I(modQ)*dt+I(aQ)*dx+I(bQ)*dy);
 for(int j=0;j<6;++j){I d=b.c[j]-a.c[j]-z[6]*piv[6].c[j]-z[7]*piv[7].c[j]-z[8]*piv[8].c[j];if(d%D[j])return;z[j]=d/D[j];}
 ++counts.integral;
 for(int j=0;j<6;++j){if(z[j]>0){if(z[j]>(N-ra)/PR[j])return;ra+=int(z[j])*PR[j];}else{if(-z[j]>(N-rb)/PR[j])return;rb+=int(-z[j])*PR[j];}}
 assert(ra==rb&&ra<=N);++counts.valid;counts.minimum=min(counts.minimum,ra);
 array<I,7> v{};for(int i:a.ts)for(int j=0;j<7;++j)v[j]+=types[i].v[j];for(int i:b.ts)for(int j=0;j<7;++j)v[j]-=types[i].v[j];for(int i=0;i<9;++i)for(int j=0;j<7;++j)v[j]+=z[i]*piv[i].v[j];for(I x:v)assert(x==0);
 #pragma omp critical
 {cout<<"COLLISION rank "<<ra<<" residual A:";for(int i:a.ts)cout<<' '<<types[i].kind<<types[i].r;cout<<" residual B:";for(int i:b.ts)cout<<' '<<types[i].kind<<types[i].r;cout<<" pivot differences:";for(I x:z)cout<<' '<<L(x);cout<<endl;}
}
int main(int argc,char**argv){
 assert(argc==4);directory=argv[1];shard=atoi(argv[2]);shards=atoi(argv[3]);assert(0<=shard&&shard<shards&&shards<=B);assert(filesystem::create_directory(directory));setup();cout<<"rank "<<N<<" residual systems "<<M[0][N]<<" shard "<<shard<<"/"<<shards<<" modQ "<<modQ<<" aQ "<<aQ<<" bQ "<<bQ<<endl;
 for(int k=shard;k<B;k+=shards){files[k]=fopen(path(k).c_str(),"wb");assert(files[k]);buf[k].reserve(4096);}
 enumerate(0,N,0,0);assert(idx==M[0][N]);for(int k=shard;k<B;k+=shards){flush(k);assert(fclose(files[k])==0);}cout<<"generation complete "<<idx<<" emitted "<<emitted<<endl;
 array<Counts,B> stats{};
 #pragma omp parallel for schedule(dynamic)
 for(int k=shard;k<B;k+=shards){
  vector<Record> rows(sizes[k]);auto f=fopen(path(k).c_str(),"rb");assert(f);assert(fread(rows.data(),sizeof(Record),rows.size(),f)==rows.size());assert(fgetc(f)==EOF && !ferror(f));assert(fclose(f)==0);
  sort(rows.begin(),rows.end(),[](const Record&a,const Record&b){return a.key!=b.key?a.key<b.key:a.code<b.code;});
  auto&c=stats[k];c.records=rows.size();
  for(size_t i=0;i<rows.size();++i){U key=rows[i].key/128;L ya=L(key%256)+(k%BY)*W-526,xa=L((key/256)%256)+(k/BY)*W,ta=L(key/(256*256))-OFF;int rank=rows[i].key%128;
   for(size_t j=i+1;j<rows.size();++j){U key2=rows[j].key/128;L tb=L(key2/(256*256))-OFF;assert(tb>=ta);L dt=tb-ta;if(dt>min(BT,(N-rank)/5))break;
    L yb=L(key2%256)+(k%BY)*W-526,xb=L((key2/256)%256)+(k/BY)*W,dx=xb-xa,dy=yb-ya;if(dx < -BS || dx > BS || dy < -BS || dy > BS)continue;
    if(min(xa,xb)/W!=k/BY || (min(ya,yb)+526)/W!=k%BY)continue;
    if((1301*xa-220*ya>=L(modQ)&&1301*xb-220*yb>=L(modQ))||(263*xa+909*ya>=L(modQ)&&263*xb+909*yb>=L(modQ)))continue;
    assert(rows[i].code!=rows[j].code);++c.window;
    int ra=rank+5*dt+6*(max(L(0),dx)+max(L(0),dy)),rb=int(rows[j].key%128)+6*(max(L(0),-dx)+max(L(0),-dy));if(ra>N||rb>N)continue;++c.rankpass;
    int dh=int(uint16_t(rows[j].h-rows[i].h));if(dh>=32768)dh-=65536;if(dh>(N-ra)/5||-dh>(N-rb)/5)continue;++c.modpass;
    auto a=decode(rows[i].code),b=decode(rows[j].code);assert(a.rank==rank&&b.rank==int(rows[j].key%128));assert(I(a.q)==I(aQ)*xa+I(bQ)*ya+I(modQ)*ta&&I(b.q)==I(aQ)*xb+I(bQ)*yb+I(modQ)*tb);compare(a,b,dx,dy,dt,ra,rb,c);
   }
  }
  assert(filesystem::remove(path(k)));
  #pragma omp critical
  {if(k%16==0)cout<<"bucket "<<k<<" records "<<c.records<<" windows "<<c.window<<" valid "<<c.valid<<endl;}
 }
 Counts total;for(auto&c:stats){total.records+=c.records;total.window+=c.window;total.rankpass+=c.rankpass;total.modpass+=c.modpass;total.integral+=c.integral;total.valid+=c.valid;total.minimum=min(total.minimum,c.minimum);}assert(total.records==emitted);assert(filesystem::remove(directory));
 cout<<"TOTAL records "<<total.records<<" window pairs "<<total.window<<" rankpass "<<total.rankpass<<" modpass "<<total.modpass<<" integral "<<total.integral<<" valid "<<total.valid<<" minimum "<<(total.valid?total.minimum:0)<<endl;
}
