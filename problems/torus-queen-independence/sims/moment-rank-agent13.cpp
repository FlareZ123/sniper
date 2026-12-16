#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
#ifdef __AVX512BW__
#include <immintrin.h>
#endif
using namespace std;using Byte=uint8_t;
struct Basis{
 int p,nrows,ncol,pad,rank=0,degree;vector<Byte> cols,mul;vector<bool> live;int inv[7]={};Byte table[7][7]={};vector<Byte> scratch;
 Basis(int p_,int degree_,const char*fn):p(p_),degree(degree_){ifstream f(fn,ios::binary);assert(f);f.read((char*)&ncol,4);f.read((char*)&nrows,4);f.read((char*)&pad,4);assert(pad%64==0&&pad>=nrows);cols.resize((size_t)ncol*pad);f.read((char*)cols.data(),cols.size());assert(f);mul.resize((size_t)nrows*p*pad);live.resize(nrows);scratch.resize(pad);for(int a=1;a<p;a++)for(int b=1;b<p;b++)if(a*b%p==1)inv[a]=b;for(int a=0;a<p;a++)for(int b=0;b<p;b++)table[a][b]=(p-a*b%p)%p;}
 void add(int j,vector<int>&created){assert(j>=0&&j<ncol);copy_n(cols.data()+(size_t)j*pad,pad,scratch.data());Byte*v=scratch.data();for(int i=0;i<nrows;i++){int t=v[i];if(!t)continue;if(!live[i]){int s=inv[t];for(int l=i;l<nrows;l++)v[l]=v[l]*s%p;assert(v[i]==1);for(int a=1;a<p;a++){Byte*w=mul.data()+((size_t)i*p+a)*pad;for(int l=0;l<pad;l++)w[l]=table[a][v[l]];}live[i]=true;created.push_back(i);rank++;return;}const Byte*w=mul.data()+((size_t)i*p+t)*pad;
#ifdef __AVX512BW__
 __m512i P=_mm512_set1_epi8(p);for(int l=(i/64)*64;l<pad;l+=64){__m512i x=_mm512_loadu_si512(v+l),y=_mm512_loadu_si512(w+l),z=_mm512_add_epi8(x,y);__mmask64 k=_mm512_cmpge_epu8_mask(z,P);z=_mm512_mask_sub_epi8(z,k,z,P);_mm512_storeu_si512(v+l,z);}
#else
 for(int l=i;l<nrows;l++){int z=v[l]+w[l];v[l]=z>=p?z-p:z;}
#endif
 assert(v[i]==0);}}
 void undo(vector<int>&a){for(int i:a){assert(live[i]);live[i]=false;rank--;}a.clear();}
};
int main(int argc,char**argv){int p=atoi(argv[1]),k=atoi(argv[2]);Basis b1(p,1,argv[3]),b2(p,2,argv[4]);ifstream f(argv[5]);assert(f);vector<array<int,6>>A;array<int,6> a;while(f>>a[0]){for(int j=1;j<k;j++){f>>a[j];assert(f);}for(int j=k;j<6;j++)a[j]=-1;A.push_back(a);}sort(A.begin(),A.end());int begin=argc>6?atoi(argv[6]):0,end=argc>7?atoi(argv[7]):(int)A.size();assert(begin>=0&&end<=(int)A.size()&&begin<end);vector<array<int,3>>D;for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++)if((a?a:(b?b:c))==1)D.push_back({a,b,c});assert(D.size()==13);int V=p*p*p;vector<array<int,13>>lines(V);for(int v=0;v<V;v++){int x[3]={v/(p*p),(v/p)%p,v%p};for(int i=0;i<13;i++){auto e=D[i];int t=0;while(!e[t])t++;int z=0;for(int j=0;j<3;j++)if(j!=t)z=z*p+(x[j]-e[j]*x[t]+p)%p;lines[v][i]=i*p*p+z;}}
 vector<int>count(13*p*p);int groups=0;array<vector<int>,6>undo1,undo2;array<int,6>cur;cur.fill(-1);map<pair<int,int>,int>hist;int bad=0;auto start=chrono::steady_clock::now();for(int i=begin;i<end;i++){a=A[i];int t=0;while(t<k&&cur[t]==a[t])t++;for(int j=k-1;j>=t;j--)if(cur[j]>=0){b1.undo(undo1[j]);b2.undo(undo2[j]);for(int l:lines[cur[j]])if(--count[l]==0)groups--;cur[j]=-1;}for(int j=t;j<k;j++){cur[j]=a[j];for(int l:lines[cur[j]])if(count[l]++==0){groups++;for(int c=0;c<2;c++)b1.add(2*l+c,undo1[j]);for(int c=0;c<3;c++)b2.add(3*l+c,undo2[j]);}}int g1=2*groups-b1.rank-3*k,g2=3*groups-b2.rank-6*k;assert(g1>=0&&g2>=0);hist[{g1,g2}]++;if(g1||g2){bad++;if(true){printf("BAD %d %d %d",i,g1,g2);for(int j=0;j<k;j++)printf(" %d",a[j]);puts("");}}if((i-begin+1)%10000==0)fprintf(stderr,"range %d..%d/%d bad=%d sec=%.2f\n",begin,i+1,end,bad,chrono::duration<double>(chrono::steady_clock::now()-start).count());}for(auto [g,c]:hist)printf("HIST %d %d %d\n",g.first,g.second,c);printf("DONE %d %d %d %d\n",p,k,begin,end);}
