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
#define N_LIMIT 115
#endif
constexpr int N=N_LIMIT, W=1024, BS=N/6, BT=N/5, B=1213;
static_assert(N>=8 && N<=115);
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
struct Type {char kind;int r;U q;array<I,6> c;array<I,7> v;};
constexpr array<int,8> PR={1,2,3,4,5,4,5,6};
vector<Type> types;array<Type,8> piv;vector<array<U,N+1>> M;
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
 Type t{k,r,0,{},{}};auto a=frame(k,r);t.v[0]=r;
 for(int j=1;j<=6;++j){t.v[j]=j*a[j];for(int i=1;i<j;++i)t.v[j]-=t.v[i]*a[j-i];}
 I q=0;for(int i=0;i<7;++i)q-=I(Q[i])*t.v[i];assert(q%QS==0 && q>=0 && q/QS<=numeric_limits<U>::max());t.q=U(q/QS);
 for(int j=0;j<6;++j)for(int i=0;i<6;++i)t.c[j]+=I(C[j][i])*t.v[i];
 return t;
}
U modQ,aQ,invA,maxq=0;
void setup(){
 for(int j=0;j<5;++j)piv[j]=make('A',j+1);
 piv[5]=make('D',4);piv[6]=make('D',5);piv[7]=make('A',6);
 for(int i=0;i<6;++i){assert(piv[i].q==0);for(int j=0;j<6;++j)assert(piv[i].c[j]==(i==j?D[j]:0));}
 modQ=piv[6].q;aQ=piv[7].q;invA=1133507;assert(modQ==1240469 && aQ==346237 && aQ*invA%modQ==1);
 for(int r=6;r<=N;++r){if(r>=7)types.push_back(make('A',r));types.push_back(make('D',r));if(r<=8)types.push_back(make('E',r));}
 for(auto&t:types){I x=I(N)*t.q/t.r;assert(x<=numeric_limits<U>::max());maxq=max(maxq,U(x));}
 assert((modQ+BS-1)/W<B && W+BS<2048);assert((I(maxq)/modQ+2*aQ+1)*2048*128<=numeric_limits<U>::max());
 M.resize(types.size()+1);M.back().fill(1);
 for(int i=int(types.size())-1;i>=0;--i)for(int b=0;b<=N;++b){int r=types[i].r;M[i][b]=M[i+1][b]+(b>=r?M[i][b-r]:0);}
 assert(M[0][N]<numeric_limits<uint32_t>::max());
}
// Exact lifted coordinates q=aQ*s+modQ*t. An A6/D5 completion lies in
// |delta s|<=BS, |delta t|<=BT. Lift low s by +modQ and t by -aQ to cover the wrap.
// A record is stored in its s tile and its predecessor if near the lower edge.
#pragma pack(push,1)
struct Record {U key;uint32_t code;};
#pragma pack(pop)
static_assert(sizeof(Record)==12);
array<vector<Record>,B> buf;array<FILE*,B> files;array<U,B> sizes{};U idx=0;
string directory;int beginTile=0,endTile=B;U emitted=0;
string path(int k){return directory+"/"+to_string(k)+".bin";}
void flush(int k){auto&v=buf[k];if(!v.empty()){assert(fwrite(v.data(),sizeof(Record),v.size(),files[k])==v.size());v.clear();}}
void emit(int tile,U s,L t,int rank,uint32_t code){
 if(tile<beginTile||tile>=endTile)return;
 assert(t>=-2*L(aQ)&&s>=U(tile)*W&&s-U(tile)*W<2048);
 U key=(U(t+2*L(aQ))*2048+(s-U(tile)*W))*128+rank;
 auto&v=buf[tile];v.push_back({key,code});++sizes[tile];++emitted;if(v.size()==4096)flush(tile);
}
void place(U s,L t,int rank,uint32_t code){
 int tile=s/W;emit(tile,s,t,rank,code);if(tile>0&&s%W<BS)emit(tile-1,s,t,rank,code);
}
void enumerate(int i0,int b,U q){
 uint32_t code=uint32_t(idx++);U s=(q%modQ)*invA%modQ;
 I num=I(q)-I(aQ)*s;assert(num%modQ==0);L t=L(num/modQ);
 // Both original and lifted t are >= -2*aQ by q>=0 and s<modQ+BS.
 place(s,t,N-b,code);if(s<BS)place(s+modQ,t-L(aQ),N-b,code);
 for(int i=i0;i<int(types.size());++i){auto&t2=types[i];if(t2.r>b)break;enumerate(i,b-t2.r,q+t2.q);}
}
struct Dec {int rank=0;U q=0;array<I,6> c{};vector<int> ts;};
Dec decode(U code){
 Dec a;int i0=0,b=N;
 while(code){--code;bool found=false;for(int i=i0;i<int(types.size());++i){auto&t=types[i];if(t.r>b)break;U block=M[i][b-t.r];if(code>=block){code-=block;continue;}a.rank+=t.r;a.q+=t.q;for(int j=0;j<6;++j)a.c[j]+=t.c[j];a.ts.push_back(i);i0=i;b-=t.r;found=true;break;}assert(found);}
 return a;
}
struct Counts{U records=0,window=0,rankpass=0,integral=0,valid=0;int minimum=N+1;};
void compare(const Dec&a,const Dec&b,L ds,L dt,Counts&counts){
 assert(dt>=0&&dt<=BT&&ds>=-BS&&ds<=BS);array<I,8> z{};z[6]=dt;z[7]=ds;
 assert(I(b.q)-I(a.q)==I(modQ)*dt+I(aQ)*ds);
 int ra=a.rank,rb=b.rank;if(z[6]>(N-ra)/5)return;ra+=int(z[6])*5;
 if(ds>0){if(ds>(N-ra)/6)return;ra+=int(ds)*6;}else{if(-ds>(N-rb)/6)return;rb+=int(-ds)*6;}
 ++counts.rankpass;
 for(int j=0;j<6;++j){I d=b.c[j]-a.c[j]-z[6]*piv[6].c[j]-z[7]*piv[7].c[j];if(d%D[j])return;z[j]=d/D[j];}
 ++counts.integral;
 for(int j=0;j<6;++j){if(z[j]>0){if(z[j]>(N-ra)/PR[j])return;ra+=int(z[j])*PR[j];}else{if(-z[j]>(N-rb)/PR[j])return;rb+=int(-z[j])*PR[j];}}
 assert(ra==rb&&ra<=N);++counts.valid;counts.minimum=min(counts.minimum,ra);
 array<I,7> v{};for(int i:a.ts)for(int j=0;j<7;++j)v[j]+=types[i].v[j];for(int i:b.ts)for(int j=0;j<7;++j)v[j]-=types[i].v[j];for(int i=0;i<8;++i)for(int j=0;j<7;++j)v[j]+=z[i]*piv[i].v[j];for(I x:v)assert(x==0);
 #pragma omp critical
 {cout<<"COLLISION rank "<<ra<<" residual A:";for(int i:a.ts)cout<<' '<<types[i].kind<<types[i].r;cout<<" residual B:";for(int i:b.ts)cout<<' '<<types[i].kind<<types[i].r;cout<<" pivot differences:";for(I x:z)cout<<' '<<L(x);cout<<endl;}
}
int main(int argc,char**argv){
 assert(argc==4);directory=argv[1];beginTile=atoi(argv[2]);endTile=atoi(argv[3]);assert(0<=beginTile&&beginTile<endTile&&endTile<=B);assert(filesystem::create_directory(directory));setup();cout<<"rank "<<N<<" residual systems "<<M[0][N]<<" tiles ["<<beginTile<<","<<endTile<<") modQ "<<modQ<<" aQ "<<aQ<<endl;
 for(int k=beginTile;k<endTile;++k){files[k]=fopen(path(k).c_str(),"wb");assert(files[k]);buf[k].reserve(4096);}
 enumerate(0,N,0);assert(idx==M[0][N]);for(int k=beginTile;k<endTile;++k){flush(k);assert(fclose(files[k])==0);}cout<<"generation complete "<<idx<<" emitted "<<emitted<<endl;
 array<Counts,B> stats{};
 #pragma omp parallel for schedule(dynamic)
 for(int k=beginTile;k<endTile;++k){
  vector<Record> rows(sizes[k]);auto f=fopen(path(k).c_str(),"rb");assert(f);assert(fread(rows.data(),sizeof(Record),rows.size(),f)==rows.size());assert(fgetc(f)==EOF && !ferror(f));assert(fclose(f)==0);
  sort(rows.begin(),rows.end(),[](const Record&a,const Record&b){return a.key!=b.key?a.key<b.key:a.code<b.code;});
  auto&c=stats[k];c.records=rows.size();
  for(size_t i=0;i<rows.size();++i){U key=rows[i].key/128, sa=key%2048+U(k)*W;L ta=L(key/2048)-2*L(aQ);int rank=rows[i].key%128;
   for(size_t j=i+1;j<rows.size();++j){U key2=rows[j].key/128;L tb=L(key2/2048)-2*L(aQ);assert(tb>=ta);L dt=tb-ta;if(dt>min(BT,(N-rank)/5))break;U sb=key2%2048+U(k)*W;L ds=L(sb)-L(sa);if(ds < -BS || ds > BS)continue;
    if(min(sa,sb)/W!=U(k) || (sa>=modQ&&sb>=modQ))continue; // canonical shared tile and no double-lift duplicates
    assert(rows[i].code!=rows[j].code);++c.window;
    auto a=decode(rows[i].code),b=decode(rows[j].code);assert(a.rank==rank&&b.rank==int(rows[j].key%128));assert(I(a.q)==I(aQ)*sa+I(modQ)*ta&&I(b.q)==I(aQ)*sb+I(modQ)*tb);compare(a,b,ds,dt,c);
   }
  }
  assert(filesystem::remove(path(k)));
  #pragma omp critical
  {if(k%16==0)cout<<"bucket "<<k<<" records "<<c.records<<" windows "<<c.window<<" valid "<<c.valid<<endl;}
 }
 Counts total;for(auto&c:stats){total.records+=c.records;total.window+=c.window;total.rankpass+=c.rankpass;total.integral+=c.integral;total.valid+=c.valid;total.minimum=min(total.minimum,c.minimum);}assert(total.records==emitted);assert(filesystem::remove(directory));
 cout<<"TOTAL records "<<total.records<<" window pairs "<<total.window<<" rankpass "<<total.rankpass<<" integral "<<total.integral<<" valid "<<total.valid<<" minimum "<<(total.valid?total.minimum:0)<<endl;
}
