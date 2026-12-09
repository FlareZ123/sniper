#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint64_t;using M=uint16_t;
inline void xr(U*__restrict a,const U*__restrict b,int L){for(int i=0;i<L;i++)a[i]^=b[i];}
int main(int argc,char**argv){
 int d=argc>1?atoi(argv[1]):15,pairs=argc>2?atoi(argv[2]):5000;unsigned seed=20261130;
 int n=(1<<(d+1))-1,L=(n+63)/64,NR=16*pairs;assert(NR>=n);
 vector<U>data((size_t)NR*L);vector<U*>rows(NR);for(int i=0;i<NR;i++)rows[i]=data.data()+(size_t)i*L;
 mt19937_64 gen(seed);vector<pair<M,M>>pts(pairs);for(auto &p:pts)p={M(gen()),M(gen())};
 auto start=chrono::steady_clock::now();auto sec=[&]{return chrono::duration<double>(chrono::steady_clock::now()-start).count();};
 #pragma omp parallel for
 for(int k=0;k<pairs;k++){
  auto[A,B]=pts[k];M a[16]={},b[16]={};for(int i=1;i<16;i++){int bit=__builtin_ctz(i);a[i]=a[i^(1<<bit)]^((A>>(4*bit))&15);b[i]=b[i^(1<<bit)]^((B>>(4*bit))&15);}
  vector<M>v(n+1);v[1]=0x8421;for(int j=1;2*j<=n;j++){M z=v[j];v[2*j]=a[z&15]|(a[(z>>4)&15]<<4)|(a[(z>>8)&15]<<8)|(a[z>>12]<<12);v[2*j+1]=b[z&15]|(b[(z>>4)&15]<<4)|(b[(z>>8)&15]<<8)|(b[z>>12]<<12);}
  for(int j=1;j<=n;j++){int z=v[j],h=n-j;while(z){int i=__builtin_ctz(z);z&=z-1;rows[k*16+i][h/64]|=U(1)<<(h%64);}}
 }
 cerr<<"Generated "<<NR<<"x"<<n<<" in "<<sec()<<"\n";
 vector<U>table(256*L);vector<U*>piv(n,nullptr);int rank=0;
 for(int w=L-1;w>=0;w--){for(int shift=56;shift>=0;shift-=8){
  int width=min(8,n-(64*w+shift));if(width<=0)continue;int mask=(1<<width)-1,pr=0,sm[8]={},inds[8];
  for(int i=rank;i<NR && pr<width;i++){int z=(rows[i][w]>>shift)&mask;while(z){int p=31-__builtin_clz(z);if(!sm[p]){sm[p]=z;inds[pr++]=i;break;}z^=sm[p];}}
  for(int i=0;i<pr;i++)swap(rows[rank+i],rows[inds[i]]);
  U*b[8]={};int pv[8],ct=0;
  for(int i=0;i<pr;i++){U*row=rows[rank+i];int z=(row[w]>>shift)&mask;while(z){int p=31-__builtin_clz(z);if(!b[p]){b[p]=row;pv[ct++]=p;break;}xr(row,b[p],w+1);z=(row[w]>>shift)&mask;}assert(z);}
  assert(ct==pr);
  for(int p=0;p<width;p++)if(b[p])for(int q=p+1;q<width;q++)if(b[q] && ((b[q][w]>>(shift+p))&1))xr(b[q],b[p],w+1);
  int pm=0;for(int p=0;p<width;p++)if(b[p]){pm|=1<<p;piv[64*w+shift+p]=b[p];}
  memset(table.data(),0,(w+1)*sizeof(U));int keys[256]={0},nk=1;
  for(int p=0;p<width;p++)if(b[p]){U*row=b[p];assert(((row[w]>>shift)&pm)==(1<<p));for(int j=0;j<nk;j++){int u=keys[j],v=u^(1<<p);U*dst=table.data()+(size_t)v*L;U*src=table.data()+(size_t)u*L;for(int i=0;i<=w;i++)dst[i]=src[i]^row[i];keys[nk+j]=v;}nk*=2;}
  int old=rank;rank+=pr;
  #pragma omp parallel for schedule(static) if(NR*(w+1)>500000)
  for(int i=0;i<NR;i++)if(i<old||i>=rank){U*row=rows[i];int z=(row[w]>>shift)&pm;if(z)xr(row,table.data()+(size_t)z*L,w+1);assert(!((row[w]>>shift)&pm));if(i>=rank)assert(!((row[w]>>shift)&mask));}
 }if(w%64==0||w==L-1)cerr<<"w="<<w<<" rank="<<rank<<" sec="<<sec()<<"\n";}
 cerr<<"FINAL rank="<<rank<<"/"<<n<<" sec="<<sec()<<"\n";
 vector<int>free;for(int p=n-1;p>=0;p--)if(!piv[p])free.push_back(p);
 ofstream out("/tmp/pi4_canonical_d"+to_string(d)+".txt");vector<int>dim(d+1);
 for(int p:free){int q=n-p;dim[31-__builtin_clz(q)]++;out<<q;for(int j=p+1;j<n;j++)if(piv[j] && ((piv[j][p/64]>>(p%64))&1))out<<' '<<n-j;out<<'\n';}
 int sum=0;for(int i=0;i<=d;i++){sum+=dim[i];cerr<<"d="<<i<<" nullity="<<sum<<"\n";}
}
