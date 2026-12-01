#include <bits/stdc++.h>
#ifdef __AVX512BW__
#include <immintrin.h>
#endif
using namespace std; using U=uint64_t;using Byte=uint8_t;
#include "geometry.h"
int mod(int x){x%=5;return x<0?x+5:x;}
int inv[5]={0,1,3,2,4},piv[13];
int pr[125][125],line[125][13],plane[125][25],dh[13][25],hd[25];uint32_t dhmask[13];int qdir[31],weight[31];
int choose[32][7];vector<Byte> good[7];unordered_map<U,bool> localcache;
bool local_rank(uint32_t blocked,uint32_t absent){
 U key=((U)blocked<<13)|absent;
 if(auto it=localcache.find(key);it!=localcache.end())return it->second;
 int n=2*(13-__builtin_popcount(absent));int cols[13][3],idx=0;
 for(int i=0;i<13;i++)for(int k=0;k<3;k++)cols[i][k]=(k!=piv[i] && !(absent>>i&1))?idx++:-1;
 int mat[26][26]={},rank=0;
 for(int i=0;i<13;i++)if(!(absent>>i&1))for(int j=i+1;j<13;j++)if(!(absent>>j&1)&&!(blocked>>pairH[i][j]&1)){
  int row[26]={},h=pairH[i][j];
  for(int k=0;k<3;k++){if(cols[i][k]>=0)row[cols[i][k]]=H[h][k];if(cols[j][k]>=0)row[cols[j][k]]=mod(-H[h][k]);}
  for(int k=0;k<n;k++)if(row[k]){
   if(mat[k][k]){int t=row[k];for(int z=k;z<n;z++)row[z]=mod(row[z]-t*mat[k][z]);}
   else{int t=inv[row[k]];for(int z=k;z<n;z++)mat[k][z]=mod(row[z]*t);rank++;break;}
  }
  if(rank==n-3)return localcache[key]=true;
 }
 return localcache[key]=false;
}
void prelocal(int j,int len,int ix,uint32_t h,uint32_t d){good[len][ix]=local_rank(h,d);if(len<6)for(int k=j;k<31;k++)prelocal(k+1,len+1,ix+choose[k][len+1],h|pmask[k],d|dmask[k]);}
int proj(int v[3]){int j=0;while(!v[j])j++;int s=inv[v[j]];for(int k=0;k<3;k++)v[k]=mod(v[k]*s);int d=0;while(P[d][0]!=v[0]||P[d][1]!=v[1]||P[d][2]!=v[2])d++;assert(d<31);return d;}
void init(){
 for(int i=0;i<13;i++){piv[i]=0;while(!D[i][piv[i]])piv[i]++;for(int h=0;h<25;h++)if((D[i][0]*H[h][0]+D[i][1]*H[h][1]+D[i][2]*H[h][2])%5==0){dh[i][h]=1;dhmask[i]|=1u<<h;hd[h]|=1<<i;}}
 for(int k=0;k<31;k++)qdir[k]=dmask[k]?__builtin_ctz(dmask[k]):-1;
 map<int,int>classes;for(int k=0;k<31;k++){int m=31;array<int,3>perm{0,1,2};do{for(int signs=0;signs<8;signs++){int v[3];for(int j=0;j<3;j++)v[j]=mod(P[k][perm[j]]*((signs>>j&1)?-1:1));m=min(m,proj(v));}}while(next_permutation(perm.begin(),perm.end()));if(!classes.count(m)){int n=classes.size();classes[m]=n;}weight[k]=1<<(3*classes[m]);}assert(classes.size()==5);
 for(int a=0;a<125;a++){
  int x[3]={a/25,a/5%5,a%5};for(int h=0;h<25;h++)plane[a][h]=mod(x[0]*H[h][0]+x[1]*H[h][1]+x[2]*H[h][2]);
  for(int i=0;i<13;i++){int q=0;for(int j=0;j<3;j++)if(j!=piv[i])q=5*q+mod(x[j]-D[i][j]*x[piv[i]]);line[a][i]=i*25+q;}
  for(int b=0;b<125;b++)if(a!=b){int y[3]={b/25,b/5%5,b%5},v[3];for(int i=0;i<3;i++)v[i]=mod(y[i]-x[i]);pr[a][b]=proj(v);}
 }
 for(int i=0;i<=31;i++){choose[i][0]=1;for(int j=1;j<=6;j++)choose[i][j]=i?choose[i-1][j-1]+choose[i-1][j]:0;}
 for(int j=0;j<=6;j++)good[j].resize(choose[31][j]);prelocal(0,0,0,0,0);
 for(int j=0;j<=6;j++)fprintf(stderr,"LOCAL %d %lld %zu\n",j,accumulate(good[j].begin(),good[j].end(),0LL),good[j].size());
 localcache.clear();localcache.rehash(0);
}
bool goodlocal(U z){int n=0,ix=0;while(z){int d=__builtin_ctzll(z);z&=z-1;ix+=choose[d][++n];}return good[n][ix];}
struct Group{int e,a,l,mask;};
// Repeated groups: one record for each queen-direction line through at least two support points.
int repeated(const array<int,7>&A,int pairs[7][7],Group g[21]){int n=0;for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){int e=qdir[pairs[i][j]];if(e<0)continue;int l=line[A[i]][e];assert(l==line[A[j]][e]);bool found=false;for(int k=0;k<n;k++)if(g[k].l==l){g[k].mask|=(1<<i)|(1<<j);found=true;break;}if(!found)g[n++]={e,A[i],l,(1<<i)|(1<<j)};}return n;}
// With degree-2 centered residuals, a group vanishes when three different projective scalar restrictions vanish.
int peel(Group g[21],int n){int active=(1<<n)-1;while(active){int remove=0;for(int i=0;i<n;i++)if(active>>i&1){auto a=g[i];uint32_t same=0;int present[25]={};for(int j=0;j<n;j++)if(i!=j&&(active>>j&1)){auto b=g[j];if(a.e==b.e){assert(a.a!=b.a);same|=pmask[pr[a.a][b.a]]&dhmask[a.e];}else{int h=pairH[a.e][b.e];if(plane[a.a][h]==plane[b.a][h])present[h]|=1<<b.e;}}
 uint32_t mask=dhmask[a.e]&~same;int zeros=0;while(mask){int h=__builtin_ctz(mask);mask&=mask-1;if(hd[h]&~(present[h]|(1<<a.e)))zeros++;}if(zeros>=3)remove|=1<<i;}
 if(!remove)break;active&=~remove;}return active;}
