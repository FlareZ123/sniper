#include "adaptive-chain-common137.hpp"
int main(int argc,char**argv){
 assert(argc>=3);
 int m=17;string src=argv[1],dst=argv[2];init();
 auto nprev=catalan(m-1);auto *prev=(u64*)mapfile(src+".rows",nprev*(m-1)*sizeof(u64));
 auto n=catalan(m);
 FILE *f=fopen((dst+".rows").c_str(),"wb");assert(f);setvbuf(f,nullptr,_IOFBF,1<<22);
 vector<u64> totals(m);u64 seen=0;
 auto fn=[&](u64 x){
  assert(rankmask(x)==seen);u64 a[18]={};
  u64 p=(x&(x-1))>>2;auto *v=&prev[u64(rankmask(p))*(m-1)];
  for(int d=0;d<m-1;d++)a[d]=v[d];
  int h=__builtin_ctzll(x)+1;int height=h-1;
  for(int t=h;t<2*m&&height>=2;t++){
   if(((x>>(t-1))&3)==3){
    u64 w=(x&lowmask(t-1)) | ((x>>(t+1))<<(t-1));
    for(int z=2;z<h;z++){
     u64 parent=w|(u64(1)<<(z-1));
     auto *v=&prev[u64(rankmask(parent))*(m-1)];
     for(int d=0;d<m-1;d++)a[d+1]+=v[d];
    }
   }
   height+=((x>>(t-1))&1)?-1:1;
  }
  for(int d=0;d<m;d++)totals[d]+=a[d];
  assert(fwrite(a,sizeof(u64),m,f)==size_t(m));
  seen++;
  if(seen%10000000==0)cerr<<"seen "<<seen<<"\n";
 };
 auto start=chrono::steady_clock::now();gen(m,2*m,0,fn);assert(seen==n);
 u64 sum=accumulate(totals.begin(),totals.end(),u64(0)),expected=1;for(int j=1;j<=m;j++)expected*=2*j-1;assert(sum==expected);assert(totals[0]==n);
 cerr<<"m="<<m<<" states="<<n<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" row=";for(int d=m-1;d>=0;d--)cerr<<totals[d]<<",";cerr<<"\n";
 fclose(f);return 0;
}
