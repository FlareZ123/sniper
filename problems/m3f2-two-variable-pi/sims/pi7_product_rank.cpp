// Exact M7 lower bound from the product I3 J4, where J4 is a sampled kernel.
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint64_t;using M=uint64_t;
static inline void xorrow(U* __restrict a,const U* __restrict b,int len){for(int i=0;i<len;i++)a[i]^=b[i];}
static inline M mul(M z,const M* t){M u=0;for(int j=0;j<7;j++){u|=t[z&127]<<(j*7);z>>=7;}return u;}
static inline void maketable(M a,M* t){t[0]=0;for(int i=1;i<128;i++){int k=__builtin_ctz(i);t[i]=t[i^(1<<k)]^((a>>(k*7))&127);}}
static inline M direct(M a,M b){M z=0;while(a){int h=__builtin_ctzll(a);a&=a-1;z^=((b>>((h%7)*7))&127)<<((h/7)*7);}return z;}
int main(int argc,char**argv){
 int D=argc>1?atoi(argv[1]):22,pairs=argc>2?atoi(argv[2]):2000;
 unsigned seed=argc>3?strtoul(argv[3],0,10):20261130;
 assert(D<=22);
 vector<vector<int>> polys;vector<int>deg;unordered_set<int>leads;
 ifstream in("/tmp/pi3_kernel_d12.txt");string line;
 while(getline(in,line)){istringstream ss(line);int w;vector<int>v;while(ss>>w)v.push_back(w);assert(v.size());int p=v[0];assert(leads.insert(p).second);assert(p==*max_element(v.begin(),v.end()));deg.push_back(31-__builtin_clz(p));polys.push_back(move(v));}
 assert(polys.size()==4148);
 vector<int>right;for(int i=0;i<(int)polys.size();i++){int p=polys[i][0]>>1;bool minimal=true;while(p){if(leads.count(p)){minimal=false;break;}p>>=1;}if(minimal && deg[i]<=D-11)right.push_back(i);}
 int maxj=1<<(D-7+1),chunks=(maxj+7)/8;
 vector<int>minlead;vector<vector<int>>mp;unordered_map<int,int>minidx;
 ifstream f("/tmp/pi4_minimal_d15.txt");while(getline(f,line)){istringstream ss(line);int w;vector<int>v;while(ss>>w)v.push_back(w);assert(v.size());if(v[0]>=maxj)continue;assert(v[0]==*max_element(v.begin(),v.end()));minidx[v[0]]=mp.size();minlead.push_back(v[0]);mp.push_back(move(v));}
 assert(is_sorted(minlead.begin(),minlead.end()));int nm=mp.size();vector<uint8_t>pat((size_t)chunks*nm);
 for(int i=0;i<nm;i++)for(int w:mp[i]){assert(w>0&&w<maxj);pat[(size_t)(w/8)*nm+i]^=1<<(w%8);}
 mp.clear();mp.shrink_to_fit();
 struct Rel{int lead,idx,l,r;};vector<Rel>rels;vector<int>rdeg;
 ifstream rf("/tmp/pi4_factored_d15.txt");int w,p,l,r;while(rf>>w>>p>>l>>r){if(w>=maxj)continue;assert(minidx.count(p));int dp=31-__builtin_clz(p),dr=31-__builtin_clz(r);int composed=((l<<dp)|(p^ (1<<dp)))<<dr|(r^(1<<dr));assert(composed==w);rels.push_back({w,minidx[p],l,r});rdeg.push_back(31-__builtin_clz(w));}
 vector<pair<int,int>>products;for(int j=0;j<(int)rels.size();j++)for(int i:right)if(deg[i]+rdeg[j]<=D)products.emplace_back(i,j);
 int n=products.size(),L=(n+63)/64,NR=49*pairs;assert(NR>=n);
 cerr<<"D="<<D<<" products="<<n<<" J4 rels="<<rels.size()<<" minimal="<<nm<<" rows="<<NR<<"\n";
 vector<U>data((size_t)NR*L);vector<U*>rows(NR);for(int i=0;i<NR;i++)rows[i]=data.data()+(size_t)i*L;
 mt19937_64 gen(seed);vector<pair<M,M>>points(pairs);for(auto &z:points)z={gen()&((M(1)<<49)-1),gen()&((M(1)<<49)-1)};
 M I=0;for(int i=0;i<7;i++)I|=M(1)<<(8*i);
 auto start=chrono::steady_clock::now();
 #pragma omp parallel for schedule(static)
 for(int k=0;k<pairs;k++){
  auto[A,B]=points[k];M a[128],b[128];maketable(A,a);maketable(B,b);
  vector<M>values(maxj);values[1]=I;for(int i=1;2*i<maxj;i++){values[2*i]=mul(values[i],a);values[2*i+1]=mul(values[i],b);}
  vector<M>pv(polys.size());for(int i:right){M z=0;for(int w:polys[i])z^=values[w];pv[i]=z;}
  vector<M>mv(nm);M t[256];
  int idx=0;for(int h=0;h<chunks;h++){
   while(idx<nm && minlead[idx]<8*h)idx++;
   t[0]=0;for(int q=1;q<256;q++){int bit=__builtin_ctz(q),v=8*h+bit;t[q]=t[q^(1<<bit)]^(v<maxj?values[v]:0);}
   const uint8_t* ptr=pat.data()+(size_t)h*nm;for(int i=idx;i<nm;i++)mv[i]^=t[ptr[i]];
  }
  vector<M>rv(rels.size());for(int i=0;i<(int)rels.size();i++){auto q=rels[i];M z=mv[q.idx];if(q.l!=1)z=direct(values[q.l],z);if(q.r!=1)z=direct(z,values[q.r]);rv[i]=z;}
  int last=-1;M rt[128];for(int h=0;h<n;h++){auto[i,j]=products[h];if(j!=last){maketable(rv[j],rt);last=j;}M z=mul(pv[i],rt);while(z){int q=__builtin_ctzll(z);z&=z-1;rows[k*49+q][h/64]|=U(1)<<(h%64);}}
  if(k%100==0)cerr<<"pair "<<k<<" done\n";
 }
 auto sec=[&]{return chrono::duration<double>(chrono::steady_clock::now()-start).count();};
 cerr<<"generated "<<NR<<"x"<<n<<" sec="<<sec()<<"\n";
 vector<U> table(256*L);int rank=0;
 for(int w=L-1;w>=0;w--){
   for(int shift=56;shift>=0;shift-=8){
     int width=min(8,n-(64*w+shift));if(width<=0)continue;
     int bmask=(1<<width)-1,pr=0, small[8]={},inds[8];
     for(int i=rank;i<NR && pr<width;i++){
       int z=(rows[i][w]>>shift)&bmask;
       while(z){int p=31-__builtin_clz(z);if(!small[p]){small[p]=z;inds[pr++]=i;break;}z^=small[p];}
     }
     for(int j=0;j<pr;j++)swap(rows[rank+j],rows[inds[j]]);
     U* basis[8]={};int pv[8],pcount=0;
     for(int j=0;j<pr;j++){
       U* row=rows[rank+j];int z=(row[w]>>shift)&bmask;
       while(z){int p=31-__builtin_clz(z);if(!basis[p]){basis[p]=row;pv[pcount++]=p;break;}xorrow(row,basis[p],w+1);z=(row[w]>>shift)&bmask;}
       assert(z);
     }
     assert(pcount==pr);
     memset(table.data(),0,(w+1)*sizeof(U));int keys[256]={0},nkeys=1;
     for(int j=0;j<pr;j++){
       U* row=basis[pv[j]];int z=(row[w]>>shift)&bmask;
       for(int k=0;k<nkeys;k++){int u=keys[k],v=u^z;U* out=table.data()+(size_t)v*L;U* in=table.data()+(size_t)u*L;for(int l=0;l<=w;l++)out[l]=in[l]^row[l];keys[nkeys+k]=v;}
       nkeys*=2;
     }
     bool good[256]={};for(int k=0;k<nkeys;k++)good[keys[k]]=true;
     rank+=pr;
     #pragma omp parallel for schedule(static) if((NR-rank)*(w+1)>500000)
     for(int i=rank;i<NR;i++){
       U* row=rows[i];int z=(row[w]>>shift)&bmask;
       if(z){assert(good[z]);xorrow(row,table.data()+(size_t)z*L,w+1);assert(((row[w]>>shift)&bmask)==0);}
     }
   }
   if(w%32==0 || w==L-1)cerr<<"word "<<w<<" rank "<<rank<<" sec="<<sec()<<"\n";
 }
 cerr<<"FINAL rank="<<rank<<"/"<<n<<" sec="<<sec()<<"\n";
}