struct Basis{
 int nrows,ncol,pad,rank=0;vector<Byte> cols,mul;vector<Byte> live,scratch;Byte table[5][5]={};
 Basis(const char*fn){ifstream f(fn,ios::binary);assert(f);f.read((char*)&ncol,4);f.read((char*)&nrows,4);f.read((char*)&pad,4);assert(pad%64==0&&pad>=nrows);cols.resize((size_t)ncol*pad);f.read((char*)cols.data(),cols.size());assert(f);mul.resize((size_t)nrows*5*pad);live.resize(nrows);scratch.resize(pad);for(int a=0;a<5;a++)for(int b=0;b<5;b++)table[a][b]=(5-a*b%5)%5;}
 void add(int j,vector<int>&created){assert(j>=0&&j<ncol);copy_n(cols.data()+(size_t)j*pad,pad,scratch.data());Byte*v=scratch.data();for(int i=0;i<nrows;i++){int t=v[i];if(!t)continue;if(!live[i]){int s=inv[t];for(int l=i;l<nrows;l++)v[l]=v[l]*s%5;assert(v[i]==1);for(int a=1;a<5;a++){Byte*w=mul.data()+((size_t)i*5+a)*pad;for(int l=0;l<pad;l++)w[l]=table[a][v[l]];}live[i]=true;created.push_back(i);rank++;return;}const Byte*w=mul.data()+((size_t)i*5+t)*pad;
#ifdef __AVX512BW__
 __m512i P=_mm512_set1_epi8(5);for(int l=(i/64)*64;l<pad;l+=64){__m512i x=_mm512_loadu_si512(v+l),y=_mm512_loadu_si512(w+l),z=_mm512_add_epi8(x,y);__mmask64 k=_mm512_cmpge_epu8_mask(z,P);z=_mm512_mask_sub_epi8(z,k,z,P);_mm512_storeu_si512(v+l,z);}
#else
 for(int l=i;l<nrows;l++){int z=v[l]+w[l];v[l]=z>=5?z-5:z;}
#endif
 assert(v[i]==0);}}
 void undo(vector<int>&a){for(int i:a){assert(live[i]);live[i]=false;rank--;}a.clear();}
};
int main(int argc,char**argv){assert(argc==6);init();Basis b1(argv[1]),b2(argv[2]);assert(b1.ncol==650&&b1.nrows==357&&b2.ncol==975&&b2.nrows==372);ifstream f(argv[3]);assert(f);int begin=atoi(argv[4]),end=atoi(argv[5]);vector<array<int,7>> bases;array<int,7>A;while(f>>A[0]){for(int j=1;j<6;j++)assert(bool(f>>A[j]));A[6]=-1;bases.push_back(A);}assert(bases.size()==396803&&begin>=0&&end<=int(bases.size())&&begin<end);
 long long unhit=0,checked=0,hard1=0,bad1=0,hard2=0,bad2=0;int n_groups_hist[22]={};long long nhist[22]={},h1hist[10]={},h2hist[22]={};vector<int>baseundo,extundo,qundo;auto start=chrono::steady_clock::now();
 for(int ix=begin;ix<end;ix++){A=bases[ix];int pairs[7][7],scores[6]={};U masks[6]={};bool used[325]={},prefix=false;int basegroups=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int d=pr[A[i]][A[j]];pairs[i][j]=pairs[j][i]=d;masks[i]|=1ULL<<d;masks[j]|=1ULL<<d;scores[i]+=weight[d];scores[j]+=weight[d];}
  for(int b=0;b<125;b++){if(find(A.begin(),A.begin()+6,b)!=A.begin()+6)continue;int sc=0,w[6];U zm=0;for(int i=0;i<6;i++){int d=pr[A[i]][b];pairs[i][6]=pairs[6][i]=d;w[i]=weight[d];sc+=w[i];zm|=1ULL<<d;}bool canon=true;for(int i=0;i<6;i++)if(sc<scores[i]+w[i]){canon=false;break;}if(!canon)continue;A[6]=b;checked++;
   bool ok=goodlocal(zm);for(int i=0;i<6&&!ok;i++)ok=goodlocal(masks[i]|(1ULL<<pairs[i][6]));
   if(!ok){hard1++;if(!prefix){prefix=true;for(int i=0;i<6;i++)for(int l:line[A[i]])if(!used[l]){used[l]=true;basegroups++;b1.add(2*l,baseundo);b1.add(2*l+1,baseundo);}assert(2*basegroups-b1.rank==18);}
    int groups=basegroups;for(int l:line[b])if(!used[l]){groups++;b1.add(2*l,extundo);b1.add(2*l+1,extundo);}int g=2*groups-b1.rank-21;assert(g>=0);if(g){bad1++;printf("BAD1 %d %d",ix,g);for(int a:A)printf(" %d",a);puts("");}b1.undo(extundo);
   }
   Group gs[21];int n=repeated(A,pairs,gs);nhist[n]++;bool hit=false;for(int u=0;u<7;u++)for(int v=u+1;v<7;v++){int mask=(1<<u)|(1<<v);bool good=true;for(int j=0;j<n;j++)if(__builtin_popcount(gs[j].mask)>=3&&!(gs[j].mask&mask)){good=false;break;}if(good)hit=true;}if(!hit){unhit++;printf("UNHIT %d",ix);for(int a:A)printf(" %d",a);puts("");}int rest=peel(gs,n);if(rest){hard2++;int nr=0;for(int i=0;i<n;i++)if(rest>>i&1){nr++;for(int c=0;c<3;c++)b2.add(3*gs[i].l+c,qundo);}h2hist[nr]++;int g=3*nr-b2.rank;assert(g>=0);if(g){bad2++;printf("BAD2 %d %d %d",ix,nr,g);for(int a:A)printf(" %d",a);puts("");}b2.undo(qundo);}
  }if(prefix)b1.undo(baseundo);if((ix-begin+1)%1000==0){fprintf(stderr,"range %d..%d/%d checked=%lld hard1=%lld bad1=%lld hard2=%lld bad2=%lld sec=%.2f\n",begin,ix+1,end,checked,hard1,bad1,hard2,bad2,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);}
 }
 printf("DONE %d %d %lld %lld %lld %lld %lld %lld\n",begin,end,checked,hard1,bad1,hard2,bad2,unhit);for(int i=0;i<=21;i++)printf("REPEATED %d %lld\n",i,nhist[i]);for(int i=0;i<=21;i++)if(h2hist[i])printf("PEEL %d %lld\n",i,h2hist[i]);
}
